import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:{{package}}/core/interceptor/auth_interceptor.dart';

import 'injection_container.config.dart';

final GetIt getIt = GetIt.instance;

/// Infrastructure non annotable (clients, stockages).
@module
abstract class InjectableModule {
  @lazySingleton
  http.Client get httpClient =>
      InterceptedClient.build(interceptors: [getIt<AuthInterceptor>()]);

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}

/// Regenere le fichier `.config.dart` :
/// `dart run build_runner build --delete-conflicting-outputs`
@InjectableInit(initializerName: 'init', preferRelativeImports: true)
Future<void> configureDependencies() async {
  getIt.init();
}
