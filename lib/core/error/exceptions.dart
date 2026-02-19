class CacheException implements Exception {
  String? cause;

  CacheException(this.cause);
}

class ServerException implements Exception {
  String? cause;

  ServerException(this.cause);
}

class AppClosedException implements Exception {
  String? cause;

  AppClosedException(this.cause);
}

class ResponseException implements Exception {
  String? cause;

  ResponseException(this.cause);
}

class UserNotFoundException implements Exception {
  String? cause;

  UserNotFoundException(this.cause);
}
