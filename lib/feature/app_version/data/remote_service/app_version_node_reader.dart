import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:injectable/injectable.dart';
import 'package:lpdv_tv/config/app_firebase.dart';

/// Lecture brute du nœud Realtime Database de la version minimale.
@lazySingleton
class AppVersionNodeReader {
  /// Valeur du nœud, ou `null` s'il est absent ou non configuré.
  Future<Object?> call() async {
    if (AppFirebase.databaseUrl.isEmpty) return null;
    final database = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: AppFirebase.databaseUrl,
    );
    final snapshot = await database.ref(AppFirebase.versionNodePath).get();
    return snapshot.value;
  }
}
