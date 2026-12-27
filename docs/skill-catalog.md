# Skills disponibles à la demande

Le catalogue contient les 3 245 noms de dossiers observés dans `skills/` chez [Agent Master Skills](https://github.com/LeoYeAI/agent-master-skills). Le README amont en présente 388 dans son index. Un dossier indexé reste un candidat : la présence de SKILL.md, la licence et la compatibilité doivent être vérifiées.

## Recherche locale

Depuis la racine de ce dépôt, avec Python 3 :

```sh
python scripts/find_skills.py --count
python scripts/find_skills.py research
python scripts/find_skills.py playwright --limit 5
```

La recherche utilise uniquement les noms du catalogue. Elle ne charge pas les instructions de tous les skills dans le contexte du modèle. Elle ne télécharge et n’exécute aucun script.

## Utilisation avec Hermes et OMH

1. OMH choisit le rôle et le workflow pour la tâche.
2. Si les skills déjà disponibles ne suffisent pas, rechercher quelques candidats dans le catalogue. Essayer des synonymes anglais si nécessaire.
3. Consulter le SKILL.md du candidat et sa licence individuelle. Vérifier aussi les scripts, dépendances, accès réseau, secrets demandés et instructions propres à d’autres agents.
4. Installer uniquement un candidat autorisé et compatible dans le répertoire de skills du profil Hermes concerné, suivant les instructions de la version installée. Conserver les notices et la provenance. Éviter les collisions avec les skills OMH.
5. Charger le skill utile à la tâche. Consigner le résultat de validation et réutiliser les skills déjà approuvés.

Les dossiers docx, xlsx, pptx et pdf comportent notamment des licences individuelles restrictives. Leur présence dans le catalogue ne donne aucune autorisation de redistribution. Utiliser des alternatives autorisées.

## Maintenance

Le fichier `catalog/agent-master-skills.json` enregistre le SHA de l’arbre Git `skills` observé. Pour une mise à jour, comparer les noms avec l’arbre Git amont et enregistrer le nouveau SHA après examen des changements. Les liens de navigation pointent vers main, dont le contenu peut évoluer. Épingler un commit amont pour les installations reproductibles.

## État de l’intégration

Ce dépôt fournit un index et un outil de recherche. Pour que les workers Hermes puissent les utiliser automatiquement, ajouter ce dépôt à leur espace de travail et intégrer les étapes ci-dessus à leur workflow de découverte. Aucune configuration locale Hermes ou OMH n’a été modifiée.
