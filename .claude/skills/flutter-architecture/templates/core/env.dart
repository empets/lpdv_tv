enum Environment { development, staging, production }

/// Configuration d'environnement.
///
/// Les URLs sensibles passent par `--dart-define=API_BASE_URL=https://...`.
/// Ne jamais coder une URL privee ou une cle en dur dans le depot.
abstract final class AppConfig {
  static late Environment _environment;
  static late String _baseUrl;

  static void setup(Environment env) {
    _environment = env;
    _baseUrl = switch (env) {
      Environment.development =>
        const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:3000/api/v1'),
      Environment.staging => const String.fromEnvironment('API_BASE_URL'),
      Environment.production => const String.fromEnvironment('API_BASE_URL'),
    };
  }

  static Environment get environment => _environment;
  static String get baseUrl => _baseUrl;
}
