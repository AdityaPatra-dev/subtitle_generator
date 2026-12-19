import 'package:dio/dio.dart';

/// Structured HTTP/provider error used by [KeyPoolRouter] for cooldowns,
/// permanent key/model attribution, and instant fallback rotation.
class ProviderHttpException implements Exception {
  final String providerId;
  final String modelId;
  final int? statusCode;
  final String message;
  final Map<String, List<String>> headers;
  final int? retryAfterMs;
  final bool isTimeoutOrNetwork;

  const ProviderHttpException({
    required this.providerId,
    required this.modelId,
    this.statusCode,
    required this.message,
    this.headers = const {},
    this.retryAfterMs,
    this.isTimeoutOrNetwork = false,
  });

  bool get isRateLimit => statusCode == 429 || statusCode == 503;

  bool get isAuthOrBillingError =>
      statusCode == 401 || statusCode == 402 || statusCode == 403;

  bool get isModelUnavailable {
    if (statusCode == 404) return true;
    final lower = message.toLowerCase();
    return lower.contains('model_not_found') ||
        lower.contains('decommissioned') ||
        lower.contains('deprecated') ||
        lower.contains('does not exist');
  }

  bool get isServerTransient =>
      isTimeoutOrNetwork ||
      statusCode == 500 ||
      statusCode == 502 ||
      statusCode == 504;

  static ProviderHttpException fromDioException({
    required String providerId,
    required String modelId,
    required DioException error,
  }) {
    final res = error.response;
    final status = res?.statusCode;
    final hdrs = res?.headers.map ?? const <String, List<String>>{};
    final bodyStr = res?.data?.toString() ?? error.message ?? 'Network error';
    final isNet = res == null &&
        (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.sendTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.unknown);

    return ProviderHttpException(
      providerId: providerId,
      modelId: modelId,
      statusCode: status,
      message: bodyStr.length > 500 ? bodyStr.substring(0, 500) : bodyStr,
      headers: hdrs,
      retryAfterMs: parseRetryAfterMs(hdrs, bodyStr),
      isTimeoutOrNetwork: isNet,
    );
  }

  static int? parseRetryAfterMs(
    Map<String, List<String>> headers, [
    String? body,
  ]) {
    String? headerVal(String name) {
      final target = name.toLowerCase();
      for (final entry in headers.entries) {
        if (entry.key.toLowerCase() == target && entry.value.isNotEmpty) {
          return entry.value.first.trim();
        }
      }
      return null;
    }

    final retryAfter = headerVal('retry-after');
    if (retryAfter != null) {
      final secs = double.tryParse(retryAfter);
      if (secs != null && secs >= 0) {
        return (secs * 1000).round();
      }
    }

    for (final h in const [
      'x-ratelimit-reset-requests',
      'x-ratelimit-reset-tokens',
      'ratelimit-reset',
    ]) {
      final v = headerVal(h);
      if (v != null) {
        final ms = _parseDurationStringMs(v);
        if (ms != null) return ms;
      }
    }

    if (body != null && body.isNotEmpty) {
      final match = RegExp(
        r'try again in\s+([0-9hms\.]+)',
        caseSensitive: false,
      ).firstMatch(body);
      if (match != null) {
        final ms = _parseDurationStringMs(match.group(1)!);
        if (ms != null) return ms;
      }
    }
    return null;
  }

  static int? _parseDurationStringMs(String raw) {
    final s = raw.trim().toLowerCase();
    final pureNum = double.tryParse(s);
    if (pureNum != null && pureNum >= 0) {
      return (pureNum * 1000).round();
    }

    int totalMs = 0;
    bool matched = false;
    for (final m in RegExp(r'(\d+(?:\.\d+)?)(ms|h|m|s)').allMatches(s)) {
      matched = true;
      final val = double.tryParse(m.group(1)!) ?? 0;
      switch (m.group(2)) {
        case 'h':
          totalMs += (val * 3600000).round();
        case 'm':
          totalMs += (val * 60000).round();
        case 's':
          totalMs += (val * 1000).round();
        case 'ms':
          totalMs += val.round();
      }
    }
    return matched ? totalMs : null;
  }

  @override
  String toString() =>
      'ProviderHttpException($providerId/$modelId HTTP $statusCode: $message)';
}
