# Raptor Hub — raptor-portfolio

Vérification du 28 décembre 2026 · Profil provisoire 1.0 · Compatibilité partielle.

- Pris en charge — découverte web, métadonnées bilingues, version SemVer, visuels, utilisation autonome hors ligne et téléchargements.
- Tests locaux — manifeste, liens, tailles des images, empreintes et contenu des ZIP, extraction isolée et comparaison des fichiers. Première édition numérotée, aucune migration antérieure disponible.
- Non applicable — installateur, CLI, données utilisateur du site, gestion des processus et désinstallation native.
- À vérifier — schéma officiel, autorisation de lecture du dépôt privé par le catalogue, URL HTTPS de cette édition et essai réel du Hub. Aucun lancement automatique ni signature éditeur à ce stade.
- Prochaine évolution — valider le schéma publié et migrer sans changer l’identifiant. Activer le lancement seulement après vérification de la page cible.
- Contrôles négatifs réussis — rejet du tag incohérent et du téléchargement altéré dans une copie isolée.

## Vérification du 28 décembre 2026

Manifeste conforme au [schéma 1.0](https://github.com/raptorzenith/Raptor-Catalog/blob/fa47584d04c9ca09965f6d0bf7e791e64b98ffaf/schemas/raptor.schema.json). Les tests du Hub couvrent la lecture du répertoire local et sa séparation des paquets signés. La conformité du manifeste ne valide pas les opérations d’installation et de mise à jour depuis le Hub.
