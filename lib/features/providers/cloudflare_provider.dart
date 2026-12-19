import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'groq_whisper_provider.dart';
import 'provider_http_exception.dart';
import 'transcription_provider.dart';

class CloudflareProvider {
  final Dio _dio;

  CloudflareProvider([Dio? dio])
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: const Duration(seconds: 20),
              receiveTimeout: const Duration(seconds: 120),
              sendTimeout: const Duration(seconds: 60),
            ));

  static String _cleanBaseUrl(String? baseUrl) {
    final b = (baseUrl ?? 'https://api.cloudflare.com/client/v4').trim();
    return b.endsWith('/') ? b.substring(0, b.length - 1) : b;
  }

  Future<bool> validateAccount({
    required String accountId,
    required String apiToken,
    String? baseUrl,
  }) async {
    final cleanId = accountId.trim();
    final cleanToken = apiToken.trim();
    if (cleanId.isEmpty || cleanToken.isEmpty) return false;
    try {
      final base = _cleanBaseUrl(baseUrl);
      final resp = await _dio.get(
        '$base/accounts/$cleanId/ai/models/search?per_page=1',
        options: Options(
          headers: {'Authorization': 'Bearer $cleanToken'},
        ),
      );
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<TranscriptionResult> transcribeChunk({
    required String audioChunkPath,
    required String accountId,
    required String apiToken,
    String modelId = '@cf/openai/whisper-large-v3-turbo',
    String? sourceLanguage,
    String? baseUrl,
    double? chunkDurationSeconds,
  }) async {
    final file = File(audioChunkPath);
    if (!await file.exists()) {
      throw ProviderHttpException(
        providerId: 'cloudflare',
        modelId: modelId,
        message: 'Audio chunk file not found: $audioChunkPath',
      );
    }

    final bytes = await file.readAsBytes();
    final b64Audio = base64Encode(bytes);
    final normalizedLang = GroqWhisperProvider.normalizeWhisperLanguage(sourceLanguage);
    final base = _cleanBaseUrl(baseUrl);
    final url = '$base/accounts/${accountId.trim()}/ai/run/$modelId';

    try {
      final resp = await _dio.post(
        url,
        data: {
          'audio': b64Audio,
          if (normalizedLang.isNotEmpty) 'language': normalizedLang,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer ${apiToken.trim()}',
            'Content-Type': 'application/json',
          },
        ),
      );

      final root = resp.data as Map<String, dynamic>;
      final result = (root['result'] as Map<String, dynamic>?) ?? root;
      final rawSegments = (result['segments'] as List<dynamic>?) ?? [];
      final List<TranscriptionSegment> segments = [];
      int idx = 0;

      for (final raw in rawSegments) {
        if (raw is! Map<String, dynamic>) continue;
        final text = raw['text']?.toString().trim() ?? '';
        if (text.isEmpty) continue;
        final start = double.tryParse(raw['start']?.toString() ?? '0') ?? 0.0;
        final end = double.tryParse(raw['end']?.toString() ?? '0') ?? start + 1.0;
        segments.add(TranscriptionSegment(
          index: idx++,
          startSeconds: start,
          endSeconds: end > start ? end : start + 0.5,
          text: text,
        ));
      }

      if (segments.isEmpty) {
        final rawWords = (result['words'] as List<dynamic>?) ?? [];
        if (rawWords.isNotEmpty) {
          const int groupSize = 7;
          for (int i = 0; i < rawWords.length; i += groupSize) {
            final slice = rawWords.sublist(
              i,
              (i + groupSize > rawWords.length) ? rawWords.length : i + groupSize,
            );
            final first = slice.first as Map<String, dynamic>;
            final last = slice.last as Map<String, dynamic>;
            final start = double.tryParse(first['start']?.toString() ?? '0') ?? 0.0;
            final end = double.tryParse(last['end']?.toString() ?? '0') ?? start + 1.0;
            final joined = slice
                .map((w) => (w as Map<String, dynamic>)['word']?.toString().trim() ?? '')
                .where((t) => t.isNotEmpty)
                .join(' ');
            if (joined.isNotEmpty) {
              segments.add(TranscriptionSegment(
                index: idx++,
                startSeconds: start,
                endSeconds: end > start ? end : start + 0.5,
                text: joined,
              ));
            }
          }
        }
      }

      if (segments.isEmpty) {
        final fallbackText = result['text']?.toString().trim() ?? '';
        if (fallbackText.isNotEmpty) {
          segments.add(TranscriptionSegment(
            index: 0,
            startSeconds: 0.0,
            endSeconds: chunkDurationSeconds ?? 10.0,
            text: fallbackText,
          ));
        }
      }

      final vttDuration = (result['transcription_info'] is Map)
          ? double.tryParse(
                (result['transcription_info'] as Map)['duration']?.toString() ?? '0',
              ) ??
              0.0
          : 0.0;

      return TranscriptionResult(
        segments: segments,
        detectedLanguage: normalizedLang.isNotEmpty ? normalizedLang : null,
        durationSeconds: vttDuration > 0 ? vttDuration : (chunkDurationSeconds ?? 0.0),
      );
    } on DioException catch (e) {
      throw ProviderHttpException.fromDioException(
        providerId: 'cloudflare',
        modelId: modelId,
        error: e,
      );
    }
  }

  Future<String> chatCompletion({
    required String accountId,
    required String apiToken,
    required String modelId,
    required String systemPrompt,
    required String userPrompt,
    String? baseUrl,
  }) async {
    final base = _cleanBaseUrl(baseUrl);
    final url = '$base/accounts/${accountId.trim()}/ai/v1/chat/completions';
    try {
      final resp = await _dio.post(
        url,
        data: {
          'model': modelId,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userPrompt},
          ],
          'temperature': 0.2,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer ${apiToken.trim()}',
            'Content-Type': 'application/json',
          },
        ),
      );
      final data = resp.data as Map<String, dynamic>;
      final choices = data['choices'] as List<dynamic>? ?? [];
      if (choices.isEmpty) {
        throw ProviderHttpException(
          providerId: 'cloudflare',
          modelId: modelId,
          message: 'Cloudflare returned empty choices',
        );
      }
      final msg = (choices.first as Map<String, dynamic>)['message'] as Map<String, dynamic>?;
      return msg?['content']?.toString() ?? '';
    } on DioException catch (e) {
      throw ProviderHttpException.fromDioException(
        providerId: 'cloudflare',
        modelId: modelId,
        error: e,
      );
    }
  }
}
