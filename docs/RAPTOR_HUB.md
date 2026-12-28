# Raptor Portfolio et Raptor Hub

## Profil provisoire 1.0

Identifiant permanent **raptor-portfolio**, type et catégorie **web**, interface française. Plateforme cible — navigateur moderne sur ordinateur ou mobile. Le site statique ne nécessite ni serveur dédié, ni droits administrateur, ni compilation. Les prérequis Windows des logiciels proposés ne concernent pas le portfolio.

Le 27 décembre 2026, les dépôts distants [Raptor-Catalog](https://github.com/raptorzenith/Raptor-Catalog) et [Raptor-Hub](https://github.com/raptorzenith/Raptor-Hub) ne répondaient pas aux chemins attendus. Leurs copies locales documentent la découverte 1.0. Le schéma local du catalogue de paquets est distinct du manifeste. Le validateur du projet fixe ce profil jusqu’à publication du schéma officiel.

Le catalogue peut lire raptor.json dans la release via l’API GitHub avec un accès en lecture au dépôt privé. Vérifier le propriétaire, le tag, la provenance et les empreintes avant toute approbation. Aucun accès en écriture au catalogue. Le champ website désigne l’éditeur. Le portfolio relié par RaptorDev présente une autre édition. Garder links.launch nul et launchable faux jusqu’à vérification du contenu HTTPS et de son manifeste. Ne pas exécuter les liens des logiciels comme commandes du Hub.

## Utilisation autonome

1. Télécharger RaptorPortfolio-Web-vX.Y.Z.zip et les fichiers raptor.json, CHANGELOG.md et SHA256SUMS.txt de la même release. Vérifier les empreintes avec sha256sum -c SHA256SUMS.txt ou comparer Get-FileHash aux lignes du fichier. Aucun certificat de signature fourni.
2. Extraire dans un nouveau dossier puis ouvrir index.html. Le ZIP contient la page, sa feuille de style, les images, les ressources Hub, le manifeste, la documentation, la licence et les deux ZIP téléchargeables. Ne pas déployer publiquement les sources privées de Monitor.
3. Lire version dans raptor.json. Pour une mise à jour, conserver le dossier précédent, vérifier et ouvrir le nouveau dans un dossier distinct puis basculer le raccourci. Restaurer l’ancien dossier en cas d’échec. Réparer par une extraction neuve vérifiée.
4. Pour désinstaller, retirer uniquement le dossier dédié après avoir mis de côté tout ajout personnel. Le portfolio ne stocke ni profil, ni cookie applicatif, ni base. Les téléchargements, éventuels fichiers de navigateur et données des applications restent indépendants. Ne jamais les supprimer automatiquement.

Pas de CLI applicative, d’installation native, de mise à jour automatique ou de réparation par Hub. Les deux ZIP de Windows ne sont pas des paquets du portfolio.

## Publication

Depuis les sources, exécuter node scripts/check-discovery.mjs puis pwsh -File scripts/package.ps1 avec Node.js 22 et PowerShell 7. Contrôler le contenu de chaque nouveau téléchargement avant de renouveler son empreinte dans scripts/downloads.json. Maintenir les listes de fichiers autorisés dans le script de conditionnement.

La source de version est raptor.json. Aligner distribution.releaseTag et la première section du changelog. Pousser le tag vX.Y.Z après validation sur main. Les suffixes -alpha.N, -beta.N et -nightly.N exigent le canal correspondant et le statut development. Le workflow vérifie les fichiers, prépare le ZIP et publie les préversions séparément. Ne pas réutiliser un tag publié.
