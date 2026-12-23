/// Exceptions levees par la couche data (converties en Failure par les
/// repositories). Ne jamais definir d'exception dans `failure.dart`.
class ServerException implements Exception {}

class NetWorkException implements Exception {}

class NotFoundException implements Exception {}

class InternalException implements Exception {
  InternalException({
    this.message = 'Une erreur serveur est survenue',
    this.statusCode = 0,
  });

  final String message;
  final int statusCode;

  @override
  String toString() => message;
}

class CacheException implements Exception {}
