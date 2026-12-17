## 1. État de session racine

- [x] 1.1 Créer le contrôleur d'état de session (authentifié / non authentifié) avec résolution initiale depuis `AuthTokenStorage.getAccessToken()` et méthodes de notification de succès login/logout ; vérifier par un test unitaire que l'état initial suit la présence du token et que les transitions notifient les écouteurs.
- [x] 1.2 Brancher `MyApp` sur ce contrôleur pour afficher `LoginScreen` ou `OverviewScreen` selon la session (avec reconstruction par clé de branche) ; vérifier qu'aucun `Navigator.push*` n'est nécessaire pour passer d'un écran à l'autre.

## 2. Suppression des navigations auth dans les écrans

- [x] 2.1 Remplacer la navigation `pushAndRemoveUntil` de `LoginScreen` vers `OverviewScreen` par la notification de session au succès du login ; vérifier que le `BlocListener` conserve l'affichage des erreurs et que la connexion mène à `OverviewScreen`.
- [x] 2.2 Remplacer la navigation `pushAndRemoveUntil` de `ParametresScreen` vers `LoginScreen` par la notification de session au succès de `LogoutBloc` ; vérifier que la déconnexion réussie affiche `LoginScreen` et que l'échec conserve la session avec l'alerte d'erreur.
- [x] 2.3 Supprimer de `HomeScreen` la vérification de session (`_checkSession`), le champ `late final _bloc` dupliqué et sa fermeture dans `dispose()` ; vérifier que `HomeScreen` ne navigue plus vers `LoginScreen` et que le chargement des contenus reste assuré par ses `BlocProvider`.

## 3. Liaison de l'onglet Compte à la session

- [x] 3.1 Vérifier/ajuster `ParametresScreen` pour que la notification de déconnexion soit déclenchée au succès et que le bloc écoute toujours les erreurs ; vérifier le scénario déconnexion puis reconnexion.
- [x] 3.2 Vérifier que `OverviewScreen` recréé après reconnexion repart sur l'onglet Home (`_currentIndex = 0`) et que les onglets Home / En direct / Compte se montent correctement.

## 4. Sécurisation des libérations asynchrones

- [x] 4.1 Rendre `CustomVideoPlayer` robuste au démontage pendant l'initialisation : champs `Player`/`VideoController` nullables ou garde d'initialisation, vérifications `mounted` après chaque `await`, libération sécurisée dans `dispose()` ; vérifier qu'un montage puis démontage immédiat ne produit aucune `LateInitializationError`.
- [x] 4.2 Auditer les autres composants des onglets montés par l'`IndexedStack` (blocs, contrôleurs, abonnements) pour la même classe d'erreur au `dispose()`, corriger si nécessaire ; vérifier par des tests de widget ou une exécution que le démontage de l'onglet ne lève aucune exception.
- [x] 4.3 Vérifier que les requêtes en vol de l'ancienne session ne peuvent pas effacer les nouveaux tokens via l'intercepteur après reconnexion ; couvrir par un test si un changement est nécessaire.

## 5. Vérification d'intégration

- [x] 5.1 Ajouter ou mettre à jour les tests de widget/unitaires couvrant : démarrage sans token → `LoginScreen`, login → `OverviewScreen`, logout → `LoginScreen`, reconnexion → `OverviewScreen` avec onglets et chargement Home déclenché.
- [x] 5.2 Lancer `flutter analyze` et les tests ciblés (`flutter test test/feature/...`) et vérifier qu'ils passent.
- [ ] 5.3 Vérifier manuellement sur l'application le parcours : se connecter → Paramètres → Se déconnecter → LoginScreen → se reconnecter → OverviewScreen affiche Home, En direct et Compte avec leurs contenus, sans écran vide ni exception dans les logs.
