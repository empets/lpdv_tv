# Tests

## Outils

- `flutter_test`, `bloc_test`, `mocktail`, `http/testing.dart` (`MockClient`).
- Organisation miroir de `lib/` :
  `test/feature/<feature>/...`, `test/core/...`.
- Nommage `*_test.dart`; noms de tests en anglais descriptif.

## BLoC (`bloc_test`)

```dart
class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;

  setUp(() => repository = _MockItemsRepository());

  ItemsBloc createBloc() => ItemsBloc(getItems: GetItemsUsecase(repository));

  blocTest<ItemsBloc, ItemsState>(
    'loads items and clears loading',
    build: () {
      when(() => repository.getItems(page: 1, perPage: 20))
          .thenAnswer((_) async => Right(const <Item>[]));
      return createBloc();
    },
    act: (bloc) => bloc.add(const ItemsLoadRequested()),
    expect: () => [
      isA<ItemsState>().having((s) => s.isLoading, 'loading', true),
      isA<ItemsState>().having((s) => s.isLoading, 'loading', false),
    ],
  );
}
```

- Mocker le **repository** (pas le usecase) pour tester le vrai usecase.
- `seed: () => ...` pour tester une transition depuis un etat existant.
- Verifier les transitions intermediaires, pas seulement l'etat final.
- Tester : chargement initial, succes, echec (avec donnees existantes
  conservees), pagination, actions.

## RemoteService (`MockClient`)

```dart
test('GET /items sends pagination', () async {
  final requests = <http.Request>[];
  final client = MockClient((request) async {
    requests.add(request);
    return http.Response(jsonEncode({'data': <Object>[]}), 200);
  });
  final service = ItemsRemoteServiceImpl(client);

  await service.getItems(page: 1, perPage: 20);

  expect(requests.single.method, 'GET');
  expect(requests.single.url.queryParameters['page'], '1');
});
```

- `setUpAll(() => AppConfig.setup(Environment.development));` si le service
  lit `AppConfig.baseUrl`.
- Verifier methode, URL, query params, body et parsing de la reponse.

## Repository

- Mocker le `RemoteService` (`Mock implements ItemsRemoteService`).
- Verifier : `Success` -> `Right(entity)`, `ServerError` -> `Left(ServerFailure)`,
  exception -> `Left(Failure)` attendue, et le mapping `model.toDomain()`.
- Un test dedie pour `handlerRequestMapToDomain` couvrant chaque exception.

## Usecase / Domaine

- Mocker le repository; verifier le `Right/Left` et les regles metier pures.
- Les entites avec logique (parsing, comparaison) ont leurs tests unitaires
  dedies (`test/feature/<feature>/domaine/...`), sans Flutter.

## Widgets / Pages

- `testWidgets` + `MaterialApp` + `ScreenUtilInit` si utilise; fournir les
  blocs via `BlocProvider.value` avec des blocs mockes/fakes ou de vrais blocs
  sur repo mocke.
- Tester : rendu nominal, etat loading, etat erreur, theme sombre si critique.
- `tester.pump()` / `pumpAndSettle()`; `addTearDown(bloc.close)`.

## Regles

- Pas de test dependant du reseau reel ni de Firebase reel.
- Pas de `sleep`; utiliser `pump`/`fakeAsync`.
- Chaque bug corrige ajoute un test de non-regression.
- Verifier avec `flutter test --coverage` si la couverture est suivie.
