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
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../feature/app_version/data/app_version_info.dart' as _i695;
import '../../feature/app_version/data/local_service/app_update_dismissed_storage.dart'
    as _i339;
import '../../feature/app_version/data/remote_service/app_version_node_reader.dart'
    as _i287;
import '../../feature/app_version/data/remote_service/app_version_remote_service.dart'
    as _i466;
import '../../feature/app_version/data/remote_service/app_version_remote_service_impl.dart'
    as _i644;
import '../../feature/app_version/data/repository/app_version_repository_impl.dart'
    as _i555;
import '../../feature/app_version/domaine/repository/app_version_repository.dart'
    as _i999;
import '../../feature/app_version/domaine/usecase/check_app_version_usecase.dart'
    as _i500;
import '../../feature/app_version/domaine/usecase/open_store_usecase.dart'
    as _i811;
import '../../feature/app_version/presentation/bloc/app_version_bloc.dart'
    as _i617;
import '../../feature/auth/data/remote_service/remote_service_repository.dart'
    as _i455;
import '../../feature/auth/data/remote_service/remote_service_repository_impl.dart'
    as _i993;
import '../../feature/auth/data/repository/auth_repository_impl.dart' as _i648;
import '../../feature/auth/domaine/repository/auth_repository.dart' as _i503;
import '../../feature/auth/domaine/usecase/authen_login_usecase.dart' as _i557;
import '../../feature/auth/domaine/usecase/authen_logout_usecase.dart' as _i946;
import '../../feature/auth/domaine/usecase/authen_register_usecase.dart'
    as _i923;
import '../../feature/auth/presentation/bloc/login_bloc.dart' as _i5;
import '../../feature/auth/presentation/bloc/logout_bloc.dart' as _i734;
import '../../feature/auth/presentation/bloc/register_bloc.dart' as _i633;
import '../../feature/bible/data/remote_service/bible_remote_service.dart'
    as _i805;
import '../../feature/bible/data/remote_service/bible_remote_service_impl.dart'
    as _i726;
import '../../feature/bible/data/repository/bible_repository_impl.dart'
    as _i1013;
import '../../feature/bible/domaine/repository/bible_repository.dart' as _i1026;
import '../../feature/bible/domaine/usecase/get_bible_books_usecase.dart'
    as _i75;
import '../../feature/bible/domaine/usecase/get_bible_chapters_usecase.dart'
    as _i212;
import '../../feature/bible/domaine/usecase/get_bible_marks_usecase.dart'
    as _i1001;
import '../../feature/bible/domaine/usecase/get_bible_translations_usecase.dart'
    as _i122;
import '../../feature/bible/domaine/usecase/get_bible_verses_usecase.dart'
    as _i692;
import '../../feature/bible/domaine/usecase/get_reading_plan_usecase.dart'
    as _i767;
import '../../feature/bible/domaine/usecase/get_reading_plans_usecase.dart'
    as _i712;
import '../../feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart'
    as _i1000;
import '../../feature/bible/domaine/usecase/mark_reading_plan_day_usecase.dart'
    as _i214;
import '../../feature/bible/domaine/usecase/search_bible_verses_usecase.dart'
    as _i111;
import '../../feature/bible/domaine/usecase/set_bible_mark_usecase.dart'
    as _i345;
import '../../feature/bible/domaine/usecase/start_reading_plan_usecase.dart'
    as _i20;
import '../../feature/bible/presentation/bloc/bible_bookmarks_bloc.dart'
    as _i644;
import '../../feature/bible/presentation/bloc/bible_reader_bloc.dart' as _i875;
import '../../feature/bible/presentation/bloc/bible_search_bloc.dart' as _i1049;
import '../../feature/bible/presentation/bloc/reading_plan_detail_bloc.dart'
    as _i664;
import '../../feature/bible/presentation/bloc/reading_plans_bloc.dart' as _i857;
import '../../feature/bible/presentation/bloc/verse_of_the_day_bloc.dart'
    as _i79;
import '../../feature/content-view/data/remote_service/content_view_remote_service.dart'
    as _i770;
import '../../feature/content-view/data/remote_service/content_view_remote_service_impl.dart'
    as _i1002;
import '../../feature/content-view/data/repository/content_view_repository_impl.dart'
    as _i770;
import '../../feature/content-view/domaine/repository/content_view_repository.dart'
    as _i212;
import '../../feature/content-view/domaine/usecase/record_content_view_usecase.dart'
    as _i885;
import '../../feature/content-view/presentation/bloc/content_view_bloc.dart'
    as _i23;
import '../../feature/contents/data/remote_service/contents_remote_service.dart'
    as _i51;
import '../../feature/contents/data/remote_service/contents_remote_service_impl.dart'
    as _i255;
import '../../feature/contents/data/repository/contents_repository_impl.dart'
    as _i520;
import '../../feature/contents/domaine/repository/contents_repository.dart'
    as _i406;
import '../../feature/contents/domaine/usecase/get_contents_usecase.dart'
    as _i217;
import '../../feature/contents/domaine/usecase/search_contents_usecase.dart'
    as _i960;
import '../../feature/contents/presentation/bloc/content_search_bloc.dart'
    as _i341;
import '../../feature/contents/presentation/bloc/contents_catalog_bloc.dart'
    as _i8;
import '../../feature/favorites/data/remote_service/favorites_remote_service.dart'
    as _i935;
import '../../feature/favorites/data/remote_service/favorites_remote_service_impl.dart'
    as _i49;
import '../../feature/favorites/data/repository/favorites_repository_impl.dart'
    as _i271;
import '../../feature/favorites/domaine/repository/favorites_repository.dart'
    as _i650;
import '../../feature/favorites/domaine/usecase/content_favorite_usecases.dart'
    as _i200;
import '../../feature/favorites/presentation/bloc/content_favorite_bloc.dart'
    as _i667;
import '../../feature/feature_update/data/local_service/feature_update_seen_storage.dart'
    as _i790;
import '../../feature/feature_update/data/remote_service/feature_update_remote_service.dart'
    as _i927;
import '../../feature/feature_update/data/remote_service/feature_update_remote_service_impl.dart'
    as _i1064;
import '../../feature/feature_update/data/repository/feature_update_repository_impl.dart'
    as _i544;
import '../../feature/feature_update/domaine/repository/feature_update_repository.dart'
    as _i1;
import '../../feature/feature_update/domaine/usecase/check_feature_update_usecase.dart'
    as _i617;
import '../../feature/feature_update/domaine/usecase/mark_feature_update_seen_usecase.dart'
    as _i222;
import '../../feature/feature_update/presentation/bloc/feature_update_bloc.dart'
    as _i1060;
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
import '../../feature/home/domaine/usecase/get_emissions_usecase.dart' as _i231;
import '../../feature/home/domaine/usecase/get_home_hero_slides_usecase.dart'
    as _i462;
import '../../feature/home/domaine/usecase/get_popular_contents_usecase.dart'
    as _i766;
import '../../feature/home/domaine/usecase/get_upcoming_events_usecase.dart'
    as _i100;
import '../../feature/home/presentation/bloc/emissions_bloc.dart' as _i658;
import '../../feature/home/presentation/bloc/get_categorie_by_idorslug_bloc.dart'
    as _i76;
import '../../feature/home/presentation/bloc/home_bloc.dart' as _i292;
import '../../feature/home/presentation/bloc/live_stream_bloc.dart' as _i1050;
import '../../feature/home/presentation/bloc/popular_content_bloc.dart'
    as _i417;
import '../../feature/home/presentation/bloc/upcoming_event_bloc.dart' as _i116;
import '../../feature/intervenants/data/remote_service/intervenants_remote_service.dart'
    as _i593;
import '../../feature/intervenants/data/remote_service/intervenants_remote_service_impl.dart'
    as _i428;
import '../../feature/intervenants/data/repository/intervenants_repository_impl.dart'
    as _i1064;
import '../../feature/intervenants/domaine/repository/intervenants_repository.dart'
    as _i607;
import '../../feature/intervenants/domaine/usecase/get_intervenant_usecase.dart'
    as _i568;
import '../../feature/intervenants/domaine/usecase/get_intervenants_usecase.dart'
    as _i987;
import '../../feature/intervenants/presentation/bloc/home_intervenants_bloc.dart'
    as _i958;
import '../../feature/intervenants/presentation/bloc/intervenant_contents_bloc.dart'
    as _i828;
import '../../feature/intervenants/presentation/bloc/intervenant_detail_bloc.dart'
    as _i181;
import '../../feature/library/data/remote_service/library_remote_service.dart'
    as _i136;
import '../../feature/library/data/remote_service/library_remote_service_impl.dart'
    as _i181;
import '../../feature/library/data/repository/library_repository_impl.dart'
    as _i926;
import '../../feature/library/domaine/repository/library_repository.dart'
    as _i891;
import '../../feature/library/domaine/usecase/get_authors_usecase.dart'
    as _i165;
import '../../feature/library/domaine/usecase/get_book_download_usecase.dart'
    as _i997;
import '../../feature/library/domaine/usecase/get_book_usecase.dart' as _i1028;
import '../../feature/library/domaine/usecase/get_books_usecase.dart' as _i333;
import '../../feature/library/domaine/usecase/get_shelf_usecase.dart' as _i745;
import '../../feature/library/presentation/bloc/book_detail_bloc.dart' as _i421;
import '../../feature/library/presentation/bloc/book_download_bloc.dart'
    as _i1041;
import '../../feature/library/presentation/bloc/library_browse_bloc.dart'
    as _i364;
import '../../feature/library/presentation/bloc/library_catalog_bloc.dart'
    as _i93;
import '../../feature/live/data/remote_service/live_remote_service.dart'
    as _i140;
import '../../feature/live/data/remote_service/live_remote_service_impl.dart'
    as _i470;
import '../../feature/live/data/repository/live_repository_impl.dart' as _i408;
import '../../feature/live/domaine/repository/live_repository.dart' as _i797;
import '../../feature/live/domaine/usecase/get_live_chat_messages_usecase.dart'
    as _i1055;
import '../../feature/live/domaine/usecase/get_live_stream_usecase.dart'
    as _i540;
import '../../feature/live/domaine/usecase/get_live_streams_usecase.dart'
    as _i791;
import '../../feature/live/domaine/usecase/get_live_viewer_count_usecase.dart'
    as _i260;
import '../../feature/live/domaine/usecase/get_live_viewer_counts_usecase.dart'
    as _i367;
import '../../feature/live/domaine/usecase/get_reminded_live_stream_ids_usecase.dart'
    as _i773;
import '../../feature/live/domaine/usecase/send_live_chat_message_usecase.dart'
    as _i595;
import '../../feature/live/domaine/usecase/set_live_reminder_usecase.dart'
    as _i762;
import '../../feature/live/presentation/bloc/live_chat_bloc.dart' as _i814;
import '../../feature/live/presentation/bloc/live_reminders_bloc.dart' as _i594;
import '../../feature/live/presentation/bloc/live_streams_bloc.dart' as _i483;
import '../../feature/notification/data/remote_service/notification_remote_service.dart'
    as _i1037;
import '../../feature/notification/data/remote_service/notification_remote_service_impl.dart'
    as _i430;
import '../../feature/notification/data/repository/notification_repository_impl.dart'
    as _i253;
import '../../feature/notification/domaine/repository/notification_repository.dart'
    as _i975;
import '../../feature/notification/domaine/usecase/get_notifications_usecase.dart'
    as _i78;
import '../../feature/notification/domaine/usecase/mark_all_notifications_read_usecase.dart'
    as _i655;
import '../../feature/notification/domaine/usecase/mark_notification_read_usecase.dart'
    as _i966;
import '../../feature/notification/presentation/bloc/notification_bloc.dart'
    as _i179;
import '../../feature/profile/data/remote_service/profile_remote_service.dart'
    as _i1002;
import '../../feature/profile/data/remote_service/profile_remote_service_impl.dart'
    as _i496;
import '../../feature/profile/data/repository/profile_repository_impl.dart'
    as _i681;
import '../../feature/profile/domaine/repository/profile_repository.dart'
    as _i423;
import '../../feature/profile/domaine/usecase/change_password_usecase.dart'
    as _i847;
import '../../feature/profile/domaine/usecase/follow_user_usecase.dart' as _i42;
import '../../feature/profile/domaine/usecase/get_followers_usecase.dart'
    as _i870;
import '../../feature/profile/domaine/usecase/get_following_usecase.dart'
    as _i399;
import '../../feature/profile/domaine/usecase/get_my_profile_usecase.dart'
    as _i284;
import '../../feature/profile/domaine/usecase/get_public_profile_usecase.dart'
    as _i150;
import '../../feature/profile/domaine/usecase/get_subscriptions_usecase.dart'
    as _i988;
import '../../feature/profile/domaine/usecase/search_members_usecase.dart'
    as _i543;
import '../../feature/profile/domaine/usecase/subscribe_usecase.dart' as _i344;
import '../../feature/profile/domaine/usecase/unfollow_user_usecase.dart'
    as _i794;
import '../../feature/profile/domaine/usecase/unsubscribe_usecase.dart'
    as _i471;
import '../../feature/profile/domaine/usecase/update_profile_usecase.dart'
    as _i457;
import '../../feature/profile/presentation/bloc/profile_settings_bloc.dart'
    as _i877;
import '../interceptor/auth_interceptor.dart' as _i681;
import '../storage/auth_token_storage.dart' as _i32;
import 'injection_container.dart' as _i809;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectableModule = _$InjectableModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => injectableModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i519.Client>(() => injectableModule.httpClient);
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => injectableModule.prefs);
    gh.lazySingleton<_i695.PackageInfoClient>(
      () => const _i695.PackageInfoClient(),
    );
    gh.lazySingleton<_i287.AppVersionNodeReader>(
      () => _i287.AppVersionNodeReader(),
    );
    gh.lazySingleton<_i811.StoreLauncher>(() => const _i811.StoreLauncher());
    gh.lazySingleton<_i805.BibleRemoteService>(
      () => _i726.BibleRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i935.FavoritesRemoteService>(
      () => _i49.FavoritesRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i1002.ProfileRemoteService>(
      () => _i496.ProfileRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i811.OpenStoreUsecase>(
      () => _i811.OpenStoreUsecase(gh<_i811.StoreLauncher>()),
    );
    gh.lazySingleton<_i362.HomeRemoteService>(
      () => _i767.HomeRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i136.LibraryRemoteService>(
      () => _i181.LibraryRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i1037.NotificationRemoteService>(
      () => _i430.NotificationRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i681.AuthInterceptor>(
      () => _i681.AuthInterceptor(storage: gh<_i32.AuthTokenStorage>()),
    );
    gh.lazySingleton<_i455.AuthRemoteServiceRepository>(
      () => _i993.RemoteServiceRepositoryImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i339.AppUpdateDismissedStorage>(
      () => _i339.AppUpdateDismissedStorage(
        preferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i790.FeatureUpdateSeenStorage>(
      () => _i790.FeatureUpdateSeenStorage(
        preferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i927.FeatureUpdateRemoteService>(
      () => _i1064.FeatureUpdateRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i891.LibraryRepository>(
      () => _i926.LibraryRepositoryImpl(gh<_i136.LibraryRemoteService>()),
    );
    gh.lazySingleton<_i140.LiveRemoteService>(
      () => _i470.LiveRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i593.IntervenantsRemoteService>(
      () => _i428.IntervenantsRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i32.AuthTokenStorage>(
      () => _i32.AuthTokenStorage(storage: gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i770.ContentViewRemoteService>(
      () => _i1002.ContentViewRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i51.ContentsRemoteService>(
      () => _i255.ContentsRemoteServiceImpl(gh<_i519.Client>()),
    );
    gh.lazySingleton<_i503.AuthRepository>(
      () => _i648.AuthRepositoryImpl(
        gh<_i455.AuthRemoteServiceRepository>(),
        gh<_i32.AuthTokenStorage>(),
      ),
    );
    gh.lazySingleton<_i1026.BibleRepository>(
      () => _i1013.BibleRepositoryImpl(gh<_i805.BibleRemoteService>()),
    );
    gh.lazySingleton<_i650.FavoritesRepository>(
      () => _i271.FavoritesRepositoryImpl(gh<_i935.FavoritesRemoteService>()),
    );
    gh.lazySingleton<_i975.NotificationRepository>(
      () => _i253.NotificationRepositoryImpl(
        gh<_i1037.NotificationRemoteService>(),
      ),
    );
    gh.lazySingleton<_i1.FeatureUpdateRepository>(
      () => _i544.FeatureUpdateRepositoryImpl(
        gh<_i927.FeatureUpdateRemoteService>(),
        gh<_i790.FeatureUpdateSeenStorage>(),
      ),
    );
    gh.lazySingleton<_i466.AppVersionRemoteService>(
      () => _i644.AppVersionRemoteServiceImpl(gh<_i287.AppVersionNodeReader>()),
    );
    gh.lazySingleton<_i200.GetContentCollectionsUsecase>(
      () => _i200.GetContentCollectionsUsecase(gh<_i650.FavoritesRepository>()),
    );
    gh.lazySingleton<_i200.AddFavoriteUsecase>(
      () => _i200.AddFavoriteUsecase(gh<_i650.FavoritesRepository>()),
    );
    gh.lazySingleton<_i200.RemoveFavoriteUsecase>(
      () => _i200.RemoveFavoriteUsecase(gh<_i650.FavoritesRepository>()),
    );
    gh.lazySingleton<_i533.HomeRepository>(
      () => _i435.HomeRepositoryImpl(gh<_i362.HomeRemoteService>()),
    );
    gh.factory<_i667.ContentFavoriteBloc>(
      () => _i667.ContentFavoriteBloc(
        getContentCollections: gh<_i200.GetContentCollectionsUsecase>(),
        addFavorite: gh<_i200.AddFavoriteUsecase>(),
        removeFavorite: gh<_i200.RemoveFavoriteUsecase>(),
      ),
    );
    gh.lazySingleton<_i423.ProfileRepository>(
      () => _i681.ProfileRepositoryImpl(gh<_i1002.ProfileRemoteService>()),
    );
    gh.lazySingleton<_i695.AppVersionInfo>(
      () => _i695.AppVersionInfo(client: gh<_i695.PackageInfoClient>()),
    );
    gh.lazySingleton<_i165.GetAuthorsUsecase>(
      () => _i165.GetAuthorsUsecase(gh<_i891.LibraryRepository>()),
    );
    gh.lazySingleton<_i997.GetBookDownloadUsecase>(
      () => _i997.GetBookDownloadUsecase(gh<_i891.LibraryRepository>()),
    );
    gh.lazySingleton<_i1028.GetBookUsecase>(
      () => _i1028.GetBookUsecase(gh<_i891.LibraryRepository>()),
    );
    gh.lazySingleton<_i333.GetBooksUsecase>(
      () => _i333.GetBooksUsecase(gh<_i891.LibraryRepository>()),
    );
    gh.lazySingleton<_i745.GetShelfUsecase>(
      () => _i745.GetShelfUsecase(gh<_i891.LibraryRepository>()),
    );
    gh.lazySingleton<_i617.CheckFeatureUpdateUseCase>(
      () => _i617.CheckFeatureUpdateUseCase(gh<_i1.FeatureUpdateRepository>()),
    );
    gh.lazySingleton<_i222.MarkFeatureUpdateSeenUsecase>(
      () =>
          _i222.MarkFeatureUpdateSeenUsecase(gh<_i1.FeatureUpdateRepository>()),
    );
    gh.lazySingleton<_i75.GetBibleBooksUsecase>(
      () => _i75.GetBibleBooksUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i212.GetBibleChaptersUsecase>(
      () => _i212.GetBibleChaptersUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i1001.GetBibleMarksUsecase>(
      () => _i1001.GetBibleMarksUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i122.GetBibleTranslationsUsecase>(
      () => _i122.GetBibleTranslationsUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i692.GetBibleVersesUsecase>(
      () => _i692.GetBibleVersesUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i767.GetReadingPlanUsecase>(
      () => _i767.GetReadingPlanUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i712.GetReadingPlansUsecase>(
      () => _i712.GetReadingPlansUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i1000.GetVerseOfTheDayUsecase>(
      () => _i1000.GetVerseOfTheDayUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i214.MarkReadingPlanDayUsecase>(
      () => _i214.MarkReadingPlanDayUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i111.SearchBibleVersesUsecase>(
      () => _i111.SearchBibleVersesUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i345.SetBibleMarkUsecase>(
      () => _i345.SetBibleMarkUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i20.StartReadingPlanUsecase>(
      () => _i20.StartReadingPlanUsecase(gh<_i1026.BibleRepository>()),
    );
    gh.lazySingleton<_i607.IntervenantsRepository>(
      () => _i1064.IntervenantsRepositoryImpl(
        gh<_i593.IntervenantsRemoteService>(),
      ),
    );
    gh.lazySingleton<_i999.AppVersionRepository>(
      () => _i555.AppVersionRepositoryImpl(gh<_i466.AppVersionRemoteService>()),
    );
    gh.factory<_i664.ReadingPlanDetailBloc>(
      () => _i664.ReadingPlanDetailBloc(
        getReadingPlanUsecase: gh<_i767.GetReadingPlanUsecase>(),
        startReadingPlanUsecase: gh<_i20.StartReadingPlanUsecase>(),
        markReadingPlanDayUsecase: gh<_i214.MarkReadingPlanDayUsecase>(),
      ),
    );
    gh.lazySingleton<_i500.CheckAppVersionUseCase>(
      () => _i500.CheckAppVersionUseCase(
        gh<_i999.AppVersionRepository>(),
        gh<_i695.AppVersionInfo>(),
        gh<_i339.AppUpdateDismissedStorage>(),
      ),
    );
    gh.factory<_i79.VerseOfTheDayBloc>(
      () => _i79.VerseOfTheDayBloc(
        getVerseOfTheDayUsecase: gh<_i1000.GetVerseOfTheDayUsecase>(),
      ),
    );
    gh.factory<_i644.BibleBookmarksBloc>(
      () => _i644.BibleBookmarksBloc(
        getBibleMarksUsecase: gh<_i1001.GetBibleMarksUsecase>(),
        setBibleMarkUsecase: gh<_i345.SetBibleMarkUsecase>(),
      ),
    );
    gh.lazySingleton<_i406.ContentsRepository>(
      () => _i520.ContentsRepositoryImpl(gh<_i51.ContentsRemoteService>()),
    );
    gh.factory<_i1049.BibleSearchBloc>(
      () => _i1049.BibleSearchBloc(
        searchBibleVersesUsecase: gh<_i111.SearchBibleVersesUsecase>(),
      ),
    );
    gh.factory<_i364.LibraryBrowseBloc>(
      () =>
          _i364.LibraryBrowseBloc(getBooksUsecase: gh<_i333.GetBooksUsecase>()),
    );
    gh.lazySingleton<_i797.LiveRepository>(
      () => _i408.LiveRepositoryImpl(gh<_i140.LiveRemoteService>()),
    );
    gh.lazySingleton<_i78.GetNotificationsUsecase>(
      () => _i78.GetNotificationsUsecase(gh<_i975.NotificationRepository>()),
    );
    gh.lazySingleton<_i655.MarkAllNotificationsReadUsecase>(
      () => _i655.MarkAllNotificationsReadUsecase(
        gh<_i975.NotificationRepository>(),
      ),
    );
    gh.lazySingleton<_i966.MarkNotificationReadUsecase>(
      () =>
          _i966.MarkNotificationReadUsecase(gh<_i975.NotificationRepository>()),
    );
    gh.lazySingleton<_i212.ContentViewRepository>(
      () =>
          _i770.ContentViewRepositoryImpl(gh<_i770.ContentViewRemoteService>()),
    );
    gh.factory<_i1060.FeatureUpdateBloc>(
      () => _i1060.FeatureUpdateBloc(
        checkFeatureUpdateUseCase: gh<_i617.CheckFeatureUpdateUseCase>(),
        markFeatureUpdateSeenUsecase: gh<_i222.MarkFeatureUpdateSeenUsecase>(),
      ),
    );
    gh.factory<_i1041.BookDownloadBloc>(
      () => _i1041.BookDownloadBloc(
        getBookDownloadUsecase: gh<_i997.GetBookDownloadUsecase>(),
      ),
    );
    gh.lazySingleton<_i557.AuthenLoginUsecase>(
      () => _i557.AuthenLoginUsecase(gh<_i503.AuthRepository>()),
    );
    gh.lazySingleton<_i946.AuthenLogoutUsecase>(
      () => _i946.AuthenLogoutUsecase(gh<_i503.AuthRepository>()),
    );
    gh.lazySingleton<_i923.AuthenRegisterUsecase>(
      () => _i923.AuthenRegisterUsecase(gh<_i503.AuthRepository>()),
    );
    gh.factory<_i633.RegisterBloc>(
      () => _i633.RegisterBloc(repository: gh<_i923.AuthenRegisterUsecase>()),
    );
    gh.factory<_i617.AppVersionBloc>(
      () => _i617.AppVersionBloc(
        checkAppVersionUseCase: gh<_i500.CheckAppVersionUseCase>(),
        openStoreUsecase: gh<_i811.OpenStoreUsecase>(),
        dismissedStorage: gh<_i339.AppUpdateDismissedStorage>(),
      ),
    );
    gh.factory<_i857.ReadingPlansBloc>(
      () => _i857.ReadingPlansBloc(
        getReadingPlansUsecase: gh<_i712.GetReadingPlansUsecase>(),
      ),
    );
    gh.lazySingleton<_i847.ChangePasswordUsecase>(
      () => _i847.ChangePasswordUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i42.FollowUserUsecase>(
      () => _i42.FollowUserUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i870.GetFollowersUsecase>(
      () => _i870.GetFollowersUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i399.GetFollowingUsecase>(
      () => _i399.GetFollowingUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i284.GetMyProfileUsecase>(
      () => _i284.GetMyProfileUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i150.GetPublicProfileUsecase>(
      () => _i150.GetPublicProfileUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i988.GetSubscriptionsUsecase>(
      () => _i988.GetSubscriptionsUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i543.SearchMembersUsecase>(
      () => _i543.SearchMembersUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i344.SubscribeUsecase>(
      () => _i344.SubscribeUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i794.UnfollowUserUsecase>(
      () => _i794.UnfollowUserUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i471.UnsubscribeUsecase>(
      () => _i471.UnsubscribeUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.lazySingleton<_i457.UpdateProfileUsecase>(
      () => _i457.UpdateProfileUsecase(gh<_i423.ProfileRepository>()),
    );
    gh.factory<_i5.AuthenLoginBloc>(
      () => _i5.AuthenLoginBloc(repository: gh<_i557.AuthenLoginUsecase>()),
    );
    gh.factory<_i877.ProfileSettingsBloc>(
      () => _i877.ProfileSettingsBloc(
        getMyProfileUsecase: gh<_i284.GetMyProfileUsecase>(),
        updateProfileUsecase: gh<_i457.UpdateProfileUsecase>(),
        changePasswordUsecase: gh<_i847.ChangePasswordUsecase>(),
      ),
    );
    gh.lazySingleton<_i1055.GetLiveChatMessagesUsecase>(
      () => _i1055.GetLiveChatMessagesUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i540.GetLiveStreamUsecase>(
      () => _i540.GetLiveStreamUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i791.GetLiveStreamsUsecase>(
      () => _i791.GetLiveStreamsUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i260.GetLiveViewerCountUsecase>(
      () => _i260.GetLiveViewerCountUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i367.GetLiveViewerCountsUsecase>(
      () => _i367.GetLiveViewerCountsUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i773.GetRemindedLiveStreamIdsUsecase>(
      () => _i773.GetRemindedLiveStreamIdsUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i595.SendLiveChatMessageUsecase>(
      () => _i595.SendLiveChatMessageUsecase(gh<_i797.LiveRepository>()),
    );
    gh.lazySingleton<_i762.SetLiveReminderUsecase>(
      () => _i762.SetLiveReminderUsecase(gh<_i797.LiveRepository>()),
    );
    gh.factory<_i421.BookDetailBloc>(
      () => _i421.BookDetailBloc(getBookUsecase: gh<_i1028.GetBookUsecase>()),
    );
    gh.lazySingleton<_i568.GetIntervenantUsecase>(
      () => _i568.GetIntervenantUsecase(gh<_i607.IntervenantsRepository>()),
    );
    gh.lazySingleton<_i987.GetIntervenantsUsecase>(
      () => _i987.GetIntervenantsUsecase(gh<_i607.IntervenantsRepository>()),
    );
    gh.factory<_i734.LogoutBloc>(
      () => _i734.LogoutBloc(logoutUsecase: gh<_i946.AuthenLogoutUsecase>()),
    );
    gh.factory<_i875.BibleReaderBloc>(
      () => _i875.BibleReaderBloc(
        getBibleTranslationsUsecase: gh<_i122.GetBibleTranslationsUsecase>(),
        getBibleBooksUsecase: gh<_i75.GetBibleBooksUsecase>(),
        getBibleChaptersUsecase: gh<_i212.GetBibleChaptersUsecase>(),
        getBibleVersesUsecase: gh<_i692.GetBibleVersesUsecase>(),
      ),
    );
    gh.lazySingleton<_i217.GetContentsUsecase>(
      () => _i217.GetContentsUsecase(gh<_i406.ContentsRepository>()),
    );
    gh.lazySingleton<_i960.SearchContentsUsecase>(
      () => _i960.SearchContentsUsecase(gh<_i406.ContentsRepository>()),
    );
    gh.factory<_i93.LibraryCatalogBloc>(
      () => _i93.LibraryCatalogBloc(
        getBooksUsecase: gh<_i333.GetBooksUsecase>(),
        getShelfUsecase: gh<_i745.GetShelfUsecase>(),
      ),
    );
    gh.lazySingleton<_i707.GetCategoriesContentsUsecase>(
      () => _i707.GetCategoriesContentsUsecase(gh<_i533.HomeRepository>()),
    );
    gh.lazySingleton<_i130.GetCategoriesContentsByIdSlugUsecase>(
      () => _i130.GetCategoriesContentsByIdSlugUsecase(
        gh<_i533.HomeRepository>(),
      ),
    );
    gh.lazySingleton<_i231.GetEmissionsUsecase>(
      () => _i231.GetEmissionsUsecase(gh<_i533.HomeRepository>()),
    );
    gh.lazySingleton<_i462.GetHomeHeroSlidesUsecase>(
      () => _i462.GetHomeHeroSlidesUsecase(gh<_i533.HomeRepository>()),
    );
    gh.lazySingleton<_i766.GetPopularContentsUsecase>(
      () => _i766.GetPopularContentsUsecase(gh<_i533.HomeRepository>()),
    );
    gh.lazySingleton<_i100.GetUpcomingEventsUsecase>(
      () => _i100.GetUpcomingEventsUsecase(gh<_i533.HomeRepository>()),
    );
    gh.factory<_i292.CategoriContentBloc>(
      () => _i292.CategoriContentBloc(
        getCategoriesContentsUsecase: gh<_i707.GetCategoriesContentsUsecase>(),
      ),
    );
    gh.factory<_i594.LiveRemindersBloc>(
      () => _i594.LiveRemindersBloc(
        getRemindedLiveStreamIdsUsecase:
            gh<_i773.GetRemindedLiveStreamIdsUsecase>(),
        setLiveReminderUsecase: gh<_i762.SetLiveReminderUsecase>(),
      ),
    );
    gh.factory<_i814.LiveChatBloc>(
      () => _i814.LiveChatBloc(
        getLiveChatMessagesUsecase: gh<_i1055.GetLiveChatMessagesUsecase>(),
        sendLiveChatMessageUsecase: gh<_i595.SendLiveChatMessageUsecase>(),
      ),
    );
    gh.factory<_i181.IntervenantDetailBloc>(
      () => _i181.IntervenantDetailBloc(
        getIntervenantUsecase: gh<_i568.GetIntervenantUsecase>(),
      ),
    );
    gh.factory<_i76.GetCategoriContentByIdOrSlugBloc>(
      () => _i76.GetCategoriContentByIdOrSlugBloc(
        getCategoriesContentsByIdSlugUsecase:
            gh<_i130.GetCategoriesContentsByIdSlugUsecase>(),
      ),
    );
    gh.factory<_i179.NotificationBloc>(
      () => _i179.NotificationBloc(
        getNotifications: gh<_i78.GetNotificationsUsecase>(),
        markNotificationRead: gh<_i966.MarkNotificationReadUsecase>(),
        markAllNotificationsRead: gh<_i655.MarkAllNotificationsReadUsecase>(),
      ),
    );
    gh.lazySingleton<_i885.RecordContentViewUsecase>(
      () => _i885.RecordContentViewUsecase(gh<_i212.ContentViewRepository>()),
    );
    gh.factory<_i341.ContentSearchBloc>(
      () => _i341.ContentSearchBloc(
        searchContentsUsecase: gh<_i960.SearchContentsUsecase>(),
      ),
    );
    gh.factory<_i483.LiveStreamsBloc>(
      () => _i483.LiveStreamsBloc(
        getLiveStreamsUsecase: gh<_i791.GetLiveStreamsUsecase>(),
        getLiveViewerCountsUsecase: gh<_i367.GetLiveViewerCountsUsecase>(),
      ),
    );
    gh.factory<_i8.ContentsCatalogBloc>(
      () => _i8.ContentsCatalogBloc(
        getContentsUsecase: gh<_i217.GetContentsUsecase>(),
      ),
    );
    gh.factory<_i828.IntervenantContentsBloc>(
      () => _i828.IntervenantContentsBloc(
        getContentsUsecase: gh<_i217.GetContentsUsecase>(),
      ),
    );
    gh.factory<_i1050.LiveStreamBloc>(
      () => _i1050.LiveStreamBloc(
        getLiveStreamsUsecase: gh<_i791.GetLiveStreamsUsecase>(),
      ),
    );
    gh.factory<_i417.PopularContentBloc>(
      () => _i417.PopularContentBloc(
        getPopularContentsUsecase: gh<_i766.GetPopularContentsUsecase>(),
      ),
    );
    gh.factory<_i958.HomeIntervenantsBloc>(
      () => _i958.HomeIntervenantsBloc(
        getIntervenantsUsecase: gh<_i987.GetIntervenantsUsecase>(),
      ),
    );
    gh.factory<_i116.UpcomingEventBloc>(
      () => _i116.UpcomingEventBloc(
        getUpcomingEventsUsecase: gh<_i100.GetUpcomingEventsUsecase>(),
      ),
    );
    gh.factory<_i658.EmissionsBloc>(
      () => _i658.EmissionsBloc(
        getEmissionsUsecase: gh<_i231.GetEmissionsUsecase>(),
      ),
    );
    gh.factory<_i23.ContentViewBloc>(
      () => _i23.ContentViewBloc(
        recordContentViewUsecase: gh<_i885.RecordContentViewUsecase>(),
      ),
    );
    return this;
  }
}

class _$InjectableModule extends _i809.InjectableModule {}
