import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/cutome_widgets/production_form_customer.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';
import 'package:lpdv_tv/core/session/session_scope.dart';
import 'package:lpdv_tv/core/session/session_switcher.dart';
import 'package:lpdv_tv/core/storage/auth_token_storage.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/request/auth_request.dart';
import 'package:lpdv_tv/feature/auth/domaine/entities/respons/auth_respons.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_login_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/event/register_event.dart';
import 'package:lpdv_tv/feature/auth/presentation/bloc/login_bloc.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/login_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthenLoginUsecase extends Mock implements AuthenLoginUsecase {}

class _FakeTokenStorage extends AuthTokenStorage {
  _FakeTokenStorage({this.accessToken});

  String? accessToken;

  @override
  Future<String?> getAccessToken() async => accessToken;
}

void main() {
  setUpAll(() {
    registerFallbackValue(RequestAuthLogin(email: 'a@b.com', password: 'x'));
  });

  tearDown(getIt.reset);

  testWidgets('login success notifies the root session', (tester) async {
    final loginUsecase = _MockAuthenLoginUsecase();
    when(() => loginUsecase.call(any())).thenAnswer(
      (_) async => Right(
        AuthLoginRespons(accessToken: 'access', refreshToken: 'refresh'),
      ),
    );
    getIt.registerSingleton<AuthenLoginUsecase>(loginUsecase);

    final controller = SessionController(
      storage: _FakeTokenStorage(accessToken: null),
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
              unauthenticatedBuilder: (_) => const LoginScreen(),
              authenticatedBuilder: (_) => const Text('overview'),
            ),
          ),
        ),
      ),
    );
    await controller.initialize();
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);

    final loginContext = tester.element(
      find.byType(ProductionFormCustomer).first,
    );
    loginContext.read<AuthenLoginBloc>()
      ..add(EmailChangedLogin('user@example.com'))
      ..add(PasswordChangedLogin('Password1!'))
      ..add(LoginEvent.submitted());
    await tester.pumpAndSettle();

    expect(controller.status, SessionStatus.authenticated);
    expect(find.text('overview'), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });
}
