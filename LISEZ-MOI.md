# Devis et factures – version Supabase + GitHub Pages

Ce dossier contient l'application complète. Les données (devis, factures, avoirs, PDF) sont enregistrées dans **Supabase**, et la page est publiée gratuitement par **GitHub Pages**.

## Contenu

| Fichier | Rôle |
|---|---|
| `index.html` | L'application |
| `config.js` | À remplir avec l'adresse et la clé publique de votre projet Supabase |
| `supabase.sql` | Crée la base et la sécurité (à exécuter une fois) |
| `manifest.webmanifest`, `sw.js`, `icon-*.png`, `icon.svg` | Pour l'installer comme application sur le téléphone |

Le fichier `donnees-a-importer.json` (livré à part) contient vos 71 documents actuels. **Ne le mettez jamais sur GitHub** : il contient vos clients et votre logo.

## Étape 1 – Créer le projet Supabase (gratuit)

1. Créez un compte sur supabase.com, puis un nouveau projet (choisissez une région européenne).
2. Menu **SQL Editor** : collez tout le contenu de `supabase.sql`, puis **Run**.
3. Menu **Authentication > Users** : **Add user**, saisissez votre e-mail et un mot de passe solide, et cochez la confirmation automatique si l'option existe.
4. **Important – fermer les inscriptions** : dans les réglages d'authentification (Sign In / Providers), désactivez « Allow new users to sign up ». Ainsi, personne d'autre ne peut créer de compte. Les noms exacts des menus peuvent varier un peu.
5. **Project Settings > API** : copiez l'**URL du projet** et la **clé publique** (appelée « anon » ou « publishable »). Ne copiez jamais la clé « service_role » ou « secret ».

## Étape 2 – Renseigner config.js

Ouvrez `config.js` avec un éditeur de texte et remplacez les deux valeurs entre guillemets par l'URL et la clé publique. Cette clé est faite pour être publique : vos données sont protégées par votre compte et par les règles du fichier `supabase.sql`.

## Étape 3 – Mettre les fichiers sur GitHub

1. Sur github.com, ouvrez votre dépôt **Facturation-et-devis**.
2. **Add file > Upload files** : déposez tous les fichiers de ce dossier (sauf `LISEZ-MOI.md` si vous voulez, et surtout pas `donnees-a-importer.json`), puis **Commit changes**.
3. **Settings > Pages** : Source « Deploy from a branch », branche **main**, dossier **/ (root)**, **Save**.
4. Attendez quelques minutes. L'adresse est de la forme `https://cfpose3-collab.github.io/Facturation-et-devis/`.

Avec un compte GitHub gratuit, le dépôt doit être public pour utiliser Pages. Ne mettez donc aucun document client dans ce dépôt.

## Étape 4 – Première connexion et import de vos données

1. Ouvrez l'adresse, connectez-vous avec l'e-mail et le mot de passe de l'étape 1.
2. **Entreprise > Sauvegarde et compte > Importer une sauvegarde** : choisissez `donnees-a-importer.json`.
3. Vos devis, factures, avoirs et votre fiche entreprise apparaissent.

Les anciens PDF archivés dans la version précédente ne sont pas repris : refaites « Enregistrer le PDF » si besoin.

## Étape 5 – Installer comme application

- **iPhone (Safari)** : bouton Partager, puis « Sur l'écran d'accueil ».
- **Android (Chrome)** : menu ⋮, puis « Installer l'application » ou « Ajouter à l'écran d'accueil ».
- **PC (Chrome ou Edge)** : icône d'installation à droite de la barre d'adresse.

## Sauvegarde

**Entreprise > Exporter une sauvegarde** télécharge un fichier JSON avec tous vos documents. Faites-le régulièrement et gardez-le hors de GitHub.

## Remarques

- Sans configuration de `config.js`, l'application fonctionne quand même, mais les données restent dans le navigateur de l'appareil.
- Mise à jour : remplacez simplement `index.html` sur GitHub.
