// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:http/http.dart' as _i519;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/auth/data/remote_service/remote_service_repository.dart'
    as _i455;
import '../../feature/auth/data/remote_service/remote_service_repository_impl.dart'
    as _i993;
import '../../feature/auth/data/repository/auth_repository_impl.dart' as _i648;
import '../../feature/auth/domaine/repository/auth_repository.dart' as _i503;
import '../../feature/auth/domaine/usecase/authen_login_usecase.dart' as _i557;
import '../../feature/auth/domaine/usecase/authen_register_usecase.dart'
    as _i923;
import '../../feature/auth/presentation/bloc/login_bloc.dart' as _i5;
import '../../feature/auth/presentation/bloc/register_bloc.dart' as _i633;
import '../../feature/home/data/remote_service/home_remote_service.dart'
    as _i362;
import '../../feature/home/data/remote_service/home_remote_service_impl.dart'
    as _i767;
import '../../feature/home/data/repository/home_repository_impl.dart' as _i435;
import '../../feature/home/domaine/repository/home_repository.dart' as _i533;
import '../../feature/home/domaine/usecase/authen_register_usecase.dart'
    as _i707;
import '../../feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart'
    as _i130;
import '../../feature/home/presentation/bloc/home_bloc.dart' as _i292;
import '../interceptor/auth_interceptor.dart' as _i681;
import '../storage/auth_token_storage.dart' as _i32;
import 'injection_container.dart' as _i809;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectableModule = _$InjectableModule();
    gh.lazySingleton<_i519.Client>(() => injectableModule.httpClient);
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => injectableModule.prefs);
    gh.lazySingleton<_i362.HomeRemoteService>(
      () => _i767.HomeRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i681.AuthInterceptor>(
      () => _i681.AuthInterceptor(storage: gh<_i32.AuthTokenStorage>()),
    );
    gh.lazySingleton<_i455.AuthRemoteServiceRepository>(
      () => _i993.RemoteServiceRepositoryImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i32.AuthTokenStorage>(
      () => _i32.AuthTokenStorage(storage: gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i503.AuthRepository>(
      () => _i648.AuthRepositoryImpl(
        gh<_i455.AuthRemoteServiceRepository>(),
        gh<_i32.AuthTokenStorage>(),
      ),
    );
    gh.lazySingleton<_i533.HomeRepository>(
      () => _i435.HomeRepositoryImpl(gh<_i362.HomeRemoteService>()),
    );
    gh.lazySingleton<_i557.AuthenLoginUsecase>(
      () => _i557.AuthenLoginUsecase(gh<_i503.AuthRepository>()),
    );
    gh.lazySingleton<_i923.AuthenRegisterUsecase>(
      () => _i923.AuthenRegisterUsecase(gh<_i503.AuthRepository>()),
    );
    gh.factory<_i633.RegisterBloc>(
      () => _i633.RegisterBloc(repository: gh<_i923.AuthenRegisterUsecase>()),
    );
    gh.factory<_i5.AuthenLoginBloc>(
      () => _i5.AuthenLoginBloc(repository: gh<_i557.AuthenLoginUsecase>()),
    );
    gh.lazySingleton<_i707.GetCategoriesContentsUsecase>(
      () => _i707.GetCategoriesContentsUsecase(gh<_i533.HomeRepository>()),
    );
    gh.lazySingleton<_i130.GetCategoriesContentsByIdSlugUsecase>(
      () => _i130.GetCategoriesContentsByIdSlugUsecase(
        gh<_i533.HomeRepository>(),
      ),
    );
    gh.factory<_i292.CategoriContentBloc>(
      () => _i292.CategoriContentBloc(
        getCategoriesContentsUsecase: gh<_i707.GetCategoriesContentsUsecase>(),
      ),
    );
    return this;
  }
}

class _$InjectableModule extends _i809.InjectableModule {}
