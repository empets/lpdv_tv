# Presentation — BLoC

## Principe

- App-wide (session, theme, connectivite) : `ChangeNotifier` + `InheritedNotifier`
  (Scope) ou `ListenableBuilder` — pas de BLoC global.
- Feature : un `Bloc` par ecran/flux, annoté `@injectable`, construit via
  `getIt` ou `BlocProvider` (creation) / `BlocProvider.value` (bloc racine).
- Events et states toujours dans des fichiers dedies.

## Deux styles acceptes

### 1. Style recommande : state/event dedies (Equatable ou Freezed)

Pour les ecrans avec actions multiples, pagination ou erreurs distinctes.

```dart
// <feature>_event.dart
sealed class FeatureEvent {
  const FeatureEvent();
}

class FeatureLoadRequested extends FeatureEvent {
  const FeatureLoadRequested();
}

class FeatureItemPressed extends FeatureEvent {
  const FeatureItemPressed(this.id);
  final String id;
}
```

```dart
// <feature>_state.dart
class FeatureState extends Equatable {
  const FeatureState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  final List<FeatureItem> items;
  final bool isLoading;
  final String? error;

  bool get hasData => items.isNotEmpty;

  FeatureState copyWith({
    List<FeatureItem>? items,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) => FeatureState(
    items: items ?? this.items,
    isLoading: isLoading ?? this.isLoading,
    error: clearError ? null : (error ?? this.error),
  );

  @override
  List<Object?> get props => [items, isLoading, error];
}
```

```dart
// <feature>_bloc.dart
@injectable
class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
  FeatureBloc({required this.getItems}) : super(const FeatureState()) {
    on<FeatureLoadRequested>(_onLoadRequested);
    on<FeatureItemPressed>(_onItemPressed);
  }

  final GetItemsUsecase getItems;

  Future<void> _onLoadRequested(
    FeatureLoadRequested event,
    Emitter<FeatureState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await getItems(const GetItemsParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoading: false,
          error: failure.message ?? 'Une erreur est survenue.',
        ),
      ),
      (items) => emit(
        state.copyWith(items: items, isLoading: false, clearError: true),
      ),
    );
  }
}
```

Points d'attention :
- Utiliser `clearError: true` / `clearActionError: true` car `copyWith(error: null)`
  ne remplace pas une valeur existante.
- Garder les erreurs de chargement (`error`) distinctes des erreurs d'action
  (`actionError`) pour ne pas masquer les donnees deja affichees.
- Verifier `if (!isClosed)` avant `emit` apres un `await` long (ou `emit.isDone`).
- `emit` apres `await` uniquement si le bloc n'a pas ete ferme; en cas de
  catch, logger via `onError` ou un logger sanitisé.

### 2. Style CRUD simple : `ApiState<T>`

Pour une lecture unique sans etat complexe :

```dart
@injectable
class ItemsBloc extends Bloc<FeatureEvent, ApiState<List<Item>>> {
  ItemsBloc({required this.getItems}) : super(const ApiState.initial()) {
    on<FetchItemsEvent>(_onFetch);
  }

  final GetItemsUsecase getItems;

  Future<void> _onFetch(FetchItemsEvent event, Emitter<ApiState<List<Item>>> emit) async {
    emit(const ApiState.load());
    final result = await getItems(const GetItemsParams());
    result.fold(
      (failure) => emit(ApiState.failed(failure.message, failure)),
      (items) => emit(ApiState.success(items)),
    );
  }
}
```

`ApiState<T>` (`@freezed sealed`) : `initial`, `load`, `success(data, {refresh,
hasReachedMax, page, status, error})`, `failed(message, errorType)`.
Conserver `ApiState` pour compatibilite mais ne pas y mettre de logique
specifique a une feature quand un state dedie est plus clair.

## Pagination

- State : `items`, `total`, `page`, `perPage`, `isLoading`, `isLoadingMore`,
  `hasMore => items.length < total`.
- Garder l'ancienne liste en cas d'echec de chargement de la page suivante.
- Guarder contre les doubles appels (`isLoading || isLoadingMore || !hasMore`).
- Mettre a jour `unread`/`total` depuis la metadata renvoyee par l'API, pas
  par calcul local, sauf pour les mutations optimistes locales (mark as read).

## Widgets

- `BlocProvider(create: (_) => getIt<FeatureBloc>()..add(const FeatureLoadRequested()))`
  pour un ecran; `BlocProvider.value` pour un bloc cree au niveau racine.
- `BlocBuilder` pour le rendu, `BlocListener` pour la navigation/snackbars,
  `BlocConsumer` si les deux.
- Guard `if (!context.mounted) return;` apres tout `await` avant utilisation de
  `context`.
- Guard `isCurrentRoute` pour les listeners qui naviguent (pages empilees).
- Ne pas mettre d'appels `getIt` dans `build` ni dans un widget profond :
  injecter le bloc au niveau page.

## Formulaires

- `formz` (`FormzInput`, `FormzSubmissionStatus`) dans `core/model/formz_model/`.
- Le BLoC valide via `Formz.validate([...])`, expose `isValid` dans le state.
