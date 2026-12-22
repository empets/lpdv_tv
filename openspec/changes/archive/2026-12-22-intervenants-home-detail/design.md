# Design — intervenants-home-detail

## Context

Voir `proposal.md` — Why. L'application suit une clean architecture par feature (`data/models`, `data/remote_service`, `data/repository`, `domaine/entities`, `domaine/repository`, `domaine/usecase`, `presentation/bloc`, `presentation/page`) avec `getIt`/`injectable`, `ApiState` et `getRequest` (headers posés par l'intercepteur auth).

État actuel vérifié :

- `Intervenant` existe dans `lib/feature/home/domaine/entities/respons/content_respons.dart` (`id`, `name`, `slug`, `title`, `roles`, `bio`, `translations`, `photoUrl`, `coverUrl`, `email`, `phone`, `website`, `churchId`, `contentsCount`, `libraryAuthor`) et `IntervenantModel` (freezed/json) dans `lib/feature/home/data/models/content_model.dart`. Aucun service ni vue ne consomme `GET /intervenants`.
- `GET /intervenants?lang=fr` réel renvoie un **tableau** (non paginé) d'intervenants : `roles` vaut `["orateur"]` (valeurs `orateur`/`animateur`), `socials` est `{}` le plus souvent, `bio` peut être `null`, `contentsCount` varie de 0 à 7.
- `GET /intervenants/{idOrSlug}?lang=fr` renvoie le même objet enrichi d'un objet `church` (`id`, `slug`, `name`, `description`, `address`, `city`, `country`, `pastorName`, `phone`, `email`, `website`, `latitude`, `longitude`, `photoUrl`).
- `GET /contents?intervenantId=<uuid>&lang=fr` est supporté par l'API existante (`GetContentsUsecase` / `ContentsRemoteService` de la feature `contents`), mais `intervenantId` n'est pas encore exposé par le client.
- `HomeScreen` possède un `MultiBlocProvider` pour ses sections (`HomeHeroBloc`, `CategoriContentBloc`, `LibraryCatalogBloc`, `PopularContentBloc`, `UpcomingEventBloc`, `LiveStreamBloc`), le widget `_Section` (titre + contenu horizontal) et `BookDetailScreen`/`ContentDetailScreen` comme modèles d'écrans de détail.

## Goals / Non-Goals

**Goals :**
- Étendre `Intervenant`/`IntervenantModel` avec `church` et `socials` (nullable) sans casser les contenus existants.
- Ajouter le service/repository/usecases `intervenants` (`GET /intervenants`, `GET /intervenants/{idOrSlug}`), et exposer `intervenantId` dans la requête `GET /contents`.
- Ajouter une section « Nos intervenants » réutilisable et testable, branchée dans `HomeScreen`, et un écran `IntervenantDetailScreen` (fiche + contenus).

**Non-Goals :**
- Annuaire complet `/speakers` avec filtres de rôles, abonnement, bibliographie, fiche église, édition.
- Pagination des intervenants (l'API renvoie un tableau) ou des contenus de l'intervenant au-delà d'une première page raisonnable.

## Decisions

### 1. Feature dédiée `lib/feature/intervenants`
Créer une feature `intervenants` (service, repository, usecases, blocs, widgets, page) plutôt que d'étendre la feature `home`, tout en réutilisant l'entité/modèle `Intervenant` de `home` (déjà le schéma OpenAPI `Intervenant`) et le widget `ContentCard`/`ContentDetailScreen` de `contents`/`home`.

Alternative écartée : ajouter les méthodes dans `HomeRemoteService` — mélangerait le catalogue home et les intervenants, et rendrait les tests plus lourds.

### 2. Extension du modèle `Intervenant`
Ajouter dans `content_respons.dart` :
- `IntervenantChurch` (`id`, `slug`, `name`, `description`, `address`, `city`, `country`, `pastorName`, `phone`, `email`, `website`, `latitude`, `longitude`, `photoUrl`) ;
- `IntervenantSocials` (`facebook`, `twitter`, `youtube`, `instagram`) ;
- champs nullables `IntervenantChurch? church` et `IntervenantSocials? socials` sur `Intervenant`.

Ajouter les modèles freezed/json correspondants dans `content_model.dart` (`IntervenantChurchModel`, `IntervenantSocialsModel`, champs `church`/`socials` sur `IntervenantModel` + conversion `toDomain`), puis régénérer avec `build_runner`. Les réponses `/contents` sans `church`/`socials` restent compatibles (champs nullables). Les champs inconnus (`isPublished`, etc. le cas échéant) sont ignorés par `json_serializable`.

### 3. Service distant et repository
`IntervenantsRemoteService`/`IntervenantsRemoteServiceImpl` (`@LazySingleton(as:)`) :
- `getIntervenants({String? role, String? lang})` → `GET intervenants?lang=fr` (et `role` s'il est fourni), parsing d'un tableau `List<IntervenantModel>` ;
- `getIntervenant(String idOrSlug, {String? lang})` → `GET intervenants/$idOrSlug?lang=fr`, parsing `IntervenantModel`.

`IntervenantsRepository`/`IntervenantsRepositoryImpl` via `handlerRequestMapToDomain`, avec usecases `@lazySingleton` `GetIntervenantsUsecase(GetIntervenantsParams({role, lang}))` et `GetIntervenantUsecase(GetIntervenantParams({required idOrSlug, lang}))`.

### 4. Exposition de `intervenantId` dans `GET /contents`
Étendre `ContentsRemoteService.getContents`, `ContentsRemoteServiceImpl`, `ContentsRepository`, `ContentsRepositoryImpl`, `GetContentsUsecase` (`ContentsQuery`) avec un paramètre optionnel `String? intervenantId` ajouté à la query string s'il est non vide. Les appels existants (catalogue, recherche) restent inchangés (`intervenantId` null → URL identique). Ajouter un test de service vérifiant `GET /contents?intervenantId=<uuid>&lang=fr`.

### 5. Blocs
- `HomeIntervenantsBloc` (`@injectable`, état `ApiState<List<Intervenant>>`) : événement `FetchIntervenantsEvent()` → `GetIntervenantsUsecase(GetIntervenantsParams(lang: 'fr'))`.
- `IntervenantDetailBloc` (`@injectable`, état `ApiState<Intervenant>`) : `FetchIntervenantDetailEvent(idOrSlug)` → `GetIntervenantUsecase`.
- `IntervenantContentsBloc` (`@injectable`, état `ApiState<List<Content>>`) : `FetchIntervenantContentsEvent(intervenantId)` → `GetContentsUsecase(ContentsQuery(intervenantId: intervenantId, lang: 'fr'))`.

Séparer détail et contenus permet d'afficher la fiche même si la liste de contenus échoue (section contenus discrète), et facilite les tests.

### 6. Section « Nos intervenants » sur l'accueil
Créer un widget `IntervenantsSection` (pour testabilité) dans `feature/intervenants/presentation/widget/intervenants_section.dart` :
- `BlocBuilder<HomeIntervenantsBloc, ApiState<List<Intervenant>>>` ;
- `initial`/`load` → squelette compact (réutilise `_SkeletonRow` ou équivalent) ;
- `failed` ou liste vide → `SizedBox.shrink()` ;
- `success` → `ListView.horizontal` de cartes `IntervenantCard` (photo ronde/arrondie avec fallback initiale, nom, titre + rôle, éventuellement « X enseignements »), tap → `Navigator.push` vers `IntervenantDetailScreen(intervenant: intervenant)`.

Dans `HomeScreen` : ajouter `BlocProvider<HomeIntervenantsBloc>` au `MultiBlocProvider` (dispatch `FetchIntervenantsEvent()`), insérer `_buildIntervenantsSection()` (widget `_Section(title: 'Nos intervenants', child: const IntervenantsSection())`) dans la colonne, sans toucher aux sections existantes.

### 7. Écran `IntervenantDetailScreen`
`IntervenantDetailScreen({required Intervenant intervenant})` fournit via `getIt` `IntervenantDetailBloc` (dispatch avec `slug` si non vide sinon `id`) et `IntervenantContentsBloc` (dispatch avec `intervenant.id`). Le contenu affiché utilise l'intervenant passé comme fallback pendant le chargement puis la donnée détail en succès.

Structure (scroll vertical, style cohérent avec `BookDetailScreen`/`ContentDetailScreen`) :
- couverture (`coverUrl` + fallback), photo (`photoUrl` + fallback initiale), titre (`title` + nom), badges de rôles (`orateur` → Orateur, `animateur` → Animateur) et compteur « X enseignements » si > 0 ;
- bouton retour flottant ; indicateur de chargement discret pendant le détail ; en cas d'échec, message d'erreur et retour possible ;
- section « Biographie » si `bio` non vide (texte multi-lignes) ;
- section « Église de rattachement » si `church` non nul : photo, nom, adresse/ville/pays ;
- section « Coordonnées »/« Réseaux sociaux » si `email`/`phone`/`website`/`socials` renseignés (ouverture via `url_launcher` pour les URLs) ;
- section « Contenus » : `BlocBuilder<IntervenantContentsBloc, ApiState<List<Content>>>` ; chargement → petit indicateur ; échec ou liste vide → section masquée ; succès → liste horizontale de `ContentCard` (largeur fixe), tap → `ContentDetailScreen(content, contentsList)`. L'identifiant `Intervenant.id` (UUID) est utilisé pour `intervenantId`.

### 8. Tests et vérification
- Test service : `GET /intervenants?lang=fr` (tableau), `GET /intervenants/abraham-gadji?lang=fr` (avec `church`), `GET /contents?intervenantId=<uuid>&lang=fr` (extension de `contents_remote_service_test.dart`).
- Tests blocs (mock repository/usecase) : succès/échec liste, succès/échec détail, succès/vide contenus.
- Tests widget : `IntervenantsSection` (chargement, cartes + tap → détail, vide/erreur masqué) avec bloc mocké/enregistré via `getIt` ; `IntervenantDetailScreen` (détails + église + réseaux + bio, liste de contenus, tap contenu → `ContentDetailScreen`, erreur) avec usecases mockés.
- `flutter pub run build_runner build`, `flutter analyze`, `flutter test`.

## Risks / Trade-offs

- [Extension de `Intervenant`/`IntervenantModel` impacte les contenus existants] → champs `church`/`socials` nullables par défaut ; régénérer freezed/json et vérifier les tests contents/home.
- [`GET /intervenants` peut renvoyer un objet `{data, meta}` selon le contrat alors que le serveur renvoie un tableau] → parser le tableau réel (confirmé) ; prévoir un fallback de parsing si une enveloppe est renvoyée plus tard (hors périmètre immédiat).
- [Certains intervenants n'ont ni bio, ni contenus, ni réseaux] → masquer les sections vides et ne jamais bloquer l'écran.
- [Ouverture de liens externes] → `url_launcher` déjà présent dans le projet ; vérifier `http`/`https` avant lancement.

## Migration Plan

Aucune migration de données. Ajout additif de la feature `intervenants`, extension rétrocompatible du modèle `Intervenant` et de `ContentsQuery`. Rollback = retirer la section de l'accueil et la feature.

## Open Questions

- Aucune question bloquante : l'annuaire filtrable `/speakers`, l'abonnement et la bibliographie sont explicitement hors périmètre.
