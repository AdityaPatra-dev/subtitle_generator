import 'dart:ffi';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/open.dart';

part 'database.g.dart';

void setupSqliteOnLinux() {
  if (Platform.isLinux) {
    open.overrideFor(OperatingSystem.linux, () {
      try {
        return DynamicLibrary.open('libsqlite3.so');
      } catch (_) {
        return DynamicLibrary.open('libsqlite3.so.0');
      }
    });
  }
}

@DataClassName('JobEntry')
class Jobs extends Table {
  TextColumn get id => text()();
  TextColumn get videoFilePath => text()();
  TextColumn get originalFilename => text()();
  Int64Column get fileSizeBytes => int64()();
  RealColumn get durationSeconds => real().withDefault(const Constant(0.0))();
  IntColumn get audioStreamIndex => integer().withDefault(const Constant(0))();

  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text().withDefault(const Constant('en'))();

  TextColumn get provider => text()();
  TextColumn get translationModel => text()();

  TextColumn get status => text()();
  IntColumn get currentChunkIndex => integer().withDefault(const Constant(0))();
  IntColumn get totalChunks => integer().withDefault(const Constant(0))();

  TextColumn get errorMessage => text().nullable()();
  TextColumn get cachedAudioPath => text().nullable()();
  TextColumn get failedStage => text().nullable()();
  Int64Column get interruptedAt => int64().nullable()();
  Int64Column get createdAt => int64()();
  Int64Column get updatedAt => int64()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ChunkEntry')
class Chunks extends Table {
  TextColumn get id => text()();
  TextColumn get jobId => text().references(Jobs, #id, onDelete: KeyAction.cascade)();
  IntColumn get chunkIndex => integer()();

  RealColumn get startSeconds => real()();
  RealColumn get endSeconds => real()();
  RealColumn get durationSeconds => real()();

  TextColumn get audioFilePath => text()();
  Int64Column get fileSizeBytes => int64()();

  TextColumn get status => text()();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();

  Int64Column get createdAt => int64()();
  Int64Column get completedAt => int64().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TranscriptSegmentEntry')
class TranscriptSegments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get jobId => text().references(Jobs, #id, onDelete: KeyAction.cascade)();
  TextColumn get chunkId => text().references(Chunks, #id, onDelete: KeyAction.cascade)();

  IntColumn get segmentIndex => integer()();
  RealColumn get startSeconds => real()();
  RealColumn get endSeconds => real()();

  TextColumn get sourceText => text()();
  TextColumn get translatedText => text().nullable()();
  TextColumn get speakerTag => text().nullable()();

  BoolColumn get isTranslated => boolean().withDefault(const Constant(false))();
}

@DataClassName('SubtitleEntry')
class Subtitles extends Table {
  TextColumn get id => text()();
  TextColumn get jobId => text().nullable().references(Jobs, #id, onDelete: KeyAction.setNull)();
  TextColumn get userId => text().nullable()();

  TextColumn get title => text()();
  TextColumn get originalFilename => text()();
  TextColumn get sourceLanguage => text()();
  TextColumn get targetLanguage => text().withDefault(const Constant('en'))();
  RealColumn get durationSeconds => real()();

  TextColumn get providerUsed => text()();
  TextColumn get translationModel => text().nullable()();
  IntColumn get cueCount => integer()();
  Int64Column get fileSizeBytes => int64()();

  TextColumn get localSrtPath => text()();
  TextColumn get localVttPath => text().nullable()();
  TextColumn get storagePath => text().nullable()();
  TextColumn get storagePathVtt => text().nullable()();

  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  Int64Column get cloudSyncedAt => int64().nullable()();

  Int64Column get createdAt => int64()();
  Int64Column get updatedAt => int64()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SyncQueueEntry')
class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get subtitleId => text().references(Subtitles, #id, onDelete: KeyAction.cascade)();
  TextColumn get operation => text()(); // "CREATE", "UPDATE", "DELETE"
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  Int64Column get enqueuedAt => int64()();
}

@DataClassName('AiProviderEntry')
class AiProviders extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get kind => text()(); // 'groq', 'cloudflare', 'gemini', 'deepgram', 'openai_compatible'
  TextColumn get baseUrl => text()();
  IntColumn get transcriptionPriority => integer().withDefault(const Constant(100))();
  IntColumn get translationPriority => integer().withDefault(const Constant(100))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isBuiltIn => boolean().withDefault(const Constant(false))();
  Int64Column get createdAt => int64()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ApiKeyEntry')
class ApiKeyEntries extends Table {
  TextColumn get id => text()();
  TextColumn get providerId => text().references(AiProviders, #id, onDelete: KeyAction.cascade)();
  TextColumn get label => text().withDefault(const Constant(''))();
  TextColumn get maskedKey => text().withDefault(const Constant(''))();
  TextColumn get accountId => text().nullable()();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  TextColumn get status => text().withDefault(const Constant('unknown'))(); // 'unknown', 'healthy', 'failing'
  TextColumn get lastError => text().nullable()();
  Int64Column get lastCheckedAt => int64().nullable()();
  Int64Column get lastUsedAt => int64().nullable()();
  Int64Column get createdAt => int64()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ProviderModelEntry')
class ProviderModels extends Table {
  TextColumn get id => text()(); // '${providerId}::${modality}::${modelId}'
  TextColumn get providerId => text().references(AiProviders, #id, onDelete: KeyAction.cascade)();
  TextColumn get modelId => text()();
  TextColumn get displayName => text()();
  TextColumn get modality => text()(); // 'transcription' | 'translation'
  IntColumn get priority => integer().withDefault(const Constant(0))();
  BoolColumn get supportsTimestamps => boolean().withDefault(const Constant(true))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  TextColumn get healthStatus => text().withDefault(const Constant('unknown'))(); // 'unknown', 'working', 'failing'
  TextColumn get lastError => text().nullable()();
  Int64Column get lastCheckedAt => int64().nullable()();
  IntColumn get rpmLimit => integer().nullable()();
  IntColumn get tpmLimit => integer().nullable()();
  IntColumn get rpdLimit => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RateLimitCooldownEntry')
class RateLimitCooldowns extends Table {
  TextColumn get providerId => text()();
  TextColumn get modelId => text()();
  TextColumn get keyId => text()();
  Int64Column get expiresAtMs => int64()();
  Int64Column get setAtMs => int64()();
  TextColumn get source => text().withDefault(const Constant('heuristic'))(); // 'header' | 'heuristic'
  TextColumn get reason => text().nullable()();

  @override
  Set<Column> get primaryKey => {providerId, modelId, keyId};
}

@DriftDatabase(tables: [
  Jobs,
  Chunks,
  TranscriptSegments,
  Subtitles,
  SyncQueue,
  AiProviders,
  ApiKeyEntries,
  ProviderModels,
  RateLimitCooldowns,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await seedDefaultProvidersAndModels();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(jobs, jobs.cachedAudioPath);
        await m.addColumn(jobs, jobs.failedStage);
        await m.addColumn(jobs, jobs.interruptedAt);
      }
      if (from < 3) {
        await m.createTable(aiProviders);
        await m.createTable(apiKeyEntries);
        await m.createTable(providerModels);
        await m.createTable(rateLimitCooldowns);
        await seedDefaultProvidersAndModels();
      }
    },
  );

  static LazyDatabase openConnection([Future<Directory> Function()? folderResolver]) {
    return LazyDatabase(() async {
      setupSqliteOnLinux();
      Directory dbFolder;
      if (folderResolver != null) {
        dbFolder = await folderResolver();
      } else {
        final home = Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'];
        if (home != null && home.isNotEmpty) {
          dbFolder = Directory(p.join(home, '.subtitle_generator'));
        } else {
          dbFolder = Directory(p.join(Directory.systemTemp.path, 'subtitle_generator'));
        }
      }
      if (!await dbFolder.exists()) {
        await dbFolder.create(recursive: true);
      }
      final file = File(p.join(dbFolder.path, 'subtitle_generator.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
  }

  // --- Job Operations ---
  Future<void> insertJob(JobsCompanion job) => into(jobs).insert(job);
  Future<void> updateJob(JobsCompanion job) => (update(jobs)..where((t) => t.id.equals(job.id.value))).write(job);
  Future<JobEntry?> getJob(String id) => (select(jobs)..where((t) => t.id.equals(id))).getSingleOrNull();
  Future<List<JobEntry>> getAllJobs() => select(jobs).get();
  Stream<List<JobEntry>> watchAllJobs() => (select(jobs)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  Future<List<JobEntry>> getActiveJobs() => (select(jobs)..where((t) => t.status.isNotIn(['completed', 'failed', 'cancelled']))).get();
  Stream<List<JobEntry>> watchIncompleteJobs() => (select(jobs)
    ..where((t) => t.status.isNotIn(['completed', 'cancelled']))
    ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
    .watch();
  Future<List<JobEntry>> getIncompleteJobs() => (select(jobs)
    ..where((t) => t.status.isNotIn(['completed', 'cancelled']))
    ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
    .get();
  Future<JobEntry?> findIncompleteJobForFile(String filename, int fileSizeBytes) async {
    final query = select(jobs)
      ..where((t) => t.status.isNotIn(['completed', 'cancelled']))
      ..where((t) => t.fileSizeBytes.equals(BigInt.from(fileSizeBytes)))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
      ..limit(1);
    final results = await query.get();
    if (results.isNotEmpty) return results.first;
    final fallbackQuery = select(jobs)
      ..where((t) => t.status.isNotIn(['completed', 'cancelled']))
      ..where((t) => t.originalFilename.equals(filename))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
      ..limit(1);
    return fallbackQuery.getSingleOrNull();
  }
  Future<void> deleteJobAndData(String jobId) async {
    await (delete(transcriptSegments)..where((t) => t.jobId.equals(jobId))).go();
    await (delete(chunks)..where((t) => t.jobId.equals(jobId))).go();
    await (delete(jobs)..where((t) => t.id.equals(jobId))).go();
  }

  // --- Chunk Operations ---
  Future<void> insertChunk(ChunksCompanion chunk) => into(chunks).insert(chunk);
  Future<void> updateChunk(ChunksCompanion chunk) => (update(chunks)..where((t) => t.id.equals(chunk.id.value))).write(chunk);
  Future<List<ChunkEntry>> getChunksForJob(String jobId) => (select(chunks)..where((t) => t.jobId.equals(jobId))..orderBy([(t) => OrderingTerm.asc(t.chunkIndex)])).get();

  // --- Transcript Segment Operations ---
  Future<void> insertSegments(List<TranscriptSegmentsCompanion> segmentList) => batch((b) => b.insertAll(transcriptSegments, segmentList));
  Future<List<TranscriptSegmentEntry>> getSegmentsForJob(String jobId) => (select(transcriptSegments)..where((t) => t.jobId.equals(jobId))..orderBy([(t) => OrderingTerm.asc(t.segmentIndex)])).get();
  Future<void> updateSegmentTranslation(int id, String translatedText) => (update(transcriptSegments)..where((t) => t.id.equals(id))).write(TranscriptSegmentsCompanion(
    translatedText: Value(translatedText),
    isTranslated: const Value(true),
  ));

  // --- Subtitle Operations ---
  Future<void> insertSubtitle(SubtitlesCompanion subtitle) => into(subtitles).insert(subtitle);
  Future<void> updateSubtitle(SubtitlesCompanion subtitle) => (update(subtitles)..where((t) => t.id.equals(subtitle.id.value))).write(subtitle);
  Future<SubtitleEntry?> getSubtitle(String id) => (select(subtitles)..where((t) => t.id.equals(id))).getSingleOrNull();
  Future<List<SubtitleEntry>> getAllSubtitles() => select(subtitles).get();
  Stream<List<SubtitleEntry>> watchActiveSubtitles() => (select(subtitles)..where((t) => t.isDeleted.equals(false))..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  Future<void> softDeleteSubtitle(String id) => (update(subtitles)..where((t) => t.id.equals(id))).write(SubtitlesCompanion(
    isDeleted: const Value(true),
    updatedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
  ));

  // --- AI Providers, Keys, Models & Cooldowns (FreeLLMAPI-style routing) ---
  Future<void> seedDefaultProvidersAndModels() async {
    final now = BigInt.from(DateTime.now().millisecondsSinceEpoch);

    await batch((b) {
      b.insertAll(
        aiProviders,
        [
          AiProvidersCompanion.insert(
            id: 'groq',
            name: 'Groq Cloud',
            kind: 'groq',
            baseUrl: 'https://api.groq.com/openai/v1',
            transcriptionPriority: const Value(1),
            translationPriority: const Value(1),
            enabled: const Value(true),
            isBuiltIn: const Value(true),
            createdAt: now,
          ),
          AiProvidersCompanion.insert(
            id: 'cloudflare',
            name: 'Cloudflare Workers AI',
            kind: 'cloudflare',
            baseUrl: 'https://api.cloudflare.com/client/v4',
            transcriptionPriority: const Value(2),
            translationPriority: const Value(2),
            enabled: const Value(true),
            isBuiltIn: const Value(true),
            createdAt: now,
          ),
          AiProvidersCompanion.insert(
            id: 'gemini',
            name: 'Google Gemini',
            kind: 'gemini',
            baseUrl: 'https://generativelanguage.googleapis.com/v1beta',
            transcriptionPriority: const Value(3),
            translationPriority: const Value(3),
            enabled: const Value(true),
            isBuiltIn: const Value(true),
            createdAt: now,
          ),
          AiProvidersCompanion.insert(
            id: 'deepgram',
            name: 'Deepgram',
            kind: 'deepgram',
            baseUrl: 'https://api.deepgram.com/v1',
            transcriptionPriority: const Value(4),
            translationPriority: const Value(99),
            enabled: const Value(true),
            isBuiltIn: const Value(true),
            createdAt: now,
          ),
        ],
        mode: InsertMode.insertOrIgnore,
      );

      b.insertAll(
        providerModels,
        [
          // Groq Transcription (Priority 0 -> 1)
          ProviderModelsCompanion.insert(
            id: 'groq::transcription::whisper-large-v3',
            providerId: 'groq',
            modelId: 'whisper-large-v3',
            displayName: 'Whisper Large v3 (Groq)',
            modality: 'transcription',
            priority: const Value(0),
            supportsTimestamps: const Value(true),
            rpmLimit: const Value(20),
            rpdLimit: const Value(2000),
          ),
          ProviderModelsCompanion.insert(
            id: 'groq::transcription::whisper-large-v3-turbo',
            providerId: 'groq',
            modelId: 'whisper-large-v3-turbo',
            displayName: 'Whisper Large v3 Turbo (Groq)',
            modality: 'transcription',
            priority: const Value(1),
            supportsTimestamps: const Value(true),
            rpmLimit: const Value(20),
            rpdLimit: const Value(2000),
          ),
          // Groq Translation
          ProviderModelsCompanion.insert(
            id: 'groq::translation::qwen/qwen3.8-27b',
            providerId: 'groq',
            modelId: 'qwen/qwen3.8-27b',
            displayName: 'Qwen 3.8 27B (Groq)',
            modality: 'translation',
            priority: const Value(0),
            rpmLimit: const Value(30),
            tpmLimit: const Value(70000),
            rpdLimit: const Value(250),
          ),
          ProviderModelsCompanion.insert(
            id: 'groq::translation::llama-3.3-70b-versatile',
            providerId: 'groq',
            modelId: 'llama-3.3-70b-versatile',
            displayName: 'Llama 3.3 70B Versatile (Groq)',
            modality: 'translation',
            priority: const Value(1),
            rpmLimit: const Value(30),
            tpmLimit: const Value(12000),
            rpdLimit: const Value(1000),
          ),
          // Cloudflare Transcription
          ProviderModelsCompanion.insert(
            id: 'cloudflare::transcription::@cf/openai/whisper-large-v3-turbo',
            providerId: 'cloudflare',
            modelId: '@cf/openai/whisper-large-v3-turbo',
            displayName: 'Whisper Large v3 Turbo (Cloudflare)',
            modality: 'transcription',
            priority: const Value(0),
            supportsTimestamps: const Value(true),
          ),
          // Cloudflare Translation
          ProviderModelsCompanion.insert(
            id: 'cloudflare::translation::@cf/meta/llama-3.3-70b-instruct-fp8-fast',
            providerId: 'cloudflare',
            modelId: '@cf/meta/llama-3.3-70b-instruct-fp8-fast',
            displayName: 'Llama 3.3 70B FP8 Fast (Cloudflare)',
            modality: 'translation',
            priority: const Value(0),
          ),
          // Gemini Transcription & Translation (Fallback)
          ProviderModelsCompanion.insert(
            id: 'gemini::transcription::gemini-2.5-flash',
            providerId: 'gemini',
            modelId: 'gemini-2.5-flash',
            displayName: 'Gemini 2.5 Flash (Audio)',
            modality: 'transcription',
            priority: const Value(0),
            supportsTimestamps: const Value(true),
            rpmLimit: const Value(10),
            tpmLimit: const Value(250000),
            rpdLimit: const Value(20),
          ),
          ProviderModelsCompanion.insert(
            id: 'gemini::translation::gemini-2.5-flash',
            providerId: 'gemini',
            modelId: 'gemini-2.5-flash',
            displayName: 'Gemini 2.5 Flash (Fallback)',
            modality: 'translation',
            priority: const Value(0),
            rpmLimit: const Value(10),
            tpmLimit: const Value(250000),
            rpdLimit: const Value(20),
          ),
          // Deepgram Transcription
          ProviderModelsCompanion.insert(
            id: 'deepgram::transcription::nova-3',
            providerId: 'deepgram',
            modelId: 'nova-3',
            displayName: 'Deepgram Nova-3',
            modality: 'transcription',
            priority: const Value(0),
            supportsTimestamps: const Value(true),
          ),
        ],
        mode: InsertMode.insertOrIgnore,
      );
    });
  }

  Future<List<AiProviderEntry>> getAllProviders() =>
      (select(aiProviders)..orderBy([(t) => OrderingTerm.asc(t.transcriptionPriority)])).get();

  Stream<List<AiProviderEntry>> watchAllProviders() =>
      (select(aiProviders)..orderBy([(t) => OrderingTerm.asc(t.transcriptionPriority)])).watch();

  Future<void> upsertProvider(AiProvidersCompanion provider) =>
      into(aiProviders).insertOnConflictUpdate(provider);

  Future<void> deleteCustomProvider(String providerId) =>
      (delete(aiProviders)..where((t) => t.id.equals(providerId) & t.isBuiltIn.equals(false))).go();

  Future<void> updateProviderPriorities({
    required String providerId,
    int? transcriptionPriority,
    int? translationPriority,
    bool? enabled,
  }) {
    return (update(aiProviders)..where((t) => t.id.equals(providerId))).write(
      AiProvidersCompanion(
        transcriptionPriority: transcriptionPriority != null ? Value(transcriptionPriority) : const Value.absent(),
        translationPriority: translationPriority != null ? Value(translationPriority) : const Value.absent(),
        enabled: enabled != null ? Value(enabled) : const Value.absent(),
      ),
    );
  }

  Future<List<ApiKeyEntry>> getAllApiKeys() =>
      (select(apiKeyEntries)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).get();

  Stream<List<ApiKeyEntry>> watchAllApiKeys() =>
      (select(apiKeyEntries)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).watch();

  Future<void> insertApiKeyEntry(ApiKeyEntriesCompanion entry) =>
      into(apiKeyEntries).insertOnConflictUpdate(entry);

  Future<void> updateApiKeyEntry(ApiKeyEntriesCompanion entry) =>
      (update(apiKeyEntries)..where((t) => t.id.equals(entry.id.value))).write(entry);

  Future<void> deleteApiKeyEntry(String id) async {
    await (delete(rateLimitCooldowns)..where((t) => t.keyId.equals(id))).go();
    await (delete(apiKeyEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<void> deleteAllApiKeyEntries() async {
    await delete(rateLimitCooldowns).go();
    await delete(apiKeyEntries).go();
  }

  Future<List<ProviderModelEntry>> getAllProviderModels() =>
      (select(providerModels)..orderBy([(t) => OrderingTerm.asc(t.priority)])).get();

  Stream<List<ProviderModelEntry>> watchAllProviderModels() =>
      (select(providerModels)..orderBy([(t) => OrderingTerm.asc(t.priority)])).watch();

  Future<void> upsertProviderModel(ProviderModelsCompanion model) =>
      into(providerModels).insertOnConflictUpdate(model);

  Future<void> updateProviderModelHealth({
    required String id,
    required String healthStatus,
    String? lastError,
    bool? enabled,
  }) {
    return (update(providerModels)..where((t) => t.id.equals(id))).write(
      ProviderModelsCompanion(
        healthStatus: Value(healthStatus),
        lastError: Value(lastError),
        lastCheckedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
        enabled: enabled != null ? Value(enabled) : const Value.absent(),
      ),
    );
  }

  Future<List<RateLimitCooldownEntry>> getActiveCooldowns(int nowMs) =>
      (select(rateLimitCooldowns)..where((t) => t.expiresAtMs.isBiggerThanValue(BigInt.from(nowMs)))).get();

  Stream<List<RateLimitCooldownEntry>> watchAllCooldowns() => select(rateLimitCooldowns).watch();

  Future<void> setCooldown({
    required String providerId,
    required String modelId,
    required String keyId,
    required int expiresAtMs,
    required String source,
    String? reason,
  }) {
    return into(rateLimitCooldowns).insertOnConflictUpdate(
      RateLimitCooldownsCompanion.insert(
        providerId: providerId,
        modelId: modelId,
        keyId: keyId,
        expiresAtMs: BigInt.from(expiresAtMs),
        setAtMs: BigInt.from(DateTime.now().millisecondsSinceEpoch),
        source: Value(source),
        reason: Value(reason),
      ),
    );
  }

  Future<void> clearCooldown(String providerId, String modelId, String keyId) =>
      (delete(rateLimitCooldowns)
            ..where((t) =>
                t.providerId.equals(providerId) &
                t.modelId.equals(modelId) &
                t.keyId.equals(keyId)))
          .go();

  Future<void> purgeExpiredCooldowns(int nowMs) =>
      (delete(rateLimitCooldowns)..where((t) => t.expiresAtMs.isSmallerOrEqualValue(BigInt.from(nowMs)))).go();
}

