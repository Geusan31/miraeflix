// Base Exception
class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic data;

  AppException({required this.message, this.code, this.data});

  @override
  String toString() =>
      'AppException: $message ${code != null ? '(Code: $code)' : ''}';
}

// Server Exception
class ServerException extends AppException {
  ServerException({required super.message, super.code, super.data});
}

// Network Exception
class NetworkException extends AppException {
  NetworkException({
    String message = 'Network error occurred',
    super.code,
    super.data,
  }) : super(message: message);
}

// Cache Exception
class CacheException extends AppException {
  CacheException({
    String message = 'Cache error occurred',
    super.code,
    super.data,
  }) : super(message: message);
}

// Validation Exception
class ValidationException extends AppException {
  ValidationException({required super.message, super.code, super.data});
}

// Authentication Exception
class AuthException extends AppException {
  AuthException({required super.message, super.code, super.data});
}

// Authorization Exception
class AuthorizationException extends AppException {
  AuthorizationException({
    String message = 'You are not authorized to perform this action',
    super.code,
    super.data,
  }) : super(message: message);
}

// Not Found Exception
class NotFoundException extends AppException {
  NotFoundException({
    String message = 'Resource not found',
    super.code,
    super.data,
  }) : super(message: message);
}

// Timeout Exception
class TimeoutException extends AppException {
  TimeoutException({String message = 'Request timeout', super.code, super.data})
    : super(message: message);
}

// Parse Exception
class ParseException extends AppException {
  ParseException({
    String message = 'Failed to parse data',
    super.code,
    super.data,
  }) : super(message: message);
}

// Session Expired Exception
class SessionExpiredException extends AppException {
  SessionExpiredException({
    String message = 'Session expired. Please login again',
    super.code,
    super.data,
  }) : super(message: message);
}
