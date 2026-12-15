import 'package:lpdv_tv/core/model/api/api_state.dart';

/// Retourne l'état succès pour lire `data`, `status` et `error`, sinon `null`.
SuccessState<T>? asSuccess<T>(ApiState<T> state) {
  return state is SuccessState<T> ? state : null;
}
