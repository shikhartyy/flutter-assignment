import 'package:equatable/equatable.dart';

/// Base class for all failures surfaced to the presentation layer.
///
/// Failures are the domain-level representation of errors. The data layer maps
/// low-level [Exception]s into these so the UI never deals with raw exceptions.
abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// A failure originating from the remote API (non-2xx, timeout, parsing, etc.).
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Something went wrong on the server']);
}

/// A failure caused by the device being offline.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

/// A failure caused by missing or unreadable cached data.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'No cached data available']);
}
