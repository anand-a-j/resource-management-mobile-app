class ApiException implements Exception {
  final String code;
  final String? message;
  final int? statusCode;
  final String? correlationId;

  ApiException({
    required this.code,
    this.message,
    this.statusCode,
    this.correlationId,
  });

  @override
  String toString() {
    return "ApiException(code: $code, message: $message, statusCode: $statusCode)";
  }
}
