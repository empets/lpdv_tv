import 'package:firebase_core/firebase_core.dart';

/// Connexion au projet Firebase `epbomie`, initialisée depuis le code car le
/// plugin Gradle `google-services` n'est pas appliqué.
abstract final class AppFirebase {
  static const String projectId = 'epbomie';
  static const String messagingSenderId = '597005911627';
  static const String apiKey = 'AIzaSyC-7ctGp_kC_78986gZrbjM4Rv_loqJTzQ';
  static const String appId = '1:597005911627:android:7d7887c33eab00343aafce';

  /// URL de la base Realtime Database (à renseigner depuis la console).
  static const String databaseUrl = 'https://epbomie-default-rtdb.firebaseio.com/';

  /// Page de l'application sur le store (à renseigner).
  static const String storeUrl = '';

  static const String versionNodePath = 'app_config/version_control';

  /// Initialise Firebase ; un échec ne doit jamais empêcher l'app de démarrer.
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: apiKey,
          appId: appId,
          messagingSenderId: messagingSenderId,
          projectId: projectId,
        ),
      );
    } catch (_) {}
  }
}
