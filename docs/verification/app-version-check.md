# Vérification manuelle - contrôle de version de l'application

Fiche à exécuter sur le téléphone pour valider le changement
`add-app-version-check` (mise à jour facultative + blocage obligatoire).

## Préparation

1. Dans `lib/config/app_firebase.dart`, renseigner :
   - `databaseUrl` : URL de la base Realtime Database du projet `epbomie` (déjà configurée).
   - `storeUrl` : URL de repli de l'application sur le store (Play Store / App Store), si le nœud Firebase ne fournit pas `storeUrl`.
2. Installer sur le téléphone la build à tester.
3. Dans la console Firebase du projet `epbomie`, ouvrir **Realtime Database**
   (pas Firestore) et créer/modifier le nœud `app_config/version_control` :

   ```json
   {
     "isRequiredToUpdate": true,
     "requiredVersion": "1.3.0",
     "latestVersion": "1.4.0",
     "storeUrl": "https://play.google.com/store/apps/details?id=com.example.lpdv_tv"
   }
   ```

   - `isRequiredToUpdate` : `true` active le blocage sous `requiredVersion`.
   - `requiredVersion` : version minimale obligatoire (ignorée si `isRequiredToUpdate` n'est pas `true`).
   - `latestVersion` : version la plus récente publiée (facultative ; absente/illisible → aucune notification).
   - `storeUrl` : lien du store (facultatif ; repli sur `AppFirebase.storeUrl`).

   Les modifications du nœud suffisent, sans reconstruire l'application.

## Cas à vérifier

Pour chaque cas, modifier le nœud dans la console, **fermer complètement**
l'application, puis la relancer.

| # | Configuration distante | Version installée | Résultat attendu | Résultat observé |
|---|------------------------|-------------------|------------------|------------------|
| 1 | `isRequiredToUpdate: true`, `requiredVersion` supérieure (ex. `9.0.0`) | inférieure (ex. `1.0.0`) | Écran bloquant « Mise à jour requise ». Retour système sans effet. Bouton unique « Mettre à jour » ouvre le store. | |
| 2 | `isRequiredToUpdate: false`, `latestVersion` supérieure (ex. `9.0.0`), `storeUrl` renseignée | inférieure | Dialogue « Mise à jour disponible » avec version, boutons « Plus tard » et « Mettre à jour ». « Plus tard » ferme et laisse l'app accessible. | |
| 3 | Même configuration que le cas 2, après avoir appuyé sur « Plus tard » ou fermé le dialogue | inchangée | Relance : plus aucune notification pour cette `latestVersion`. | |
| 4 | Comme cas 2 mais `latestVersion` encore plus récente (ex. `9.1.0`) | inchangée | Relance : la notification facultative est réaffichée pour la nouvelle version. | |
| 5 | `isRequiredToUpdate: true`, `requiredVersion` supérieure, même après report d'une version facultative | inférieure | L'écran bloquant s'affiche et reste prioritaire sur toute notification facultative. | |
| 6 | `isRequiredToUpdate: false`, `latestVersion` égale/inférieure à la version installée | égale/supérieure | Aucun affichage (ni dialogue ni blocage) : accès normal. | |
| 7 | Nœud absent/vide, `latestVersion` absente ou illisible (ex. `pas-une-version`), `requiredVersion` illisible | quelconque | Fail-open : aucun blocage, accès normal. | |
| 8 | Mode avion (aucun réseau) | quelconque | Fail-open : aucun blocage, accès normal. | |

### Contrôles détaillés

- **Cas 1 - blocage** : l'écran « Mise à jour requise » s'affiche. Actionner le retour système : l'écran reste visible. Le bouton « Mettre à jour » ouvre le store ; au retour du store sans mise à jour, l'écran bloquant reste affiché.
- **Cas 2 - notification facultative** : le dialogue est dismissible par « Plus tard », le retour système ou un tap extérieur. « Mettre à jour » ouvre l'URL `storeUrl` de la politique (ou le repli `AppFirebase.storeUrl`) et ferme le dialogue.
- **Cas 6 - à jour** : l'application démarre normalement sans aucun affichage.
- **Cas 7 - données absentes ou invalides** : supprimer le nœud, vider `latestVersion`/`requiredVersion`, ou mettre une chaîne non numérique ; l'application démarre normalement.
- **Cas 8 - hors ligne** : activer le mode avion ; l'application démarre normalement.

## Résultat global

- [ ] Les 8 cas se comportent comme attendu.
- [ ] Le report est mémorisé (clé `dismissedAppVersion`) et une nouvelle `latestVersion` réaffiche la notification.
- [ ] `flutter analyze` ne signale aucune erreur.
- [ ] `flutter test test/feature/app_version` et les tests ciblés ne signalent aucune erreur.

## Notes

- L'URL réelle du store et les valeurs du nœud Firebase `app_config/version_control` doivent être configurées dans la console du projet `epbomie` (accès authentifié requis).
- La lecture du nœud réel dépend de la connectivité : en cas d'échec, le contrôle ne bloque jamais (fail-open).
