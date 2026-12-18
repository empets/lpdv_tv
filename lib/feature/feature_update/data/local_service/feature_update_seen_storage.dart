import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mémorise localement les annonces de fonctionnalités déjà vues ou ignorées.
@lazySingleton
class FeatureUpdateSeenStorage {
  FeatureUpdateSeenStorage({SharedPreferences? preferences})
    : _preferences = preferences;

  static const String seenIdsKey = 'featureUpdateSeenIds';

  SharedPreferences? _preferences;

  Future<SharedPreferences> get _instance async {
    return _preferences ??= await SharedPreferences.getInstance();
  }

  Future<List<String>> _readSeenIds() async {
    return (await _instance).getStringList(seenIdsKey) ?? const [];
  }

  /// Indique si l'annonce [id] a déjà été vue ou ignorée.
  Future<bool> isSeen(String id) async {
    return (await _readSeenIds()).contains(id);
  }

  /// Mémorise l'annonce [id] comme vue ; idempotent.
  Future<void> markSeen(String id) async {
    final seenIds = await _readSeenIds();
    if (seenIds.contains(id)) return;
    await (await _instance).setStringList(seenIdsKey, [...seenIds, id]);
  }
}
