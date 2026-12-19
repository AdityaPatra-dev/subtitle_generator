import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../core/constants/enums.dart';
import '../../core/security/secure_storage_service.dart';
import '../../core/services/audio_cache_manager.dart';
import '../../core/storage/database.dart';
import '../audio_processing/vad_chunk_calculator.dart';
import '../media/media_engine.dart';
import '../providers/cloudflare_provider.dart';
import '../providers/deepgram_provider.dart';
import '../providers/gemini_provider.dart';
import '../providers/groq_whisper_provider.dart';
import '../providers/key_pool_router.dart';
import '../providers/openai_compatible_provider.dart';
import '../providers/provider_http_exception.dart';
import '../providers/transcription_provider.dart';
import '../subtitles/subtitle_cue.dart';
import '../subtitles/subtitle_line_breaker.dart';
import '../subtitles/subtitle_serializer.dart';
import '../translation/translation_service.dart';

class PipelineProgress {
  final String jobId;
  final JobStatus status;
  final int currentChunk;
  final int totalChunks;
  final double progressPercent;
  final String statusMessage;
  final Duration? elapsedTime;
  final Duration? estimatedRemainingTime;
  final int? extractedAudioSizeBytes;

  const PipelineProgress({
    required this.jobId,
    required this.status,
    required this.currentChunk,
    required this.totalChunks,
    required this.progressPercent,
    required this.statusMessage,
    this.elapsedTime,
    this.estimatedRemainingTime,
    this.extractedAudioSizeBytes,
  });

  String get elapsedFormatted {
    if (elapsedTime == null) return '00:00';
    final m = elapsedTime!.inMinutes.toString().padLeft(2, '0');
    final s = (elapsedTime!.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String get etaFormatted {
    if (estimatedRemainingTime == null || estimatedRemainingTime!.inSeconds <= 0) {
      return 'calculating...';
    }
    final sec = estimatedRemainingTime!.inSeconds;
    if (sec < 60) return '~${sec}s remaining';
    final m = sec ~/ 60;
    final s = sec % 60;
    return '~${m}m ${s}s remaining';
  }

  String get audioSizeFormatted {
    if (extractedAudioSizeBytes == null || extractedAudioSizeBytes! <= 0) return '';
    final mb = extractedAudioSizeBytes! / (1024 * 1024);
    return '${mb.toStringAsFixed(1)} MB (MP3)';
  }
}

class PipelineCoordinator {
  final AppDatabase db;
  final MediaEngine mediaEngine;
  final SecureStorageService secureStorage;
  final TranslationService translationService;
  final AudioCacheManager audioCacheManager;

  final GroqWhisperProvider groqProvider = GroqWhisperProvider();
  final GeminiProvider geminiProvider = GeminiProvider();
  final DeepgramNovaProvider deepgramProvider = DeepgramNovaProvider();
  final CloudflareProvider cloudflareProvider = CloudflareProvider();
  final OpenAiCompatibleProvider openAiCompatibleProvider = OpenAiCompatibleProvider();
  final KeyPoolRouter keyPoolRouter;

  PipelineCoordinator({
    required this.db,
    required this.mediaEngine,
    required this.secureStorage,
    required this.translationService,
    AudioCacheManager? audioCacheManager,
    KeyPoolRouter? keyPoolRouter,
  })  : audioCacheManager = audioCacheManager ?? AudioCacheManager(),
        keyPoolRouter = keyPoolRouter ?? KeyPoolRouter(db: db, secureStorage: secureStorage);

  /// Starts processing a video file with resilient checkpointing, audio caching,
  /// and FreeLLMAPI-style multi-key / multi-provider auto-rotation.
  Stream<PipelineProgress> processVideo({
    required String videoPath,
    String? originalFilename,
    required int audioStreamIndex,
    required SourceLanguage sourceLang,
    TargetLanguage targetLang = TargetLanguage.en,
    SpeechProfile speechProfile = SpeechProfile.standardBalanced,
    ProcessingStrategy processingStrategy = ProcessingStrategy.parallel,
    TranscriptionProviderType providerType = TranscriptionProviderType.groqWhisperLargeV3,
    TranslationModelType translationModel = TranslationModelType.gemini25Flash,
    bool translateEnabled = true,
    bool autoRoute = true,
    required String tempWorkDir,
    required String outputDir,
    bool exportVtt = true,
    String? resumeJobId,
  }) async* {
    final stopwatch = Stopwatch()..start();
    final videoFile = File(videoPath);
    final filename = (originalFilename != null && originalFilename.trim().isNotEmpty)
        ? originalFilename.trim()
        : p.basename(videoPath);
    final fileSizeBytes = await videoFile.length();
    final now = DateTime.now().millisecondsSinceEpoch;

    Duration? computeEta(double progress) {
      if (progress <= 0.08) return null;
      final elapsed = stopwatch.elapsed;
      final totalEst = elapsed.inMilliseconds * (1.0 / progress);
      final remainingMs = (totalEst - elapsed.inMilliseconds).round();
      if (remainingMs <= 0) return Duration.zero;
      return Duration(milliseconds: remainingMs);
    }

    String? activeApiKey;
    String? translationApiKey;
    final Set<String> usedTranscriptionProviders = {};
    String usedTranslationSummary = translateEnabled ? 'auto' : 'none';

    if (autoRoute) {
      await keyPoolRouter.migrateLegacyKeysIfNeeded();
      final healthyCount = await keyPoolRouter.countHealthyKeysForModality('transcription');
      if (healthyCount == 0) {
        throw Exception(
          'No active transcription API keys found (or all keys are failing/cooling down). Add API keys in Settings.',
        );
      }
    } else {
      // Legacy single-key path
      String? apiKey;
      switch (providerType) {
        case TranscriptionProviderType.groqWhisperLargeV3:
          apiKey = await secureStorage.getGroqKey();
          break;
        case TranscriptionProviderType.gemini25Transcribe:
          apiKey = await secureStorage.getGeminiKey();
          break;
        case TranscriptionProviderType.deepgramNova3:
          apiKey = await secureStorage.getDeepgramKey();
          break;
      }

      if (apiKey == null || apiKey.trim().isEmpty) {
        throw Exception('Missing API key for provider ${providerType.displayName}. Please add it in Settings.');
      }
      activeApiKey = apiKey;

      if (translationModel == TranslationModelType.gemini25Flash) {
        translationApiKey = await secureStorage.getGeminiKey();
      } else if (translationModel == TranslationModelType.groqLlama3370b) {
        translationApiKey = await secureStorage.getGroqKey();
      }
    }

    // 1. Initial State: Determine or Resume Job
    String jobId = resumeJobId ?? '';
    JobEntry? existingJob;

    if (jobId.isNotEmpty) {
      existingJob = await db.getJob(jobId);
    } else {
      existingJob = await db.findIncompleteJobForFile(filename, fileSizeBytes);
      if (existingJob != null) {
        jobId = existingJob.id;
      }
    }

    if (jobId.isEmpty) {
      jobId = const Uuid().v4();
      await db.insertJob(JobsCompanion.insert(
        id: jobId,
        videoFilePath: videoPath,
        originalFilename: filename,
        fileSizeBytes: BigInt.from(fileSizeBytes),
        durationSeconds: const Value(0.0),
        audioStreamIndex: Value(audioStreamIndex),
        sourceLanguage: sourceLang.bcp47,
        targetLanguage: Value(targetLang.bcp47),
        provider: autoRoute ? 'auto' : providerType.name,
        translationModel: autoRoute ? (translateEnabled ? 'auto' : 'none') : translationModel.name,
        status: JobStatus.pending.name,
        createdAt: BigInt.from(now),
        updatedAt: BigInt.from(now),
      ));
    } else {
      await db.updateJob(JobsCompanion(
        id: Value(jobId),
        status: Value(JobStatus.pending.name),
        provider: Value(autoRoute ? 'auto' : providerType.name),
        translationModel: Value(autoRoute ? (translateEnabled ? 'auto' : 'none') : translationModel.name),
        sourceLanguage: Value(sourceLang.bcp47),
        targetLanguage: Value(targetLang.bcp47),
        updatedAt: Value(BigInt.from(now)),
      ));
    }

    yield PipelineProgress(
      jobId: jobId,
      status: JobStatus.pending,
      currentChunk: 0,
      totalChunks: 0,
      progressPercent: 0.05,
      statusMessage: 'Probing media tracks & audio cache...',
      elapsedTime: stopwatch.elapsed,
      estimatedRemainingTime: null,
    );

    // 2. EXTRACTING AUDIO OR REUSING CACHED AUDIO
    await _updateJobStatus(jobId, JobStatus.extractingAudio);

    final cacheKey = audioCacheManager.generateCacheKey(
      filename: filename,
      fileSizeBytes: fileSizeBytes,
      audioStreamIndex: audioStreamIndex,
    );
    final targetCachedAudioPath = await audioCacheManager.getTargetFilePath(cacheKey);
    final validCachedAudio = await audioCacheManager.getValidCachedAudio(cacheKey);

    String fullAudioPath;
    int extractedAudioBytes;
    double videoDurationSeconds = existingJob?.durationSeconds ?? 0.0;

    if (validCachedAudio != null) {
      fullAudioPath = validCachedAudio.path;
      extractedAudioBytes = await validCachedAudio.length();

      if (videoDurationSeconds <= 0.0) {
        try {
          final probeInfo = await mediaEngine.probe(fullAudioPath);
          videoDurationSeconds = probeInfo.durationSeconds;
        } catch (_) {}
      }

      await db.updateJob(JobsCompanion(
        id: Value(jobId),
        cachedAudioPath: Value(fullAudioPath),
        durationSeconds: Value(videoDurationSeconds),
        updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
      ));

      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.extractingAudio,
        currentChunk: 0,
        totalChunks: 0,
        progressPercent: 0.18,
        statusMessage: 'Reusing cached audio (${(extractedAudioBytes / (1024 * 1024)).toStringAsFixed(1)} MB) — 0s extraction!',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.18),
        extractedAudioSizeBytes: extractedAudioBytes,
      );
    } else {
      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.extractingAudio,
        currentChunk: 0,
        totalChunks: 0,
        progressPercent: 0.12,
        statusMessage: 'Extracting clean audio track (16kHz mono, MP3)...',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.12),
      );

      final extractionResult = await mediaEngine.extractAudio(
        inputPath: videoPath,
        outputPath: targetCachedAudioPath,
        audioStreamIndex: audioStreamIndex,
        config: AudioExtractionConfig.fromSpeechProfile(speechProfile),
      );

      fullAudioPath = targetCachedAudioPath;
      extractedAudioBytes = extractionResult.fileSizeBytes;
      videoDurationSeconds = extractionResult.durationSeconds;

      await db.updateJob(JobsCompanion(
        id: Value(jobId),
        cachedAudioPath: Value(targetCachedAudioPath),
        durationSeconds: Value(videoDurationSeconds),
        updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
      ));

      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.extractingAudio,
        currentChunk: 0,
        totalChunks: 0,
        progressPercent: 0.18,
        statusMessage: 'Audio extracted (${(extractedAudioBytes / (1024 * 1024)).toStringAsFixed(1)} MB). Analyzing speech...',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.18),
        extractedAudioSizeBytes: extractedAudioBytes,
      );
    }

    // 3. CHUNKING with Silence-Aware VAD (or reuse existing chunks)
    final jobTempDir = Directory(p.join(tempWorkDir, jobId));
    await jobTempDir.create(recursive: true);

    await _updateJobStatus(jobId, JobStatus.chunking);

    final existingChunkRecords = await db.getChunksForJob(jobId);
    List<String> chunkPaths = [];
    int totalChunks = 0;

    if (existingChunkRecords.isNotEmpty) {
      bool allFilesPresent = true;
      for (final c in existingChunkRecords) {
        if (c.status != 'COMPLETED' && !await File(c.audioFilePath).exists()) {
          allFilesPresent = false;
          break;
        }
      }

      if (allFilesPresent) {
        chunkPaths = existingChunkRecords.map((c) => c.audioFilePath).toList();
        totalChunks = existingChunkRecords.length;
        yield PipelineProgress(
          jobId: jobId,
          status: JobStatus.chunking,
          currentChunk: 0,
          totalChunks: totalChunks,
          progressPercent: 0.25,
          statusMessage: 'Reusing $totalChunks existing chunks — VAD chunking skipped!',
          elapsedTime: stopwatch.elapsed,
          estimatedRemainingTime: computeEta(0.25),
          extractedAudioSizeBytes: extractedAudioBytes,
        );
      }
    }

    if (chunkPaths.isEmpty) {
      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.chunking,
        currentChunk: 0,
        totalChunks: 0,
        progressPercent: 0.22,
        statusMessage: 'Detecting speech silence intervals...',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.22),
        extractedAudioSizeBytes: extractedAudioBytes,
      );

      final chunkConfig = VadChunkCalculator.getChunkConfig(
        provider: providerType,
        strategy: processingStrategy,
      );

      final List<double> splitPoints;
      final shouldSkipSplitting = videoDurationSeconds > 0 &&
          videoDurationSeconds <= (chunkConfig.minDurationSeconds * 1.5);

      if (shouldSkipSplitting) {
        // Fast path: audio fits within single chunk threshold.
        // Bypasses heavy FFmpeg silence scanning & splitting completely, saving ~25-35s on mobile.
        splitPoints = [];
      } else {
        final silenceStderr = await mediaEngine.detectSilence(
          audioPath: fullAudioPath,
          noiseDb: speechProfile.noiseDb,
          minDurationSeconds: speechProfile.minSilenceDurationSeconds,
        );
        final silenceIntervals = VadChunkCalculator.parseSilenceOutput(silenceStderr);
        splitPoints = VadChunkCalculator.calculateSplitPoints(
          totalDurationSeconds: videoDurationSeconds > 0 ? videoDurationSeconds : 120.0,
          silenceIntervals: silenceIntervals,
          targetChunkDurationSeconds: chunkConfig.targetDurationSeconds,
          minChunkDurationSeconds: chunkConfig.minDurationSeconds,
          maxChunkDurationSeconds: chunkConfig.maxDurationSeconds,
        );
      }

      if (splitPoints.isEmpty) {
        final singleChunkPath = p.join(jobTempDir.path, '${jobId}_chunk_0000.mp3');
        await File(fullAudioPath).copy(singleChunkPath);
        chunkPaths = [singleChunkPath];
      } else {
        chunkPaths = await mediaEngine.splitAudioAtTimestamps(
          inputPath: fullAudioPath,
          splitPointsSeconds: splitPoints,
          outputDir: jobTempDir.path,
          prefix: jobId,
        );
      }

      totalChunks = chunkPaths.length;
      await db.updateJob(JobsCompanion(
        id: Value(jobId),
        totalChunks: Value(totalChunks),
        updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
      ));

      double currentOffset = 0.0;
      for (int i = 0; i < totalChunks; i++) {
        final chunkFile = File(chunkPaths[i]);
        final size = await chunkFile.length();
        final endOffset = (i < splitPoints.length) ? splitPoints[i] : (videoDurationSeconds > 0 ? videoDurationSeconds : (currentOffset + 120.0));
        final chunkDur = endOffset - currentOffset;

        await db.insertChunk(ChunksCompanion.insert(
          id: '${jobId}_chunk_$i',
          jobId: jobId,
          chunkIndex: i,
          startSeconds: currentOffset,
          endSeconds: endOffset,
          durationSeconds: chunkDur,
          audioFilePath: chunkPaths[i],
          fileSizeBytes: BigInt.from(size),
          status: 'PENDING',
          createdAt: BigInt.from(DateTime.now().millisecondsSinceEpoch),
        ));

        currentOffset = endOffset;
      }
    }

    // 4. TRANSCRIBING Chunks (Parallel or Sequential)
    await _updateJobStatus(jobId, JobStatus.transcribing);

    const double transcriptionStartProgress = 0.28;
    const double transcriptionEndProgress = 0.82;
    const double transcriptionSpan = transcriptionEndProgress - transcriptionStartProgress;

    final allChunkRecords = await db.getChunksForJob(jobId);
    final pendingChunkIndices = <int>[];
    for (int i = 0; i < totalChunks; i++) {
      final chunkId = '${jobId}_chunk_$i';
      final rec = allChunkRecords.firstWhere((c) => c.id == chunkId, orElse: () => allChunkRecords[i]);
      if (rec.status != 'COMPLETED') {
        pendingChunkIndices.add(i);
      }
    }

    final chunkConfig = VadChunkCalculator.getChunkConfig(
      provider: providerType,
      strategy: processingStrategy,
    );
    int concurrency;
    if (autoRoute && processingStrategy != ProcessingStrategy.sequential && totalChunks > 1) {
      final healthyCount = await keyPoolRouter.countHealthyKeysForModality('transcription');
      concurrency = healthyCount.clamp(1, 4);
    } else {
      concurrency = (totalChunks > 1 && chunkConfig.maxConcurrency > 1)
          ? chunkConfig.maxConcurrency
          : 1;
    }

    final progressController = StreamController<PipelineProgress>();
    int completedCount = totalChunks - pendingChunkIndices.length;
    int nextPendingIdx = 0;

    Future<void> worker(int workerId) async {
      while (true) {
        if (nextPendingIdx >= pendingChunkIndices.length) break;
        final chunkIdx = pendingChunkIndices[nextPendingIdx++];
        final chunkId = '${jobId}_chunk_$chunkIdx';
        final chunkPath = chunkPaths[chunkIdx];
        final chunkRecord = allChunkRecords.firstWhere((c) => c.id == chunkId);
        final offset = chunkRecord.startSeconds;

        final curProgress = transcriptionStartProgress + (transcriptionSpan * (completedCount / totalChunks));
        final workerTag = concurrency > 1 ? ' [Worker $workerId]' : '';
        progressController.add(PipelineProgress(
          jobId: jobId,
          status: JobStatus.transcribing,
          currentChunk: chunkIdx + 1,
          totalChunks: totalChunks,
          progressPercent: curProgress,
          statusMessage: autoRoute
              ? 'Transcribing chunk ${chunkIdx + 1} of $totalChunks$workerTag (Auto-Router)...'
              : 'Transcribing chunk ${chunkIdx + 1} of $totalChunks$workerTag with ${providerType.displayName}...',
          elapsedTime: stopwatch.elapsed,
          estimatedRemainingTime: computeEta(curProgress),
          extractedAudioSizeBytes: extractedAudioBytes,
        ));

        TranscriptionResult? result;
        const maxChunkAttempts = 4;
        for (int attempt = 1; attempt <= maxChunkAttempts; attempt++) {
          try {
            if (autoRoute) {
              final routed = await keyPoolRouter.executeWithRotation<TranscriptionResult>(
                modality: 'transcription',
                onStatus: (msg) {
                  progressController.add(PipelineProgress(
                    jobId: jobId,
                    status: JobStatus.transcribing,
                    currentChunk: chunkIdx + 1,
                    totalChunks: totalChunks,
                    progressPercent: curProgress,
                    statusMessage: 'Chunk ${chunkIdx + 1}/$totalChunks$workerTag: $msg',
                    elapsedTime: stopwatch.elapsed,
                    estimatedRemainingTime: computeEta(curProgress),
                    extractedAudioSizeBytes: extractedAudioBytes,
                  ));
                },
                task: (candidate) async {
                  final kind = candidate.provider.kind;
                  try {
                    switch (kind) {
                      case 'groq':
                        return await groqProvider.transcribeChunk(
                          audioChunkPath: chunkPath,
                          apiKey: candidate.secret,
                          sourceLanguage: sourceLang.bcp47,
                          prompt: null,
                          chunkDurationSeconds: chunkRecord.durationSeconds,
                          modelOverride: candidate.model.modelId,
                          retryOnRateLimit: false,
                        );
                      case 'cloudflare':
                        return await cloudflareProvider.transcribeChunk(
                          audioChunkPath: chunkPath,
                          accountId: candidate.keyEntry.accountId ?? '',
                          apiToken: candidate.secret,
                          modelId: candidate.model.modelId,
                          sourceLanguage: sourceLang.bcp47,
                          baseUrl: candidate.provider.baseUrl,
                          chunkDurationSeconds: chunkRecord.durationSeconds,
                        );
                      case 'gemini':
                        return await geminiProvider.transcribeChunk(
                          audioChunkPath: chunkPath,
                          apiKey: candidate.secret,
                          sourceLanguage: sourceLang.bcp47,
                          prompt: speechProfile.promptHint,
                          chunkDurationSeconds: chunkRecord.durationSeconds,
                        );
                      case 'deepgram':
                        return await deepgramProvider.transcribeChunk(
                          audioChunkPath: chunkPath,
                          apiKey: candidate.secret,
                          sourceLanguage: sourceLang.bcp47,
                          prompt: speechProfile.promptHint,
                        );
                      default:
                        return await openAiCompatibleProvider.transcribeChunk(
                          providerId: candidate.provider.id,
                          baseUrl: candidate.provider.baseUrl,
                          apiKey: candidate.secret,
                          modelId: candidate.model.modelId,
                          audioChunkPath: chunkPath,
                          sourceLanguage: sourceLang.bcp47,
                          chunkDurationSeconds: chunkRecord.durationSeconds,
                        );
                    }
                  } on TranscriptionException catch (e) {
                    throw ProviderHttpException(
                      providerId: candidate.provider.id,
                      modelId: candidate.model.modelId,
                      statusCode: e.statusCode,
                      message: e.message,
                    );
                  } on DioException catch (e) {
                    throw ProviderHttpException.fromDioException(
                      providerId: candidate.provider.id,
                      modelId: candidate.model.modelId,
                      error: e,
                    );
                  }
                },
              );
              result = routed.value;
              usedTranscriptionProviders.add(
                '${routed.usedCandidate.provider.name}:${routed.usedCandidate.model.modelId}',
              );
            } else {
              final legacyKey = activeApiKey!;
              switch (providerType) {
                case TranscriptionProviderType.groqWhisperLargeV3:
                  result = await groqProvider.transcribeChunk(
                    audioChunkPath: chunkPath,
                    apiKey: legacyKey,
                    sourceLanguage: sourceLang.bcp47,
                    prompt: null,
                  );
                  break;
                case TranscriptionProviderType.gemini25Transcribe:
                  result = await geminiProvider.transcribeChunk(
                    audioChunkPath: chunkPath,
                    apiKey: legacyKey,
                    sourceLanguage: sourceLang.bcp47,
                    prompt: speechProfile.promptHint,
                    chunkDurationSeconds: chunkRecord.durationSeconds,
                  );
                  break;
                case TranscriptionProviderType.deepgramNova3:
                  result = await deepgramProvider.transcribeChunk(
                    audioChunkPath: chunkPath,
                    apiKey: legacyKey,
                    sourceLanguage: sourceLang.bcp47,
                    prompt: speechProfile.promptHint,
                  );
                  break;
              }
            }
            break;
          } catch (err) {
            final isTransient = _isTransientNetworkError(err);
            if (!isTransient || attempt == maxChunkAttempts) {
              final failTime = DateTime.now().millisecondsSinceEpoch;
              await db.updateChunk(ChunksCompanion(
                id: Value(chunkId),
                status: const Value('FAILED'),
                errorMessage: Value(err.toString()),
              ));
              await db.updateJob(JobsCompanion(
                id: Value(jobId),
                status: Value(JobStatus.failed.name),
                failedStage: const Value('transcribing'),
                currentChunkIndex: Value(chunkIdx),
                errorMessage: Value('Chunk ${chunkIdx + 1}/$totalChunks failed: $err'),
                interruptedAt: Value(BigInt.from(failTime)),
                updatedAt: Value(BigInt.from(failTime)),
              ));
              rethrow;
            }

            final delaySec = attempt * 2;
            progressController.add(PipelineProgress(
              jobId: jobId,
              status: JobStatus.transcribing,
              currentChunk: chunkIdx + 1,
              totalChunks: totalChunks,
              progressPercent: curProgress,
              statusMessage: 'Network issue on chunk ${chunkIdx + 1}/$totalChunks. Auto-reconnecting in ${delaySec}s (Attempt $attempt/$maxChunkAttempts)...',
              elapsedTime: stopwatch.elapsed,
              estimatedRemainingTime: computeEta(curProgress),
              extractedAudioSizeBytes: extractedAudioBytes,
            ));
            await Future.delayed(Duration(seconds: delaySec));
          }
        }

        if (result == null) {
          throw TranscriptionException(
            provider: providerType.displayName,
            message: 'Chunk ${chunkIdx + 1} produced no transcription output after $maxChunkAttempts attempts',
          );
        }

        // Insert segments into SQLite with strict boundary clamping to eliminate drift
        final chunkSegments = <TranscriptSegmentsCompanion>[];
        final chunkDur = chunkRecord.durationSeconds;
        for (int sIdx = 0; sIdx < result.segments.length; sIdx++) {
          final seg = result.segments[sIdx];
          double rawStart = seg.startSeconds;
          double rawEnd = seg.endSeconds;

          // Prevent provider from hallucinating timestamps beyond chunk bounds
          if (rawStart < 0) rawStart = 0.0;
          if (chunkDur > 0 && rawStart > chunkDur) {
            rawStart = chunkDur;
          }
          if (rawEnd < rawStart) rawEnd = rawStart + 1.0;
          if (chunkDur > 0 && rawEnd > chunkDur + 0.5) {
            rawEnd = chunkDur + 0.5;
          }

          final clampedStart = rawStart + offset;
          final clampedEnd = rawEnd + offset;

          chunkSegments.add(TranscriptSegmentsCompanion.insert(
            jobId: jobId,
            chunkId: chunkId,
            segmentIndex: (chunkIdx * 10000) + sIdx,
            startSeconds: clampedStart,
            endSeconds: clampedEnd > clampedStart ? clampedEnd : (clampedStart + 1.0),
            sourceText: seg.text,
            speakerTag: Value(seg.speakerTag),
          ));
        }

        if (chunkSegments.isNotEmpty) {
          await db.insertSegments(chunkSegments);
        }

        await db.updateChunk(ChunksCompanion(
          id: Value(chunkId),
          status: const Value('COMPLETED'),
          completedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
        ));

        try {
          final chunkFile = File(chunkPath);
          if (await chunkFile.exists()) {
            await chunkFile.delete();
          }
        } catch (_) {}

        completedCount++;
        await db.updateJob(JobsCompanion(
          id: Value(jobId),
          currentChunkIndex: Value(completedCount),
          updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
        ));
        final afterChunkProgress = transcriptionStartProgress + (transcriptionSpan * (completedCount / totalChunks));
        progressController.add(PipelineProgress(
          jobId: jobId,
          status: JobStatus.transcribing,
          currentChunk: completedCount,
          totalChunks: totalChunks,
          progressPercent: afterChunkProgress,
          statusMessage: 'Processed chunk ${chunkIdx + 1} of $totalChunks (${result.segments.length} cues detected)',
          elapsedTime: stopwatch.elapsed,
          estimatedRemainingTime: computeEta(afterChunkProgress),
          extractedAudioSizeBytes: extractedAudioBytes,
        ));
      }
    }

    final workerFutures = <Future<void>>[];
    for (int w = 1; w <= concurrency; w++) {
      workerFutures.add(worker(w));
    }

    final runFuture = Future.wait(workerFutures).then((_) {
      progressController.close();
    }).catchError((err, st) {
      progressController.addError(err, st);
      progressController.close();
    });

    yield* progressController.stream;
    await runFuture;

    // 5. TRANSLATING (Stage 2)
    final allJobSegments = await db.getSegmentsForJob(jobId);

    final isSameLanguage = sourceLang.bcp47.isNotEmpty &&
        sourceLang.bcp47.toLowerCase().split('-').first == targetLang.bcp47.toLowerCase().split('-').first;

    final bool shouldTranslate = autoRoute
        ? translateEnabled
        : (translationModel != TranslationModelType.none && translationApiKey != null);

    if (isSameLanguage && shouldTranslate) {
      // Zero-Token Intelligent Bypass: Source language matches target language
      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.translating,
        currentChunk: totalChunks,
        totalChunks: totalChunks,
        progressPercent: 0.85,
        statusMessage: 'Source matches target (${targetLang.displayName}) — zero-token bypass active!',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.85),
        extractedAudioSizeBytes: extractedAudioBytes,
      );
      usedTranslationSummary = 'bypass (same language)';
    } else if (shouldTranslate) {
      await _updateJobStatus(jobId, JobStatus.translating);
      await Future.delayed(const Duration(milliseconds: 500));
      yield PipelineProgress(
        jobId: jobId,
        status: JobStatus.translating,
        currentChunk: totalChunks,
        totalChunks: totalChunks,
        progressPercent: 0.85,
        statusMessage: autoRoute
            ? 'Translating subtitles to ${targetLang.displayName} (Auto-Router)...'
            : 'Translating subtitles to ${targetLang.displayName} with ${translationModel.displayName}...',
        elapsedTime: stopwatch.elapsed,
        estimatedRemainingTime: computeEta(0.85),
        extractedAudioSizeBytes: extractedAudioBytes,
      );

      final unTranslated = allJobSegments.where((s) => !s.isTranslated).toList();

      if (unTranslated.isNotEmpty) {
        final inputs = unTranslated
            .map((s) => TranslationSegmentInput(id: s.id, source: s.sourceText))
            .toList();

        if (autoRoute) {
          try {
            final res = await translationService.translateSegmentsAuto(
              segments: inputs,
              router: keyPoolRouter,
              targetLanguage: targetLang,
              onBatchCompleted: (batchOutputs) async {
                for (final out in batchOutputs) {
                  await db.updateSegmentTranslation(out.id, out.translation);
                }
              },
            );
            usedTranslationSummary = res.usedSummary;
          } catch (err) {
            final failTime = DateTime.now().millisecondsSinceEpoch;
            await db.updateJob(JobsCompanion(
              id: Value(jobId),
              status: Value(JobStatus.failed.name),
              failedStage: const Value('translating'),
              errorMessage: Value('Translation failed: $err'),
              interruptedAt: Value(BigInt.from(failTime)),
              updatedAt: Value(BigInt.from(failTime)),
            ));
            rethrow;
          }
        } else {
          const maxTransAttempts = 4;
          List<TranslationSegmentOutput>? outputs;
          for (int attempt = 1; attempt <= maxTransAttempts; attempt++) {
            try {
              outputs = await translationService.translateSegments(
                segments: inputs,
                modelType: translationModel,
                apiKey: translationApiKey!,
                targetLanguage: targetLang,
              );
              break;
            } catch (err) {
              final isTransient = _isTransientNetworkError(err);
              if (!isTransient || attempt == maxTransAttempts) {
                final failTime = DateTime.now().millisecondsSinceEpoch;
                await db.updateJob(JobsCompanion(
                  id: Value(jobId),
                  status: Value(JobStatus.failed.name),
                  failedStage: const Value('translating'),
                  errorMessage: Value('Translation failed: $err'),
                  interruptedAt: Value(BigInt.from(failTime)),
                  updatedAt: Value(BigInt.from(failTime)),
                ));
                rethrow;
              }

              final delaySec = attempt * 2;
              yield PipelineProgress(
                jobId: jobId,
                status: JobStatus.translating,
                currentChunk: totalChunks,
                totalChunks: totalChunks,
                progressPercent: 0.85,
                statusMessage: 'Translation network issue. Auto-retrying in ${delaySec}s (Attempt $attempt/$maxTransAttempts)...',
                elapsedTime: stopwatch.elapsed,
                estimatedRemainingTime: computeEta(0.85),
                extractedAudioSizeBytes: extractedAudioBytes,
              );
              await Future.delayed(Duration(seconds: delaySec));
            }
          }

          if (outputs != null) {
            for (final out in outputs) {
              await db.updateSegmentTranslation(out.id, out.translation);
            }
          }
        }
      }
    }

    // 6. FORMATTING Subtitles (SRT & VTT) with smart paragraph breaker
    await _updateJobStatus(jobId, JobStatus.formatting);
    yield PipelineProgress(
      jobId: jobId,
      status: JobStatus.formatting,
      currentChunk: totalChunks,
      totalChunks: totalChunks,
      progressPercent: 0.92,
      statusMessage: 'Balancing cues & formatting SRT/VTT lines...',
      elapsedTime: stopwatch.elapsed,
      estimatedRemainingTime: computeEta(0.92),
      extractedAudioSizeBytes: extractedAudioBytes,
    );

    final finalSegments = await db.getSegmentsForJob(jobId);
    final List<SubtitleCue> cues = [];
    int cueIndex = 1;

    for (final seg in finalSegments) {
      final rawText = seg.translatedText?.isNotEmpty == true ? seg.translatedText! : seg.sourceText;
      final start = seg.startSeconds < 0 ? 0.0 : seg.startSeconds;
      final end = seg.endSeconds > start ? seg.endSeconds : start + 2.0;

      final subCues = SubtitleLineBreaker.breakLongSegment(
        startSeconds: start,
        endSeconds: end,
        text: rawText,
        startingIndex: cueIndex,
      );
      cues.addAll(subCues);
      cueIndex += subCues.length;
    }

    final srtContent = SubtitleSerializer.toSrt(cues);
    final baseTitle = p.basenameWithoutExtension(filename);
    final srtFile = File(p.join(outputDir, '$baseTitle.srt'));
    await srtFile.writeAsString(srtContent);

    String? vttPath;
    if (exportVtt) {
      final vttContent = SubtitleSerializer.toVtt(cues, title: baseTitle);
      final vttFile = File(p.join(outputDir, '$baseTitle.vtt'));
      await vttFile.writeAsString(vttContent);
      vttPath = vttFile.path;
    }

    // 7. Insert Subtitle record into local SQLite
    final subtitleId = const Uuid().v4();
    final srtSizeBytes = await srtFile.length();

    await db.insertSubtitle(SubtitlesCompanion.insert(
      id: subtitleId,
      jobId: Value(jobId),
      title: baseTitle,
      originalFilename: filename,
      sourceLanguage: sourceLang.bcp47,
      targetLanguage: Value(targetLang.bcp47),
      durationSeconds: videoDurationSeconds,
      providerUsed: autoRoute
          ? (usedTranscriptionProviders.isEmpty
              ? 'Auto-Router'
              : usedTranscriptionProviders.join(', '))
          : providerType.displayName,
      translationModel: Value(autoRoute ? usedTranslationSummary : translationModel.displayName),
      cueCount: cues.length,
      fileSizeBytes: BigInt.from(srtSizeBytes),
      localSrtPath: srtFile.path,
      localVttPath: Value(vttPath),
      createdAt: BigInt.from(now),
      updatedAt: BigInt.from(DateTime.now().millisecondsSinceEpoch),
    ));

    // 8. Mark Job as COMPLETED
    await _updateJobStatus(jobId, JobStatus.completed);

    // 9. CLEAN UP INTERMEDIATE AUDIO & CHUNKS ON SUCCESS
    await audioCacheManager.deleteCachedAudio(fullAudioPath);
    try {
      if (await jobTempDir.exists()) {
        await jobTempDir.delete(recursive: true);
      }
    } catch (_) {}

    yield PipelineProgress(
      jobId: jobId,
      status: JobStatus.completed,
      currentChunk: totalChunks,
      totalChunks: totalChunks,
      progressPercent: 1.0,
      statusMessage: 'Completed in ${stopwatch.elapsed.inSeconds}s! Subtitles saved to ${srtFile.path}',
      elapsedTime: stopwatch.elapsed,
      estimatedRemainingTime: Duration.zero,
      extractedAudioSizeBytes: extractedAudioBytes,
    );
  }

  Future<void> _updateJobStatus(String jobId, JobStatus status) async {
    await db.updateJob(JobsCompanion(
      id: Value(jobId),
      status: Value(status.name),
      updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
    ));
  }

  bool _isTransientNetworkError(dynamic error) {
    if (error is SocketException) return true;
    if (error is HttpException) return true;
    if (error is HandshakeException) return true;
    if (error is TimeoutException) return true;

    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.badCertificate) {
        return true;
      }
      final status = error.response?.statusCode;
      if (status == 429 || status == 500 || status == 502 || status == 503 || status == 504) {
        return true;
      }
    }

    final errStr = error.toString().toLowerCase();
    if (errStr.contains('failed host lookup') ||
        errStr.contains('connection error') ||
        errStr.contains('connection refused') ||
        errStr.contains('network error') ||
        errStr.contains('timed out') ||
        errStr.contains('timeout') ||
        errStr.contains('socketexception') ||
        errStr.contains('429') ||
        errStr.contains('too many requests') ||
        errStr.contains('service unavailable') ||
        errStr.contains('resource has been exhausted')) {
      return true;
    }
    return false;
  }
}
