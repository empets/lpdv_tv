## MODIFIED Requirements

### Requirement: Déconnexion authentifiée

Le système SHALL déclencher `POST /auth/logout` via `LogoutBloc` lorsque l'utilisateur appuie sur « Se déconnecter », puis supprimer les tokens stockés et basculer la racine de l'application vers `LoginScreen`.

#### Scenario: Déconnexion réussie

- **WHEN** l'utilisateur authentifié appuie sur « Se déconnecter » et `POST /auth/logout` réussit
- **THEN** le système supprime `accessToken` et `refreshToken` du stockage sécurisé puis affiche `LoginScreen` comme écran racine
- **ET** la pile de navigation authentifiée est libérée sans erreur de disposition des écrans

#### Scenario: Échec de la déconnexion

- **WHEN** `POST /auth/logout` retourne une erreur
- **THEN** le système affiche le message d'erreur backend et conserve la session sans afficher `LoginScreen`
