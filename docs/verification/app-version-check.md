# Vérification manuelle — contrôle de version de l'application

Fiche à exécuter sur le téléphone pour valider le changement
`add-app-version-check`. Chaque étape doit être réalisable telle qu'écrite.

## Préparation

1. Dans `lib/config/app_firebase.dart`, renseigner :
   - `databaseUrl` : URL de la base Realtime Database du projet `epbomie`.
   - `storeUrl` : page de l'application sur le store (Play Store / App Store).
2. Installer sur le téléphone la build à tester.
3. Dans la console Firebase du projet `epbomie`, ouvrir Realtime Database.
4. Créer (ou modifier) le nœud `app_config/version_control` dans
   **Realtime Database** (pas Firestore) au format :

   ```json
   {
     "isRequiredToUpdate": true,
     "requiredVersion": "1.2.0"
   }
   ```

   Le blocage dépend de `isRequiredToUpdate` et de `requiredVersion`. Les
   modifier depuis la console suffit, sans reconstruire l'application.

## Cas à vérifier

Pour chaque cas, modifier le nœud `app_config/version_control` dans la console,
**fermer complètement** l'application, puis la relancer. Sauf mention contraire,
`isRequiredToUpdate` vaut `true`.

| # | Version minimale distante | Version installée        | Résultat attendu                                                                 | Résultat observé |
|---|---------------------------|--------------------------|----------------------------------------------------------------------------------|------------------|
| 1 | supérieure (ex. `9.0.0`)  | inférieure (ex. `1.0.0`)  | Écran bloquant affiché. Le retour système ne le ferme pas. Aucune autre partie de l'app accessible. | |
| 2 | celle du cas 1           | celle du cas 1           | Appui sur « Mettre à jour » : ouvre la page du store. L'écran bloquant reste affiché après retour. | |
| 3 | égale (ex. `1.0.0`)       | égale (ex. `1.0.0`)      | Aucun blocage : accès normal à l'application.                                    | |
| 4 | nœud absent, `isRequiredToUpdate` à `false`, `requiredVersion` vide ou illisible (ex. `pas-une-version`) | quelconque | Aucun blocage : accès normal à l'application.                                    | |
| 5 | quelconque               | quelconque               | Mode avion (aucun réseau) : aucun blocage, accès normal à l'application.          | |

### Contrôles détaillés

- **Cas 1 — blocage** : l'écran « Mise à jour requise » s'affiche. Actionner le
  retour système (geste ou bouton) : l'écran reste visible.
- **Cas 2 — bouton** : un seul bouton est présent, libellé « Mettre à jour ».
  Il ouvre le store. Revenir dans l'application : l'écran bloquant est toujours
  affiché ; le bouton reste utilisable.
- **Cas 3 — à jour** : l'application démarre normalement, aucun écran de
  blocage.
- **Cas 4 — données absentes, non exigées ou invalides** : passer
  `isRequiredToUpdate` à `false`, ou supprimer le nœud, ou vider
  `requiredVersion`, ou y mettre une chaîne non numérique ; l'application
  démarre normalement.
- **Cas 5 — hors ligne** : activer le mode avion ; l'application démarre
  normalement (fail-open).

## Résultat global

- [ ] Les 5 cas se comportent comme attendu.
- [ ] `flutter analyze` ne signale aucune erreur.
- [ ] `flutter test` (suite complète) ne signale aucune erreur.

## Notes

- L'URL du store et l'URL Realtime Database doivent être renseignées avant
  exécution (voir design.md — Open Questions).
- La lecture du nœud réel dépend de la connectivité : en cas d'échec, le
  contrôle ne bloque jamais (fail-open).
