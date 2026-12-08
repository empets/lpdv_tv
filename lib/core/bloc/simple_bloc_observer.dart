import 'dart:developer' as developer;

import 'package:flutter_bloc/flutter_bloc.dart';

/// Observateur global des BLoC : traces de cycle de vie dans la console.
///
/// Activer : `Bloc.observer = const SimpleBlocObserver();` dans `main`.
class SimpleBlocObserver extends BlocObserver {
  const SimpleBlocObserver({this.name = 'Bloc'});

  final String name;

  void _log(String message) => developer.log(message, name: name);

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _log('CREATE ${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    _log('EVENT ${bloc.runtimeType} <- ${event.runtimeType}');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    _log('CHANGE ${bloc.runtimeType} -> ${change.nextState}');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    _log('ERROR ${bloc.runtimeType}: $error');
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    _log('CLOSE ${bloc.runtimeType}');
  }
}
