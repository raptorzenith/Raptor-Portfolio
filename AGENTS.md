# RAPTOR

Maintenir raptor.json, docs/RAPTOR_HUB.md et RAPTOR_HUB_STATUS.md. Tester avec node scripts/check-discovery.mjs. Respecter le contrat provisoire 1.0 puis la [spécification officielle](https://github.com/raptorzenith/Raptor-Catalog) dès sa publication. Préserver le fonctionnement autonome et les données utilisateur.
Pour chaque évolution, suivre le [profil provisoire 1.0](docs/RAPTOR_HUB.md#profil-provisoire-10), conserver raptor-portfolio et la confidentialité des ZIP, puis valider avec pwsh -File scripts/package.ps1 avant publication.

Valider raptor.json contre le [schéma RAPTOR 1.0 vérifié](https://github.com/raptorzenith/Raptor-Catalog/blob/fa47584d04c9ca09965f6d0bf7e791e64b98ffaf/schemas/raptor.schema.json). Lors d’une migration, vérifier le schéma publié et mettre à jour cette référence et les tests.
