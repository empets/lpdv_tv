import 'package:flutter/foundation.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';

/// Session état porté par la racine de l'application.
enum SessionStatus { authenticated, unauthenticated }

/// Source unique de vérité pour la session authentifiée.
///
/// L'état initial est résolu une seule fois depuis [AuthTokenStorage] ; les
/// écrans notifient ensuite le succès d'un login/déconnexion au lieu de
/// manipuler eux-mêmes la pile de navigation.
class SessionController extends ChangeNotifier {
  SessionController({AuthTokenStorage? storage})
    : _storage = storage ?? AuthTokenStorage();

  final AuthTokenStorage _storage;

  SessionStatus _status = SessionStatus.unauthenticated;
  bool _isResolved = false;

  SessionStatus get status => _status;

  /// `false` tant que [initialize] n'a pas terminé la lecture du token.
  bool get isResolved => _isResolved;

  bool get isAuthenticated =>
      _isResolved && _status == SessionStatus.authenticated;

  /// Lit le token stocké et publie le statut correspondant.
  Future<void> initialize() async {
    final accessToken = await _storage.getAccessToken();
    _status = _hasToken(accessToken)
        ? SessionStatus.authenticated
        : SessionStatus.unauthenticated;
    _isResolved = true;
    notifyListeners();
  }

  void onLoginSuccess() => _update(SessionStatus.authenticated);

  void onLogoutSuccess() => _update(SessionStatus.unauthenticated);

  void _update(SessionStatus status) {
    final changed = !_isResolved || _status != status;
    _status = status;
    _isResolved = true;
    if (changed) {
      notifyListeners();
    }
  }

  static bool _hasToken(String? token) =>
      token != null && token.trim().isNotEmpty;
}
