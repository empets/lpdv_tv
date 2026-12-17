## Purpose

Définit le comportement client mobile des endpoints Profile : récupération du profil courant (`GET /profile`), mise à jour partielle (`PATCH /profile`), modification du mot de passe (`POST /profile/change-password`) et déconnexion (`POST /auth/logout`).

## MODIFIED Requirements

### Requirement: Récupération du profil courant authentifié

Le système SHALL récupérer le profil de l'utilisateur connecté avec `GET /profile` en utilisant le header `Authorization: Bearer <accessToken>`.

#### Scenario: Profil courant retourné avec succès

- **WHEN** l'application mobile authentifiée appelle `GET /profile` avec un token Bearer valide
- **THEN** le système retourne les champs du profil `id`, `name`, `email`, `avatarUrl`, `coverUrl`, `bio`, `phone`, `city`, `country` et les champs optionnels du profil

#### Scenario: Profil courant non authentifié

- **WHEN** la requête retourne `401` après le flux de rafraîchissement du token partagé
- **THEN** le système surface une échec d'authentification et ne retourne pas les données du profil

#### Scenario: Erreur réseau sur la récupération du profil

- **WHEN** la requête `GET /profile` échoue par timeout ou absence de connectivité
- **THEN** le système retourne l'échec réseau partagé

### Requirement: Mise à jour partielle du profil courant

Le système SHALL mettre à jour un sous-ensemble de champs du profil avec `PATCH /profile` en utilisant le header `Authorization: Bearer <accessToken>`, en envoyant uniquement les champs fournis dans le corps JSON.

#### Scenario: Mise à jour d'un sous-ensemble de champs

- **WHEN** l'application envoie une mise à jour avec seulement `name` et `city`
- **THEN** le système appelle `PATCH /profile` avec un corps JSON contenant uniquement `name` et `city`
- **ET** les champs non fournis sont omis du corps

#### Scenario: Effacement explicite d'un champ du profil

- **WHEN** l'application envoie une valeur explicite `null` pour un champ du profil tel que `bio`
- **THEN** le corps JSON inclut `"bio": null`
- **ET** les champs non fournis restent omis

#### Scenario: Erreur de validation de la mise à jour du profil

- **WHEN** `PATCH /profile` retourne `400`
- **THEN** le système surface le message d'erreur du backend comme un échec

#### Scenario: Mise à jour du profil non authentifiée

- **WHEN** la requête retourne `401` après le flux de rafraîchissement du token partagé
## ADDED Requirements

### Requirement: Modification du mot de passe authentifiée

Le système SHALL permettre à l'utilisateur authentifié de modifier son mot de passe avec `POST /profile/change-password` en utilisant le header `Authorization: Bearer <accessToken>` et un corps JSON contenant `currentPassword` et `newPassword`.

#### Scenario: Mot de passe modifié avec succès

- **WHEN** l'application authentifiée envoie `POST /profile/change-password` avec un mot de passe actuel correct et un nouveau mot de passe valide
- **THEN** le système retourne un succès et confirme la modification du mot de passe

#### Scenario: Formulaire de mot de passe invalide

- **WHEN** le formulaire est soumis avec un champ vide, un nouveau mot de passe non conforme ou une confirmation différente
- **THEN** le système affiche les messages d'erreur du formulaire et n'appelle pas `POST /profile/change-password`
- **ET** le bouton de validation reste désactivé tant que le formulaire n'est pas valide

#### Scenario: Échec de la modification du mot de passe

- **WHEN** `POST /profile/change-password` retourne une erreur (mot de passe actuel incorrect ou erreur serveur)
- **THEN** le système affiche le message d'erreur backend sans confirmer la modification

### Requirement: Déconnexion authentifiée

Le système SHALL déclencher `POST /auth/logout` via `LogoutBloc` lorsque l'utilisateur appuie sur « Se déconnecter », puis supprimer les tokens stockés et naviguer vers `LoginScreen`.

#### Scenario: Déconnexion réussie

- **WHEN** l'utilisateur authentifié appuie sur « Se déconnecter » et `POST /auth/logout` réussit
- **THEN** le système supprime `accessToken` et `refreshToken` du stockage sécurisé puis navigue vers `LoginScreen` en vidant la pile de navigation

#### Scenario: Échec de la déconnexion

- **WHEN** `POST /auth/logout` retourne une erreur
- **THEN** le système affiche le message d'erreur backend et conserve la session sans naviguer vers `LoginScreen`

### Requirement: En-tête Profil alimenté par le backend

Le système SHALL afficher dans l'écran Paramètres le nom, l'email et l'avatar provenant du profil chargé via `GET /profile`.

#### Scenario: Profil chargé dans l'en-tête

- **WHEN** l'écran Paramètres charge le profil courant
- **THEN** l'en-tête affiche `name`, `email` et l'avatar `avatarUrl` (ou l'image de repli si absent ou en erreur)

#### Scenario: Modification du profil depuis l'en-tête

- **WHEN** l'utilisateur appuie sur le bouton modifier de l'en-tête
- **THEN** l'écran d'édition du profil s'ouvre avec les champs préremplis et envoie les champs modifiés via `PATCH /profile`
- **ET** après enregistrement réussi, l'écran Paramètres recharge le profil pour actualiser l'en-tête
