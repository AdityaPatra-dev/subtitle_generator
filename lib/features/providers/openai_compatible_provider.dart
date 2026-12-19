import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'groq_whisper_provider.dart';
import 'provider_http_exception.dart';
import 'transcription_provider.dart';

/// Generic OpenAI-compatible client supporting both `/audio/transcriptions`
/// and `/chat/completions`, used for custom user-added providers as well as
/// Groq chat/Whisper variants.
class OpenAiCompatibleProvider {
  final Dio _dio;

  OpenAiCompatibleProvider([Dio? dio])
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: const Duration(seconds: 20),
              receiveTimeout: const Duration(seconds: 120),
              sendTimeout: const Duration(seconds: 60),
            ));

  static String _cleanBaseUrl(String baseUrl) {
    final b = baseUrl.trim();
    return b.endsWith('/') ? b.substring(0, b.length - 1) : b;
  }

  /// Fetches `/models` once on key test / manual refresh so working models can be cached.
  Future<List<String>> fetchAvailableModelIds({
    required String baseUrl,
    required String apiKey,
  }) async {
    final url = '${_cleanBaseUrl(baseUrl)}/models';
    final resp = await _dio.get(
      url,
      options: Options(headers: {'Authorization': 'Bearer ${apiKey.trim()}'}),
    );
    if (resp.statusCode != 200) return [];
    final data = resp.data;
    if (data is Map<String, dynamic> && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map>()
          .map((m) => m['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList();
    }
    return [];
  }

  Future<bool> validateKey({
    required String baseUrl,
    required String apiKey,
  }) async {
    if (apiKey.trim().isEmpty || baseUrl.trim().isEmpty) return false;
    try {
      final url = '${_cleanBaseUrl(baseUrl)}/models';
      final resp = await _dio.get(
        url,
        options: Options(headers: {'Authorization': 'Bearer ${apiKey.trim()}'}),
      );
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<TranscriptionResult> transcribeChunk({
    required String providerId,
    required String baseUrl,
    required String apiKey,
    required String modelId,
    required String audioChunkPath,
    String? sourceLanguage,
    double? chunkDurationSeconds,
  }) async {
    final file = File(audioChunkPath);
    if (!await file.exists()) {
      throw ProviderHttpException(
        providerId: providerId,
        modelId: modelId,
        message: 'Audio chunk file not found: $audioChunkPath',
      );
    }

    final normalizedLang = GroqWhisperProvider.normalizeWhisperLanguage(sourceLanguage);
    final url = '${_cleanBaseUrl(baseUrl)}/audio/transcriptions';

    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          audioChunkPath,
          filename: 'chunk.mp3',
          contentType: MediaType('audio', 'mpeg'),
        ),
        'model': modelId,
        'response_format': 'verbose_json',
        'temperature': '0.0',
        if (normalizedLang.isNotEmpty) 'language': normalizedLang,
      });

      final resp = await _dio.post(
        url,
        data: formData,
        options: Options(
          headers: {'Authorization': 'Bearer ${apiKey.trim()}'},
        ),
      );

      final data = resp.data as Map<String, dynamic>;
      final rawSegments = (data['segments'] as List<dynamic>?) ?? [];
      final detectedLang = data['language']?.toString();
      final durationSec = double.tryParse(data['duration']?.toString() ?? '0.0') ??
          (chunkDurationSeconds ?? 0.0);

      final List<TranscriptionSegment> segments = [];
      int validIndex = 0;
      for (final raw in rawSegments) {
        if (raw is! Map<String, dynamic>) continue;
        final text = raw['text']?.toString().trim() ?? '';
        if (text.isEmpty) continue;
        final start = double.tryParse(raw['start']?.toString() ?? '0.0') ?? 0.0;
        final end = double.tryParse(raw['end']?.toString() ?? '0.0') ?? (start + 1.0);
        segments.add(TranscriptionSegment(
          index: validIndex++,
          startSeconds: start,
          endSeconds: end > start ? end : start + 0.5,
          text: text,
        ));
      }

      if (segments.isEmpty) {
        final text = data['text']?.toString().trim() ?? '';
        if (text.isNotEmpty) {
          segments.add(TranscriptionSegment(
            index: 0,
            startSeconds: 0.0,
            endSeconds: durationSec > 0 ? durationSec : 10.0,
            text: text,
          ));
        }
      }

      return TranscriptionResult(
        segments: segments,
        detectedLanguage: detectedLang,
        durationSeconds: durationSec,
      );
    } on DioException catch (e) {
      throw ProviderHttpException.fromDioException(
        providerId: providerId,
        modelId: modelId,
        error: e,
      );
    }
  }

  Future<String> chatCompletion({
    required String providerId,
    required String baseUrl,
    required String apiKey,
    required String modelId,
    required String systemPrompt,
    required String userPrompt,
  }) async {
    final url = '${_cleanBaseUrl(baseUrl)}/chat/completions';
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
            'Authorization': 'Bearer ${apiKey.trim()}',
            'Content-Type': 'application/json',
          },
        ),
      );
      final data = resp.data as Map<String, dynamic>;
      final choices = data['choices'] as List<dynamic>? ?? [];
      if (choices.isEmpty) {
        throw ProviderHttpException(
          providerId: providerId,
          modelId: modelId,
          message: '$providerId returned empty choices',
        );
      }
      final msg = (choices.first as Map<String, dynamic>)['message'] as Map<String, dynamic>?;
      final content = msg?['content']?.toString() ?? '';
      // Strip optional <think>...</think> reasoning blocks (e.g., Qwen3 models)
      return content.replaceAll(RegExp(r'<think>[\s\S]*?</think>', caseSensitive: false), '').trim();
    } on DioException catch (e) {
      throw ProviderHttpException.fromDioException(
        providerId: providerId,
        modelId: modelId,
        error: e,
      );
    }
  }
}
