# Raptor Portfolio

[English](README.md) · [Historique](CHANGELOG.md)

Extraire le ZIP web dans un dossier dédié puis ouvrir **index.html** dans un navigateur moderne. Le site et les téléchargements fonctionnent hors ligne. Les deux programmes Windows sont indépendants. Extraire chacun séparément et lire son README avant de lancer Demarrer.cmd.

## Raptor Hub

Compatibilité partielle avec le [profil de découverte 1.0](docs/RAPTOR_HUB.md). La version figure dans raptor.json. Le lancement automatique attend une URL vérifiée pour cette édition. Conserver le paquet en privé car il contient le code de Monitor.

Depuis les sources, utiliser Node.js 22 et PowerShell 7 puis exécuter **pwsh -File scripts/package.ps1**. Vérifier SHA256SUMS.txt avant extraction. Les empreintes seules ne prouvent pas l’identité de l’éditeur.
