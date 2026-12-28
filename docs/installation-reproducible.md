# Installation reproductible et dépendance OmniRoute

## Politique de routage

OmniRoute est une dépendance externe fournie par l’utilisateur. Le dépôt ne contient aucun service `omniroute`, aucun `docker compose up` implicite et aucune commande de création de conteneur. `OMNIROUTE_API_BASE_URL` est la seule valeur de routage requise; les identifiants restent dans l’environnement local.

La configuration validée sur ce poste utilise `http://localhost:20128` et le conteneur déjà démarré `omniroute`. Pour un autre poste, remplacer ces valeurs sans modifier le code.

## Versions observées

Les versions doivent être régénérées avec `scripts/inventory.ps1`; ne pas copier les résultats contenant des chemins personnels dans une configuration partagée. La référence OMH utilisée pour cette installation est `a5254bebd4941f220b0ab48f8fe612ed4e97849d` et le paquet installé est OMH 7.0.0.

## Plateformes

- Windows + Docker Desktop : parcours testé avec les scripts M1.
- Linux/macOS : les scripts PowerShell ne sont pas déclarés testés. Réutiliser l’installateur OMH officiel correspondant et exécuter les mêmes critères manuellement.
- Docker : ce dépôt ne fournit pas de stack OmniRoute. Il faut connecter Hermes à une instance externe déjà lancée, via une URL accessible depuis le conteneur Hermes (pas `localhost` si Hermes est lui-même conteneurisé).

## Secrets et licence

`.env`, les clés et les profils personnels sont ignorés par Git. Les exemples contiennent uniquement des placeholders. Le dépôt amont n’ayant pas choisi de licence pour les nouveaux fichiers d’intégration, aucune licence additionnelle n’est affirmée ici; les notices des composants tiers restent applicables.
