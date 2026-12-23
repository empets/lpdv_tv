# Conventions de nommage

| Element | Convention | Exemple |
|---|---|---|
| Dossier feature | `snake_case` | `feature/library/`, `feature/app_version/` |
| Couche domaine | toujours `domaine/` | `feature/contents/domaine/` |
| Entite | `<nom>.dart` sans suffixe | `book.dart`, `live_stream.dart` |
| Modele API | suffixe `Model` | `book_model.dart`, `search_result_model.dart` |
| Service distant (contrat) | suffixe `RemoteService` | `library_remote_service.dart` |
| Service distant (impl) | suffixe `RemoteServiceImpl` | `library_remote_service_impl.dart` |
| Stockage local | suffixe `Storage` | `auth_token_storage.dart` |
| Repository (contrat) | suffixe `Repository` | `library_repository.dart` |
| Repository (impl) | suffixe `RepositoryImpl` | `library_repository_impl.dart` |
| Params d'usecase | `<Action>Params` | `GetBooksParams`, `GetLiveStreamsParams` |
| Usecase | `<Action>Usecase` | `GetBooksUsecase`, `GetNotificationsUsecase` |
| BLoC | suffixe `Bloc` | `NotificationBloc`, `LibraryBrowseBloc` |
| Event | `<Sujet><Action>Requested/Pressed/Dismissed` | `NotificationsLoadRequested` |
| State | `<Sujet><Adjectif>` ou `initial()` | `AppVersionOutdated`, `ApiState.load()` |
| Page | suffixe `Screen` | `notification_screen.dart`, `book_detail_screen.dart` |
| Widget | nom metier descriptif | `book_card.dart`, `live_teaser.dart` |
| Test | miroir + `_test.dart` | `test/feature/library/library_screen_test.dart` |
| Constante de code d'erreur | `FailureCode.<camelCase>` | `FailureCode.errorTimeOut` |

## Regles

- Classes Dart en `UpperCamelCase`, membres/params en `lowerCamelCase`,
  constantes en `lowerCamelCase` (style Dart), fichiers en `snake_case`.
- Pas de suffixe `Impl` sur les contrats, uniquement sur les implementations.
- Un fichier = une classe principale (les classes satellites comme `XModel`
  + `XListModel` dans le meme fichier sont tolerees si tres liees, mais
  prefere un fichier par modele/entite).
- Les events et states vivent dans des fichiers dedies :
  `<feature>_event.dart`, `<feature>_state.dart` (meme pour `@freezed`).
- Les dossiers de presentation : `bloc/`, `page/`, `widget/` (jamais
  `pages/`, `screens/`, `blocs/`).
- Eviter les fautes de nommage (`cutome_widgets`, `prensentation`,
  `constat`) : preferer `custom_widgets`, `presentation`, `constants`
  (ou `core/app_color`).
- Abreviations : `usercase` (historique) doit etre `usecase` dans tout
  nouveau code.
- Nommer en anglais pour le code (classes, fichiers, variables) ; les
  commentaires et messages utilisateur peuvent etre en francais.

## Exemples reels (anonymises)

```dart
// feature/notification/domaine/usecase/get_notifications_usecase.dart
class GetNotificationsParams {
  const GetNotificationsParams({this.page = 1, this.perPage = 20});
  final int page;
  final int perPage;
}

@lazySingleton
class GetNotificationsUsecase
    implements UseCase<NotificationPage, GetNotificationsParams> {
  GetNotificationsUsecase(this.repository);
  final NotificationRepository repository;

  @override
  Future<Either<Failure, NotificationPage>> call(
    GetNotificationsParams params,
  ) => repository.getNotifications(page: params.page, perPage: params.perPage);
}
```

```dart
// feature/notification/data/repository/notification_repository_impl.dart
@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._remoteService);
  final NotificationRemoteService _remoteService;

  @override
  Future<Either<Failure, NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  }) => handlerRequestMapToDomain(
    request: () =>
        _remoteService.getNotifications(page: page, perPage: perPage),
    mapping: (model) => model.toDomain(),
  );
}
```
