import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/core/session/session_switcher.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_logout_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/logout_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/change_password_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/get_my_profile_usecase.dart';
import 'package:lpdv_tv/feature/profile/domaine/usecase/update_profile_usecase.dart';
import 'package:lpdv_tv/feature/profile/presentation/bloc/profile_settings_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogoutUsecase extends Mock implements AuthenLogoutUsecase {}

class _MockGetMyProfileUsecase extends Mock implements GetMyProfileUsecase {}

class _MockUpdateProfileUsecase extends Mock implements UpdateProfileUsecase {}

class _MockChangePasswordUsecase extends Mock
    implements ChangePasswordUsecase {}

class _FakeTokenStorage extends AuthTokenStorage {
  _FakeTokenStorage({this.accessToken});

  String? accessToken;

  @override
  Future<String?> getAccessToken() async => accessToken;

  @override
  Future<void> clear() async => accessToken = null;
}

void main() {
  tearDown(getIt.reset);

  testWidgets('logout success notifies the root session', (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final logoutUsecase = _MockLogoutUsecase();
    when(
      () => logoutUsecase.call(null),
    ).thenAnswer((_) async => const Right(unit));
    final getMyProfile = _MockGetMyProfileUsecase();
    when(
      () => getMyProfile.call(null),
    ).thenAnswer((_) async => const Left(NetworkFailure(message: 'offline')));
    final updateProfile = _MockUpdateProfileUsecase();
    final changePassword = _MockChangePasswordUsecase();

    getIt.registerFactory<LogoutBloc>(
      () => LogoutBloc(logoutUsecase: logoutUsecase),
    );
    getIt.registerFactory<ProfileSettingsBloc>(
      () => ProfileSettingsBloc(
        getMyProfileUsecase: getMyProfile,
        updateProfileUsecase: updateProfile,
        changePasswordUsecase: changePassword,
      ),
    );

    final controller = SessionController(
      storage: _FakeTokenStorage(accessToken: 'access'),
    );
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => SessionScope(
          controller: controller,
          child: MaterialApp(
            home: SessionSwitcher(
              controller: controller,
              loadingBuilder: (_) => const Text('loading'),
              unauthenticatedBuilder: (_) => const Text('login'),
              authenticatedBuilder: (_) => const ParametresScreen(),
            ),
          ),
        ),
      ),
    );
    await controller.initialize();
    await tester.pump();

    final logoutTile = find.text('Se déconnecter');
    await tester.ensureVisible(logoutTile);
    await tester.tap(logoutTile);
    await tester.pump();
    await tester.pump();

    expect(controller.status, SessionStatus.unauthenticated);
    expect(find.text('login'), findsOneWidget);
  });
}
