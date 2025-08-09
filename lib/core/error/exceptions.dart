class ServerException implements Exception {
  final String message;
  final String route;

  ServerException(this.message, this.route);

  @override
  String toString() {
    return '{"message": $message, "route": $route}';
  }
}

class AuthException implements Exception {
  final String route;

  AuthException(this.route);

  @override
  String toString() {
    return '{"route": $route}';
  }
}

class CacheException implements Exception {}
