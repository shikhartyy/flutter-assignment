/// Thrown by the remote data source when an API call fails.
class ServerException implements Exception {
  const ServerException(this.message);

  final String message;

  @override
  String toString() => 'ServerException: $message';
}

/// Thrown when there is no network connectivity.
class NetworkException implements Exception {
  const NetworkException([this.message = 'No internet connection']);

  final String message;

  @override
  String toString() => 'NetworkException: $message';
}

/// Thrown by the local data source when cached data is missing or corrupt.
class CacheException implements Exception {
  const CacheException([this.message = 'No cached data available']);

  final String message;

  @override
  String toString() => 'CacheException: $message';
}
