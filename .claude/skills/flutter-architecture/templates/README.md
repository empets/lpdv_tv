# Templates

Copier les fichiers en remplacant les placeholders :

- `{{package}}` : nom du package defini dans `pubspec.yaml` (`snake_case`).
- `{{feature}}` : nom du dossier de feature (`snake_case`, ex. `notifications`).

Correspondance :

| Template | Destination |
|---|---|
| `core/env.dart` | `lib/config/env.dart` |
| `core/*.dart` (autres) | `lib/core/<dossier>/...` (voir `references/architecture.md`) |
| `core/injection_container.dart` | `lib/core/injection/injection_container.dart` |
| `main.dart` | `lib/main.dart` (et variantes `main_staging.dart`, `main_production.dart`) |
| `my_app.dart` | `lib/my_app.dart` |
| `analysis_options.yaml` | `analysis_options.yaml` |
| `pubspec.yaml` | `pubspec.yaml` (ajuster les versions/deps existantes) |
| `feature/domaine/...` | `lib/feature/<feature>/domaine/...` |
| `feature/data/...` | `lib/feature/<feature>/data/...` |
| `feature/presentation/...` | `lib/feature/<feature>/presentation/...` |
| `test/*.dart` | `test/feature/<feature>/...` |

Apres copie :

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

Les templates ne contiennent aucune cle, URL privee ni code metier.
