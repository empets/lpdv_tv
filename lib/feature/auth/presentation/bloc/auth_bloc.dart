// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../data/auth_repository.dart';
// import 'auth_event.dart';
// import 'auth_state.dart';

// /// Gère la session (déconnexion, refresh). Les formulaires ont leur propre Bloc.
// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final AuthRepository _repository;

//   AuthBloc({AuthRepository? repository})
//     : _repository = repository ?? AuthRepository(),
//       super(AuthState.initial()) {
//     on<Logout>(_onLogout);
//     on<Refresh>(_onRefresh);
//   }

//   Future<void> _onLogout(Logout event, Emitter<AuthState> emit) async {
//     await _repository.logout();
//     emit(AuthState.unauthenticated());
//   }

//   Future<void> _onRefresh(Refresh event, Emitter<AuthState> emit) async {
//     emit(AuthState.loading());
//     final accessToken = await _repository.refresh(event.refreshToken);
//     emit(
//       accessToken == null
//           ? AuthState.error(message: 'Session expirée')
//           : AuthState.authenticated(accessToken: accessToken),
//     );
//   }
// }
