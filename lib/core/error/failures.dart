import 'package:equatable/equatable.dart';

// Base Failure
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() =>
      'Failure: $message ${code != null ? '(Code: $code)' : ''}';
}

// Server Failure
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

// Network Failure
class NetworkFailure extends Failure {
  const NetworkFailure({
    String message = 'Network error. Please check your connection',
    super.code,
  }) : super(message: message);
}

// Cache Failure
class CacheFailure extends Failure {
  const CacheFailure({
    String message = 'Failed to load cached data',
    super.code,
  }) : super(message: message);
}

// Validation Failure
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message, super.code});
}

// Authentication Failure
class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

// Authorization Failure
class AuthorizationFailure extends Failure {
  const AuthorizationFailure({
    String message = 'You are not authorized to perform this action',
    super.code,
  }) : super(message: message);
}

// Not Found Failure
class NotFoundFailure extends Failure {
  const NotFoundFailure({String message = 'Resource not found', super.code})
    : super(message: message);
}

// Timeout Failure
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    String message = 'Request timeout. Please try again',
    super.code,
  }) : super(message: message);
}

// Parse Failure
class ParseFailure extends Failure {
  const ParseFailure({String message = 'Failed to parse data', super.code})
    : super(message: message);
}

// Session Expired Failure
class SessionExpiredFailure extends Failure {
  const SessionExpiredFailure({
    String message = 'Session expired. Please login again',
    super.code,
  }) : super(message: message);
}

// Unknown Failure
class UnknownFailure extends Failure {
  const UnknownFailure({
    String message = 'An unknown error occurred',
    super.code,
  }) : super(message: message);
}
