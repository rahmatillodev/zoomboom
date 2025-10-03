/// Base class for unhandled exceptions in the application.
final class UnhandledException implements Exception {
  /// The error message.
  final String message;

  /// Creates a new [UnhandledException] with an optional message.
  const UnhandledException([this.message = 'An unhandled error occurred']);

  @override
  String toString() => 'UnhandledException: $message';
}

/// Base class for all data source related exceptions.
sealed class DataSourceException implements Exception {
  /// The error message.
  String get message;
}

/// Exception thrown when network connectivity fails.
final class NetworkException implements DataSourceException {
  @override
  final String message;

  /// Creates a new [NetworkException] with the given message.
  const NetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}

/// Exception thrown when a server error occurs.
final class ServerException implements DataSourceException {
  @override
  final String message;

  /// Creates a new [ServerException] with the given message.
  const ServerException(this.message);

  @override
  String toString() => 'ServerException: $message';
}
