// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $JobsTable extends Jobs with TableInfo<$JobsTable, JobEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JobsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _videoFilePathMeta =
      const VerificationMeta('videoFilePath');
  @override
  late final GeneratedColumn<String> videoFilePath = GeneratedColumn<String>(
      'video_file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _originalFilenameMeta =
      const VerificationMeta('originalFilename');
  @override
  late final GeneratedColumn<String> originalFilename = GeneratedColumn<String>(
      'original_filename', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileSizeBytesMeta =
      const VerificationMeta('fileSizeBytes');
  @override
  late final GeneratedColumn<BigInt> fileSizeBytes = GeneratedColumn<BigInt>(
      'file_size_bytes', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<double> durationSeconds = GeneratedColumn<double>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _audioStreamIndexMeta =
      const VerificationMeta('audioStreamIndex');
  @override
  late final GeneratedColumn<int> audioStreamIndex = GeneratedColumn<int>(
      'audio_stream_index', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sourceLanguageMeta =
      const VerificationMeta('sourceLanguage');
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
      'source_language', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetLanguageMeta =
      const VerificationMeta('targetLanguage');
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
      'target_language', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _providerMeta =
      const VerificationMeta('provider');
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
      'provider', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationModelMeta =
      const VerificationMeta('translationModel');
  @override
  late final GeneratedColumn<String> translationModel = GeneratedColumn<String>(
      'translation_model', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _currentChunkIndexMeta =
      const VerificationMeta('currentChunkIndex');
  @override
  late final GeneratedColumn<int> currentChunkIndex = GeneratedColumn<int>(
      'current_chunk_index', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalChunksMeta =
      const VerificationMeta('totalChunks');
  @override
  late final GeneratedColumn<int> totalChunks = GeneratedColumn<int>(
      'total_chunks', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _errorMessageMeta =
      const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
      'error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cachedAudioPathMeta =
      const VerificationMeta('cachedAudioPath');
  @override
  late final GeneratedColumn<String> cachedAudioPath = GeneratedColumn<String>(
      'cached_audio_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _failedStageMeta =
      const VerificationMeta('failedStage');
  @override
  late final GeneratedColumn<String> failedStage = GeneratedColumn<String>(
      'failed_stage', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _interruptedAtMeta =
      const VerificationMeta('interruptedAt');
  @override
  late final GeneratedColumn<BigInt> interruptedAt = GeneratedColumn<BigInt>(
      'interrupted_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<BigInt> createdAt = GeneratedColumn<BigInt>(
      'created_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<BigInt> updatedAt = GeneratedColumn<BigInt>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        videoFilePath,
        originalFilename,
        fileSizeBytes,
        durationSeconds,
        audioStreamIndex,
        sourceLanguage,
        targetLanguage,
        provider,
        translationModel,
        status,
        currentChunkIndex,
        totalChunks,
        errorMessage,
        cachedAudioPath,
        failedStage,
        interruptedAt,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'jobs';
  @override
  VerificationContext validateIntegrity(Insertable<JobEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('video_file_path')) {
      context.handle(
          _videoFilePathMeta,
          videoFilePath.isAcceptableOrUnknown(
              data['video_file_path']!, _videoFilePathMeta));
    } else if (isInserting) {
      context.missing(_videoFilePathMeta);
    }
    if (data.containsKey('original_filename')) {
      context.handle(
          _originalFilenameMeta,
          originalFilename.isAcceptableOrUnknown(
              data['original_filename']!, _originalFilenameMeta));
    } else if (isInserting) {
      context.missing(_originalFilenameMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
          _fileSizeBytesMeta,
          fileSizeBytes.isAcceptableOrUnknown(
              data['file_size_bytes']!, _fileSizeBytesMeta));
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    if (data.containsKey('audio_stream_index')) {
      context.handle(
          _audioStreamIndexMeta,
          audioStreamIndex.isAcceptableOrUnknown(
              data['audio_stream_index']!, _audioStreamIndexMeta));
    }
    if (data.containsKey('source_language')) {
      context.handle(
          _sourceLanguageMeta,
          sourceLanguage.isAcceptableOrUnknown(
              data['source_language']!, _sourceLanguageMeta));
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
          _targetLanguageMeta,
          targetLanguage.isAcceptableOrUnknown(
              data['target_language']!, _targetLanguageMeta));
    }
    if (data.containsKey('provider')) {
      context.handle(_providerMeta,
          provider.isAcceptableOrUnknown(data['provider']!, _providerMeta));
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    if (data.containsKey('translation_model')) {
      context.handle(
          _translationModelMeta,
          translationModel.isAcceptableOrUnknown(
              data['translation_model']!, _translationModelMeta));
    } else if (isInserting) {
      context.missing(_translationModelMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('current_chunk_index')) {
      context.handle(
          _currentChunkIndexMeta,
          currentChunkIndex.isAcceptableOrUnknown(
              data['current_chunk_index']!, _currentChunkIndexMeta));
    }
    if (data.containsKey('total_chunks')) {
      context.handle(
          _totalChunksMeta,
          totalChunks.isAcceptableOrUnknown(
              data['total_chunks']!, _totalChunksMeta));
    }
    if (data.containsKey('error_message')) {
      context.handle(
          _errorMessageMeta,
          errorMessage.isAcceptableOrUnknown(
              data['error_message']!, _errorMessageMeta));
    }
    if (data.containsKey('cached_audio_path')) {
      context.handle(
          _cachedAudioPathMeta,
          cachedAudioPath.isAcceptableOrUnknown(
              data['cached_audio_path']!, _cachedAudioPathMeta));
    }
    if (data.containsKey('failed_stage')) {
      context.handle(
          _failedStageMeta,
          failedStage.isAcceptableOrUnknown(
              data['failed_stage']!, _failedStageMeta));
    }
    if (data.containsKey('interrupted_at')) {
      context.handle(
          _interruptedAtMeta,
          interruptedAt.isAcceptableOrUnknown(
              data['interrupted_at']!, _interruptedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JobEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JobEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      videoFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}video_file_path'])!,
      originalFilename: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}original_filename'])!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
          DriftSqlType.bigInt, data['${effectivePrefix}file_size_bytes'])!,
      durationSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}duration_seconds'])!,
      audioStreamIndex: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}audio_stream_index'])!,
      sourceLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}source_language'])!,
      targetLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_language'])!,
      provider: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider'])!,
      translationModel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}translation_model'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      currentChunkIndex: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}current_chunk_index'])!,
      totalChunks: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_chunks'])!,
      errorMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_message']),
      cachedAudioPath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cached_audio_path']),
      failedStage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}failed_stage']),
      interruptedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}interrupted_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $JobsTable createAlias(String alias) {
    return $JobsTable(attachedDatabase, alias);
  }
}

class JobEntry extends DataClass implements Insertable<JobEntry> {
  final String id;
  final String videoFilePath;
  final String originalFilename;
  final BigInt fileSizeBytes;
  final double durationSeconds;
  final int audioStreamIndex;
  final String sourceLanguage;
  final String targetLanguage;
  final String provider;
  final String translationModel;
  final String status;
  final int currentChunkIndex;
  final int totalChunks;
  final String? errorMessage;
  final String? cachedAudioPath;
  final String? failedStage;
  final BigInt? interruptedAt;
  final BigInt createdAt;
  final BigInt updatedAt;
  const JobEntry(
      {required this.id,
      required this.videoFilePath,
      required this.originalFilename,
      required this.fileSizeBytes,
      required this.durationSeconds,
      required this.audioStreamIndex,
      required this.sourceLanguage,
      required this.targetLanguage,
      required this.provider,
      required this.translationModel,
      required this.status,
      required this.currentChunkIndex,
      required this.totalChunks,
      this.errorMessage,
      this.cachedAudioPath,
      this.failedStage,
      this.interruptedAt,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['video_file_path'] = Variable<String>(videoFilePath);
    map['original_filename'] = Variable<String>(originalFilename);
    map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes);
    map['duration_seconds'] = Variable<double>(durationSeconds);
    map['audio_stream_index'] = Variable<int>(audioStreamIndex);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['provider'] = Variable<String>(provider);
    map['translation_model'] = Variable<String>(translationModel);
    map['status'] = Variable<String>(status);
    map['current_chunk_index'] = Variable<int>(currentChunkIndex);
    map['total_chunks'] = Variable<int>(totalChunks);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    if (!nullToAbsent || cachedAudioPath != null) {
      map['cached_audio_path'] = Variable<String>(cachedAudioPath);
    }
    if (!nullToAbsent || failedStage != null) {
      map['failed_stage'] = Variable<String>(failedStage);
    }
    if (!nullToAbsent || interruptedAt != null) {
      map['interrupted_at'] = Variable<BigInt>(interruptedAt);
    }
    map['created_at'] = Variable<BigInt>(createdAt);
    map['updated_at'] = Variable<BigInt>(updatedAt);
    return map;
  }

  JobsCompanion toCompanion(bool nullToAbsent) {
    return JobsCompanion(
      id: Value(id),
      videoFilePath: Value(videoFilePath),
      originalFilename: Value(originalFilename),
      fileSizeBytes: Value(fileSizeBytes),
      durationSeconds: Value(durationSeconds),
      audioStreamIndex: Value(audioStreamIndex),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      provider: Value(provider),
      translationModel: Value(translationModel),
      status: Value(status),
      currentChunkIndex: Value(currentChunkIndex),
      totalChunks: Value(totalChunks),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      cachedAudioPath: cachedAudioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(cachedAudioPath),
      failedStage: failedStage == null && nullToAbsent
          ? const Value.absent()
          : Value(failedStage),
      interruptedAt: interruptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(interruptedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory JobEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JobEntry(
      id: serializer.fromJson<String>(json['id']),
      videoFilePath: serializer.fromJson<String>(json['videoFilePath']),
      originalFilename: serializer.fromJson<String>(json['originalFilename']),
      fileSizeBytes: serializer.fromJson<BigInt>(json['fileSizeBytes']),
      durationSeconds: serializer.fromJson<double>(json['durationSeconds']),
      audioStreamIndex: serializer.fromJson<int>(json['audioStreamIndex']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      provider: serializer.fromJson<String>(json['provider']),
      translationModel: serializer.fromJson<String>(json['translationModel']),
      status: serializer.fromJson<String>(json['status']),
      currentChunkIndex: serializer.fromJson<int>(json['currentChunkIndex']),
      totalChunks: serializer.fromJson<int>(json['totalChunks']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      cachedAudioPath: serializer.fromJson<String?>(json['cachedAudioPath']),
      failedStage: serializer.fromJson<String?>(json['failedStage']),
      interruptedAt: serializer.fromJson<BigInt?>(json['interruptedAt']),
      createdAt: serializer.fromJson<BigInt>(json['createdAt']),
      updatedAt: serializer.fromJson<BigInt>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'videoFilePath': serializer.toJson<String>(videoFilePath),
      'originalFilename': serializer.toJson<String>(originalFilename),
      'fileSizeBytes': serializer.toJson<BigInt>(fileSizeBytes),
      'durationSeconds': serializer.toJson<double>(durationSeconds),
      'audioStreamIndex': serializer.toJson<int>(audioStreamIndex),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'provider': serializer.toJson<String>(provider),
      'translationModel': serializer.toJson<String>(translationModel),
      'status': serializer.toJson<String>(status),
      'currentChunkIndex': serializer.toJson<int>(currentChunkIndex),
      'totalChunks': serializer.toJson<int>(totalChunks),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'cachedAudioPath': serializer.toJson<String?>(cachedAudioPath),
      'failedStage': serializer.toJson<String?>(failedStage),
      'interruptedAt': serializer.toJson<BigInt?>(interruptedAt),
      'createdAt': serializer.toJson<BigInt>(createdAt),
      'updatedAt': serializer.toJson<BigInt>(updatedAt),
    };
  }

  JobEntry copyWith(
          {String? id,
          String? videoFilePath,
          String? originalFilename,
          BigInt? fileSizeBytes,
          double? durationSeconds,
          int? audioStreamIndex,
          String? sourceLanguage,
          String? targetLanguage,
          String? provider,
          String? translationModel,
          String? status,
          int? currentChunkIndex,
          int? totalChunks,
          Value<String?> errorMessage = const Value.absent(),
          Value<String?> cachedAudioPath = const Value.absent(),
          Value<String?> failedStage = const Value.absent(),
          Value<BigInt?> interruptedAt = const Value.absent(),
          BigInt? createdAt,
          BigInt? updatedAt}) =>
      JobEntry(
        id: id ?? this.id,
        videoFilePath: videoFilePath ?? this.videoFilePath,
        originalFilename: originalFilename ?? this.originalFilename,
        fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        audioStreamIndex: audioStreamIndex ?? this.audioStreamIndex,
        sourceLanguage: sourceLanguage ?? this.sourceLanguage,
        targetLanguage: targetLanguage ?? this.targetLanguage,
        provider: provider ?? this.provider,
        translationModel: translationModel ?? this.translationModel,
        status: status ?? this.status,
        currentChunkIndex: currentChunkIndex ?? this.currentChunkIndex,
        totalChunks: totalChunks ?? this.totalChunks,
        errorMessage:
            errorMessage.present ? errorMessage.value : this.errorMessage,
        cachedAudioPath: cachedAudioPath.present
            ? cachedAudioPath.value
            : this.cachedAudioPath,
        failedStage: failedStage.present ? failedStage.value : this.failedStage,
        interruptedAt:
            interruptedAt.present ? interruptedAt.value : this.interruptedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  JobEntry copyWithCompanion(JobsCompanion data) {
    return JobEntry(
      id: data.id.present ? data.id.value : this.id,
      videoFilePath: data.videoFilePath.present
          ? data.videoFilePath.value
          : this.videoFilePath,
      originalFilename: data.originalFilename.present
          ? data.originalFilename.value
          : this.originalFilename,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      audioStreamIndex: data.audioStreamIndex.present
          ? data.audioStreamIndex.value
          : this.audioStreamIndex,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      provider: data.provider.present ? data.provider.value : this.provider,
      translationModel: data.translationModel.present
          ? data.translationModel.value
          : this.translationModel,
      status: data.status.present ? data.status.value : this.status,
      currentChunkIndex: data.currentChunkIndex.present
          ? data.currentChunkIndex.value
          : this.currentChunkIndex,
      totalChunks:
          data.totalChunks.present ? data.totalChunks.value : this.totalChunks,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      cachedAudioPath: data.cachedAudioPath.present
          ? data.cachedAudioPath.value
          : this.cachedAudioPath,
      failedStage:
          data.failedStage.present ? data.failedStage.value : this.failedStage,
      interruptedAt: data.interruptedAt.present
          ? data.interruptedAt.value
          : this.interruptedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JobEntry(')
          ..write('id: $id, ')
          ..write('videoFilePath: $videoFilePath, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('audioStreamIndex: $audioStreamIndex, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('provider: $provider, ')
          ..write('translationModel: $translationModel, ')
          ..write('status: $status, ')
          ..write('currentChunkIndex: $currentChunkIndex, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('cachedAudioPath: $cachedAudioPath, ')
          ..write('failedStage: $failedStage, ')
          ..write('interruptedAt: $interruptedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      videoFilePath,
      originalFilename,
      fileSizeBytes,
      durationSeconds,
      audioStreamIndex,
      sourceLanguage,
      targetLanguage,
      provider,
      translationModel,
      status,
      currentChunkIndex,
      totalChunks,
      errorMessage,
      cachedAudioPath,
      failedStage,
      interruptedAt,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JobEntry &&
          other.id == this.id &&
          other.videoFilePath == this.videoFilePath &&
          other.originalFilename == this.originalFilename &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.durationSeconds == this.durationSeconds &&
          other.audioStreamIndex == this.audioStreamIndex &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.provider == this.provider &&
          other.translationModel == this.translationModel &&
          other.status == this.status &&
          other.currentChunkIndex == this.currentChunkIndex &&
          other.totalChunks == this.totalChunks &&
          other.errorMessage == this.errorMessage &&
          other.cachedAudioPath == this.cachedAudioPath &&
          other.failedStage == this.failedStage &&
          other.interruptedAt == this.interruptedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class JobsCompanion extends UpdateCompanion<JobEntry> {
  final Value<String> id;
  final Value<String> videoFilePath;
  final Value<String> originalFilename;
  final Value<BigInt> fileSizeBytes;
  final Value<double> durationSeconds;
  final Value<int> audioStreamIndex;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<String> provider;
  final Value<String> translationModel;
  final Value<String> status;
  final Value<int> currentChunkIndex;
  final Value<int> totalChunks;
  final Value<String?> errorMessage;
  final Value<String?> cachedAudioPath;
  final Value<String?> failedStage;
  final Value<BigInt?> interruptedAt;
  final Value<BigInt> createdAt;
  final Value<BigInt> updatedAt;
  final Value<int> rowid;
  const JobsCompanion({
    this.id = const Value.absent(),
    this.videoFilePath = const Value.absent(),
    this.originalFilename = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.audioStreamIndex = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.provider = const Value.absent(),
    this.translationModel = const Value.absent(),
    this.status = const Value.absent(),
    this.currentChunkIndex = const Value.absent(),
    this.totalChunks = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.cachedAudioPath = const Value.absent(),
    this.failedStage = const Value.absent(),
    this.interruptedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JobsCompanion.insert({
    required String id,
    required String videoFilePath,
    required String originalFilename,
    required BigInt fileSizeBytes,
    this.durationSeconds = const Value.absent(),
    this.audioStreamIndex = const Value.absent(),
    required String sourceLanguage,
    this.targetLanguage = const Value.absent(),
    required String provider,
    required String translationModel,
    required String status,
    this.currentChunkIndex = const Value.absent(),
    this.totalChunks = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.cachedAudioPath = const Value.absent(),
    this.failedStage = const Value.absent(),
    this.interruptedAt = const Value.absent(),
    required BigInt createdAt,
    required BigInt updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        videoFilePath = Value(videoFilePath),
        originalFilename = Value(originalFilename),
        fileSizeBytes = Value(fileSizeBytes),
        sourceLanguage = Value(sourceLanguage),
        provider = Value(provider),
        translationModel = Value(translationModel),
        status = Value(status),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<JobEntry> custom({
    Expression<String>? id,
    Expression<String>? videoFilePath,
    Expression<String>? originalFilename,
    Expression<BigInt>? fileSizeBytes,
    Expression<double>? durationSeconds,
    Expression<int>? audioStreamIndex,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<String>? provider,
    Expression<String>? translationModel,
    Expression<String>? status,
    Expression<int>? currentChunkIndex,
    Expression<int>? totalChunks,
    Expression<String>? errorMessage,
    Expression<String>? cachedAudioPath,
    Expression<String>? failedStage,
    Expression<BigInt>? interruptedAt,
    Expression<BigInt>? createdAt,
    Expression<BigInt>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (videoFilePath != null) 'video_file_path': videoFilePath,
      if (originalFilename != null) 'original_filename': originalFilename,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (audioStreamIndex != null) 'audio_stream_index': audioStreamIndex,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (provider != null) 'provider': provider,
      if (translationModel != null) 'translation_model': translationModel,
      if (status != null) 'status': status,
      if (currentChunkIndex != null) 'current_chunk_index': currentChunkIndex,
      if (totalChunks != null) 'total_chunks': totalChunks,
      if (errorMessage != null) 'error_message': errorMessage,
      if (cachedAudioPath != null) 'cached_audio_path': cachedAudioPath,
      if (failedStage != null) 'failed_stage': failedStage,
      if (interruptedAt != null) 'interrupted_at': interruptedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JobsCompanion copyWith(
      {Value<String>? id,
      Value<String>? videoFilePath,
      Value<String>? originalFilename,
      Value<BigInt>? fileSizeBytes,
      Value<double>? durationSeconds,
      Value<int>? audioStreamIndex,
      Value<String>? sourceLanguage,
      Value<String>? targetLanguage,
      Value<String>? provider,
      Value<String>? translationModel,
      Value<String>? status,
      Value<int>? currentChunkIndex,
      Value<int>? totalChunks,
      Value<String?>? errorMessage,
      Value<String?>? cachedAudioPath,
      Value<String?>? failedStage,
      Value<BigInt?>? interruptedAt,
      Value<BigInt>? createdAt,
      Value<BigInt>? updatedAt,
      Value<int>? rowid}) {
    return JobsCompanion(
      id: id ?? this.id,
      videoFilePath: videoFilePath ?? this.videoFilePath,
      originalFilename: originalFilename ?? this.originalFilename,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      audioStreamIndex: audioStreamIndex ?? this.audioStreamIndex,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      provider: provider ?? this.provider,
      translationModel: translationModel ?? this.translationModel,
      status: status ?? this.status,
      currentChunkIndex: currentChunkIndex ?? this.currentChunkIndex,
      totalChunks: totalChunks ?? this.totalChunks,
      errorMessage: errorMessage ?? this.errorMessage,
      cachedAudioPath: cachedAudioPath ?? this.cachedAudioPath,
      failedStage: failedStage ?? this.failedStage,
      interruptedAt: interruptedAt ?? this.interruptedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (videoFilePath.present) {
      map['video_file_path'] = Variable<String>(videoFilePath.value);
    }
    if (originalFilename.present) {
      map['original_filename'] = Variable<String>(originalFilename.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<double>(durationSeconds.value);
    }
    if (audioStreamIndex.present) {
      map['audio_stream_index'] = Variable<int>(audioStreamIndex.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (translationModel.present) {
      map['translation_model'] = Variable<String>(translationModel.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (currentChunkIndex.present) {
      map['current_chunk_index'] = Variable<int>(currentChunkIndex.value);
    }
    if (totalChunks.present) {
      map['total_chunks'] = Variable<int>(totalChunks.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (cachedAudioPath.present) {
      map['cached_audio_path'] = Variable<String>(cachedAudioPath.value);
    }
    if (failedStage.present) {
      map['failed_stage'] = Variable<String>(failedStage.value);
    }
    if (interruptedAt.present) {
      map['interrupted_at'] = Variable<BigInt>(interruptedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<BigInt>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<BigInt>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JobsCompanion(')
          ..write('id: $id, ')
          ..write('videoFilePath: $videoFilePath, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('audioStreamIndex: $audioStreamIndex, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('provider: $provider, ')
          ..write('translationModel: $translationModel, ')
          ..write('status: $status, ')
          ..write('currentChunkIndex: $currentChunkIndex, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('cachedAudioPath: $cachedAudioPath, ')
          ..write('failedStage: $failedStage, ')
          ..write('interruptedAt: $interruptedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChunksTable extends Chunks with TableInfo<$ChunksTable, ChunkEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChunksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
      'job_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES jobs (id) ON DELETE CASCADE'));
  static const VerificationMeta _chunkIndexMeta =
      const VerificationMeta('chunkIndex');
  @override
  late final GeneratedColumn<int> chunkIndex = GeneratedColumn<int>(
      'chunk_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startSecondsMeta =
      const VerificationMeta('startSeconds');
  @override
  late final GeneratedColumn<double> startSeconds = GeneratedColumn<double>(
      'start_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endSecondsMeta =
      const VerificationMeta('endSeconds');
  @override
  late final GeneratedColumn<double> endSeconds = GeneratedColumn<double>(
      'end_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<double> durationSeconds = GeneratedColumn<double>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _audioFilePathMeta =
      const VerificationMeta('audioFilePath');
  @override
  late final GeneratedColumn<String> audioFilePath = GeneratedColumn<String>(
      'audio_file_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileSizeBytesMeta =
      const VerificationMeta('fileSizeBytes');
  @override
  late final GeneratedColumn<BigInt> fileSizeBytes = GeneratedColumn<BigInt>(
      'file_size_bytes', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _errorMessageMeta =
      const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
      'error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<BigInt> createdAt = GeneratedColumn<BigInt>(
      'created_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<BigInt> completedAt = GeneratedColumn<BigInt>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        jobId,
        chunkIndex,
        startSeconds,
        endSeconds,
        durationSeconds,
        audioFilePath,
        fileSizeBytes,
        status,
        attempts,
        errorMessage,
        createdAt,
        completedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chunks';
  @override
  VerificationContext validateIntegrity(Insertable<ChunkEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('job_id')) {
      context.handle(
          _jobIdMeta, jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta));
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('chunk_index')) {
      context.handle(
          _chunkIndexMeta,
          chunkIndex.isAcceptableOrUnknown(
              data['chunk_index']!, _chunkIndexMeta));
    } else if (isInserting) {
      context.missing(_chunkIndexMeta);
    }
    if (data.containsKey('start_seconds')) {
      context.handle(
          _startSecondsMeta,
          startSeconds.isAcceptableOrUnknown(
              data['start_seconds']!, _startSecondsMeta));
    } else if (isInserting) {
      context.missing(_startSecondsMeta);
    }
    if (data.containsKey('end_seconds')) {
      context.handle(
          _endSecondsMeta,
          endSeconds.isAcceptableOrUnknown(
              data['end_seconds']!, _endSecondsMeta));
    } else if (isInserting) {
      context.missing(_endSecondsMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('audio_file_path')) {
      context.handle(
          _audioFilePathMeta,
          audioFilePath.isAcceptableOrUnknown(
              data['audio_file_path']!, _audioFilePathMeta));
    } else if (isInserting) {
      context.missing(_audioFilePathMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
          _fileSizeBytesMeta,
          fileSizeBytes.isAcceptableOrUnknown(
              data['file_size_bytes']!, _fileSizeBytesMeta));
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('error_message')) {
      context.handle(
          _errorMessageMeta,
          errorMessage.isAcceptableOrUnknown(
              data['error_message']!, _errorMessageMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChunkEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChunkEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      jobId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}job_id'])!,
      chunkIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}chunk_index'])!,
      startSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_seconds'])!,
      endSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_seconds'])!,
      durationSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}duration_seconds'])!,
      audioFilePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}audio_file_path'])!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
          DriftSqlType.bigInt, data['${effectivePrefix}file_size_bytes'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      errorMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_message']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}created_at'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}completed_at']),
    );
  }

  @override
  $ChunksTable createAlias(String alias) {
    return $ChunksTable(attachedDatabase, alias);
  }
}

class ChunkEntry extends DataClass implements Insertable<ChunkEntry> {
  final String id;
  final String jobId;
  final int chunkIndex;
  final double startSeconds;
  final double endSeconds;
  final double durationSeconds;
  final String audioFilePath;
  final BigInt fileSizeBytes;
  final String status;
  final int attempts;
  final String? errorMessage;
  final BigInt createdAt;
  final BigInt? completedAt;
  const ChunkEntry(
      {required this.id,
      required this.jobId,
      required this.chunkIndex,
      required this.startSeconds,
      required this.endSeconds,
      required this.durationSeconds,
      required this.audioFilePath,
      required this.fileSizeBytes,
      required this.status,
      required this.attempts,
      this.errorMessage,
      required this.createdAt,
      this.completedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['job_id'] = Variable<String>(jobId);
    map['chunk_index'] = Variable<int>(chunkIndex);
    map['start_seconds'] = Variable<double>(startSeconds);
    map['end_seconds'] = Variable<double>(endSeconds);
    map['duration_seconds'] = Variable<double>(durationSeconds);
    map['audio_file_path'] = Variable<String>(audioFilePath);
    map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['created_at'] = Variable<BigInt>(createdAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<BigInt>(completedAt);
    }
    return map;
  }

  ChunksCompanion toCompanion(bool nullToAbsent) {
    return ChunksCompanion(
      id: Value(id),
      jobId: Value(jobId),
      chunkIndex: Value(chunkIndex),
      startSeconds: Value(startSeconds),
      endSeconds: Value(endSeconds),
      durationSeconds: Value(durationSeconds),
      audioFilePath: Value(audioFilePath),
      fileSizeBytes: Value(fileSizeBytes),
      status: Value(status),
      attempts: Value(attempts),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      createdAt: Value(createdAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory ChunkEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChunkEntry(
      id: serializer.fromJson<String>(json['id']),
      jobId: serializer.fromJson<String>(json['jobId']),
      chunkIndex: serializer.fromJson<int>(json['chunkIndex']),
      startSeconds: serializer.fromJson<double>(json['startSeconds']),
      endSeconds: serializer.fromJson<double>(json['endSeconds']),
      durationSeconds: serializer.fromJson<double>(json['durationSeconds']),
      audioFilePath: serializer.fromJson<String>(json['audioFilePath']),
      fileSizeBytes: serializer.fromJson<BigInt>(json['fileSizeBytes']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      createdAt: serializer.fromJson<BigInt>(json['createdAt']),
      completedAt: serializer.fromJson<BigInt?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'jobId': serializer.toJson<String>(jobId),
      'chunkIndex': serializer.toJson<int>(chunkIndex),
      'startSeconds': serializer.toJson<double>(startSeconds),
      'endSeconds': serializer.toJson<double>(endSeconds),
      'durationSeconds': serializer.toJson<double>(durationSeconds),
      'audioFilePath': serializer.toJson<String>(audioFilePath),
      'fileSizeBytes': serializer.toJson<BigInt>(fileSizeBytes),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'createdAt': serializer.toJson<BigInt>(createdAt),
      'completedAt': serializer.toJson<BigInt?>(completedAt),
    };
  }

  ChunkEntry copyWith(
          {String? id,
          String? jobId,
          int? chunkIndex,
          double? startSeconds,
          double? endSeconds,
          double? durationSeconds,
          String? audioFilePath,
          BigInt? fileSizeBytes,
          String? status,
          int? attempts,
          Value<String?> errorMessage = const Value.absent(),
          BigInt? createdAt,
          Value<BigInt?> completedAt = const Value.absent()}) =>
      ChunkEntry(
        id: id ?? this.id,
        jobId: jobId ?? this.jobId,
        chunkIndex: chunkIndex ?? this.chunkIndex,
        startSeconds: startSeconds ?? this.startSeconds,
        endSeconds: endSeconds ?? this.endSeconds,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        audioFilePath: audioFilePath ?? this.audioFilePath,
        fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
        status: status ?? this.status,
        attempts: attempts ?? this.attempts,
        errorMessage:
            errorMessage.present ? errorMessage.value : this.errorMessage,
        createdAt: createdAt ?? this.createdAt,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
      );
  ChunkEntry copyWithCompanion(ChunksCompanion data) {
    return ChunkEntry(
      id: data.id.present ? data.id.value : this.id,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      chunkIndex:
          data.chunkIndex.present ? data.chunkIndex.value : this.chunkIndex,
      startSeconds: data.startSeconds.present
          ? data.startSeconds.value
          : this.startSeconds,
      endSeconds:
          data.endSeconds.present ? data.endSeconds.value : this.endSeconds,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      audioFilePath: data.audioFilePath.present
          ? data.audioFilePath.value
          : this.audioFilePath,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChunkEntry(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('startSeconds: $startSeconds, ')
          ..write('endSeconds: $endSeconds, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      jobId,
      chunkIndex,
      startSeconds,
      endSeconds,
      durationSeconds,
      audioFilePath,
      fileSizeBytes,
      status,
      attempts,
      errorMessage,
      createdAt,
      completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChunkEntry &&
          other.id == this.id &&
          other.jobId == this.jobId &&
          other.chunkIndex == this.chunkIndex &&
          other.startSeconds == this.startSeconds &&
          other.endSeconds == this.endSeconds &&
          other.durationSeconds == this.durationSeconds &&
          other.audioFilePath == this.audioFilePath &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.errorMessage == this.errorMessage &&
          other.createdAt == this.createdAt &&
          other.completedAt == this.completedAt);
}

class ChunksCompanion extends UpdateCompanion<ChunkEntry> {
  final Value<String> id;
  final Value<String> jobId;
  final Value<int> chunkIndex;
  final Value<double> startSeconds;
  final Value<double> endSeconds;
  final Value<double> durationSeconds;
  final Value<String> audioFilePath;
  final Value<BigInt> fileSizeBytes;
  final Value<String> status;
  final Value<int> attempts;
  final Value<String?> errorMessage;
  final Value<BigInt> createdAt;
  final Value<BigInt?> completedAt;
  final Value<int> rowid;
  const ChunksCompanion({
    this.id = const Value.absent(),
    this.jobId = const Value.absent(),
    this.chunkIndex = const Value.absent(),
    this.startSeconds = const Value.absent(),
    this.endSeconds = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.audioFilePath = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChunksCompanion.insert({
    required String id,
    required String jobId,
    required int chunkIndex,
    required double startSeconds,
    required double endSeconds,
    required double durationSeconds,
    required String audioFilePath,
    required BigInt fileSizeBytes,
    required String status,
    this.attempts = const Value.absent(),
    this.errorMessage = const Value.absent(),
    required BigInt createdAt,
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        jobId = Value(jobId),
        chunkIndex = Value(chunkIndex),
        startSeconds = Value(startSeconds),
        endSeconds = Value(endSeconds),
        durationSeconds = Value(durationSeconds),
        audioFilePath = Value(audioFilePath),
        fileSizeBytes = Value(fileSizeBytes),
        status = Value(status),
        createdAt = Value(createdAt);
  static Insertable<ChunkEntry> custom({
    Expression<String>? id,
    Expression<String>? jobId,
    Expression<int>? chunkIndex,
    Expression<double>? startSeconds,
    Expression<double>? endSeconds,
    Expression<double>? durationSeconds,
    Expression<String>? audioFilePath,
    Expression<BigInt>? fileSizeBytes,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<String>? errorMessage,
    Expression<BigInt>? createdAt,
    Expression<BigInt>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (jobId != null) 'job_id': jobId,
      if (chunkIndex != null) 'chunk_index': chunkIndex,
      if (startSeconds != null) 'start_seconds': startSeconds,
      if (endSeconds != null) 'end_seconds': endSeconds,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (audioFilePath != null) 'audio_file_path': audioFilePath,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (errorMessage != null) 'error_message': errorMessage,
      if (createdAt != null) 'created_at': createdAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChunksCompanion copyWith(
      {Value<String>? id,
      Value<String>? jobId,
      Value<int>? chunkIndex,
      Value<double>? startSeconds,
      Value<double>? endSeconds,
      Value<double>? durationSeconds,
      Value<String>? audioFilePath,
      Value<BigInt>? fileSizeBytes,
      Value<String>? status,
      Value<int>? attempts,
      Value<String?>? errorMessage,
      Value<BigInt>? createdAt,
      Value<BigInt?>? completedAt,
      Value<int>? rowid}) {
    return ChunksCompanion(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      startSeconds: startSeconds ?? this.startSeconds,
      endSeconds: endSeconds ?? this.endSeconds,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      audioFilePath: audioFilePath ?? this.audioFilePath,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      errorMessage: errorMessage ?? this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (chunkIndex.present) {
      map['chunk_index'] = Variable<int>(chunkIndex.value);
    }
    if (startSeconds.present) {
      map['start_seconds'] = Variable<double>(startSeconds.value);
    }
    if (endSeconds.present) {
      map['end_seconds'] = Variable<double>(endSeconds.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<double>(durationSeconds.value);
    }
    if (audioFilePath.present) {
      map['audio_file_path'] = Variable<String>(audioFilePath.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<BigInt>(createdAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<BigInt>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChunksCompanion(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('startSeconds: $startSeconds, ')
          ..write('endSeconds: $endSeconds, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('audioFilePath: $audioFilePath, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('createdAt: $createdAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TranscriptSegmentsTable extends TranscriptSegments
    with TableInfo<$TranscriptSegmentsTable, TranscriptSegmentEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TranscriptSegmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
      'job_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES jobs (id) ON DELETE CASCADE'));
  static const VerificationMeta _chunkIdMeta =
      const VerificationMeta('chunkId');
  @override
  late final GeneratedColumn<String> chunkId = GeneratedColumn<String>(
      'chunk_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES chunks (id) ON DELETE CASCADE'));
  static const VerificationMeta _segmentIndexMeta =
      const VerificationMeta('segmentIndex');
  @override
  late final GeneratedColumn<int> segmentIndex = GeneratedColumn<int>(
      'segment_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startSecondsMeta =
      const VerificationMeta('startSeconds');
  @override
  late final GeneratedColumn<double> startSeconds = GeneratedColumn<double>(
      'start_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endSecondsMeta =
      const VerificationMeta('endSeconds');
  @override
  late final GeneratedColumn<double> endSeconds = GeneratedColumn<double>(
      'end_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _sourceTextMeta =
      const VerificationMeta('sourceText');
  @override
  late final GeneratedColumn<String> sourceText = GeneratedColumn<String>(
      'source_text', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translatedTextMeta =
      const VerificationMeta('translatedText');
  @override
  late final GeneratedColumn<String> translatedText = GeneratedColumn<String>(
      'translated_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _speakerTagMeta =
      const VerificationMeta('speakerTag');
  @override
  late final GeneratedColumn<String> speakerTag = GeneratedColumn<String>(
      'speaker_tag', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isTranslatedMeta =
      const VerificationMeta('isTranslated');
  @override
  late final GeneratedColumn<bool> isTranslated = GeneratedColumn<bool>(
      'is_translated', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_translated" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        jobId,
        chunkId,
        segmentIndex,
        startSeconds,
        endSeconds,
        sourceText,
        translatedText,
        speakerTag,
        isTranslated
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transcript_segments';
  @override
  VerificationContext validateIntegrity(
      Insertable<TranscriptSegmentEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('job_id')) {
      context.handle(
          _jobIdMeta, jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta));
    } else if (isInserting) {
      context.missing(_jobIdMeta);
    }
    if (data.containsKey('chunk_id')) {
      context.handle(_chunkIdMeta,
          chunkId.isAcceptableOrUnknown(data['chunk_id']!, _chunkIdMeta));
    } else if (isInserting) {
      context.missing(_chunkIdMeta);
    }
    if (data.containsKey('segment_index')) {
      context.handle(
          _segmentIndexMeta,
          segmentIndex.isAcceptableOrUnknown(
              data['segment_index']!, _segmentIndexMeta));
    } else if (isInserting) {
      context.missing(_segmentIndexMeta);
    }
    if (data.containsKey('start_seconds')) {
      context.handle(
          _startSecondsMeta,
          startSeconds.isAcceptableOrUnknown(
              data['start_seconds']!, _startSecondsMeta));
    } else if (isInserting) {
      context.missing(_startSecondsMeta);
    }
    if (data.containsKey('end_seconds')) {
      context.handle(
          _endSecondsMeta,
          endSeconds.isAcceptableOrUnknown(
              data['end_seconds']!, _endSecondsMeta));
    } else if (isInserting) {
      context.missing(_endSecondsMeta);
    }
    if (data.containsKey('source_text')) {
      context.handle(
          _sourceTextMeta,
          sourceText.isAcceptableOrUnknown(
              data['source_text']!, _sourceTextMeta));
    } else if (isInserting) {
      context.missing(_sourceTextMeta);
    }
    if (data.containsKey('translated_text')) {
      context.handle(
          _translatedTextMeta,
          translatedText.isAcceptableOrUnknown(
              data['translated_text']!, _translatedTextMeta));
    }
    if (data.containsKey('speaker_tag')) {
      context.handle(
          _speakerTagMeta,
          speakerTag.isAcceptableOrUnknown(
              data['speaker_tag']!, _speakerTagMeta));
    }
    if (data.containsKey('is_translated')) {
      context.handle(
          _isTranslatedMeta,
          isTranslated.isAcceptableOrUnknown(
              data['is_translated']!, _isTranslatedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TranscriptSegmentEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TranscriptSegmentEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      jobId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}job_id'])!,
      chunkId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}chunk_id'])!,
      segmentIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}segment_index'])!,
      startSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_seconds'])!,
      endSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_seconds'])!,
      sourceText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_text'])!,
      translatedText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}translated_text']),
      speakerTag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}speaker_tag']),
      isTranslated: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_translated'])!,
    );
  }

  @override
  $TranscriptSegmentsTable createAlias(String alias) {
    return $TranscriptSegmentsTable(attachedDatabase, alias);
  }
}

class TranscriptSegmentEntry extends DataClass
    implements Insertable<TranscriptSegmentEntry> {
  final int id;
  final String jobId;
  final String chunkId;
  final int segmentIndex;
  final double startSeconds;
  final double endSeconds;
  final String sourceText;
  final String? translatedText;
  final String? speakerTag;
  final bool isTranslated;
  const TranscriptSegmentEntry(
      {required this.id,
      required this.jobId,
      required this.chunkId,
      required this.segmentIndex,
      required this.startSeconds,
      required this.endSeconds,
      required this.sourceText,
      this.translatedText,
      this.speakerTag,
      required this.isTranslated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['job_id'] = Variable<String>(jobId);
    map['chunk_id'] = Variable<String>(chunkId);
    map['segment_index'] = Variable<int>(segmentIndex);
    map['start_seconds'] = Variable<double>(startSeconds);
    map['end_seconds'] = Variable<double>(endSeconds);
    map['source_text'] = Variable<String>(sourceText);
    if (!nullToAbsent || translatedText != null) {
      map['translated_text'] = Variable<String>(translatedText);
    }
    if (!nullToAbsent || speakerTag != null) {
      map['speaker_tag'] = Variable<String>(speakerTag);
    }
    map['is_translated'] = Variable<bool>(isTranslated);
    return map;
  }

  TranscriptSegmentsCompanion toCompanion(bool nullToAbsent) {
    return TranscriptSegmentsCompanion(
      id: Value(id),
      jobId: Value(jobId),
      chunkId: Value(chunkId),
      segmentIndex: Value(segmentIndex),
      startSeconds: Value(startSeconds),
      endSeconds: Value(endSeconds),
      sourceText: Value(sourceText),
      translatedText: translatedText == null && nullToAbsent
          ? const Value.absent()
          : Value(translatedText),
      speakerTag: speakerTag == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerTag),
      isTranslated: Value(isTranslated),
    );
  }

  factory TranscriptSegmentEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TranscriptSegmentEntry(
      id: serializer.fromJson<int>(json['id']),
      jobId: serializer.fromJson<String>(json['jobId']),
      chunkId: serializer.fromJson<String>(json['chunkId']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      startSeconds: serializer.fromJson<double>(json['startSeconds']),
      endSeconds: serializer.fromJson<double>(json['endSeconds']),
      sourceText: serializer.fromJson<String>(json['sourceText']),
      translatedText: serializer.fromJson<String?>(json['translatedText']),
      speakerTag: serializer.fromJson<String?>(json['speakerTag']),
      isTranslated: serializer.fromJson<bool>(json['isTranslated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'jobId': serializer.toJson<String>(jobId),
      'chunkId': serializer.toJson<String>(chunkId),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'startSeconds': serializer.toJson<double>(startSeconds),
      'endSeconds': serializer.toJson<double>(endSeconds),
      'sourceText': serializer.toJson<String>(sourceText),
      'translatedText': serializer.toJson<String?>(translatedText),
      'speakerTag': serializer.toJson<String?>(speakerTag),
      'isTranslated': serializer.toJson<bool>(isTranslated),
    };
  }

  TranscriptSegmentEntry copyWith(
          {int? id,
          String? jobId,
          String? chunkId,
          int? segmentIndex,
          double? startSeconds,
          double? endSeconds,
          String? sourceText,
          Value<String?> translatedText = const Value.absent(),
          Value<String?> speakerTag = const Value.absent(),
          bool? isTranslated}) =>
      TranscriptSegmentEntry(
        id: id ?? this.id,
        jobId: jobId ?? this.jobId,
        chunkId: chunkId ?? this.chunkId,
        segmentIndex: segmentIndex ?? this.segmentIndex,
        startSeconds: startSeconds ?? this.startSeconds,
        endSeconds: endSeconds ?? this.endSeconds,
        sourceText: sourceText ?? this.sourceText,
        translatedText:
            translatedText.present ? translatedText.value : this.translatedText,
        speakerTag: speakerTag.present ? speakerTag.value : this.speakerTag,
        isTranslated: isTranslated ?? this.isTranslated,
      );
  TranscriptSegmentEntry copyWithCompanion(TranscriptSegmentsCompanion data) {
    return TranscriptSegmentEntry(
      id: data.id.present ? data.id.value : this.id,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      chunkId: data.chunkId.present ? data.chunkId.value : this.chunkId,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      startSeconds: data.startSeconds.present
          ? data.startSeconds.value
          : this.startSeconds,
      endSeconds:
          data.endSeconds.present ? data.endSeconds.value : this.endSeconds,
      sourceText:
          data.sourceText.present ? data.sourceText.value : this.sourceText,
      translatedText: data.translatedText.present
          ? data.translatedText.value
          : this.translatedText,
      speakerTag:
          data.speakerTag.present ? data.speakerTag.value : this.speakerTag,
      isTranslated: data.isTranslated.present
          ? data.isTranslated.value
          : this.isTranslated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TranscriptSegmentEntry(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('chunkId: $chunkId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('startSeconds: $startSeconds, ')
          ..write('endSeconds: $endSeconds, ')
          ..write('sourceText: $sourceText, ')
          ..write('translatedText: $translatedText, ')
          ..write('speakerTag: $speakerTag, ')
          ..write('isTranslated: $isTranslated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      jobId,
      chunkId,
      segmentIndex,
      startSeconds,
      endSeconds,
      sourceText,
      translatedText,
      speakerTag,
      isTranslated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TranscriptSegmentEntry &&
          other.id == this.id &&
          other.jobId == this.jobId &&
          other.chunkId == this.chunkId &&
          other.segmentIndex == this.segmentIndex &&
          other.startSeconds == this.startSeconds &&
          other.endSeconds == this.endSeconds &&
          other.sourceText == this.sourceText &&
          other.translatedText == this.translatedText &&
          other.speakerTag == this.speakerTag &&
          other.isTranslated == this.isTranslated);
}

class TranscriptSegmentsCompanion
    extends UpdateCompanion<TranscriptSegmentEntry> {
  final Value<int> id;
  final Value<String> jobId;
  final Value<String> chunkId;
  final Value<int> segmentIndex;
  final Value<double> startSeconds;
  final Value<double> endSeconds;
  final Value<String> sourceText;
  final Value<String?> translatedText;
  final Value<String?> speakerTag;
  final Value<bool> isTranslated;
  const TranscriptSegmentsCompanion({
    this.id = const Value.absent(),
    this.jobId = const Value.absent(),
    this.chunkId = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.startSeconds = const Value.absent(),
    this.endSeconds = const Value.absent(),
    this.sourceText = const Value.absent(),
    this.translatedText = const Value.absent(),
    this.speakerTag = const Value.absent(),
    this.isTranslated = const Value.absent(),
  });
  TranscriptSegmentsCompanion.insert({
    this.id = const Value.absent(),
    required String jobId,
    required String chunkId,
    required int segmentIndex,
    required double startSeconds,
    required double endSeconds,
    required String sourceText,
    this.translatedText = const Value.absent(),
    this.speakerTag = const Value.absent(),
    this.isTranslated = const Value.absent(),
  })  : jobId = Value(jobId),
        chunkId = Value(chunkId),
        segmentIndex = Value(segmentIndex),
        startSeconds = Value(startSeconds),
        endSeconds = Value(endSeconds),
        sourceText = Value(sourceText);
  static Insertable<TranscriptSegmentEntry> custom({
    Expression<int>? id,
    Expression<String>? jobId,
    Expression<String>? chunkId,
    Expression<int>? segmentIndex,
    Expression<double>? startSeconds,
    Expression<double>? endSeconds,
    Expression<String>? sourceText,
    Expression<String>? translatedText,
    Expression<String>? speakerTag,
    Expression<bool>? isTranslated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (jobId != null) 'job_id': jobId,
      if (chunkId != null) 'chunk_id': chunkId,
      if (segmentIndex != null) 'segment_index': segmentIndex,
      if (startSeconds != null) 'start_seconds': startSeconds,
      if (endSeconds != null) 'end_seconds': endSeconds,
      if (sourceText != null) 'source_text': sourceText,
      if (translatedText != null) 'translated_text': translatedText,
      if (speakerTag != null) 'speaker_tag': speakerTag,
      if (isTranslated != null) 'is_translated': isTranslated,
    });
  }

  TranscriptSegmentsCompanion copyWith(
      {Value<int>? id,
      Value<String>? jobId,
      Value<String>? chunkId,
      Value<int>? segmentIndex,
      Value<double>? startSeconds,
      Value<double>? endSeconds,
      Value<String>? sourceText,
      Value<String?>? translatedText,
      Value<String?>? speakerTag,
      Value<bool>? isTranslated}) {
    return TranscriptSegmentsCompanion(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      chunkId: chunkId ?? this.chunkId,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      startSeconds: startSeconds ?? this.startSeconds,
      endSeconds: endSeconds ?? this.endSeconds,
      sourceText: sourceText ?? this.sourceText,
      translatedText: translatedText ?? this.translatedText,
      speakerTag: speakerTag ?? this.speakerTag,
      isTranslated: isTranslated ?? this.isTranslated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (chunkId.present) {
      map['chunk_id'] = Variable<String>(chunkId.value);
    }
    if (segmentIndex.present) {
      map['segment_index'] = Variable<int>(segmentIndex.value);
    }
    if (startSeconds.present) {
      map['start_seconds'] = Variable<double>(startSeconds.value);
    }
    if (endSeconds.present) {
      map['end_seconds'] = Variable<double>(endSeconds.value);
    }
    if (sourceText.present) {
      map['source_text'] = Variable<String>(sourceText.value);
    }
    if (translatedText.present) {
      map['translated_text'] = Variable<String>(translatedText.value);
    }
    if (speakerTag.present) {
      map['speaker_tag'] = Variable<String>(speakerTag.value);
    }
    if (isTranslated.present) {
      map['is_translated'] = Variable<bool>(isTranslated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TranscriptSegmentsCompanion(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('chunkId: $chunkId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('startSeconds: $startSeconds, ')
          ..write('endSeconds: $endSeconds, ')
          ..write('sourceText: $sourceText, ')
          ..write('translatedText: $translatedText, ')
          ..write('speakerTag: $speakerTag, ')
          ..write('isTranslated: $isTranslated')
          ..write(')'))
        .toString();
  }
}

class $SubtitlesTable extends Subtitles
    with TableInfo<$SubtitlesTable, SubtitleEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubtitlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _jobIdMeta = const VerificationMeta('jobId');
  @override
  late final GeneratedColumn<String> jobId = GeneratedColumn<String>(
      'job_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES jobs (id) ON DELETE SET NULL'));
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _originalFilenameMeta =
      const VerificationMeta('originalFilename');
  @override
  late final GeneratedColumn<String> originalFilename = GeneratedColumn<String>(
      'original_filename', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceLanguageMeta =
      const VerificationMeta('sourceLanguage');
  @override
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
      'source_language', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetLanguageMeta =
      const VerificationMeta('targetLanguage');
  @override
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
      'target_language', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en'));
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<double> durationSeconds = GeneratedColumn<double>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _providerUsedMeta =
      const VerificationMeta('providerUsed');
  @override
  late final GeneratedColumn<String> providerUsed = GeneratedColumn<String>(
      'provider_used', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationModelMeta =
      const VerificationMeta('translationModel');
  @override
  late final GeneratedColumn<String> translationModel = GeneratedColumn<String>(
      'translation_model', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cueCountMeta =
      const VerificationMeta('cueCount');
  @override
  late final GeneratedColumn<int> cueCount = GeneratedColumn<int>(
      'cue_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fileSizeBytesMeta =
      const VerificationMeta('fileSizeBytes');
  @override
  late final GeneratedColumn<BigInt> fileSizeBytes = GeneratedColumn<BigInt>(
      'file_size_bytes', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _localSrtPathMeta =
      const VerificationMeta('localSrtPath');
  @override
  late final GeneratedColumn<String> localSrtPath = GeneratedColumn<String>(
      'local_srt_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _localVttPathMeta =
      const VerificationMeta('localVttPath');
  @override
  late final GeneratedColumn<String> localVttPath = GeneratedColumn<String>(
      'local_vtt_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _storagePathMeta =
      const VerificationMeta('storagePath');
  @override
  late final GeneratedColumn<String> storagePath = GeneratedColumn<String>(
      'storage_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _storagePathVttMeta =
      const VerificationMeta('storagePathVtt');
  @override
  late final GeneratedColumn<String> storagePathVtt = GeneratedColumn<String>(
      'storage_path_vtt', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isDeletedMeta =
      const VerificationMeta('isDeleted');
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
      'is_deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_deleted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _cloudSyncedAtMeta =
      const VerificationMeta('cloudSyncedAt');
  @override
  late final GeneratedColumn<BigInt> cloudSyncedAt = GeneratedColumn<BigInt>(
      'cloud_synced_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<BigInt> createdAt = GeneratedColumn<BigInt>(
      'created_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<BigInt> updatedAt = GeneratedColumn<BigInt>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        jobId,
        userId,
        title,
        originalFilename,
        sourceLanguage,
        targetLanguage,
        durationSeconds,
        providerUsed,
        translationModel,
        cueCount,
        fileSizeBytes,
        localSrtPath,
        localVttPath,
        storagePath,
        storagePathVtt,
        isDirty,
        isDeleted,
        cloudSyncedAt,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subtitles';
  @override
  VerificationContext validateIntegrity(Insertable<SubtitleEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('job_id')) {
      context.handle(
          _jobIdMeta, jobId.isAcceptableOrUnknown(data['job_id']!, _jobIdMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('original_filename')) {
      context.handle(
          _originalFilenameMeta,
          originalFilename.isAcceptableOrUnknown(
              data['original_filename']!, _originalFilenameMeta));
    } else if (isInserting) {
      context.missing(_originalFilenameMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
          _sourceLanguageMeta,
          sourceLanguage.isAcceptableOrUnknown(
              data['source_language']!, _sourceLanguageMeta));
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
          _targetLanguageMeta,
          targetLanguage.isAcceptableOrUnknown(
              data['target_language']!, _targetLanguageMeta));
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('provider_used')) {
      context.handle(
          _providerUsedMeta,
          providerUsed.isAcceptableOrUnknown(
              data['provider_used']!, _providerUsedMeta));
    } else if (isInserting) {
      context.missing(_providerUsedMeta);
    }
    if (data.containsKey('translation_model')) {
      context.handle(
          _translationModelMeta,
          translationModel.isAcceptableOrUnknown(
              data['translation_model']!, _translationModelMeta));
    }
    if (data.containsKey('cue_count')) {
      context.handle(_cueCountMeta,
          cueCount.isAcceptableOrUnknown(data['cue_count']!, _cueCountMeta));
    } else if (isInserting) {
      context.missing(_cueCountMeta);
    }
    if (data.containsKey('file_size_bytes')) {
      context.handle(
          _fileSizeBytesMeta,
          fileSizeBytes.isAcceptableOrUnknown(
              data['file_size_bytes']!, _fileSizeBytesMeta));
    } else if (isInserting) {
      context.missing(_fileSizeBytesMeta);
    }
    if (data.containsKey('local_srt_path')) {
      context.handle(
          _localSrtPathMeta,
          localSrtPath.isAcceptableOrUnknown(
              data['local_srt_path']!, _localSrtPathMeta));
    } else if (isInserting) {
      context.missing(_localSrtPathMeta);
    }
    if (data.containsKey('local_vtt_path')) {
      context.handle(
          _localVttPathMeta,
          localVttPath.isAcceptableOrUnknown(
              data['local_vtt_path']!, _localVttPathMeta));
    }
    if (data.containsKey('storage_path')) {
      context.handle(
          _storagePathMeta,
          storagePath.isAcceptableOrUnknown(
              data['storage_path']!, _storagePathMeta));
    }
    if (data.containsKey('storage_path_vtt')) {
      context.handle(
          _storagePathVttMeta,
          storagePathVtt.isAcceptableOrUnknown(
              data['storage_path_vtt']!, _storagePathVttMeta));
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('is_deleted')) {
      context.handle(_isDeletedMeta,
          isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta));
    }
    if (data.containsKey('cloud_synced_at')) {
      context.handle(
          _cloudSyncedAtMeta,
          cloudSyncedAt.isAcceptableOrUnknown(
              data['cloud_synced_at']!, _cloudSyncedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubtitleEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubtitleEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      jobId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}job_id']),
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      originalFilename: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}original_filename'])!,
      sourceLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}source_language'])!,
      targetLanguage: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_language'])!,
      durationSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}duration_seconds'])!,
      providerUsed: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider_used'])!,
      translationModel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}translation_model']),
      cueCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cue_count'])!,
      fileSizeBytes: attachedDatabase.typeMapping.read(
          DriftSqlType.bigInt, data['${effectivePrefix}file_size_bytes'])!,
      localSrtPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_srt_path'])!,
      localVttPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_vtt_path']),
      storagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}storage_path']),
      storagePathVtt: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}storage_path_vtt']),
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      isDeleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deleted'])!,
      cloudSyncedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}cloud_synced_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SubtitlesTable createAlias(String alias) {
    return $SubtitlesTable(attachedDatabase, alias);
  }
}

class SubtitleEntry extends DataClass implements Insertable<SubtitleEntry> {
  final String id;
  final String? jobId;
  final String? userId;
  final String title;
  final String originalFilename;
  final String sourceLanguage;
  final String targetLanguage;
  final double durationSeconds;
  final String providerUsed;
  final String? translationModel;
  final int cueCount;
  final BigInt fileSizeBytes;
  final String localSrtPath;
  final String? localVttPath;
  final String? storagePath;
  final String? storagePathVtt;
  final bool isDirty;
  final bool isDeleted;
  final BigInt? cloudSyncedAt;
  final BigInt createdAt;
  final BigInt updatedAt;
  const SubtitleEntry(
      {required this.id,
      this.jobId,
      this.userId,
      required this.title,
      required this.originalFilename,
      required this.sourceLanguage,
      required this.targetLanguage,
      required this.durationSeconds,
      required this.providerUsed,
      this.translationModel,
      required this.cueCount,
      required this.fileSizeBytes,
      required this.localSrtPath,
      this.localVttPath,
      this.storagePath,
      this.storagePathVtt,
      required this.isDirty,
      required this.isDeleted,
      this.cloudSyncedAt,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || jobId != null) {
      map['job_id'] = Variable<String>(jobId);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['title'] = Variable<String>(title);
    map['original_filename'] = Variable<String>(originalFilename);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['duration_seconds'] = Variable<double>(durationSeconds);
    map['provider_used'] = Variable<String>(providerUsed);
    if (!nullToAbsent || translationModel != null) {
      map['translation_model'] = Variable<String>(translationModel);
    }
    map['cue_count'] = Variable<int>(cueCount);
    map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes);
    map['local_srt_path'] = Variable<String>(localSrtPath);
    if (!nullToAbsent || localVttPath != null) {
      map['local_vtt_path'] = Variable<String>(localVttPath);
    }
    if (!nullToAbsent || storagePath != null) {
      map['storage_path'] = Variable<String>(storagePath);
    }
    if (!nullToAbsent || storagePathVtt != null) {
      map['storage_path_vtt'] = Variable<String>(storagePathVtt);
    }
    map['is_dirty'] = Variable<bool>(isDirty);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || cloudSyncedAt != null) {
      map['cloud_synced_at'] = Variable<BigInt>(cloudSyncedAt);
    }
    map['created_at'] = Variable<BigInt>(createdAt);
    map['updated_at'] = Variable<BigInt>(updatedAt);
    return map;
  }

  SubtitlesCompanion toCompanion(bool nullToAbsent) {
    return SubtitlesCompanion(
      id: Value(id),
      jobId:
          jobId == null && nullToAbsent ? const Value.absent() : Value(jobId),
      userId:
          userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      title: Value(title),
      originalFilename: Value(originalFilename),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      durationSeconds: Value(durationSeconds),
      providerUsed: Value(providerUsed),
      translationModel: translationModel == null && nullToAbsent
          ? const Value.absent()
          : Value(translationModel),
      cueCount: Value(cueCount),
      fileSizeBytes: Value(fileSizeBytes),
      localSrtPath: Value(localSrtPath),
      localVttPath: localVttPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localVttPath),
      storagePath: storagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(storagePath),
      storagePathVtt: storagePathVtt == null && nullToAbsent
          ? const Value.absent()
          : Value(storagePathVtt),
      isDirty: Value(isDirty),
      isDeleted: Value(isDeleted),
      cloudSyncedAt: cloudSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(cloudSyncedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SubtitleEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubtitleEntry(
      id: serializer.fromJson<String>(json['id']),
      jobId: serializer.fromJson<String?>(json['jobId']),
      userId: serializer.fromJson<String?>(json['userId']),
      title: serializer.fromJson<String>(json['title']),
      originalFilename: serializer.fromJson<String>(json['originalFilename']),
      sourceLanguage: serializer.fromJson<String>(json['sourceLanguage']),
      targetLanguage: serializer.fromJson<String>(json['targetLanguage']),
      durationSeconds: serializer.fromJson<double>(json['durationSeconds']),
      providerUsed: serializer.fromJson<String>(json['providerUsed']),
      translationModel: serializer.fromJson<String?>(json['translationModel']),
      cueCount: serializer.fromJson<int>(json['cueCount']),
      fileSizeBytes: serializer.fromJson<BigInt>(json['fileSizeBytes']),
      localSrtPath: serializer.fromJson<String>(json['localSrtPath']),
      localVttPath: serializer.fromJson<String?>(json['localVttPath']),
      storagePath: serializer.fromJson<String?>(json['storagePath']),
      storagePathVtt: serializer.fromJson<String?>(json['storagePathVtt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      cloudSyncedAt: serializer.fromJson<BigInt?>(json['cloudSyncedAt']),
      createdAt: serializer.fromJson<BigInt>(json['createdAt']),
      updatedAt: serializer.fromJson<BigInt>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'jobId': serializer.toJson<String?>(jobId),
      'userId': serializer.toJson<String?>(userId),
      'title': serializer.toJson<String>(title),
      'originalFilename': serializer.toJson<String>(originalFilename),
      'sourceLanguage': serializer.toJson<String>(sourceLanguage),
      'targetLanguage': serializer.toJson<String>(targetLanguage),
      'durationSeconds': serializer.toJson<double>(durationSeconds),
      'providerUsed': serializer.toJson<String>(providerUsed),
      'translationModel': serializer.toJson<String?>(translationModel),
      'cueCount': serializer.toJson<int>(cueCount),
      'fileSizeBytes': serializer.toJson<BigInt>(fileSizeBytes),
      'localSrtPath': serializer.toJson<String>(localSrtPath),
      'localVttPath': serializer.toJson<String?>(localVttPath),
      'storagePath': serializer.toJson<String?>(storagePath),
      'storagePathVtt': serializer.toJson<String?>(storagePathVtt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'cloudSyncedAt': serializer.toJson<BigInt?>(cloudSyncedAt),
      'createdAt': serializer.toJson<BigInt>(createdAt),
      'updatedAt': serializer.toJson<BigInt>(updatedAt),
    };
  }

  SubtitleEntry copyWith(
          {String? id,
          Value<String?> jobId = const Value.absent(),
          Value<String?> userId = const Value.absent(),
          String? title,
          String? originalFilename,
          String? sourceLanguage,
          String? targetLanguage,
          double? durationSeconds,
          String? providerUsed,
          Value<String?> translationModel = const Value.absent(),
          int? cueCount,
          BigInt? fileSizeBytes,
          String? localSrtPath,
          Value<String?> localVttPath = const Value.absent(),
          Value<String?> storagePath = const Value.absent(),
          Value<String?> storagePathVtt = const Value.absent(),
          bool? isDirty,
          bool? isDeleted,
          Value<BigInt?> cloudSyncedAt = const Value.absent(),
          BigInt? createdAt,
          BigInt? updatedAt}) =>
      SubtitleEntry(
        id: id ?? this.id,
        jobId: jobId.present ? jobId.value : this.jobId,
        userId: userId.present ? userId.value : this.userId,
        title: title ?? this.title,
        originalFilename: originalFilename ?? this.originalFilename,
        sourceLanguage: sourceLanguage ?? this.sourceLanguage,
        targetLanguage: targetLanguage ?? this.targetLanguage,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        providerUsed: providerUsed ?? this.providerUsed,
        translationModel: translationModel.present
            ? translationModel.value
            : this.translationModel,
        cueCount: cueCount ?? this.cueCount,
        fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
        localSrtPath: localSrtPath ?? this.localSrtPath,
        localVttPath:
            localVttPath.present ? localVttPath.value : this.localVttPath,
        storagePath: storagePath.present ? storagePath.value : this.storagePath,
        storagePathVtt:
            storagePathVtt.present ? storagePathVtt.value : this.storagePathVtt,
        isDirty: isDirty ?? this.isDirty,
        isDeleted: isDeleted ?? this.isDeleted,
        cloudSyncedAt:
            cloudSyncedAt.present ? cloudSyncedAt.value : this.cloudSyncedAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SubtitleEntry copyWithCompanion(SubtitlesCompanion data) {
    return SubtitleEntry(
      id: data.id.present ? data.id.value : this.id,
      jobId: data.jobId.present ? data.jobId.value : this.jobId,
      userId: data.userId.present ? data.userId.value : this.userId,
      title: data.title.present ? data.title.value : this.title,
      originalFilename: data.originalFilename.present
          ? data.originalFilename.value
          : this.originalFilename,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      providerUsed: data.providerUsed.present
          ? data.providerUsed.value
          : this.providerUsed,
      translationModel: data.translationModel.present
          ? data.translationModel.value
          : this.translationModel,
      cueCount: data.cueCount.present ? data.cueCount.value : this.cueCount,
      fileSizeBytes: data.fileSizeBytes.present
          ? data.fileSizeBytes.value
          : this.fileSizeBytes,
      localSrtPath: data.localSrtPath.present
          ? data.localSrtPath.value
          : this.localSrtPath,
      localVttPath: data.localVttPath.present
          ? data.localVttPath.value
          : this.localVttPath,
      storagePath:
          data.storagePath.present ? data.storagePath.value : this.storagePath,
      storagePathVtt: data.storagePathVtt.present
          ? data.storagePathVtt.value
          : this.storagePathVtt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      cloudSyncedAt: data.cloudSyncedAt.present
          ? data.cloudSyncedAt.value
          : this.cloudSyncedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubtitleEntry(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('providerUsed: $providerUsed, ')
          ..write('translationModel: $translationModel, ')
          ..write('cueCount: $cueCount, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('localSrtPath: $localSrtPath, ')
          ..write('localVttPath: $localVttPath, ')
          ..write('storagePath: $storagePath, ')
          ..write('storagePathVtt: $storagePathVtt, ')
          ..write('isDirty: $isDirty, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('cloudSyncedAt: $cloudSyncedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        jobId,
        userId,
        title,
        originalFilename,
        sourceLanguage,
        targetLanguage,
        durationSeconds,
        providerUsed,
        translationModel,
        cueCount,
        fileSizeBytes,
        localSrtPath,
        localVttPath,
        storagePath,
        storagePathVtt,
        isDirty,
        isDeleted,
        cloudSyncedAt,
        createdAt,
        updatedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubtitleEntry &&
          other.id == this.id &&
          other.jobId == this.jobId &&
          other.userId == this.userId &&
          other.title == this.title &&
          other.originalFilename == this.originalFilename &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.durationSeconds == this.durationSeconds &&
          other.providerUsed == this.providerUsed &&
          other.translationModel == this.translationModel &&
          other.cueCount == this.cueCount &&
          other.fileSizeBytes == this.fileSizeBytes &&
          other.localSrtPath == this.localSrtPath &&
          other.localVttPath == this.localVttPath &&
          other.storagePath == this.storagePath &&
          other.storagePathVtt == this.storagePathVtt &&
          other.isDirty == this.isDirty &&
          other.isDeleted == this.isDeleted &&
          other.cloudSyncedAt == this.cloudSyncedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SubtitlesCompanion extends UpdateCompanion<SubtitleEntry> {
  final Value<String> id;
  final Value<String?> jobId;
  final Value<String?> userId;
  final Value<String> title;
  final Value<String> originalFilename;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<double> durationSeconds;
  final Value<String> providerUsed;
  final Value<String?> translationModel;
  final Value<int> cueCount;
  final Value<BigInt> fileSizeBytes;
  final Value<String> localSrtPath;
  final Value<String?> localVttPath;
  final Value<String?> storagePath;
  final Value<String?> storagePathVtt;
  final Value<bool> isDirty;
  final Value<bool> isDeleted;
  final Value<BigInt?> cloudSyncedAt;
  final Value<BigInt> createdAt;
  final Value<BigInt> updatedAt;
  final Value<int> rowid;
  const SubtitlesCompanion({
    this.id = const Value.absent(),
    this.jobId = const Value.absent(),
    this.userId = const Value.absent(),
    this.title = const Value.absent(),
    this.originalFilename = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.providerUsed = const Value.absent(),
    this.translationModel = const Value.absent(),
    this.cueCount = const Value.absent(),
    this.fileSizeBytes = const Value.absent(),
    this.localSrtPath = const Value.absent(),
    this.localVttPath = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.storagePathVtt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.cloudSyncedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubtitlesCompanion.insert({
    required String id,
    this.jobId = const Value.absent(),
    this.userId = const Value.absent(),
    required String title,
    required String originalFilename,
    required String sourceLanguage,
    this.targetLanguage = const Value.absent(),
    required double durationSeconds,
    required String providerUsed,
    this.translationModel = const Value.absent(),
    required int cueCount,
    required BigInt fileSizeBytes,
    required String localSrtPath,
    this.localVttPath = const Value.absent(),
    this.storagePath = const Value.absent(),
    this.storagePathVtt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.cloudSyncedAt = const Value.absent(),
    required BigInt createdAt,
    required BigInt updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        originalFilename = Value(originalFilename),
        sourceLanguage = Value(sourceLanguage),
        durationSeconds = Value(durationSeconds),
        providerUsed = Value(providerUsed),
        cueCount = Value(cueCount),
        fileSizeBytes = Value(fileSizeBytes),
        localSrtPath = Value(localSrtPath),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SubtitleEntry> custom({
    Expression<String>? id,
    Expression<String>? jobId,
    Expression<String>? userId,
    Expression<String>? title,
    Expression<String>? originalFilename,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<double>? durationSeconds,
    Expression<String>? providerUsed,
    Expression<String>? translationModel,
    Expression<int>? cueCount,
    Expression<BigInt>? fileSizeBytes,
    Expression<String>? localSrtPath,
    Expression<String>? localVttPath,
    Expression<String>? storagePath,
    Expression<String>? storagePathVtt,
    Expression<bool>? isDirty,
    Expression<bool>? isDeleted,
    Expression<BigInt>? cloudSyncedAt,
    Expression<BigInt>? createdAt,
    Expression<BigInt>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (jobId != null) 'job_id': jobId,
      if (userId != null) 'user_id': userId,
      if (title != null) 'title': title,
      if (originalFilename != null) 'original_filename': originalFilename,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (providerUsed != null) 'provider_used': providerUsed,
      if (translationModel != null) 'translation_model': translationModel,
      if (cueCount != null) 'cue_count': cueCount,
      if (fileSizeBytes != null) 'file_size_bytes': fileSizeBytes,
      if (localSrtPath != null) 'local_srt_path': localSrtPath,
      if (localVttPath != null) 'local_vtt_path': localVttPath,
      if (storagePath != null) 'storage_path': storagePath,
      if (storagePathVtt != null) 'storage_path_vtt': storagePathVtt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (cloudSyncedAt != null) 'cloud_synced_at': cloudSyncedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubtitlesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? jobId,
      Value<String?>? userId,
      Value<String>? title,
      Value<String>? originalFilename,
      Value<String>? sourceLanguage,
      Value<String>? targetLanguage,
      Value<double>? durationSeconds,
      Value<String>? providerUsed,
      Value<String?>? translationModel,
      Value<int>? cueCount,
      Value<BigInt>? fileSizeBytes,
      Value<String>? localSrtPath,
      Value<String?>? localVttPath,
      Value<String?>? storagePath,
      Value<String?>? storagePathVtt,
      Value<bool>? isDirty,
      Value<bool>? isDeleted,
      Value<BigInt?>? cloudSyncedAt,
      Value<BigInt>? createdAt,
      Value<BigInt>? updatedAt,
      Value<int>? rowid}) {
    return SubtitlesCompanion(
      id: id ?? this.id,
      jobId: jobId ?? this.jobId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      originalFilename: originalFilename ?? this.originalFilename,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      providerUsed: providerUsed ?? this.providerUsed,
      translationModel: translationModel ?? this.translationModel,
      cueCount: cueCount ?? this.cueCount,
      fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
      localSrtPath: localSrtPath ?? this.localSrtPath,
      localVttPath: localVttPath ?? this.localVttPath,
      storagePath: storagePath ?? this.storagePath,
      storagePathVtt: storagePathVtt ?? this.storagePathVtt,
      isDirty: isDirty ?? this.isDirty,
      isDeleted: isDeleted ?? this.isDeleted,
      cloudSyncedAt: cloudSyncedAt ?? this.cloudSyncedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (jobId.present) {
      map['job_id'] = Variable<String>(jobId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (originalFilename.present) {
      map['original_filename'] = Variable<String>(originalFilename.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<double>(durationSeconds.value);
    }
    if (providerUsed.present) {
      map['provider_used'] = Variable<String>(providerUsed.value);
    }
    if (translationModel.present) {
      map['translation_model'] = Variable<String>(translationModel.value);
    }
    if (cueCount.present) {
      map['cue_count'] = Variable<int>(cueCount.value);
    }
    if (fileSizeBytes.present) {
      map['file_size_bytes'] = Variable<BigInt>(fileSizeBytes.value);
    }
    if (localSrtPath.present) {
      map['local_srt_path'] = Variable<String>(localSrtPath.value);
    }
    if (localVttPath.present) {
      map['local_vtt_path'] = Variable<String>(localVttPath.value);
    }
    if (storagePath.present) {
      map['storage_path'] = Variable<String>(storagePath.value);
    }
    if (storagePathVtt.present) {
      map['storage_path_vtt'] = Variable<String>(storagePathVtt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (cloudSyncedAt.present) {
      map['cloud_synced_at'] = Variable<BigInt>(cloudSyncedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<BigInt>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<BigInt>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubtitlesCompanion(')
          ..write('id: $id, ')
          ..write('jobId: $jobId, ')
          ..write('userId: $userId, ')
          ..write('title: $title, ')
          ..write('originalFilename: $originalFilename, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('providerUsed: $providerUsed, ')
          ..write('translationModel: $translationModel, ')
          ..write('cueCount: $cueCount, ')
          ..write('fileSizeBytes: $fileSizeBytes, ')
          ..write('localSrtPath: $localSrtPath, ')
          ..write('localVttPath: $localVttPath, ')
          ..write('storagePath: $storagePath, ')
          ..write('storagePathVtt: $storagePathVtt, ')
          ..write('isDirty: $isDirty, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('cloudSyncedAt: $cloudSyncedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _subtitleIdMeta =
      const VerificationMeta('subtitleId');
  @override
  late final GeneratedColumn<String> subtitleId = GeneratedColumn<String>(
      'subtitle_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES subtitles (id) ON DELETE CASCADE'));
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _enqueuedAtMeta =
      const VerificationMeta('enqueuedAt');
  @override
  late final GeneratedColumn<BigInt> enqueuedAt = GeneratedColumn<BigInt>(
      'enqueued_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, subtitleId, operation, attempts, lastError, enqueuedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('subtitle_id')) {
      context.handle(
          _subtitleIdMeta,
          subtitleId.isAcceptableOrUnknown(
              data['subtitle_id']!, _subtitleIdMeta));
    } else if (isInserting) {
      context.missing(_subtitleIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('enqueued_at')) {
      context.handle(
          _enqueuedAtMeta,
          enqueuedAt.isAcceptableOrUnknown(
              data['enqueued_at']!, _enqueuedAtMeta));
    } else if (isInserting) {
      context.missing(_enqueuedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      subtitleId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subtitle_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      enqueuedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}enqueued_at'])!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueEntry extends DataClass implements Insertable<SyncQueueEntry> {
  final int id;
  final String subtitleId;
  final String operation;
  final int attempts;
  final String? lastError;
  final BigInt enqueuedAt;
  const SyncQueueEntry(
      {required this.id,
      required this.subtitleId,
      required this.operation,
      required this.attempts,
      this.lastError,
      required this.enqueuedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['subtitle_id'] = Variable<String>(subtitleId);
    map['operation'] = Variable<String>(operation);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['enqueued_at'] = Variable<BigInt>(enqueuedAt);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      subtitleId: Value(subtitleId),
      operation: Value(operation),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      enqueuedAt: Value(enqueuedAt),
    );
  }

  factory SyncQueueEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueEntry(
      id: serializer.fromJson<int>(json['id']),
      subtitleId: serializer.fromJson<String>(json['subtitleId']),
      operation: serializer.fromJson<String>(json['operation']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      enqueuedAt: serializer.fromJson<BigInt>(json['enqueuedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'subtitleId': serializer.toJson<String>(subtitleId),
      'operation': serializer.toJson<String>(operation),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'enqueuedAt': serializer.toJson<BigInt>(enqueuedAt),
    };
  }

  SyncQueueEntry copyWith(
          {int? id,
          String? subtitleId,
          String? operation,
          int? attempts,
          Value<String?> lastError = const Value.absent(),
          BigInt? enqueuedAt}) =>
      SyncQueueEntry(
        id: id ?? this.id,
        subtitleId: subtitleId ?? this.subtitleId,
        operation: operation ?? this.operation,
        attempts: attempts ?? this.attempts,
        lastError: lastError.present ? lastError.value : this.lastError,
        enqueuedAt: enqueuedAt ?? this.enqueuedAt,
      );
  SyncQueueEntry copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueEntry(
      id: data.id.present ? data.id.value : this.id,
      subtitleId:
          data.subtitleId.present ? data.subtitleId.value : this.subtitleId,
      operation: data.operation.present ? data.operation.value : this.operation,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      enqueuedAt:
          data.enqueuedAt.present ? data.enqueuedAt.value : this.enqueuedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueEntry(')
          ..write('id: $id, ')
          ..write('subtitleId: $subtitleId, ')
          ..write('operation: $operation, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('enqueuedAt: $enqueuedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, subtitleId, operation, attempts, lastError, enqueuedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueEntry &&
          other.id == this.id &&
          other.subtitleId == this.subtitleId &&
          other.operation == this.operation &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.enqueuedAt == this.enqueuedAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueEntry> {
  final Value<int> id;
  final Value<String> subtitleId;
  final Value<String> operation;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<BigInt> enqueuedAt;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.subtitleId = const Value.absent(),
    this.operation = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.enqueuedAt = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String subtitleId,
    required String operation,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    required BigInt enqueuedAt,
  })  : subtitleId = Value(subtitleId),
        operation = Value(operation),
        enqueuedAt = Value(enqueuedAt);
  static Insertable<SyncQueueEntry> custom({
    Expression<int>? id,
    Expression<String>? subtitleId,
    Expression<String>? operation,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<BigInt>? enqueuedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (subtitleId != null) 'subtitle_id': subtitleId,
      if (operation != null) 'operation': operation,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (enqueuedAt != null) 'enqueued_at': enqueuedAt,
    });
  }

  SyncQueueCompanion copyWith(
      {Value<int>? id,
      Value<String>? subtitleId,
      Value<String>? operation,
      Value<int>? attempts,
      Value<String?>? lastError,
      Value<BigInt>? enqueuedAt}) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      subtitleId: subtitleId ?? this.subtitleId,
      operation: operation ?? this.operation,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      enqueuedAt: enqueuedAt ?? this.enqueuedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (subtitleId.present) {
      map['subtitle_id'] = Variable<String>(subtitleId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (enqueuedAt.present) {
      map['enqueued_at'] = Variable<BigInt>(enqueuedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('subtitleId: $subtitleId, ')
          ..write('operation: $operation, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('enqueuedAt: $enqueuedAt')
          ..write(')'))
        .toString();
  }
}

class $AiProvidersTable extends AiProviders
    with TableInfo<$AiProvidersTable, AiProviderEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiProvidersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _baseUrlMeta =
      const VerificationMeta('baseUrl');
  @override
  late final GeneratedColumn<String> baseUrl = GeneratedColumn<String>(
      'base_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transcriptionPriorityMeta =
      const VerificationMeta('transcriptionPriority');
  @override
  late final GeneratedColumn<int> transcriptionPriority = GeneratedColumn<int>(
      'transcription_priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _translationPriorityMeta =
      const VerificationMeta('translationPriority');
  @override
  late final GeneratedColumn<int> translationPriority = GeneratedColumn<int>(
      'translation_priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _enabledMeta =
      const VerificationMeta('enabled');
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
      'enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _isBuiltInMeta =
      const VerificationMeta('isBuiltIn');
  @override
  late final GeneratedColumn<bool> isBuiltIn = GeneratedColumn<bool>(
      'is_built_in', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_built_in" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<BigInt> createdAt = GeneratedColumn<BigInt>(
      'created_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        kind,
        baseUrl,
        transcriptionPriority,
        translationPriority,
        enabled,
        isBuiltIn,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_providers';
  @override
  VerificationContext validateIntegrity(Insertable<AiProviderEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('base_url')) {
      context.handle(_baseUrlMeta,
          baseUrl.isAcceptableOrUnknown(data['base_url']!, _baseUrlMeta));
    } else if (isInserting) {
      context.missing(_baseUrlMeta);
    }
    if (data.containsKey('transcription_priority')) {
      context.handle(
          _transcriptionPriorityMeta,
          transcriptionPriority.isAcceptableOrUnknown(
              data['transcription_priority']!, _transcriptionPriorityMeta));
    }
    if (data.containsKey('translation_priority')) {
      context.handle(
          _translationPriorityMeta,
          translationPriority.isAcceptableOrUnknown(
              data['translation_priority']!, _translationPriorityMeta));
    }
    if (data.containsKey('enabled')) {
      context.handle(_enabledMeta,
          enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta));
    }
    if (data.containsKey('is_built_in')) {
      context.handle(
          _isBuiltInMeta,
          isBuiltIn.isAcceptableOrUnknown(
              data['is_built_in']!, _isBuiltInMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiProviderEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiProviderEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      baseUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}base_url'])!,
      transcriptionPriority: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}transcription_priority'])!,
      translationPriority: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}translation_priority'])!,
      enabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}enabled'])!,
      isBuiltIn: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_built_in'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AiProvidersTable createAlias(String alias) {
    return $AiProvidersTable(attachedDatabase, alias);
  }
}

class AiProviderEntry extends DataClass implements Insertable<AiProviderEntry> {
  final String id;
  final String name;
  final String kind;
  final String baseUrl;
  final int transcriptionPriority;
  final int translationPriority;
  final bool enabled;
  final bool isBuiltIn;
  final BigInt createdAt;
  const AiProviderEntry(
      {required this.id,
      required this.name,
      required this.kind,
      required this.baseUrl,
      required this.transcriptionPriority,
      required this.translationPriority,
      required this.enabled,
      required this.isBuiltIn,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['base_url'] = Variable<String>(baseUrl);
    map['transcription_priority'] = Variable<int>(transcriptionPriority);
    map['translation_priority'] = Variable<int>(translationPriority);
    map['enabled'] = Variable<bool>(enabled);
    map['is_built_in'] = Variable<bool>(isBuiltIn);
    map['created_at'] = Variable<BigInt>(createdAt);
    return map;
  }

  AiProvidersCompanion toCompanion(bool nullToAbsent) {
    return AiProvidersCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      baseUrl: Value(baseUrl),
      transcriptionPriority: Value(transcriptionPriority),
      translationPriority: Value(translationPriority),
      enabled: Value(enabled),
      isBuiltIn: Value(isBuiltIn),
      createdAt: Value(createdAt),
    );
  }

  factory AiProviderEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiProviderEntry(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      baseUrl: serializer.fromJson<String>(json['baseUrl']),
      transcriptionPriority:
          serializer.fromJson<int>(json['transcriptionPriority']),
      translationPriority:
          serializer.fromJson<int>(json['translationPriority']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      isBuiltIn: serializer.fromJson<bool>(json['isBuiltIn']),
      createdAt: serializer.fromJson<BigInt>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'baseUrl': serializer.toJson<String>(baseUrl),
      'transcriptionPriority': serializer.toJson<int>(transcriptionPriority),
      'translationPriority': serializer.toJson<int>(translationPriority),
      'enabled': serializer.toJson<bool>(enabled),
      'isBuiltIn': serializer.toJson<bool>(isBuiltIn),
      'createdAt': serializer.toJson<BigInt>(createdAt),
    };
  }

  AiProviderEntry copyWith(
          {String? id,
          String? name,
          String? kind,
          String? baseUrl,
          int? transcriptionPriority,
          int? translationPriority,
          bool? enabled,
          bool? isBuiltIn,
          BigInt? createdAt}) =>
      AiProviderEntry(
        id: id ?? this.id,
        name: name ?? this.name,
        kind: kind ?? this.kind,
        baseUrl: baseUrl ?? this.baseUrl,
        transcriptionPriority:
            transcriptionPriority ?? this.transcriptionPriority,
        translationPriority: translationPriority ?? this.translationPriority,
        enabled: enabled ?? this.enabled,
        isBuiltIn: isBuiltIn ?? this.isBuiltIn,
        createdAt: createdAt ?? this.createdAt,
      );
  AiProviderEntry copyWithCompanion(AiProvidersCompanion data) {
    return AiProviderEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      baseUrl: data.baseUrl.present ? data.baseUrl.value : this.baseUrl,
      transcriptionPriority: data.transcriptionPriority.present
          ? data.transcriptionPriority.value
          : this.transcriptionPriority,
      translationPriority: data.translationPriority.present
          ? data.translationPriority.value
          : this.translationPriority,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      isBuiltIn: data.isBuiltIn.present ? data.isBuiltIn.value : this.isBuiltIn,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiProviderEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('baseUrl: $baseUrl, ')
          ..write('transcriptionPriority: $transcriptionPriority, ')
          ..write('translationPriority: $translationPriority, ')
          ..write('enabled: $enabled, ')
          ..write('isBuiltIn: $isBuiltIn, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      kind,
      baseUrl,
      transcriptionPriority,
      translationPriority,
      enabled,
      isBuiltIn,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiProviderEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.baseUrl == this.baseUrl &&
          other.transcriptionPriority == this.transcriptionPriority &&
          other.translationPriority == this.translationPriority &&
          other.enabled == this.enabled &&
          other.isBuiltIn == this.isBuiltIn &&
          other.createdAt == this.createdAt);
}

class AiProvidersCompanion extends UpdateCompanion<AiProviderEntry> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<String> baseUrl;
  final Value<int> transcriptionPriority;
  final Value<int> translationPriority;
  final Value<bool> enabled;
  final Value<bool> isBuiltIn;
  final Value<BigInt> createdAt;
  final Value<int> rowid;
  const AiProvidersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.baseUrl = const Value.absent(),
    this.transcriptionPriority = const Value.absent(),
    this.translationPriority = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiProvidersCompanion.insert({
    required String id,
    required String name,
    required String kind,
    required String baseUrl,
    this.transcriptionPriority = const Value.absent(),
    this.translationPriority = const Value.absent(),
    this.enabled = const Value.absent(),
    this.isBuiltIn = const Value.absent(),
    required BigInt createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        kind = Value(kind),
        baseUrl = Value(baseUrl),
        createdAt = Value(createdAt);
  static Insertable<AiProviderEntry> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? baseUrl,
    Expression<int>? transcriptionPriority,
    Expression<int>? translationPriority,
    Expression<bool>? enabled,
    Expression<bool>? isBuiltIn,
    Expression<BigInt>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (baseUrl != null) 'base_url': baseUrl,
      if (transcriptionPriority != null)
        'transcription_priority': transcriptionPriority,
      if (translationPriority != null)
        'translation_priority': translationPriority,
      if (enabled != null) 'enabled': enabled,
      if (isBuiltIn != null) 'is_built_in': isBuiltIn,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiProvidersCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? kind,
      Value<String>? baseUrl,
      Value<int>? transcriptionPriority,
      Value<int>? translationPriority,
      Value<bool>? enabled,
      Value<bool>? isBuiltIn,
      Value<BigInt>? createdAt,
      Value<int>? rowid}) {
    return AiProvidersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      baseUrl: baseUrl ?? this.baseUrl,
      transcriptionPriority:
          transcriptionPriority ?? this.transcriptionPriority,
      translationPriority: translationPriority ?? this.translationPriority,
      enabled: enabled ?? this.enabled,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (baseUrl.present) {
      map['base_url'] = Variable<String>(baseUrl.value);
    }
    if (transcriptionPriority.present) {
      map['transcription_priority'] =
          Variable<int>(transcriptionPriority.value);
    }
    if (translationPriority.present) {
      map['translation_priority'] = Variable<int>(translationPriority.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (isBuiltIn.present) {
      map['is_built_in'] = Variable<bool>(isBuiltIn.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<BigInt>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiProvidersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('baseUrl: $baseUrl, ')
          ..write('transcriptionPriority: $transcriptionPriority, ')
          ..write('translationPriority: $translationPriority, ')
          ..write('enabled: $enabled, ')
          ..write('isBuiltIn: $isBuiltIn, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ApiKeyEntriesTable extends ApiKeyEntries
    with TableInfo<$ApiKeyEntriesTable, ApiKeyEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiKeyEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _providerIdMeta =
      const VerificationMeta('providerId');
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
      'provider_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ai_providers (id) ON DELETE CASCADE'));
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _maskedKeyMeta =
      const VerificationMeta('maskedKey');
  @override
  late final GeneratedColumn<String> maskedKey = GeneratedColumn<String>(
      'masked_key', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _enabledMeta =
      const VerificationMeta('enabled');
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
      'enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unknown'));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastCheckedAtMeta =
      const VerificationMeta('lastCheckedAt');
  @override
  late final GeneratedColumn<BigInt> lastCheckedAt = GeneratedColumn<BigInt>(
      'last_checked_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  static const VerificationMeta _lastUsedAtMeta =
      const VerificationMeta('lastUsedAt');
  @override
  late final GeneratedColumn<BigInt> lastUsedAt = GeneratedColumn<BigInt>(
      'last_used_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<BigInt> createdAt = GeneratedColumn<BigInt>(
      'created_at', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        providerId,
        label,
        maskedKey,
        accountId,
        enabled,
        status,
        lastError,
        lastCheckedAt,
        lastUsedAt,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_key_entries';
  @override
  VerificationContext validateIntegrity(Insertable<ApiKeyEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
          _providerIdMeta,
          providerId.isAcceptableOrUnknown(
              data['provider_id']!, _providerIdMeta));
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    }
    if (data.containsKey('masked_key')) {
      context.handle(_maskedKeyMeta,
          maskedKey.isAcceptableOrUnknown(data['masked_key']!, _maskedKeyMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    }
    if (data.containsKey('enabled')) {
      context.handle(_enabledMeta,
          enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('last_checked_at')) {
      context.handle(
          _lastCheckedAtMeta,
          lastCheckedAt.isAcceptableOrUnknown(
              data['last_checked_at']!, _lastCheckedAtMeta));
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
          _lastUsedAtMeta,
          lastUsedAt.isAcceptableOrUnknown(
              data['last_used_at']!, _lastUsedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApiKeyEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiKeyEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      providerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider_id'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      maskedKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}masked_key'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id']),
      enabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}enabled'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      lastCheckedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}last_checked_at']),
      lastUsedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}last_used_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $ApiKeyEntriesTable createAlias(String alias) {
    return $ApiKeyEntriesTable(attachedDatabase, alias);
  }
}

class ApiKeyEntry extends DataClass implements Insertable<ApiKeyEntry> {
  final String id;
  final String providerId;
  final String label;
  final String maskedKey;
  final String? accountId;
  final bool enabled;
  final String status;
  final String? lastError;
  final BigInt? lastCheckedAt;
  final BigInt? lastUsedAt;
  final BigInt createdAt;
  const ApiKeyEntry(
      {required this.id,
      required this.providerId,
      required this.label,
      required this.maskedKey,
      this.accountId,
      required this.enabled,
      required this.status,
      this.lastError,
      this.lastCheckedAt,
      this.lastUsedAt,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['provider_id'] = Variable<String>(providerId);
    map['label'] = Variable<String>(label);
    map['masked_key'] = Variable<String>(maskedKey);
    if (!nullToAbsent || accountId != null) {
      map['account_id'] = Variable<String>(accountId);
    }
    map['enabled'] = Variable<bool>(enabled);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastCheckedAt != null) {
      map['last_checked_at'] = Variable<BigInt>(lastCheckedAt);
    }
    if (!nullToAbsent || lastUsedAt != null) {
      map['last_used_at'] = Variable<BigInt>(lastUsedAt);
    }
    map['created_at'] = Variable<BigInt>(createdAt);
    return map;
  }

  ApiKeyEntriesCompanion toCompanion(bool nullToAbsent) {
    return ApiKeyEntriesCompanion(
      id: Value(id),
      providerId: Value(providerId),
      label: Value(label),
      maskedKey: Value(maskedKey),
      accountId: accountId == null && nullToAbsent
          ? const Value.absent()
          : Value(accountId),
      enabled: Value(enabled),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastCheckedAt: lastCheckedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckedAt),
      lastUsedAt: lastUsedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastUsedAt),
      createdAt: Value(createdAt),
    );
  }

  factory ApiKeyEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiKeyEntry(
      id: serializer.fromJson<String>(json['id']),
      providerId: serializer.fromJson<String>(json['providerId']),
      label: serializer.fromJson<String>(json['label']),
      maskedKey: serializer.fromJson<String>(json['maskedKey']),
      accountId: serializer.fromJson<String?>(json['accountId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastCheckedAt: serializer.fromJson<BigInt?>(json['lastCheckedAt']),
      lastUsedAt: serializer.fromJson<BigInt?>(json['lastUsedAt']),
      createdAt: serializer.fromJson<BigInt>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'providerId': serializer.toJson<String>(providerId),
      'label': serializer.toJson<String>(label),
      'maskedKey': serializer.toJson<String>(maskedKey),
      'accountId': serializer.toJson<String?>(accountId),
      'enabled': serializer.toJson<bool>(enabled),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
      'lastCheckedAt': serializer.toJson<BigInt?>(lastCheckedAt),
      'lastUsedAt': serializer.toJson<BigInt?>(lastUsedAt),
      'createdAt': serializer.toJson<BigInt>(createdAt),
    };
  }

  ApiKeyEntry copyWith(
          {String? id,
          String? providerId,
          String? label,
          String? maskedKey,
          Value<String?> accountId = const Value.absent(),
          bool? enabled,
          String? status,
          Value<String?> lastError = const Value.absent(),
          Value<BigInt?> lastCheckedAt = const Value.absent(),
          Value<BigInt?> lastUsedAt = const Value.absent(),
          BigInt? createdAt}) =>
      ApiKeyEntry(
        id: id ?? this.id,
        providerId: providerId ?? this.providerId,
        label: label ?? this.label,
        maskedKey: maskedKey ?? this.maskedKey,
        accountId: accountId.present ? accountId.value : this.accountId,
        enabled: enabled ?? this.enabled,
        status: status ?? this.status,
        lastError: lastError.present ? lastError.value : this.lastError,
        lastCheckedAt:
            lastCheckedAt.present ? lastCheckedAt.value : this.lastCheckedAt,
        lastUsedAt: lastUsedAt.present ? lastUsedAt.value : this.lastUsedAt,
        createdAt: createdAt ?? this.createdAt,
      );
  ApiKeyEntry copyWithCompanion(ApiKeyEntriesCompanion data) {
    return ApiKeyEntry(
      id: data.id.present ? data.id.value : this.id,
      providerId:
          data.providerId.present ? data.providerId.value : this.providerId,
      label: data.label.present ? data.label.value : this.label,
      maskedKey: data.maskedKey.present ? data.maskedKey.value : this.maskedKey,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastCheckedAt: data.lastCheckedAt.present
          ? data.lastCheckedAt.value
          : this.lastCheckedAt,
      lastUsedAt:
          data.lastUsedAt.present ? data.lastUsedAt.value : this.lastUsedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiKeyEntry(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('label: $label, ')
          ..write('maskedKey: $maskedKey, ')
          ..write('accountId: $accountId, ')
          ..write('enabled: $enabled, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, providerId, label, maskedKey, accountId,
      enabled, status, lastError, lastCheckedAt, lastUsedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiKeyEntry &&
          other.id == this.id &&
          other.providerId == this.providerId &&
          other.label == this.label &&
          other.maskedKey == this.maskedKey &&
          other.accountId == this.accountId &&
          other.enabled == this.enabled &&
          other.status == this.status &&
          other.lastError == this.lastError &&
          other.lastCheckedAt == this.lastCheckedAt &&
          other.lastUsedAt == this.lastUsedAt &&
          other.createdAt == this.createdAt);
}

class ApiKeyEntriesCompanion extends UpdateCompanion<ApiKeyEntry> {
  final Value<String> id;
  final Value<String> providerId;
  final Value<String> label;
  final Value<String> maskedKey;
  final Value<String?> accountId;
  final Value<bool> enabled;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<BigInt?> lastCheckedAt;
  final Value<BigInt?> lastUsedAt;
  final Value<BigInt> createdAt;
  final Value<int> rowid;
  const ApiKeyEntriesCompanion({
    this.id = const Value.absent(),
    this.providerId = const Value.absent(),
    this.label = const Value.absent(),
    this.maskedKey = const Value.absent(),
    this.accountId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ApiKeyEntriesCompanion.insert({
    required String id,
    required String providerId,
    this.label = const Value.absent(),
    this.maskedKey = const Value.absent(),
    this.accountId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    required BigInt createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        providerId = Value(providerId),
        createdAt = Value(createdAt);
  static Insertable<ApiKeyEntry> custom({
    Expression<String>? id,
    Expression<String>? providerId,
    Expression<String>? label,
    Expression<String>? maskedKey,
    Expression<String>? accountId,
    Expression<bool>? enabled,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<BigInt>? lastCheckedAt,
    Expression<BigInt>? lastUsedAt,
    Expression<BigInt>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (providerId != null) 'provider_id': providerId,
      if (label != null) 'label': label,
      if (maskedKey != null) 'masked_key': maskedKey,
      if (accountId != null) 'account_id': accountId,
      if (enabled != null) 'enabled': enabled,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (lastCheckedAt != null) 'last_checked_at': lastCheckedAt,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ApiKeyEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? providerId,
      Value<String>? label,
      Value<String>? maskedKey,
      Value<String?>? accountId,
      Value<bool>? enabled,
      Value<String>? status,
      Value<String?>? lastError,
      Value<BigInt?>? lastCheckedAt,
      Value<BigInt?>? lastUsedAt,
      Value<BigInt>? createdAt,
      Value<int>? rowid}) {
    return ApiKeyEntriesCompanion(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      label: label ?? this.label,
      maskedKey: maskedKey ?? this.maskedKey,
      accountId: accountId ?? this.accountId,
      enabled: enabled ?? this.enabled,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (maskedKey.present) {
      map['masked_key'] = Variable<String>(maskedKey.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastCheckedAt.present) {
      map['last_checked_at'] = Variable<BigInt>(lastCheckedAt.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<BigInt>(lastUsedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<BigInt>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiKeyEntriesCompanion(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('label: $label, ')
          ..write('maskedKey: $maskedKey, ')
          ..write('accountId: $accountId, ')
          ..write('enabled: $enabled, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProviderModelsTable extends ProviderModels
    with TableInfo<$ProviderModelsTable, ProviderModelEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProviderModelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _providerIdMeta =
      const VerificationMeta('providerId');
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
      'provider_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES ai_providers (id) ON DELETE CASCADE'));
  static const VerificationMeta _modelIdMeta =
      const VerificationMeta('modelId');
  @override
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
      'model_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _modalityMeta =
      const VerificationMeta('modality');
  @override
  late final GeneratedColumn<String> modality = GeneratedColumn<String>(
      'modality', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _supportsTimestampsMeta =
      const VerificationMeta('supportsTimestamps');
  @override
  late final GeneratedColumn<bool> supportsTimestamps = GeneratedColumn<bool>(
      'supports_timestamps', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("supports_timestamps" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _enabledMeta =
      const VerificationMeta('enabled');
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
      'enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _healthStatusMeta =
      const VerificationMeta('healthStatus');
  @override
  late final GeneratedColumn<String> healthStatus = GeneratedColumn<String>(
      'health_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('unknown'));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastCheckedAtMeta =
      const VerificationMeta('lastCheckedAt');
  @override
  late final GeneratedColumn<BigInt> lastCheckedAt = GeneratedColumn<BigInt>(
      'last_checked_at', aliasedName, true,
      type: DriftSqlType.bigInt, requiredDuringInsert: false);
  static const VerificationMeta _rpmLimitMeta =
      const VerificationMeta('rpmLimit');
  @override
  late final GeneratedColumn<int> rpmLimit = GeneratedColumn<int>(
      'rpm_limit', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _tpmLimitMeta =
      const VerificationMeta('tpmLimit');
  @override
  late final GeneratedColumn<int> tpmLimit = GeneratedColumn<int>(
      'tpm_limit', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _rpdLimitMeta =
      const VerificationMeta('rpdLimit');
  @override
  late final GeneratedColumn<int> rpdLimit = GeneratedColumn<int>(
      'rpd_limit', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        providerId,
        modelId,
        displayName,
        modality,
        priority,
        supportsTimestamps,
        enabled,
        healthStatus,
        lastError,
        lastCheckedAt,
        rpmLimit,
        tpmLimit,
        rpdLimit
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'provider_models';
  @override
  VerificationContext validateIntegrity(Insertable<ProviderModelEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('provider_id')) {
      context.handle(
          _providerIdMeta,
          providerId.isAcceptableOrUnknown(
              data['provider_id']!, _providerIdMeta));
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    if (data.containsKey('model_id')) {
      context.handle(_modelIdMeta,
          modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta));
    } else if (isInserting) {
      context.missing(_modelIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('modality')) {
      context.handle(_modalityMeta,
          modality.isAcceptableOrUnknown(data['modality']!, _modalityMeta));
    } else if (isInserting) {
      context.missing(_modalityMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('supports_timestamps')) {
      context.handle(
          _supportsTimestampsMeta,
          supportsTimestamps.isAcceptableOrUnknown(
              data['supports_timestamps']!, _supportsTimestampsMeta));
    }
    if (data.containsKey('enabled')) {
      context.handle(_enabledMeta,
          enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta));
    }
    if (data.containsKey('health_status')) {
      context.handle(
          _healthStatusMeta,
          healthStatus.isAcceptableOrUnknown(
              data['health_status']!, _healthStatusMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('last_checked_at')) {
      context.handle(
          _lastCheckedAtMeta,
          lastCheckedAt.isAcceptableOrUnknown(
              data['last_checked_at']!, _lastCheckedAtMeta));
    }
    if (data.containsKey('rpm_limit')) {
      context.handle(_rpmLimitMeta,
          rpmLimit.isAcceptableOrUnknown(data['rpm_limit']!, _rpmLimitMeta));
    }
    if (data.containsKey('tpm_limit')) {
      context.handle(_tpmLimitMeta,
          tpmLimit.isAcceptableOrUnknown(data['tpm_limit']!, _tpmLimitMeta));
    }
    if (data.containsKey('rpd_limit')) {
      context.handle(_rpdLimitMeta,
          rpdLimit.isAcceptableOrUnknown(data['rpd_limit']!, _rpdLimitMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProviderModelEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProviderModelEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      providerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider_id'])!,
      modelId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      modality: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}modality'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      supportsTimestamps: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}supports_timestamps'])!,
      enabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}enabled'])!,
      healthStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}health_status'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      lastCheckedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}last_checked_at']),
      rpmLimit: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rpm_limit']),
      tpmLimit: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tpm_limit']),
      rpdLimit: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rpd_limit']),
    );
  }

  @override
  $ProviderModelsTable createAlias(String alias) {
    return $ProviderModelsTable(attachedDatabase, alias);
  }
}

class ProviderModelEntry extends DataClass
    implements Insertable<ProviderModelEntry> {
  final String id;
  final String providerId;
  final String modelId;
  final String displayName;
  final String modality;
  final int priority;
  final bool supportsTimestamps;
  final bool enabled;
  final String healthStatus;
  final String? lastError;
  final BigInt? lastCheckedAt;
  final int? rpmLimit;
  final int? tpmLimit;
  final int? rpdLimit;
  const ProviderModelEntry(
      {required this.id,
      required this.providerId,
      required this.modelId,
      required this.displayName,
      required this.modality,
      required this.priority,
      required this.supportsTimestamps,
      required this.enabled,
      required this.healthStatus,
      this.lastError,
      this.lastCheckedAt,
      this.rpmLimit,
      this.tpmLimit,
      this.rpdLimit});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['provider_id'] = Variable<String>(providerId);
    map['model_id'] = Variable<String>(modelId);
    map['display_name'] = Variable<String>(displayName);
    map['modality'] = Variable<String>(modality);
    map['priority'] = Variable<int>(priority);
    map['supports_timestamps'] = Variable<bool>(supportsTimestamps);
    map['enabled'] = Variable<bool>(enabled);
    map['health_status'] = Variable<String>(healthStatus);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastCheckedAt != null) {
      map['last_checked_at'] = Variable<BigInt>(lastCheckedAt);
    }
    if (!nullToAbsent || rpmLimit != null) {
      map['rpm_limit'] = Variable<int>(rpmLimit);
    }
    if (!nullToAbsent || tpmLimit != null) {
      map['tpm_limit'] = Variable<int>(tpmLimit);
    }
    if (!nullToAbsent || rpdLimit != null) {
      map['rpd_limit'] = Variable<int>(rpdLimit);
    }
    return map;
  }

  ProviderModelsCompanion toCompanion(bool nullToAbsent) {
    return ProviderModelsCompanion(
      id: Value(id),
      providerId: Value(providerId),
      modelId: Value(modelId),
      displayName: Value(displayName),
      modality: Value(modality),
      priority: Value(priority),
      supportsTimestamps: Value(supportsTimestamps),
      enabled: Value(enabled),
      healthStatus: Value(healthStatus),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastCheckedAt: lastCheckedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckedAt),
      rpmLimit: rpmLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(rpmLimit),
      tpmLimit: tpmLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(tpmLimit),
      rpdLimit: rpdLimit == null && nullToAbsent
          ? const Value.absent()
          : Value(rpdLimit),
    );
  }

  factory ProviderModelEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProviderModelEntry(
      id: serializer.fromJson<String>(json['id']),
      providerId: serializer.fromJson<String>(json['providerId']),
      modelId: serializer.fromJson<String>(json['modelId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      modality: serializer.fromJson<String>(json['modality']),
      priority: serializer.fromJson<int>(json['priority']),
      supportsTimestamps: serializer.fromJson<bool>(json['supportsTimestamps']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      healthStatus: serializer.fromJson<String>(json['healthStatus']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastCheckedAt: serializer.fromJson<BigInt?>(json['lastCheckedAt']),
      rpmLimit: serializer.fromJson<int?>(json['rpmLimit']),
      tpmLimit: serializer.fromJson<int?>(json['tpmLimit']),
      rpdLimit: serializer.fromJson<int?>(json['rpdLimit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'providerId': serializer.toJson<String>(providerId),
      'modelId': serializer.toJson<String>(modelId),
      'displayName': serializer.toJson<String>(displayName),
      'modality': serializer.toJson<String>(modality),
      'priority': serializer.toJson<int>(priority),
      'supportsTimestamps': serializer.toJson<bool>(supportsTimestamps),
      'enabled': serializer.toJson<bool>(enabled),
      'healthStatus': serializer.toJson<String>(healthStatus),
      'lastError': serializer.toJson<String?>(lastError),
      'lastCheckedAt': serializer.toJson<BigInt?>(lastCheckedAt),
      'rpmLimit': serializer.toJson<int?>(rpmLimit),
      'tpmLimit': serializer.toJson<int?>(tpmLimit),
      'rpdLimit': serializer.toJson<int?>(rpdLimit),
    };
  }

  ProviderModelEntry copyWith(
          {String? id,
          String? providerId,
          String? modelId,
          String? displayName,
          String? modality,
          int? priority,
          bool? supportsTimestamps,
          bool? enabled,
          String? healthStatus,
          Value<String?> lastError = const Value.absent(),
          Value<BigInt?> lastCheckedAt = const Value.absent(),
          Value<int?> rpmLimit = const Value.absent(),
          Value<int?> tpmLimit = const Value.absent(),
          Value<int?> rpdLimit = const Value.absent()}) =>
      ProviderModelEntry(
        id: id ?? this.id,
        providerId: providerId ?? this.providerId,
        modelId: modelId ?? this.modelId,
        displayName: displayName ?? this.displayName,
        modality: modality ?? this.modality,
        priority: priority ?? this.priority,
        supportsTimestamps: supportsTimestamps ?? this.supportsTimestamps,
        enabled: enabled ?? this.enabled,
        healthStatus: healthStatus ?? this.healthStatus,
        lastError: lastError.present ? lastError.value : this.lastError,
        lastCheckedAt:
            lastCheckedAt.present ? lastCheckedAt.value : this.lastCheckedAt,
        rpmLimit: rpmLimit.present ? rpmLimit.value : this.rpmLimit,
        tpmLimit: tpmLimit.present ? tpmLimit.value : this.tpmLimit,
        rpdLimit: rpdLimit.present ? rpdLimit.value : this.rpdLimit,
      );
  ProviderModelEntry copyWithCompanion(ProviderModelsCompanion data) {
    return ProviderModelEntry(
      id: data.id.present ? data.id.value : this.id,
      providerId:
          data.providerId.present ? data.providerId.value : this.providerId,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      modality: data.modality.present ? data.modality.value : this.modality,
      priority: data.priority.present ? data.priority.value : this.priority,
      supportsTimestamps: data.supportsTimestamps.present
          ? data.supportsTimestamps.value
          : this.supportsTimestamps,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      healthStatus: data.healthStatus.present
          ? data.healthStatus.value
          : this.healthStatus,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastCheckedAt: data.lastCheckedAt.present
          ? data.lastCheckedAt.value
          : this.lastCheckedAt,
      rpmLimit: data.rpmLimit.present ? data.rpmLimit.value : this.rpmLimit,
      tpmLimit: data.tpmLimit.present ? data.tpmLimit.value : this.tpmLimit,
      rpdLimit: data.rpdLimit.present ? data.rpdLimit.value : this.rpdLimit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProviderModelEntry(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('modelId: $modelId, ')
          ..write('displayName: $displayName, ')
          ..write('modality: $modality, ')
          ..write('priority: $priority, ')
          ..write('supportsTimestamps: $supportsTimestamps, ')
          ..write('enabled: $enabled, ')
          ..write('healthStatus: $healthStatus, ')
          ..write('lastError: $lastError, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('rpmLimit: $rpmLimit, ')
          ..write('tpmLimit: $tpmLimit, ')
          ..write('rpdLimit: $rpdLimit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      providerId,
      modelId,
      displayName,
      modality,
      priority,
      supportsTimestamps,
      enabled,
      healthStatus,
      lastError,
      lastCheckedAt,
      rpmLimit,
      tpmLimit,
      rpdLimit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProviderModelEntry &&
          other.id == this.id &&
          other.providerId == this.providerId &&
          other.modelId == this.modelId &&
          other.displayName == this.displayName &&
          other.modality == this.modality &&
          other.priority == this.priority &&
          other.supportsTimestamps == this.supportsTimestamps &&
          other.enabled == this.enabled &&
          other.healthStatus == this.healthStatus &&
          other.lastError == this.lastError &&
          other.lastCheckedAt == this.lastCheckedAt &&
          other.rpmLimit == this.rpmLimit &&
          other.tpmLimit == this.tpmLimit &&
          other.rpdLimit == this.rpdLimit);
}

class ProviderModelsCompanion extends UpdateCompanion<ProviderModelEntry> {
  final Value<String> id;
  final Value<String> providerId;
  final Value<String> modelId;
  final Value<String> displayName;
  final Value<String> modality;
  final Value<int> priority;
  final Value<bool> supportsTimestamps;
  final Value<bool> enabled;
  final Value<String> healthStatus;
  final Value<String?> lastError;
  final Value<BigInt?> lastCheckedAt;
  final Value<int?> rpmLimit;
  final Value<int?> tpmLimit;
  final Value<int?> rpdLimit;
  final Value<int> rowid;
  const ProviderModelsCompanion({
    this.id = const Value.absent(),
    this.providerId = const Value.absent(),
    this.modelId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.modality = const Value.absent(),
    this.priority = const Value.absent(),
    this.supportsTimestamps = const Value.absent(),
    this.enabled = const Value.absent(),
    this.healthStatus = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.rpmLimit = const Value.absent(),
    this.tpmLimit = const Value.absent(),
    this.rpdLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProviderModelsCompanion.insert({
    required String id,
    required String providerId,
    required String modelId,
    required String displayName,
    required String modality,
    this.priority = const Value.absent(),
    this.supportsTimestamps = const Value.absent(),
    this.enabled = const Value.absent(),
    this.healthStatus = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.rpmLimit = const Value.absent(),
    this.tpmLimit = const Value.absent(),
    this.rpdLimit = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        providerId = Value(providerId),
        modelId = Value(modelId),
        displayName = Value(displayName),
        modality = Value(modality);
  static Insertable<ProviderModelEntry> custom({
    Expression<String>? id,
    Expression<String>? providerId,
    Expression<String>? modelId,
    Expression<String>? displayName,
    Expression<String>? modality,
    Expression<int>? priority,
    Expression<bool>? supportsTimestamps,
    Expression<bool>? enabled,
    Expression<String>? healthStatus,
    Expression<String>? lastError,
    Expression<BigInt>? lastCheckedAt,
    Expression<int>? rpmLimit,
    Expression<int>? tpmLimit,
    Expression<int>? rpdLimit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (providerId != null) 'provider_id': providerId,
      if (modelId != null) 'model_id': modelId,
      if (displayName != null) 'display_name': displayName,
      if (modality != null) 'modality': modality,
      if (priority != null) 'priority': priority,
      if (supportsTimestamps != null) 'supports_timestamps': supportsTimestamps,
      if (enabled != null) 'enabled': enabled,
      if (healthStatus != null) 'health_status': healthStatus,
      if (lastError != null) 'last_error': lastError,
      if (lastCheckedAt != null) 'last_checked_at': lastCheckedAt,
      if (rpmLimit != null) 'rpm_limit': rpmLimit,
      if (tpmLimit != null) 'tpm_limit': tpmLimit,
      if (rpdLimit != null) 'rpd_limit': rpdLimit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProviderModelsCompanion copyWith(
      {Value<String>? id,
      Value<String>? providerId,
      Value<String>? modelId,
      Value<String>? displayName,
      Value<String>? modality,
      Value<int>? priority,
      Value<bool>? supportsTimestamps,
      Value<bool>? enabled,
      Value<String>? healthStatus,
      Value<String?>? lastError,
      Value<BigInt?>? lastCheckedAt,
      Value<int?>? rpmLimit,
      Value<int?>? tpmLimit,
      Value<int?>? rpdLimit,
      Value<int>? rowid}) {
    return ProviderModelsCompanion(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      modelId: modelId ?? this.modelId,
      displayName: displayName ?? this.displayName,
      modality: modality ?? this.modality,
      priority: priority ?? this.priority,
      supportsTimestamps: supportsTimestamps ?? this.supportsTimestamps,
      enabled: enabled ?? this.enabled,
      healthStatus: healthStatus ?? this.healthStatus,
      lastError: lastError ?? this.lastError,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
      rpmLimit: rpmLimit ?? this.rpmLimit,
      tpmLimit: tpmLimit ?? this.tpmLimit,
      rpdLimit: rpdLimit ?? this.rpdLimit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (modality.present) {
      map['modality'] = Variable<String>(modality.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (supportsTimestamps.present) {
      map['supports_timestamps'] = Variable<bool>(supportsTimestamps.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (healthStatus.present) {
      map['health_status'] = Variable<String>(healthStatus.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastCheckedAt.present) {
      map['last_checked_at'] = Variable<BigInt>(lastCheckedAt.value);
    }
    if (rpmLimit.present) {
      map['rpm_limit'] = Variable<int>(rpmLimit.value);
    }
    if (tpmLimit.present) {
      map['tpm_limit'] = Variable<int>(tpmLimit.value);
    }
    if (rpdLimit.present) {
      map['rpd_limit'] = Variable<int>(rpdLimit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProviderModelsCompanion(')
          ..write('id: $id, ')
          ..write('providerId: $providerId, ')
          ..write('modelId: $modelId, ')
          ..write('displayName: $displayName, ')
          ..write('modality: $modality, ')
          ..write('priority: $priority, ')
          ..write('supportsTimestamps: $supportsTimestamps, ')
          ..write('enabled: $enabled, ')
          ..write('healthStatus: $healthStatus, ')
          ..write('lastError: $lastError, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('rpmLimit: $rpmLimit, ')
          ..write('tpmLimit: $tpmLimit, ')
          ..write('rpdLimit: $rpdLimit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RateLimitCooldownsTable extends RateLimitCooldowns
    with TableInfo<$RateLimitCooldownsTable, RateLimitCooldownEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RateLimitCooldownsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _providerIdMeta =
      const VerificationMeta('providerId');
  @override
  late final GeneratedColumn<String> providerId = GeneratedColumn<String>(
      'provider_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _modelIdMeta =
      const VerificationMeta('modelId');
  @override
  late final GeneratedColumn<String> modelId = GeneratedColumn<String>(
      'model_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _keyIdMeta = const VerificationMeta('keyId');
  @override
  late final GeneratedColumn<String> keyId = GeneratedColumn<String>(
      'key_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMsMeta =
      const VerificationMeta('expiresAtMs');
  @override
  late final GeneratedColumn<BigInt> expiresAtMs = GeneratedColumn<BigInt>(
      'expires_at_ms', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _setAtMsMeta =
      const VerificationMeta('setAtMs');
  @override
  late final GeneratedColumn<BigInt> setAtMs = GeneratedColumn<BigInt>(
      'set_at_ms', aliasedName, false,
      type: DriftSqlType.bigInt, requiredDuringInsert: true);
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
      'source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('heuristic'));
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [providerId, modelId, keyId, expiresAtMs, setAtMs, source, reason];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rate_limit_cooldowns';
  @override
  VerificationContext validateIntegrity(
      Insertable<RateLimitCooldownEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('provider_id')) {
      context.handle(
          _providerIdMeta,
          providerId.isAcceptableOrUnknown(
              data['provider_id']!, _providerIdMeta));
    } else if (isInserting) {
      context.missing(_providerIdMeta);
    }
    if (data.containsKey('model_id')) {
      context.handle(_modelIdMeta,
          modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta));
    } else if (isInserting) {
      context.missing(_modelIdMeta);
    }
    if (data.containsKey('key_id')) {
      context.handle(
          _keyIdMeta, keyId.isAcceptableOrUnknown(data['key_id']!, _keyIdMeta));
    } else if (isInserting) {
      context.missing(_keyIdMeta);
    }
    if (data.containsKey('expires_at_ms')) {
      context.handle(
          _expiresAtMsMeta,
          expiresAtMs.isAcceptableOrUnknown(
              data['expires_at_ms']!, _expiresAtMsMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMsMeta);
    }
    if (data.containsKey('set_at_ms')) {
      context.handle(_setAtMsMeta,
          setAtMs.isAcceptableOrUnknown(data['set_at_ms']!, _setAtMsMeta));
    } else if (isInserting) {
      context.missing(_setAtMsMeta);
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta,
          source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {providerId, modelId, keyId};
  @override
  RateLimitCooldownEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RateLimitCooldownEntry(
      providerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider_id'])!,
      modelId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model_id'])!,
      keyId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key_id'])!,
      expiresAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}expires_at_ms'])!,
      setAtMs: attachedDatabase.typeMapping
          .read(DriftSqlType.bigInt, data['${effectivePrefix}set_at_ms'])!,
      source: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
    );
  }

  @override
  $RateLimitCooldownsTable createAlias(String alias) {
    return $RateLimitCooldownsTable(attachedDatabase, alias);
  }
}

class RateLimitCooldownEntry extends DataClass
    implements Insertable<RateLimitCooldownEntry> {
  final String providerId;
  final String modelId;
  final String keyId;
  final BigInt expiresAtMs;
  final BigInt setAtMs;
  final String source;
  final String? reason;
  const RateLimitCooldownEntry(
      {required this.providerId,
      required this.modelId,
      required this.keyId,
      required this.expiresAtMs,
      required this.setAtMs,
      required this.source,
      this.reason});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['provider_id'] = Variable<String>(providerId);
    map['model_id'] = Variable<String>(modelId);
    map['key_id'] = Variable<String>(keyId);
    map['expires_at_ms'] = Variable<BigInt>(expiresAtMs);
    map['set_at_ms'] = Variable<BigInt>(setAtMs);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    return map;
  }

  RateLimitCooldownsCompanion toCompanion(bool nullToAbsent) {
    return RateLimitCooldownsCompanion(
      providerId: Value(providerId),
      modelId: Value(modelId),
      keyId: Value(keyId),
      expiresAtMs: Value(expiresAtMs),
      setAtMs: Value(setAtMs),
      source: Value(source),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
    );
  }

  factory RateLimitCooldownEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RateLimitCooldownEntry(
      providerId: serializer.fromJson<String>(json['providerId']),
      modelId: serializer.fromJson<String>(json['modelId']),
      keyId: serializer.fromJson<String>(json['keyId']),
      expiresAtMs: serializer.fromJson<BigInt>(json['expiresAtMs']),
      setAtMs: serializer.fromJson<BigInt>(json['setAtMs']),
      source: serializer.fromJson<String>(json['source']),
      reason: serializer.fromJson<String?>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'providerId': serializer.toJson<String>(providerId),
      'modelId': serializer.toJson<String>(modelId),
      'keyId': serializer.toJson<String>(keyId),
      'expiresAtMs': serializer.toJson<BigInt>(expiresAtMs),
      'setAtMs': serializer.toJson<BigInt>(setAtMs),
      'source': serializer.toJson<String>(source),
      'reason': serializer.toJson<String?>(reason),
    };
  }

  RateLimitCooldownEntry copyWith(
          {String? providerId,
          String? modelId,
          String? keyId,
          BigInt? expiresAtMs,
          BigInt? setAtMs,
          String? source,
          Value<String?> reason = const Value.absent()}) =>
      RateLimitCooldownEntry(
        providerId: providerId ?? this.providerId,
        modelId: modelId ?? this.modelId,
        keyId: keyId ?? this.keyId,
        expiresAtMs: expiresAtMs ?? this.expiresAtMs,
        setAtMs: setAtMs ?? this.setAtMs,
        source: source ?? this.source,
        reason: reason.present ? reason.value : this.reason,
      );
  RateLimitCooldownEntry copyWithCompanion(RateLimitCooldownsCompanion data) {
    return RateLimitCooldownEntry(
      providerId:
          data.providerId.present ? data.providerId.value : this.providerId,
      modelId: data.modelId.present ? data.modelId.value : this.modelId,
      keyId: data.keyId.present ? data.keyId.value : this.keyId,
      expiresAtMs:
          data.expiresAtMs.present ? data.expiresAtMs.value : this.expiresAtMs,
      setAtMs: data.setAtMs.present ? data.setAtMs.value : this.setAtMs,
      source: data.source.present ? data.source.value : this.source,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RateLimitCooldownEntry(')
          ..write('providerId: $providerId, ')
          ..write('modelId: $modelId, ')
          ..write('keyId: $keyId, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('setAtMs: $setAtMs, ')
          ..write('source: $source, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      providerId, modelId, keyId, expiresAtMs, setAtMs, source, reason);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RateLimitCooldownEntry &&
          other.providerId == this.providerId &&
          other.modelId == this.modelId &&
          other.keyId == this.keyId &&
          other.expiresAtMs == this.expiresAtMs &&
          other.setAtMs == this.setAtMs &&
          other.source == this.source &&
          other.reason == this.reason);
}

class RateLimitCooldownsCompanion
    extends UpdateCompanion<RateLimitCooldownEntry> {
  final Value<String> providerId;
  final Value<String> modelId;
  final Value<String> keyId;
  final Value<BigInt> expiresAtMs;
  final Value<BigInt> setAtMs;
  final Value<String> source;
  final Value<String?> reason;
  final Value<int> rowid;
  const RateLimitCooldownsCompanion({
    this.providerId = const Value.absent(),
    this.modelId = const Value.absent(),
    this.keyId = const Value.absent(),
    this.expiresAtMs = const Value.absent(),
    this.setAtMs = const Value.absent(),
    this.source = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RateLimitCooldownsCompanion.insert({
    required String providerId,
    required String modelId,
    required String keyId,
    required BigInt expiresAtMs,
    required BigInt setAtMs,
    this.source = const Value.absent(),
    this.reason = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : providerId = Value(providerId),
        modelId = Value(modelId),
        keyId = Value(keyId),
        expiresAtMs = Value(expiresAtMs),
        setAtMs = Value(setAtMs);
  static Insertable<RateLimitCooldownEntry> custom({
    Expression<String>? providerId,
    Expression<String>? modelId,
    Expression<String>? keyId,
    Expression<BigInt>? expiresAtMs,
    Expression<BigInt>? setAtMs,
    Expression<String>? source,
    Expression<String>? reason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (providerId != null) 'provider_id': providerId,
      if (modelId != null) 'model_id': modelId,
      if (keyId != null) 'key_id': keyId,
      if (expiresAtMs != null) 'expires_at_ms': expiresAtMs,
      if (setAtMs != null) 'set_at_ms': setAtMs,
      if (source != null) 'source': source,
      if (reason != null) 'reason': reason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RateLimitCooldownsCompanion copyWith(
      {Value<String>? providerId,
      Value<String>? modelId,
      Value<String>? keyId,
      Value<BigInt>? expiresAtMs,
      Value<BigInt>? setAtMs,
      Value<String>? source,
      Value<String?>? reason,
      Value<int>? rowid}) {
    return RateLimitCooldownsCompanion(
      providerId: providerId ?? this.providerId,
      modelId: modelId ?? this.modelId,
      keyId: keyId ?? this.keyId,
      expiresAtMs: expiresAtMs ?? this.expiresAtMs,
      setAtMs: setAtMs ?? this.setAtMs,
      source: source ?? this.source,
      reason: reason ?? this.reason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (providerId.present) {
      map['provider_id'] = Variable<String>(providerId.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<String>(modelId.value);
    }
    if (keyId.present) {
      map['key_id'] = Variable<String>(keyId.value);
    }
    if (expiresAtMs.present) {
      map['expires_at_ms'] = Variable<BigInt>(expiresAtMs.value);
    }
    if (setAtMs.present) {
      map['set_at_ms'] = Variable<BigInt>(setAtMs.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RateLimitCooldownsCompanion(')
          ..write('providerId: $providerId, ')
          ..write('modelId: $modelId, ')
          ..write('keyId: $keyId, ')
          ..write('expiresAtMs: $expiresAtMs, ')
          ..write('setAtMs: $setAtMs, ')
          ..write('source: $source, ')
          ..write('reason: $reason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $JobsTable jobs = $JobsTable(this);
  late final $ChunksTable chunks = $ChunksTable(this);
  late final $TranscriptSegmentsTable transcriptSegments =
      $TranscriptSegmentsTable(this);
  late final $SubtitlesTable subtitles = $SubtitlesTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $AiProvidersTable aiProviders = $AiProvidersTable(this);
  late final $ApiKeyEntriesTable apiKeyEntries = $ApiKeyEntriesTable(this);
  late final $ProviderModelsTable providerModels = $ProviderModelsTable(this);
  late final $RateLimitCooldownsTable rateLimitCooldowns =
      $RateLimitCooldownsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        jobs,
        chunks,
        transcriptSegments,
        subtitles,
        syncQueue,
        aiProviders,
        apiKeyEntries,
        providerModels,
        rateLimitCooldowns
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('jobs',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('chunks', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('jobs',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('transcript_segments', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('chunks',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('transcript_segments', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('jobs',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('subtitles', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('subtitles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('sync_queue', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('ai_providers',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('api_key_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('ai_providers',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('provider_models', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$JobsTableCreateCompanionBuilder = JobsCompanion Function({
  required String id,
  required String videoFilePath,
  required String originalFilename,
  required BigInt fileSizeBytes,
  Value<double> durationSeconds,
  Value<int> audioStreamIndex,
  required String sourceLanguage,
  Value<String> targetLanguage,
  required String provider,
  required String translationModel,
  required String status,
  Value<int> currentChunkIndex,
  Value<int> totalChunks,
  Value<String?> errorMessage,
  Value<String?> cachedAudioPath,
  Value<String?> failedStage,
  Value<BigInt?> interruptedAt,
  required BigInt createdAt,
  required BigInt updatedAt,
  Value<int> rowid,
});
typedef $$JobsTableUpdateCompanionBuilder = JobsCompanion Function({
  Value<String> id,
  Value<String> videoFilePath,
  Value<String> originalFilename,
  Value<BigInt> fileSizeBytes,
  Value<double> durationSeconds,
  Value<int> audioStreamIndex,
  Value<String> sourceLanguage,
  Value<String> targetLanguage,
  Value<String> provider,
  Value<String> translationModel,
  Value<String> status,
  Value<int> currentChunkIndex,
  Value<int> totalChunks,
  Value<String?> errorMessage,
  Value<String?> cachedAudioPath,
  Value<String?> failedStage,
  Value<BigInt?> interruptedAt,
  Value<BigInt> createdAt,
  Value<BigInt> updatedAt,
  Value<int> rowid,
});

class $$JobsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $JobsTable,
    JobEntry,
    $$JobsTableFilterComposer,
    $$JobsTableOrderingComposer,
    $$JobsTableCreateCompanionBuilder,
    $$JobsTableUpdateCompanionBuilder> {
  $$JobsTableTableManager(_$AppDatabase db, $JobsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$JobsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$JobsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> videoFilePath = const Value.absent(),
            Value<String> originalFilename = const Value.absent(),
            Value<BigInt> fileSizeBytes = const Value.absent(),
            Value<double> durationSeconds = const Value.absent(),
            Value<int> audioStreamIndex = const Value.absent(),
            Value<String> sourceLanguage = const Value.absent(),
            Value<String> targetLanguage = const Value.absent(),
            Value<String> provider = const Value.absent(),
            Value<String> translationModel = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> currentChunkIndex = const Value.absent(),
            Value<int> totalChunks = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<String?> cachedAudioPath = const Value.absent(),
            Value<String?> failedStage = const Value.absent(),
            Value<BigInt?> interruptedAt = const Value.absent(),
            Value<BigInt> createdAt = const Value.absent(),
            Value<BigInt> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              JobsCompanion(
            id: id,
            videoFilePath: videoFilePath,
            originalFilename: originalFilename,
            fileSizeBytes: fileSizeBytes,
            durationSeconds: durationSeconds,
            audioStreamIndex: audioStreamIndex,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            provider: provider,
            translationModel: translationModel,
            status: status,
            currentChunkIndex: currentChunkIndex,
            totalChunks: totalChunks,
            errorMessage: errorMessage,
            cachedAudioPath: cachedAudioPath,
            failedStage: failedStage,
            interruptedAt: interruptedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String videoFilePath,
            required String originalFilename,
            required BigInt fileSizeBytes,
            Value<double> durationSeconds = const Value.absent(),
            Value<int> audioStreamIndex = const Value.absent(),
            required String sourceLanguage,
            Value<String> targetLanguage = const Value.absent(),
            required String provider,
            required String translationModel,
            required String status,
            Value<int> currentChunkIndex = const Value.absent(),
            Value<int> totalChunks = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<String?> cachedAudioPath = const Value.absent(),
            Value<String?> failedStage = const Value.absent(),
            Value<BigInt?> interruptedAt = const Value.absent(),
            required BigInt createdAt,
            required BigInt updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              JobsCompanion.insert(
            id: id,
            videoFilePath: videoFilePath,
            originalFilename: originalFilename,
            fileSizeBytes: fileSizeBytes,
            durationSeconds: durationSeconds,
            audioStreamIndex: audioStreamIndex,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            provider: provider,
            translationModel: translationModel,
            status: status,
            currentChunkIndex: currentChunkIndex,
            totalChunks: totalChunks,
            errorMessage: errorMessage,
            cachedAudioPath: cachedAudioPath,
            failedStage: failedStage,
            interruptedAt: interruptedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
        ));
}

class $$JobsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $JobsTable> {
  $$JobsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get videoFilePath => $state.composableBuilder(
      column: $state.table.videoFilePath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get originalFilename => $state.composableBuilder(
      column: $state.table.originalFilename,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get audioStreamIndex => $state.composableBuilder(
      column: $state.table.audioStreamIndex,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get sourceLanguage => $state.composableBuilder(
      column: $state.table.sourceLanguage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get targetLanguage => $state.composableBuilder(
      column: $state.table.targetLanguage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get provider => $state.composableBuilder(
      column: $state.table.provider,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get translationModel => $state.composableBuilder(
      column: $state.table.translationModel,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get currentChunkIndex => $state.composableBuilder(
      column: $state.table.currentChunkIndex,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get totalChunks => $state.composableBuilder(
      column: $state.table.totalChunks,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get errorMessage => $state.composableBuilder(
      column: $state.table.errorMessage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get cachedAudioPath => $state.composableBuilder(
      column: $state.table.cachedAudioPath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get failedStage => $state.composableBuilder(
      column: $state.table.failedStage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get interruptedAt => $state.composableBuilder(
      column: $state.table.interruptedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter chunksRefs(
      ComposableFilter Function($$ChunksTableFilterComposer f) f) {
    final $$ChunksTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.chunks,
        getReferencedColumn: (t) => t.jobId,
        builder: (joinBuilder, parentComposers) => $$ChunksTableFilterComposer(
            ComposerState(
                $state.db, $state.db.chunks, joinBuilder, parentComposers)));
    return f(composer);
  }

  ComposableFilter transcriptSegmentsRefs(
      ComposableFilter Function($$TranscriptSegmentsTableFilterComposer f) f) {
    final $$TranscriptSegmentsTableFilterComposer composer = $state
        .composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $state.db.transcriptSegments,
            getReferencedColumn: (t) => t.jobId,
            builder: (joinBuilder, parentComposers) =>
                $$TranscriptSegmentsTableFilterComposer(ComposerState(
                    $state.db,
                    $state.db.transcriptSegments,
                    joinBuilder,
                    parentComposers)));
    return f(composer);
  }

  ComposableFilter subtitlesRefs(
      ComposableFilter Function($$SubtitlesTableFilterComposer f) f) {
    final $$SubtitlesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.subtitles,
        getReferencedColumn: (t) => t.jobId,
        builder: (joinBuilder, parentComposers) =>
            $$SubtitlesTableFilterComposer(ComposerState(
                $state.db, $state.db.subtitles, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$JobsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $JobsTable> {
  $$JobsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get videoFilePath => $state.composableBuilder(
      column: $state.table.videoFilePath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get originalFilename => $state.composableBuilder(
      column: $state.table.originalFilename,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get audioStreamIndex => $state.composableBuilder(
      column: $state.table.audioStreamIndex,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get sourceLanguage => $state.composableBuilder(
      column: $state.table.sourceLanguage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get targetLanguage => $state.composableBuilder(
      column: $state.table.targetLanguage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get provider => $state.composableBuilder(
      column: $state.table.provider,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get translationModel => $state.composableBuilder(
      column: $state.table.translationModel,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get currentChunkIndex => $state.composableBuilder(
      column: $state.table.currentChunkIndex,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get totalChunks => $state.composableBuilder(
      column: $state.table.totalChunks,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get errorMessage => $state.composableBuilder(
      column: $state.table.errorMessage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get cachedAudioPath => $state.composableBuilder(
      column: $state.table.cachedAudioPath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get failedStage => $state.composableBuilder(
      column: $state.table.failedStage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get interruptedAt => $state.composableBuilder(
      column: $state.table.interruptedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$ChunksTableCreateCompanionBuilder = ChunksCompanion Function({
  required String id,
  required String jobId,
  required int chunkIndex,
  required double startSeconds,
  required double endSeconds,
  required double durationSeconds,
  required String audioFilePath,
  required BigInt fileSizeBytes,
  required String status,
  Value<int> attempts,
  Value<String?> errorMessage,
  required BigInt createdAt,
  Value<BigInt?> completedAt,
  Value<int> rowid,
});
typedef $$ChunksTableUpdateCompanionBuilder = ChunksCompanion Function({
  Value<String> id,
  Value<String> jobId,
  Value<int> chunkIndex,
  Value<double> startSeconds,
  Value<double> endSeconds,
  Value<double> durationSeconds,
  Value<String> audioFilePath,
  Value<BigInt> fileSizeBytes,
  Value<String> status,
  Value<int> attempts,
  Value<String?> errorMessage,
  Value<BigInt> createdAt,
  Value<BigInt?> completedAt,
  Value<int> rowid,
});

class $$ChunksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ChunksTable,
    ChunkEntry,
    $$ChunksTableFilterComposer,
    $$ChunksTableOrderingComposer,
    $$ChunksTableCreateCompanionBuilder,
    $$ChunksTableUpdateCompanionBuilder> {
  $$ChunksTableTableManager(_$AppDatabase db, $ChunksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ChunksTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ChunksTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> jobId = const Value.absent(),
            Value<int> chunkIndex = const Value.absent(),
            Value<double> startSeconds = const Value.absent(),
            Value<double> endSeconds = const Value.absent(),
            Value<double> durationSeconds = const Value.absent(),
            Value<String> audioFilePath = const Value.absent(),
            Value<BigInt> fileSizeBytes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<BigInt> createdAt = const Value.absent(),
            Value<BigInt?> completedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChunksCompanion(
            id: id,
            jobId: jobId,
            chunkIndex: chunkIndex,
            startSeconds: startSeconds,
            endSeconds: endSeconds,
            durationSeconds: durationSeconds,
            audioFilePath: audioFilePath,
            fileSizeBytes: fileSizeBytes,
            status: status,
            attempts: attempts,
            errorMessage: errorMessage,
            createdAt: createdAt,
            completedAt: completedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String jobId,
            required int chunkIndex,
            required double startSeconds,
            required double endSeconds,
            required double durationSeconds,
            required String audioFilePath,
            required BigInt fileSizeBytes,
            required String status,
            Value<int> attempts = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            required BigInt createdAt,
            Value<BigInt?> completedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChunksCompanion.insert(
            id: id,
            jobId: jobId,
            chunkIndex: chunkIndex,
            startSeconds: startSeconds,
            endSeconds: endSeconds,
            durationSeconds: durationSeconds,
            audioFilePath: audioFilePath,
            fileSizeBytes: fileSizeBytes,
            status: status,
            attempts: attempts,
            errorMessage: errorMessage,
            createdAt: createdAt,
            completedAt: completedAt,
            rowid: rowid,
          ),
        ));
}

class $$ChunksTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ChunksTable> {
  $$ChunksTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get chunkIndex => $state.composableBuilder(
      column: $state.table.chunkIndex,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get startSeconds => $state.composableBuilder(
      column: $state.table.startSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get endSeconds => $state.composableBuilder(
      column: $state.table.endSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get audioFilePath => $state.composableBuilder(
      column: $state.table.audioFilePath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get attempts => $state.composableBuilder(
      column: $state.table.attempts,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get errorMessage => $state.composableBuilder(
      column: $state.table.errorMessage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get completedAt => $state.composableBuilder(
      column: $state.table.completedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableFilterComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }

  ComposableFilter transcriptSegmentsRefs(
      ComposableFilter Function($$TranscriptSegmentsTableFilterComposer f) f) {
    final $$TranscriptSegmentsTableFilterComposer composer = $state
        .composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $state.db.transcriptSegments,
            getReferencedColumn: (t) => t.chunkId,
            builder: (joinBuilder, parentComposers) =>
                $$TranscriptSegmentsTableFilterComposer(ComposerState(
                    $state.db,
                    $state.db.transcriptSegments,
                    joinBuilder,
                    parentComposers)));
    return f(composer);
  }
}

class $$ChunksTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ChunksTable> {
  $$ChunksTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get chunkIndex => $state.composableBuilder(
      column: $state.table.chunkIndex,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get startSeconds => $state.composableBuilder(
      column: $state.table.startSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get endSeconds => $state.composableBuilder(
      column: $state.table.endSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get audioFilePath => $state.composableBuilder(
      column: $state.table.audioFilePath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get attempts => $state.composableBuilder(
      column: $state.table.attempts,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get errorMessage => $state.composableBuilder(
      column: $state.table.errorMessage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get completedAt => $state.composableBuilder(
      column: $state.table.completedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableOrderingComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$TranscriptSegmentsTableCreateCompanionBuilder
    = TranscriptSegmentsCompanion Function({
  Value<int> id,
  required String jobId,
  required String chunkId,
  required int segmentIndex,
  required double startSeconds,
  required double endSeconds,
  required String sourceText,
  Value<String?> translatedText,
  Value<String?> speakerTag,
  Value<bool> isTranslated,
});
typedef $$TranscriptSegmentsTableUpdateCompanionBuilder
    = TranscriptSegmentsCompanion Function({
  Value<int> id,
  Value<String> jobId,
  Value<String> chunkId,
  Value<int> segmentIndex,
  Value<double> startSeconds,
  Value<double> endSeconds,
  Value<String> sourceText,
  Value<String?> translatedText,
  Value<String?> speakerTag,
  Value<bool> isTranslated,
});

class $$TranscriptSegmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TranscriptSegmentsTable,
    TranscriptSegmentEntry,
    $$TranscriptSegmentsTableFilterComposer,
    $$TranscriptSegmentsTableOrderingComposer,
    $$TranscriptSegmentsTableCreateCompanionBuilder,
    $$TranscriptSegmentsTableUpdateCompanionBuilder> {
  $$TranscriptSegmentsTableTableManager(
      _$AppDatabase db, $TranscriptSegmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$TranscriptSegmentsTableFilterComposer(ComposerState(db, table)),
          orderingComposer: $$TranscriptSegmentsTableOrderingComposer(
              ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> jobId = const Value.absent(),
            Value<String> chunkId = const Value.absent(),
            Value<int> segmentIndex = const Value.absent(),
            Value<double> startSeconds = const Value.absent(),
            Value<double> endSeconds = const Value.absent(),
            Value<String> sourceText = const Value.absent(),
            Value<String?> translatedText = const Value.absent(),
            Value<String?> speakerTag = const Value.absent(),
            Value<bool> isTranslated = const Value.absent(),
          }) =>
              TranscriptSegmentsCompanion(
            id: id,
            jobId: jobId,
            chunkId: chunkId,
            segmentIndex: segmentIndex,
            startSeconds: startSeconds,
            endSeconds: endSeconds,
            sourceText: sourceText,
            translatedText: translatedText,
            speakerTag: speakerTag,
            isTranslated: isTranslated,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String jobId,
            required String chunkId,
            required int segmentIndex,
            required double startSeconds,
            required double endSeconds,
            required String sourceText,
            Value<String?> translatedText = const Value.absent(),
            Value<String?> speakerTag = const Value.absent(),
            Value<bool> isTranslated = const Value.absent(),
          }) =>
              TranscriptSegmentsCompanion.insert(
            id: id,
            jobId: jobId,
            chunkId: chunkId,
            segmentIndex: segmentIndex,
            startSeconds: startSeconds,
            endSeconds: endSeconds,
            sourceText: sourceText,
            translatedText: translatedText,
            speakerTag: speakerTag,
            isTranslated: isTranslated,
          ),
        ));
}

class $$TranscriptSegmentsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $TranscriptSegmentsTable> {
  $$TranscriptSegmentsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get segmentIndex => $state.composableBuilder(
      column: $state.table.segmentIndex,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get startSeconds => $state.composableBuilder(
      column: $state.table.startSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get endSeconds => $state.composableBuilder(
      column: $state.table.endSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get sourceText => $state.composableBuilder(
      column: $state.table.sourceText,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get translatedText => $state.composableBuilder(
      column: $state.table.translatedText,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get speakerTag => $state.composableBuilder(
      column: $state.table.speakerTag,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isTranslated => $state.composableBuilder(
      column: $state.table.isTranslated,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableFilterComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }

  $$ChunksTableFilterComposer get chunkId {
    final $$ChunksTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.chunkId,
        referencedTable: $state.db.chunks,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$ChunksTableFilterComposer(
            ComposerState(
                $state.db, $state.db.chunks, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$TranscriptSegmentsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $TranscriptSegmentsTable> {
  $$TranscriptSegmentsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get segmentIndex => $state.composableBuilder(
      column: $state.table.segmentIndex,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get startSeconds => $state.composableBuilder(
      column: $state.table.startSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get endSeconds => $state.composableBuilder(
      column: $state.table.endSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get sourceText => $state.composableBuilder(
      column: $state.table.sourceText,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get translatedText => $state.composableBuilder(
      column: $state.table.translatedText,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get speakerTag => $state.composableBuilder(
      column: $state.table.speakerTag,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isTranslated => $state.composableBuilder(
      column: $state.table.isTranslated,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableOrderingComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }

  $$ChunksTableOrderingComposer get chunkId {
    final $$ChunksTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.chunkId,
        referencedTable: $state.db.chunks,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$ChunksTableOrderingComposer(ComposerState(
                $state.db, $state.db.chunks, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$SubtitlesTableCreateCompanionBuilder = SubtitlesCompanion Function({
  required String id,
  Value<String?> jobId,
  Value<String?> userId,
  required String title,
  required String originalFilename,
  required String sourceLanguage,
  Value<String> targetLanguage,
  required double durationSeconds,
  required String providerUsed,
  Value<String?> translationModel,
  required int cueCount,
  required BigInt fileSizeBytes,
  required String localSrtPath,
  Value<String?> localVttPath,
  Value<String?> storagePath,
  Value<String?> storagePathVtt,
  Value<bool> isDirty,
  Value<bool> isDeleted,
  Value<BigInt?> cloudSyncedAt,
  required BigInt createdAt,
  required BigInt updatedAt,
  Value<int> rowid,
});
typedef $$SubtitlesTableUpdateCompanionBuilder = SubtitlesCompanion Function({
  Value<String> id,
  Value<String?> jobId,
  Value<String?> userId,
  Value<String> title,
  Value<String> originalFilename,
  Value<String> sourceLanguage,
  Value<String> targetLanguage,
  Value<double> durationSeconds,
  Value<String> providerUsed,
  Value<String?> translationModel,
  Value<int> cueCount,
  Value<BigInt> fileSizeBytes,
  Value<String> localSrtPath,
  Value<String?> localVttPath,
  Value<String?> storagePath,
  Value<String?> storagePathVtt,
  Value<bool> isDirty,
  Value<bool> isDeleted,
  Value<BigInt?> cloudSyncedAt,
  Value<BigInt> createdAt,
  Value<BigInt> updatedAt,
  Value<int> rowid,
});

class $$SubtitlesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubtitlesTable,
    SubtitleEntry,
    $$SubtitlesTableFilterComposer,
    $$SubtitlesTableOrderingComposer,
    $$SubtitlesTableCreateCompanionBuilder,
    $$SubtitlesTableUpdateCompanionBuilder> {
  $$SubtitlesTableTableManager(_$AppDatabase db, $SubtitlesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SubtitlesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SubtitlesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> jobId = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> originalFilename = const Value.absent(),
            Value<String> sourceLanguage = const Value.absent(),
            Value<String> targetLanguage = const Value.absent(),
            Value<double> durationSeconds = const Value.absent(),
            Value<String> providerUsed = const Value.absent(),
            Value<String?> translationModel = const Value.absent(),
            Value<int> cueCount = const Value.absent(),
            Value<BigInt> fileSizeBytes = const Value.absent(),
            Value<String> localSrtPath = const Value.absent(),
            Value<String?> localVttPath = const Value.absent(),
            Value<String?> storagePath = const Value.absent(),
            Value<String?> storagePathVtt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<BigInt?> cloudSyncedAt = const Value.absent(),
            Value<BigInt> createdAt = const Value.absent(),
            Value<BigInt> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SubtitlesCompanion(
            id: id,
            jobId: jobId,
            userId: userId,
            title: title,
            originalFilename: originalFilename,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            durationSeconds: durationSeconds,
            providerUsed: providerUsed,
            translationModel: translationModel,
            cueCount: cueCount,
            fileSizeBytes: fileSizeBytes,
            localSrtPath: localSrtPath,
            localVttPath: localVttPath,
            storagePath: storagePath,
            storagePathVtt: storagePathVtt,
            isDirty: isDirty,
            isDeleted: isDeleted,
            cloudSyncedAt: cloudSyncedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> jobId = const Value.absent(),
            Value<String?> userId = const Value.absent(),
            required String title,
            required String originalFilename,
            required String sourceLanguage,
            Value<String> targetLanguage = const Value.absent(),
            required double durationSeconds,
            required String providerUsed,
            Value<String?> translationModel = const Value.absent(),
            required int cueCount,
            required BigInt fileSizeBytes,
            required String localSrtPath,
            Value<String?> localVttPath = const Value.absent(),
            Value<String?> storagePath = const Value.absent(),
            Value<String?> storagePathVtt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<BigInt?> cloudSyncedAt = const Value.absent(),
            required BigInt createdAt,
            required BigInt updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SubtitlesCompanion.insert(
            id: id,
            jobId: jobId,
            userId: userId,
            title: title,
            originalFilename: originalFilename,
            sourceLanguage: sourceLanguage,
            targetLanguage: targetLanguage,
            durationSeconds: durationSeconds,
            providerUsed: providerUsed,
            translationModel: translationModel,
            cueCount: cueCount,
            fileSizeBytes: fileSizeBytes,
            localSrtPath: localSrtPath,
            localVttPath: localVttPath,
            storagePath: storagePath,
            storagePathVtt: storagePathVtt,
            isDirty: isDirty,
            isDeleted: isDeleted,
            cloudSyncedAt: cloudSyncedAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
        ));
}

class $$SubtitlesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SubtitlesTable> {
  $$SubtitlesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get userId => $state.composableBuilder(
      column: $state.table.userId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get originalFilename => $state.composableBuilder(
      column: $state.table.originalFilename,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get sourceLanguage => $state.composableBuilder(
      column: $state.table.sourceLanguage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get targetLanguage => $state.composableBuilder(
      column: $state.table.targetLanguage,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get providerUsed => $state.composableBuilder(
      column: $state.table.providerUsed,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get translationModel => $state.composableBuilder(
      column: $state.table.translationModel,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get cueCount => $state.composableBuilder(
      column: $state.table.cueCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get localSrtPath => $state.composableBuilder(
      column: $state.table.localSrtPath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get localVttPath => $state.composableBuilder(
      column: $state.table.localVttPath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get storagePath => $state.composableBuilder(
      column: $state.table.storagePath,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get storagePathVtt => $state.composableBuilder(
      column: $state.table.storagePathVtt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isDirty => $state.composableBuilder(
      column: $state.table.isDirty,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isDeleted => $state.composableBuilder(
      column: $state.table.isDeleted,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get cloudSyncedAt => $state.composableBuilder(
      column: $state.table.cloudSyncedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$JobsTableFilterComposer get jobId {
    final $$JobsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableFilterComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }

  ComposableFilter syncQueueRefs(
      ComposableFilter Function($$SyncQueueTableFilterComposer f) f) {
    final $$SyncQueueTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.syncQueue,
        getReferencedColumn: (t) => t.subtitleId,
        builder: (joinBuilder, parentComposers) =>
            $$SyncQueueTableFilterComposer(ComposerState(
                $state.db, $state.db.syncQueue, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$SubtitlesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SubtitlesTable> {
  $$SubtitlesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get userId => $state.composableBuilder(
      column: $state.table.userId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get originalFilename => $state.composableBuilder(
      column: $state.table.originalFilename,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get sourceLanguage => $state.composableBuilder(
      column: $state.table.sourceLanguage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get targetLanguage => $state.composableBuilder(
      column: $state.table.targetLanguage,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<double> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get providerUsed => $state.composableBuilder(
      column: $state.table.providerUsed,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get translationModel => $state.composableBuilder(
      column: $state.table.translationModel,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get cueCount => $state.composableBuilder(
      column: $state.table.cueCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get fileSizeBytes => $state.composableBuilder(
      column: $state.table.fileSizeBytes,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get localSrtPath => $state.composableBuilder(
      column: $state.table.localSrtPath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get localVttPath => $state.composableBuilder(
      column: $state.table.localVttPath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get storagePath => $state.composableBuilder(
      column: $state.table.storagePath,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get storagePathVtt => $state.composableBuilder(
      column: $state.table.storagePathVtt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isDirty => $state.composableBuilder(
      column: $state.table.isDirty,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isDeleted => $state.composableBuilder(
      column: $state.table.isDeleted,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get cloudSyncedAt => $state.composableBuilder(
      column: $state.table.cloudSyncedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get updatedAt => $state.composableBuilder(
      column: $state.table.updatedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$JobsTableOrderingComposer get jobId {
    final $$JobsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.jobId,
        referencedTable: $state.db.jobs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) => $$JobsTableOrderingComposer(
            ComposerState(
                $state.db, $state.db.jobs, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$SyncQueueTableCreateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  required String subtitleId,
  required String operation,
  Value<int> attempts,
  Value<String?> lastError,
  required BigInt enqueuedAt,
});
typedef $$SyncQueueTableUpdateCompanionBuilder = SyncQueueCompanion Function({
  Value<int> id,
  Value<String> subtitleId,
  Value<String> operation,
  Value<int> attempts,
  Value<String?> lastError,
  Value<BigInt> enqueuedAt,
});

class $$SyncQueueTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueTable,
    SyncQueueEntry,
    $$SyncQueueTableFilterComposer,
    $$SyncQueueTableOrderingComposer,
    $$SyncQueueTableCreateCompanionBuilder,
    $$SyncQueueTableUpdateCompanionBuilder> {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SyncQueueTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SyncQueueTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> subtitleId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<BigInt> enqueuedAt = const Value.absent(),
          }) =>
              SyncQueueCompanion(
            id: id,
            subtitleId: subtitleId,
            operation: operation,
            attempts: attempts,
            lastError: lastError,
            enqueuedAt: enqueuedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String subtitleId,
            required String operation,
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required BigInt enqueuedAt,
          }) =>
              SyncQueueCompanion.insert(
            id: id,
            subtitleId: subtitleId,
            operation: operation,
            attempts: attempts,
            lastError: lastError,
            enqueuedAt: enqueuedAt,
          ),
        ));
}

class $$SyncQueueTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get operation => $state.composableBuilder(
      column: $state.table.operation,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get attempts => $state.composableBuilder(
      column: $state.table.attempts,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get enqueuedAt => $state.composableBuilder(
      column: $state.table.enqueuedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$SubtitlesTableFilterComposer get subtitleId {
    final $$SubtitlesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subtitleId,
        referencedTable: $state.db.subtitles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubtitlesTableFilterComposer(ComposerState(
                $state.db, $state.db.subtitles, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$SyncQueueTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get operation => $state.composableBuilder(
      column: $state.table.operation,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get attempts => $state.composableBuilder(
      column: $state.table.attempts,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get enqueuedAt => $state.composableBuilder(
      column: $state.table.enqueuedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$SubtitlesTableOrderingComposer get subtitleId {
    final $$SubtitlesTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subtitleId,
        referencedTable: $state.db.subtitles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubtitlesTableOrderingComposer(ComposerState(
                $state.db, $state.db.subtitles, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$AiProvidersTableCreateCompanionBuilder = AiProvidersCompanion
    Function({
  required String id,
  required String name,
  required String kind,
  required String baseUrl,
  Value<int> transcriptionPriority,
  Value<int> translationPriority,
  Value<bool> enabled,
  Value<bool> isBuiltIn,
  required BigInt createdAt,
  Value<int> rowid,
});
typedef $$AiProvidersTableUpdateCompanionBuilder = AiProvidersCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String> kind,
  Value<String> baseUrl,
  Value<int> transcriptionPriority,
  Value<int> translationPriority,
  Value<bool> enabled,
  Value<bool> isBuiltIn,
  Value<BigInt> createdAt,
  Value<int> rowid,
});

class $$AiProvidersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AiProvidersTable,
    AiProviderEntry,
    $$AiProvidersTableFilterComposer,
    $$AiProvidersTableOrderingComposer,
    $$AiProvidersTableCreateCompanionBuilder,
    $$AiProvidersTableUpdateCompanionBuilder> {
  $$AiProvidersTableTableManager(_$AppDatabase db, $AiProvidersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$AiProvidersTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$AiProvidersTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> baseUrl = const Value.absent(),
            Value<int> transcriptionPriority = const Value.absent(),
            Value<int> translationPriority = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<bool> isBuiltIn = const Value.absent(),
            Value<BigInt> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AiProvidersCompanion(
            id: id,
            name: name,
            kind: kind,
            baseUrl: baseUrl,
            transcriptionPriority: transcriptionPriority,
            translationPriority: translationPriority,
            enabled: enabled,
            isBuiltIn: isBuiltIn,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String kind,
            required String baseUrl,
            Value<int> transcriptionPriority = const Value.absent(),
            Value<int> translationPriority = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<bool> isBuiltIn = const Value.absent(),
            required BigInt createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AiProvidersCompanion.insert(
            id: id,
            name: name,
            kind: kind,
            baseUrl: baseUrl,
            transcriptionPriority: transcriptionPriority,
            translationPriority: translationPriority,
            enabled: enabled,
            isBuiltIn: isBuiltIn,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$AiProvidersTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AiProvidersTable> {
  $$AiProvidersTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get kind => $state.composableBuilder(
      column: $state.table.kind,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get baseUrl => $state.composableBuilder(
      column: $state.table.baseUrl,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get transcriptionPriority => $state.composableBuilder(
      column: $state.table.transcriptionPriority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get translationPriority => $state.composableBuilder(
      column: $state.table.translationPriority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isBuiltIn => $state.composableBuilder(
      column: $state.table.isBuiltIn,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter apiKeyEntriesRefs(
      ComposableFilter Function($$ApiKeyEntriesTableFilterComposer f) f) {
    final $$ApiKeyEntriesTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.apiKeyEntries,
        getReferencedColumn: (t) => t.providerId,
        builder: (joinBuilder, parentComposers) =>
            $$ApiKeyEntriesTableFilterComposer(ComposerState($state.db,
                $state.db.apiKeyEntries, joinBuilder, parentComposers)));
    return f(composer);
  }

  ComposableFilter providerModelsRefs(
      ComposableFilter Function($$ProviderModelsTableFilterComposer f) f) {
    final $$ProviderModelsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.providerModels,
        getReferencedColumn: (t) => t.providerId,
        builder: (joinBuilder, parentComposers) =>
            $$ProviderModelsTableFilterComposer(ComposerState($state.db,
                $state.db.providerModels, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$AiProvidersTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AiProvidersTable> {
  $$AiProvidersTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get name => $state.composableBuilder(
      column: $state.table.name,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get kind => $state.composableBuilder(
      column: $state.table.kind,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get baseUrl => $state.composableBuilder(
      column: $state.table.baseUrl,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get transcriptionPriority => $state.composableBuilder(
      column: $state.table.transcriptionPriority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get translationPriority => $state.composableBuilder(
      column: $state.table.translationPriority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isBuiltIn => $state.composableBuilder(
      column: $state.table.isBuiltIn,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$ApiKeyEntriesTableCreateCompanionBuilder = ApiKeyEntriesCompanion
    Function({
  required String id,
  required String providerId,
  Value<String> label,
  Value<String> maskedKey,
  Value<String?> accountId,
  Value<bool> enabled,
  Value<String> status,
  Value<String?> lastError,
  Value<BigInt?> lastCheckedAt,
  Value<BigInt?> lastUsedAt,
  required BigInt createdAt,
  Value<int> rowid,
});
typedef $$ApiKeyEntriesTableUpdateCompanionBuilder = ApiKeyEntriesCompanion
    Function({
  Value<String> id,
  Value<String> providerId,
  Value<String> label,
  Value<String> maskedKey,
  Value<String?> accountId,
  Value<bool> enabled,
  Value<String> status,
  Value<String?> lastError,
  Value<BigInt?> lastCheckedAt,
  Value<BigInt?> lastUsedAt,
  Value<BigInt> createdAt,
  Value<int> rowid,
});

class $$ApiKeyEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ApiKeyEntriesTable,
    ApiKeyEntry,
    $$ApiKeyEntriesTableFilterComposer,
    $$ApiKeyEntriesTableOrderingComposer,
    $$ApiKeyEntriesTableCreateCompanionBuilder,
    $$ApiKeyEntriesTableUpdateCompanionBuilder> {
  $$ApiKeyEntriesTableTableManager(_$AppDatabase db, $ApiKeyEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ApiKeyEntriesTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ApiKeyEntriesTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> providerId = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<String> maskedKey = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<BigInt?> lastCheckedAt = const Value.absent(),
            Value<BigInt?> lastUsedAt = const Value.absent(),
            Value<BigInt> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiKeyEntriesCompanion(
            id: id,
            providerId: providerId,
            label: label,
            maskedKey: maskedKey,
            accountId: accountId,
            enabled: enabled,
            status: status,
            lastError: lastError,
            lastCheckedAt: lastCheckedAt,
            lastUsedAt: lastUsedAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String providerId,
            Value<String> label = const Value.absent(),
            Value<String> maskedKey = const Value.absent(),
            Value<String?> accountId = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<BigInt?> lastCheckedAt = const Value.absent(),
            Value<BigInt?> lastUsedAt = const Value.absent(),
            required BigInt createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ApiKeyEntriesCompanion.insert(
            id: id,
            providerId: providerId,
            label: label,
            maskedKey: maskedKey,
            accountId: accountId,
            enabled: enabled,
            status: status,
            lastError: lastError,
            lastCheckedAt: lastCheckedAt,
            lastUsedAt: lastUsedAt,
            createdAt: createdAt,
            rowid: rowid,
          ),
        ));
}

class $$ApiKeyEntriesTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ApiKeyEntriesTable> {
  $$ApiKeyEntriesTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get label => $state.composableBuilder(
      column: $state.table.label,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get maskedKey => $state.composableBuilder(
      column: $state.table.maskedKey,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get accountId => $state.composableBuilder(
      column: $state.table.accountId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get lastCheckedAt => $state.composableBuilder(
      column: $state.table.lastCheckedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get lastUsedAt => $state.composableBuilder(
      column: $state.table.lastUsedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$AiProvidersTableFilterComposer get providerId {
    final $$AiProvidersTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.providerId,
        referencedTable: $state.db.aiProviders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$AiProvidersTableFilterComposer(ComposerState($state.db,
                $state.db.aiProviders, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$ApiKeyEntriesTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ApiKeyEntriesTable> {
  $$ApiKeyEntriesTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get label => $state.composableBuilder(
      column: $state.table.label,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get maskedKey => $state.composableBuilder(
      column: $state.table.maskedKey,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get accountId => $state.composableBuilder(
      column: $state.table.accountId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get status => $state.composableBuilder(
      column: $state.table.status,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get lastCheckedAt => $state.composableBuilder(
      column: $state.table.lastCheckedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get lastUsedAt => $state.composableBuilder(
      column: $state.table.lastUsedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$AiProvidersTableOrderingComposer get providerId {
    final $$AiProvidersTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.providerId,
        referencedTable: $state.db.aiProviders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$AiProvidersTableOrderingComposer(ComposerState($state.db,
                $state.db.aiProviders, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$ProviderModelsTableCreateCompanionBuilder = ProviderModelsCompanion
    Function({
  required String id,
  required String providerId,
  required String modelId,
  required String displayName,
  required String modality,
  Value<int> priority,
  Value<bool> supportsTimestamps,
  Value<bool> enabled,
  Value<String> healthStatus,
  Value<String?> lastError,
  Value<BigInt?> lastCheckedAt,
  Value<int?> rpmLimit,
  Value<int?> tpmLimit,
  Value<int?> rpdLimit,
  Value<int> rowid,
});
typedef $$ProviderModelsTableUpdateCompanionBuilder = ProviderModelsCompanion
    Function({
  Value<String> id,
  Value<String> providerId,
  Value<String> modelId,
  Value<String> displayName,
  Value<String> modality,
  Value<int> priority,
  Value<bool> supportsTimestamps,
  Value<bool> enabled,
  Value<String> healthStatus,
  Value<String?> lastError,
  Value<BigInt?> lastCheckedAt,
  Value<int?> rpmLimit,
  Value<int?> tpmLimit,
  Value<int?> rpdLimit,
  Value<int> rowid,
});

class $$ProviderModelsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProviderModelsTable,
    ProviderModelEntry,
    $$ProviderModelsTableFilterComposer,
    $$ProviderModelsTableOrderingComposer,
    $$ProviderModelsTableCreateCompanionBuilder,
    $$ProviderModelsTableUpdateCompanionBuilder> {
  $$ProviderModelsTableTableManager(
      _$AppDatabase db, $ProviderModelsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ProviderModelsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ProviderModelsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> providerId = const Value.absent(),
            Value<String> modelId = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> modality = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<bool> supportsTimestamps = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<String> healthStatus = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<BigInt?> lastCheckedAt = const Value.absent(),
            Value<int?> rpmLimit = const Value.absent(),
            Value<int?> tpmLimit = const Value.absent(),
            Value<int?> rpdLimit = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProviderModelsCompanion(
            id: id,
            providerId: providerId,
            modelId: modelId,
            displayName: displayName,
            modality: modality,
            priority: priority,
            supportsTimestamps: supportsTimestamps,
            enabled: enabled,
            healthStatus: healthStatus,
            lastError: lastError,
            lastCheckedAt: lastCheckedAt,
            rpmLimit: rpmLimit,
            tpmLimit: tpmLimit,
            rpdLimit: rpdLimit,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String providerId,
            required String modelId,
            required String displayName,
            required String modality,
            Value<int> priority = const Value.absent(),
            Value<bool> supportsTimestamps = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<String> healthStatus = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<BigInt?> lastCheckedAt = const Value.absent(),
            Value<int?> rpmLimit = const Value.absent(),
            Value<int?> tpmLimit = const Value.absent(),
            Value<int?> rpdLimit = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProviderModelsCompanion.insert(
            id: id,
            providerId: providerId,
            modelId: modelId,
            displayName: displayName,
            modality: modality,
            priority: priority,
            supportsTimestamps: supportsTimestamps,
            enabled: enabled,
            healthStatus: healthStatus,
            lastError: lastError,
            lastCheckedAt: lastCheckedAt,
            rpmLimit: rpmLimit,
            tpmLimit: tpmLimit,
            rpdLimit: rpdLimit,
            rowid: rowid,
          ),
        ));
}

class $$ProviderModelsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ProviderModelsTable> {
  $$ProviderModelsTableFilterComposer(super.$state);
  ColumnFilters<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get modelId => $state.composableBuilder(
      column: $state.table.modelId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get displayName => $state.composableBuilder(
      column: $state.table.displayName,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get modality => $state.composableBuilder(
      column: $state.table.modality,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get supportsTimestamps => $state.composableBuilder(
      column: $state.table.supportsTimestamps,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get healthStatus => $state.composableBuilder(
      column: $state.table.healthStatus,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get lastCheckedAt => $state.composableBuilder(
      column: $state.table.lastCheckedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get rpmLimit => $state.composableBuilder(
      column: $state.table.rpmLimit,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get tpmLimit => $state.composableBuilder(
      column: $state.table.tpmLimit,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get rpdLimit => $state.composableBuilder(
      column: $state.table.rpdLimit,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$AiProvidersTableFilterComposer get providerId {
    final $$AiProvidersTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.providerId,
        referencedTable: $state.db.aiProviders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$AiProvidersTableFilterComposer(ComposerState($state.db,
                $state.db.aiProviders, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$ProviderModelsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ProviderModelsTable> {
  $$ProviderModelsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get modelId => $state.composableBuilder(
      column: $state.table.modelId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get displayName => $state.composableBuilder(
      column: $state.table.displayName,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get modality => $state.composableBuilder(
      column: $state.table.modality,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get priority => $state.composableBuilder(
      column: $state.table.priority,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get supportsTimestamps => $state.composableBuilder(
      column: $state.table.supportsTimestamps,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get enabled => $state.composableBuilder(
      column: $state.table.enabled,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get healthStatus => $state.composableBuilder(
      column: $state.table.healthStatus,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get lastError => $state.composableBuilder(
      column: $state.table.lastError,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get lastCheckedAt => $state.composableBuilder(
      column: $state.table.lastCheckedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get rpmLimit => $state.composableBuilder(
      column: $state.table.rpmLimit,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get tpmLimit => $state.composableBuilder(
      column: $state.table.tpmLimit,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get rpdLimit => $state.composableBuilder(
      column: $state.table.rpdLimit,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$AiProvidersTableOrderingComposer get providerId {
    final $$AiProvidersTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.providerId,
        referencedTable: $state.db.aiProviders,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$AiProvidersTableOrderingComposer(ComposerState($state.db,
                $state.db.aiProviders, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$RateLimitCooldownsTableCreateCompanionBuilder
    = RateLimitCooldownsCompanion Function({
  required String providerId,
  required String modelId,
  required String keyId,
  required BigInt expiresAtMs,
  required BigInt setAtMs,
  Value<String> source,
  Value<String?> reason,
  Value<int> rowid,
});
typedef $$RateLimitCooldownsTableUpdateCompanionBuilder
    = RateLimitCooldownsCompanion Function({
  Value<String> providerId,
  Value<String> modelId,
  Value<String> keyId,
  Value<BigInt> expiresAtMs,
  Value<BigInt> setAtMs,
  Value<String> source,
  Value<String?> reason,
  Value<int> rowid,
});

class $$RateLimitCooldownsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RateLimitCooldownsTable,
    RateLimitCooldownEntry,
    $$RateLimitCooldownsTableFilterComposer,
    $$RateLimitCooldownsTableOrderingComposer,
    $$RateLimitCooldownsTableCreateCompanionBuilder,
    $$RateLimitCooldownsTableUpdateCompanionBuilder> {
  $$RateLimitCooldownsTableTableManager(
      _$AppDatabase db, $RateLimitCooldownsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$RateLimitCooldownsTableFilterComposer(ComposerState(db, table)),
          orderingComposer: $$RateLimitCooldownsTableOrderingComposer(
              ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<String> providerId = const Value.absent(),
            Value<String> modelId = const Value.absent(),
            Value<String> keyId = const Value.absent(),
            Value<BigInt> expiresAtMs = const Value.absent(),
            Value<BigInt> setAtMs = const Value.absent(),
            Value<String> source = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RateLimitCooldownsCompanion(
            providerId: providerId,
            modelId: modelId,
            keyId: keyId,
            expiresAtMs: expiresAtMs,
            setAtMs: setAtMs,
            source: source,
            reason: reason,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String providerId,
            required String modelId,
            required String keyId,
            required BigInt expiresAtMs,
            required BigInt setAtMs,
            Value<String> source = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RateLimitCooldownsCompanion.insert(
            providerId: providerId,
            modelId: modelId,
            keyId: keyId,
            expiresAtMs: expiresAtMs,
            setAtMs: setAtMs,
            source: source,
            reason: reason,
            rowid: rowid,
          ),
        ));
}

class $$RateLimitCooldownsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $RateLimitCooldownsTable> {
  $$RateLimitCooldownsTableFilterComposer(super.$state);
  ColumnFilters<String> get providerId => $state.composableBuilder(
      column: $state.table.providerId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get modelId => $state.composableBuilder(
      column: $state.table.modelId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get keyId => $state.composableBuilder(
      column: $state.table.keyId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get expiresAtMs => $state.composableBuilder(
      column: $state.table.expiresAtMs,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<BigInt> get setAtMs => $state.composableBuilder(
      column: $state.table.setAtMs,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get reason => $state.composableBuilder(
      column: $state.table.reason,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));
}

class $$RateLimitCooldownsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $RateLimitCooldownsTable> {
  $$RateLimitCooldownsTableOrderingComposer(super.$state);
  ColumnOrderings<String> get providerId => $state.composableBuilder(
      column: $state.table.providerId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get modelId => $state.composableBuilder(
      column: $state.table.modelId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get keyId => $state.composableBuilder(
      column: $state.table.keyId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get expiresAtMs => $state.composableBuilder(
      column: $state.table.expiresAtMs,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<BigInt> get setAtMs => $state.composableBuilder(
      column: $state.table.setAtMs,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get source => $state.composableBuilder(
      column: $state.table.source,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get reason => $state.composableBuilder(
      column: $state.table.reason,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$JobsTableTableManager get jobs => $$JobsTableTableManager(_db, _db.jobs);
  $$ChunksTableTableManager get chunks =>
      $$ChunksTableTableManager(_db, _db.chunks);
  $$TranscriptSegmentsTableTableManager get transcriptSegments =>
      $$TranscriptSegmentsTableTableManager(_db, _db.transcriptSegments);
  $$SubtitlesTableTableManager get subtitles =>
      $$SubtitlesTableTableManager(_db, _db.subtitles);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$AiProvidersTableTableManager get aiProviders =>
      $$AiProvidersTableTableManager(_db, _db.aiProviders);
  $$ApiKeyEntriesTableTableManager get apiKeyEntries =>
      $$ApiKeyEntriesTableTableManager(_db, _db.apiKeyEntries);
  $$ProviderModelsTableTableManager get providerModels =>
      $$ProviderModelsTableTableManager(_db, _db.providerModels);
  $$RateLimitCooldownsTableTableManager get rateLimitCooldowns =>
      $$RateLimitCooldownsTableTableManager(_db, _db.rateLimitCooldowns);
}
