# Environnement Docker isolé

Ce profil prépare un conteneur Hermes séparé de l'installation locale. Le code source Hermes utilisé pour construire l'image est épinglé au commit `faa2bf54c4e3f05af155fa486825277ffc66e300`. Les données et le dossier de travail résident dans des volumes Docker propres au projet Compose `hermes-sandbox`.

Il ne monte ni le dossier personnel, ni les fichiers de configuration de l'hôte, ni le socket Docker. Aucun port n'est publié. La connexion réseau sortante reste possible. Les requêtes vers des modèles distants et les actions via des services externes peuvent donc avoir des effets hors du conteneur.

## Démarrage prévu

Installer Docker et Docker Compose sur la machine hôte, puis exécuter depuis ce dossier :

```sh
docker compose config
docker compose build
docker compose run --rm hermes setup
docker compose run --rm hermes
```

Suivre les étapes de configuration proposées dans le conteneur avec des identifiants dédiés. Pour OMH et OmniRoute, suivre les guides amont en installant et configurant des copies isolées dans cet environnement. Ils ne sont pas encore inclus dans cette image. La persistance de l'installation OMH et le raccordement d'OmniRoute nécessitent une validation supplémentaire.

L'espace `/workspace` est un volume séparé. Copier explicitement des fichiers de test dans le conteneur si nécessaire. Le conteneur ne peut pas modifier les fichiers de l'hôte via ce volume. Éviter d'ajouter des montages de dossiers locaux ou le socket Docker.

`docker compose down` arrête et supprime les conteneurs et le réseau du projet tout en conservant les volumes. La commande `docker compose down --volumes` efface les volumes du sandbox et leurs données.

Ce profil est une première configuration. La construction, les commandes de démarrage, les permissions du volume et l'isolation n'ont pas été testées sur Docker Desktop ni Linux dans cet environnement. Le conteneur n'est pas une frontière de sécurité absolue.
