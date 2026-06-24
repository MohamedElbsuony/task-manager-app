import 'dart:io';

import 'package:dio/dio.dart';
import 'package:task_manager/core/errors/custom_error.dart';
 
/// ========================
/// Main handler
/// ========================
NetworkException handleDioException(DioException error) {
  // ─── Session expired, already handled by the interceptor ───
  // The interceptor navigated to auth and marked the error with this string.
  // Return immediately with isSessionExpired=true so Blocs can silently ignore.
  if (error.error == 'SESSION_EXPIRED_HANDLED') {
    return NetworkException(
      message: 'Session expired.',
      type: NetworkErrorType.unauthorized,
      isSessionExpired: true,
    );
  }

  final r = error.response;
  final data = r?.data;

  final fieldErrors = _extractFieldErrors(r?.data ?? error.response?.data);
  final topMessage = _extractTopMessage(data);
  final fromErrors = _extractFromErrors(data);

  String pickMessage() {
    if (topMessage != null && topMessage.isNotEmpty) return topMessage;
    if (fromErrors != null && fromErrors.isNotEmpty) return fromErrors;
    return _statusFallback(r?.statusCode);
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return NetworkException(
        message: topMessage ?? 'Connection Timeout. Please try again.',
        type: NetworkErrorType.network,
        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );

    case DioExceptionType.badCertificate:
      return NetworkException(
        message: topMessage ?? 'Invalid SSL certificate.',
        type: NetworkErrorType.unknown,
        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );

    case DioExceptionType.cancel:
      return NetworkException(
        message: topMessage ?? 'Request cancelled.',
        type: NetworkErrorType.unknown,
        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );

    case DioExceptionType.badResponse:
      final type = r?.statusCode == 401
          ? NetworkErrorType.unauthorized
          : NetworkErrorType.server;
      return NetworkException(
        message: pickMessage(),
        type: type,

        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );

    case DioExceptionType.connectionError:
      final isSocket = error.error is SocketException;
      return NetworkException(
        message:
            topMessage ??
            (isSocket
                ? 'Network error. Please check your internet connection.'
                : 'Connection error.'),
        type: NetworkErrorType.network,
        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );

    case DioExceptionType.unknown:
      return NetworkException(
        message: topMessage ?? 'Unexpected error occurred.',
        type: NetworkErrorType.unknown,
        statusCode: r?.statusCode,
        fieldErrors: fieldErrors,
      );
  }
}

/// ========================
/// Helpers
/// ========================

/// Extract top-level message
String? _extractTopMessage(dynamic data) {
  if (data == null) return null;

  if (data is String) return data.trim().isEmpty ? null : data.trim();

  if (data is Map) {
    final oauth = data['error_description'];
    if (oauth is String && oauth.trim().isNotEmpty) return oauth;

    final m =
        [
          data['message'],
          data['error'],
          data['detail'],
          data['title'],
          data['description'],
        ].firstWhere(
          (e) => e is String && e.toString().trim().isNotEmpty,
          orElse: () => null,
        );
    if (m is String) return m;

    if (data['error'] is Map) {
      final em = data['error']['message'];
      if (em is String && em.trim().isNotEmpty) return em;
    }
  }

  return null;
}

/// Extract actionable messages from `errors` field
String? _extractFromErrors(dynamic data, {bool firstOnly = false}) {
  if (data == null) return null;

  if (data is String) return data.trim().isEmpty ? null : data.trim();

  if (data is Map) {
    final errs = data['errors'];

    if (errs is String) return errs.trim().isEmpty ? null : errs.trim();

    if (errs is List) {
      final msgs = errs
          .map((e) => e?.toString())
          .whereType<String>()
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      if (msgs.isNotEmpty) {
        return _shrink(msgs.join(' • '), firstOnly: firstOnly);
      }
    }

    if (errs is Map) {
      final parts = <String>[];
      for (final entry in errs.entries) {
        final key = entry.key?.toString() ?? '';
        final v = entry.value;
        if (v is List && v.isNotEmpty) {
          parts.add('$key: ${v.map((e) => e.toString()).join(", ")}');
        } else if (v is Map && v['message'] is String) {
          parts.add('$key: ${v['message']}');
        } else if (v is String && v.trim().isNotEmpty) {
          parts.add('$key: $v');
        } else if (v != null) {
          parts.add('$key: ${v.toString()}');
        }
      }
      if (parts.isNotEmpty) {
        return _shrink(parts.join(' • '), firstOnly: firstOnly);
      }
    }
  }

  return null;
}

Map<String, List<String>> _extractFieldErrors(dynamic data) {
  final fieldErrors = <String, List<String>>{};

  if (data is Map && data['errors'] is Map) {
    final errs = data['errors'] as Map;
    errs.forEach((key, value) {
      if (value is String && value.trim().isNotEmpty) {
        fieldErrors[key.toString()] = [value];
      } else if (value is List && value.isNotEmpty) {
        fieldErrors[key.toString()] = value
            .map((e) => e.toString().trim())
            .where((s) => s.isNotEmpty)
            .toList();
      } else if (value is Map && value['message'] is String) {
        fieldErrors[key.toString()] = [value['message']];
      }
    });
  }

  return fieldErrors.isEmpty ? {} : fieldErrors;
}

/// Extract error code
String? extractErrorCode(dynamic data) {
  if (data is Map) {
    final code =
        data['code'] ?? (data['error'] is Map ? data['error']['code'] : null);
    if (code is String && code.trim().isNotEmpty) return code;
    if (code is int) return code.toString();
  }
  return null;
}

/// Fallback based on HTTP status
String _statusFallback(int? code) {
  switch (code) {
    case 400:
      return 'Bad request.';
    case 401:
      return 'Unauthorized. Please sign in again.';
    case 403:
      return 'Forbidden.';
    case 404:
      return 'Not found.';
    case 408:
      return 'Request timeout.';
    case 409:
      return 'Conflict.';
    case 413:
      return 'Payload too large.';
    case 415:
      return 'Unsupported media type.';
    case 422:
      return 'Validation error.';
    case 429:
      return 'Too many requests. Please slow down.';
    case 500:
      return 'Server error. Please try again later.';
    case 502:
    case 503:
    case 504:
      return 'Service unavailable. Please try again.';
    default:
      return 'HTTP error ${code ?? ''}'.trim();
  }
}

/// Shrink long messages
String _shrink(String input, {bool firstOnly = false, int maxLen = 200}) {
  if (firstOnly) return input.split(' • ').first;
  if (input.length > maxLen) {
    final parts = input.split(' • ');
    final head = parts.take(3).join(' • ');
    return '$head …';
  }
  return input;
}
