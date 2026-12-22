# Tasks — intervenants-home-detail

## 1. Modèles, service et accès API

- [x] 1.1 Étendre `Intervenant` dans `lib/feature/home/domaine/entities/respons/content_respons.dart` avec `IntervenantChurch` et `IntervenantSocials` (champs nullables `church`/`socials`), ajouter les modèles freezed/json `IntervenantChurchModel`/`IntervenantSocialsModel` et les champs correspondants dans `IntervenantModel` (`content_model.dart`), puis régénérer avec `flutter pub run build_runner build` et vérifier par `flutter analyze`
- [x] 1.2 Créer `IntervenantsRemoteService`/`IntervenantsRemoteServiceImpl` (`GET intervenants?lang=fr`, `GET intervenants/{idOrSlug}?lang=fr`), `IntervenantsRepository`/`IntervenantsRepositoryImpl` et les usecases `GetIntervenantsUsecase`/`GetIntervenantUsecase`, puis vérifier la compilation par `flutter analyze`
- [x] 1.3 Ajouter un test `test/feature/intervenants/intervenants_remote_service_test.dart` vérifiant l'URL et le parsing de `GET /intervenants?lang=fr` (tableau réel) et `GET /intervenants/abraham-gadji?lang=fr` (objet avec `church` et `roles`), puis l'exécuter avec `flutter test test/feature/intervenants`
- [x] 1.4 Étendre `ContentsRemoteService`/`ContentsRepository`/`GetContentsUsecase` (`ContentsQuery`) avec `intervenantId` optionnel (ajouté à la query string s'il est non vide) et ajouter un test vérifiant `GET /contents?intervenantId=<uuid>&lang=fr` dans `test/feature/contents/contents_remote_service_test.dart`, puis vérifier `flutter test test/feature/contents`

## 2. Blocs intervenants

- [x] 2.1 Créer `HomeIntervenantsBloc` (`@injectable`, état `ApiState<List<Intervenant>>`, `FetchIntervenantsEvent` → `GetIntervenantsUsecase(lang: 'fr')`) et vérifier par des tests unitaires succès/vide/échec avec `flutter test`
- [x] 2.2 Créer `IntervenantDetailBloc` (`@injectable`, état `ApiState<Intervenant>`, `FetchIntervenantDetailEvent(idOrSlug)` → `GetIntervenantUsecase`) et `IntervenantContentsBloc` (`@injectable`, état `ApiState<List<Content>>`, `FetchIntervenantContentsEvent(intervenantId)` → `GetContentsUsecase(ContentsQuery(intervenantId: ..., lang: 'fr'))`), puis vérifier par des tests unitaires succès/échec dans `test/feature/intervenants/`
- [x] 2.3 Régénérer l'injection (`flutter pub run build_runner build`) pour enregistrer les nouveaux blocs/usecases et vérifier que `flutter analyze` ne remonte aucune erreur

## 3. Section « Nos intervenants » sur l'accueil

- [x] 3.1 Créer `IntervenantCard` (photo ronde/arrondie avec fallback initiale, nom, titre + rôle, compteur d'enseignements) et `IntervenantsSection` (BlocBuilder : squelette au chargement, `SizedBox.shrink()` si vide/échec, `ListView.horizontal` en succès, tap → `IntervenantDetailScreen`) dans `lib/feature/intervenants/presentation/widget/`, puis vérifier avec `flutter analyze`
- [x] 3.2 Ajouter des tests widget `test/feature/intervenants/intervenants_section_test.dart` vérifiant le rendu des cartes, le masquage en cas de vide/échec et la navigation vers l'écran de détail au tap, exécutés avec `flutter test`
- [x] 3.3 Ajouter `BlocProvider<HomeIntervenantsBloc>` et la section « Nos intervenants » (`_Section(title: 'Nos intervenants', child: IntervenantsSection())`) dans `HomeScreen`, puis vérifier par `flutter analyze` et un test widget de `HomeScreen` ou une vérification ciblée de la section

## 4. Écran de détail et contenus

- [x] 4.1 Créer `IntervenantDetailScreen` (`lib/feature/intervenants/presentation/page/intervenant_detail_screen.dart`) avec couverture/photo, titre/nom, rôles, compteur, biographie, église de rattachement, coordonnées/réseaux sociaux, état chargement/erreur et retour, en fournissant `IntervenantDetailBloc` et `IntervenantContentsBloc` via `getIt`, puis vérifier avec `flutter analyze`
- [x] 4.2 Afficher la liste des contenus de l'intervenant (`ContentCard` horizontal depuis `IntervenantContentsBloc`) avec ouverture de `ContentDetailScreen` au tap, masquage si vide/échec, puis vérifier par `flutter analyze` et tests widget
- [x] 4.3 Ajouter des tests widget `test/feature/intervenants/intervenant_detail_screen_test.dart` couvrant l'affichage des détails (dont église et réseaux), la liste de contenus, la navigation vers un contenu et le cas d'erreur, exécutés avec `flutter test test/feature/intervenants`
- [x] 4.4 Exécuter `flutter analyze` et `flutter test` sur l'ensemble du projet et corriger toute régression introduite

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
