enum NetworkErrorType { network, server, unauthorized, unknown }

class NetworkException implements Exception {
  final String message;
  final NetworkErrorType type;
  final int? statusCode;
  final Map<String, List<String>>? fieldErrors;

  /// True when the error is caused by an expired session that has already
  /// been handled by the auth interceptor (user navigated to login).
  /// Consumers should silently ignore this error and show no UI.
  final bool isSessionExpired;

  NetworkException({
    required this.message,
    required this.type,
    this.statusCode,
    Map<String, List<String>>? fieldErrors,
    this.isSessionExpired = false,
  }) : fieldErrors = fieldErrors ?? const {};
  @override
  String toString() => message;
}
