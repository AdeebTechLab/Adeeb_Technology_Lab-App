import 'package:equatable/equatable.dart';

/// Base Failure class for error handling
/// Uses Either type from dartz for functional error handling
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Network failure
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network error occurred']);
}

/// Server failure
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure([
    super.message = 'Server error occurred',
    this.statusCode,
  ]);

  @override
  List<Object> get props => [message, statusCode ?? 0];
}

/// Cache failure
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

/// Video failure
class VideoFailure extends Failure {
  const VideoFailure([super.message = 'Video not available']);
}

/// Unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong']);
}
