enum Environment { development, staging, production }

class AppConfig {
  static late Environment _environment;
  static late String _baseUrl;

  static void setup(Environment env) {
    _environment = env;
    switch (env) {
      case Environment.development:
        _baseUrl = 'http://localhost:3011/api/v1';
        break;
      case Environment.staging:
        _baseUrl = 'https://api.laparoledevie.tv/api/v1';
        break;
      case Environment.production:
        _baseUrl = 'https://api.laparoledevie.tv/api/v1';
        break;
    }
  }

  static Environment get environment => _environment;
  static String get baseUrl => _baseUrl;
}
