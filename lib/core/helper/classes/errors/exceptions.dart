class OfflineException implements Exception {}

class ServerException implements Exception {
  final String? message;
  ServerException({this.message});
}

class EmptyCacheException implements Exception {}

class ErrorException implements Exception {}
