import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lpdv_tv/core/interceptor/auth_interceptor.dart';

import 'injection_container.config.dart';

final GetIt getIt = GetIt.instance;

/// Dépendances d'infrastructure (objets que l'on ne peut pas annoter).
@module
abstract class InjectableModule {
  /// Client HTTP partagé : l'intercepteur auth ajoute les en-têtes
  /// (`Content-Type`, `Accept`, `Authorization`) à chaque appel de service.
  @lazySingleton
  http.Client get httpClient =>
      InterceptedClient.build(interceptors: [getIt<AuthInterceptor>()]);

  /// Stockage sécurisé (Keychain / Keystore).
  @lazySingleton
  FlutterSecureStorage get prefs => const FlutterSecureStorage();

  /// Stockage local simple (annonces déjà vues).
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}

/// Point d'entrée : le fichier `injection_container.config.dart` est généré
/// par `injectable_generator` (voir `build_runner`).
///
/// Régénérer :
/// `dart run build_runner build --build-filter="lib/core/injection/*"`
@InjectableInit(initializerName: 'init', preferRelativeImports: true)
Future<void> configureDependencies() async {
  getIt.init();
}

Future<void> configureDependenciesTest() async {}
