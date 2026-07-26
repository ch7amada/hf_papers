/// Thrown when the remote API returns a non-success response.
class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error']);

  @override
  String toString() => 'ServerException: $message';
}

/// Thrown when there is no network connectivity or a request times out.
class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'Network error']);

  @override
  String toString() => 'NetworkException: $message';
}
