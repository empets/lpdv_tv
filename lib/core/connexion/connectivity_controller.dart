import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:lpdv_tv/core/connexion/check_connexion.dart';

enum ConnectivityStatus { checking, online, offline }

typedef ReachabilityChecker = Future<bool> Function();

/// Détient l'état de connectivité réel de l'application.
///
/// Vérifie l'accès internet réel au démarrage, à chaque changement de réseau,
/// périodiquement hors ligne et au retour au premier plan.
class ConnectivityController extends ChangeNotifier
    with WidgetsBindingObserver {
  ConnectivityController({
    ReachabilityChecker? reachabilityChecker,
    Stream<List<ConnectivityResult>>? connectivityChanges,
    this.retryInterval = const Duration(seconds: 3),
  }) : _reachabilityChecker = reachabilityChecker ?? hasRealInternet {
    WidgetsBinding.instance.addObserver(this);
    _subscription =
        (connectivityChanges ?? Connectivity().onConnectivityChanged).listen(
          (_) => checkConnectivity(),
        );
    checkConnectivity();
  }

  final ReachabilityChecker _reachabilityChecker;
  final Duration retryInterval;

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _retryTimer;
  ConnectivityStatus _status = ConnectivityStatus.checking;
  bool _checkInProgress = false;
  bool _needsRecheck = false;
  bool _disposed = false;

  ConnectivityStatus get status => _status;

  /// Vérifie l'accès internet réel et met à jour [status].
  ///
  /// Les vérifications sont sérialisées : un appel reçu pendant une
  /// vérification en cours déclenche une nouvelle vérification dès que
  /// celle-ci se termine, sans résultat concurrent ni obsolète.
  Future<void> checkConnectivity() async {
    if (_disposed) return;
    if (_checkInProgress) {
      _needsRecheck = true;
      return;
    }

    _checkInProgress = true;
    try {
      while (!_disposed) {
        _needsRecheck = false;
        final hasInternet = await _safeCheck();
        if (_disposed) return;
        // Un événement réseau est arrivé pendant la vérification : le
        // résultat est obsolète, on relance immédiatement.
        if (_needsRecheck) continue;
        _applyStatus(hasInternet);
        if (!_needsRecheck) return;
      }
    } finally {
      _checkInProgress = false;
    }
  }

  Future<bool> _safeCheck() async {
    try {
      return await _reachabilityChecker();
    } catch (_) {
      return false;
    }
  }

  void _applyStatus(bool hasInternet) {
    final next = hasInternet
        ? ConnectivityStatus.online
        : ConnectivityStatus.offline;
    if (next == _status) {
      if (next == ConnectivityStatus.offline) _startRetryTimer();
      return;
    }
    _status = next;
    if (next == ConnectivityStatus.offline) {
      _startRetryTimer();
    } else {
      _stopRetryTimer();
    }
    notifyListeners();
  }

  void _startRetryTimer() {
    _retryTimer ??= Timer.periodic(retryInterval, (_) => checkConnectivity());
  }

  void _stopRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkConnectivity();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    _subscription?.cancel();
    _subscription = null;
    _stopRetryTimer();
    super.dispose();
  }
}
