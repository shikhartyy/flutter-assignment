import '../error/failure.dart';

/// A lightweight functional result type used across layer boundaries.
///
/// Instead of throwing across the repository boundary, methods return a
/// [Result] that is either [Success] (carrying a value) or [Error] (carrying a
/// [Failure]). This keeps error handling explicit and avoids leaking
/// exceptions into the presentation layer. Implemented as a sealed class so
/// callers can exhaustively `switch` over it.
sealed class Result<T> {
  const Result();

  /// Folds the result into a single value by handling both branches.
  R fold<R>(R Function(Failure failure) onError, R Function(T value) onSuccess) {
    final self = this;
    return switch (self) {
      Success<T>() => onSuccess(self.value),
      Error<T>() => onError(self.failure),
    };
  }
}

/// The successful branch of a [Result].
class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

/// The failed branch of a [Result].
class Error<T> extends Result<T> {
  const Error(this.failure);

  final Failure failure;
}
