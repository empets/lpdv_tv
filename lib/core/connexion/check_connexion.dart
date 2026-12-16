import 'dart:async';
import 'dart:io';

/// Vérifie l'accès internet réel par résolution DNS.
///
/// Retourne `false` si la résolution échoue ou dépasse le délai imparti.
Future<bool> hasRealInternet() async {
  try {
    final result = await InternetAddress.lookup(
      'google.com',
    ).timeout(const Duration(seconds: 5));
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } catch (_) {
    return false;
  }
}
