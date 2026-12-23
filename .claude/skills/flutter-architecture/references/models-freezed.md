# Modeles Freezed et JSON

## Modele API (data)

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:<package>/feature/<feature>/domaine/entities/<entity>.dart';

part '<name>_model.freezed.dart';
part '<name>_model.g.dart';

@freezed
abstract class ItemModel with _$ItemModel {
  const factory ItemModel({
    required String id,
    required String title,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ItemModel;

  factory ItemModel.fromJson(Map<String, dynamic> json) =>
      _$ItemModelFromJson(json);
}

extension ItemModelMapper on ItemModel {
  Item toDomain() => Item(id: id, title: title, createdAt: createdAt);
}
```

Regles :
- `@freezed abstract class` + `with _$X` (Freezed 3), `part 'x.freezed.dart'`.
- Ajouter `part 'x.g.dart'` **uniquement** si `fromJson`/`toJson` sont generes.
- Le modele ne contient **aucune logique metier** ni getter d'affichage.
- `@JsonKey(name: ...)` pour mapper les champs snake_case/camelCase backend.
- Converter generique dans `core` si un champ arrive en `int` ou `String`
  (ex. `IntOrStringConverter`).
- `fromJson` manuel tolere seulement pour un modele tres simple et isole;
  preferer Freezed.
- Si le backend renvoie un champ polymorphe, parser dans le `fromJson`
  (factory) et documenter dans le modele.

## Entite (domaine)

```dart
@freezed
abstract class Item with _$Item {
  factory Item({
    required String id,
    required String title,
    required DateTime createdAt,
  }) = _Item;
}
```

- Freezed par defaut pour les entites assimilables a des DTO.
- Classe `Equatable` ou classe pure acceptable si l'entite porte de la logique
  (comparaison de versions, calculs, invariants) ou doit rester sans generation.
- Les champs restent `final`, constructeur `const` quand possible.
- Pas de champs d'affichage derives de l'UI (libelles, couleurs) dans l'entite:
  les mapped/formatteurs vont dans `presentation` ou `core/extention`.

## Parametres de requete et resultats

- Un fichier par famille si plusieurs classes tres liees (`search_result.dart`
  contient `SearchHit`, `SearchMeta`, `SearchResult`), sinon un fichier par
  classe.
- Params d'usecase : classe `const` simple, pas de Freezed necessaire.

## Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

- Ne jamais editer `.freezed.dart` / `.g.dart`; les exclure de l'analyse et
  du lint (voir `analysis_options.yaml`).
- Apres modification d'un champ, regenerer puis corriger toutes les erreurs
  de constructeur dans data/domaine/presentation/tests.
- Ajouter `toString`/`copyWith`/`==` : fournis gratuitement par Freezed.
