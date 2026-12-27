# Plan de recherche intelligente des skills

## Objectif

Permettre à Hermes et OMH de trouver le bon skill parmi les 3 245 dossiers indexés, en chargeant seulement les instructions utiles à la tâche. La recherche fonctionne localement après préparation. Les dossiers restent des candidats tant que leur contenu, leur licence et leur compatibilité ne sont pas vérifiés.

## Architecture proposée

1. Catalogue des noms et révisions amont.
2. Index local des métadonnées vérifiées.
3. Recherche textuelle rapide, avec filtres de compatibilité.
4. Recherche sémantique facultative pour les demandes formulées autrement.
5. Classement et retour d’une courte liste à OMH.
6. Chargement du skill choisi après vérification et contrôle des permissions.

## Phase 1 — Construire les métadonnées

- [ ] Utiliser le catalogue existant comme point de départ. Récupérer un instantané amont à une révision Git précise dans un espace de préparation.
- [ ] Identifier les dossiers qui contiennent réellement SKILL.md. Lire les métadonnées sans exécuter de scripts.
- [ ] Extraire nom, description, chemin, révision, licence individuelle, dépendances déclarées, outils requis et plateformes.
- [ ] Enregistrer les valeurs absentes comme inconnues. Vérifier les licences et permissions au niveau du skill et de ses fichiers.
- [ ] Séparer les candidats non examinés des skills approuvés. Les premiers peuvent être proposés pour examen sans être exécutés automatiquement.
- [ ] Conserver la provenance et le hash du contenu. Revoir les éléments modifiés lors d’une mise à jour.

Format proposé pour une entrée du registre local, avec données fictives :

```json
{
  "id": "example-research",
  "source": "https://github.com/LeoYeAI/agent-master-skills",
  "path": "skills/example-research/SKILL.md",
  "revision": "<commit Git complet>",
  "description": "Recherche documentaire avec citations",
  "tags": ["research", "citations"],
  "license": "unknown",
  "review_status": "pending",
  "hermes_compatible": null,
  "required_tools": ["web_search"]
}
```

Le registre réel doit préciser la provenance de chaque champ. Les tags peuvent être générés à partir du contenu puis corrigés. Les instructions complètes restent séparées de l’index.

## Phase 2 — Recherche textuelle

- [ ] Créer un index SQLite FTS5 sur les noms, descriptions et tags. Prévoir un repli textuel si FTS5 manque.
- [ ] Normaliser les accents, la casse et les séparateurs. Ajouter des synonymes français et anglais pour les tâches fréquentes.
- [ ] Classer les résultats avec BM25 et favoriser les correspondances exactes sur le nom.
- [ ] Filtrer selon la disponibilité des outils, le profil de l’agent et l’état de validation.
- [ ] Retourner au maximum 5 à 8 résultats avec nom, courte description, statut et raison du classement.
- [ ] Garder la recherche existante par nom comme solution de secours.

Exemple attendu pour « fais une recherche approfondie avec des sources » : proposer les skills de recherche documentaire et de citation, puis afficher leurs prérequis.

## Phase 3 — Recherche sémantique si nécessaire

- [ ] Mesurer d’abord les erreurs de recherche textuelle sur des demandes réelles en français et en anglais.
- [ ] Si le rappel est insuffisant, calculer localement des vecteurs à partir du nom et de la description avec un modèle multilingue léger.
- [ ] Calculer les vecteurs une fois par version de contenu. Mettre en cache les résultats et ne recalculer que les entrées modifiées.
- [ ] Comparer les vecteurs de la demande aux vecteurs du catalogue. À cette taille, tester une comparaison exhaustive avant d’ajouter une base vectorielle.
- [ ] Fusionner les classements textuel et sémantique, par exemple avec la fusion des rangs réciproques. Tester le gain sur un jeu réservé.
- [ ] Ajouter un reclassement coûteux uniquement si les mesures le justifient. Conserver un mode sans modèle d’embeddings.

Une demande telle que « transforme ces chiffres en graphiques » devrait retrouver des skills de visualisation même sans le mot « chart ». La recherche de métadonnées locale évite d’envoyer les requêtes à un fournisseur externe.

## Phase 4 — Intégration Hermes et OMH

- [ ] Adapter scripts/find_skills.py pour interroger le registre enrichi et renvoyer un JSON stable.
- [ ] Exposer la recherche par un skill Hermes de découverte ou un outil MCP si l’interface installée le permet.
- [ ] Vérifier les interfaces et permissions disponibles dans la version locale d’OMH avant de brancher l’outil aux rôles.
- [ ] Donner à chaque worker une liste courte adaptée à sa tâche. Un skill peut être partagé entre plusieurs rôles.
- [ ] Préférer un skill OMH déjà validé lorsqu’il couvre le besoin. Charger les instructions du candidat retenu seulement après vérification.
- [ ] Si aucun résultat n’est pertinent, utiliser les outils natifs ou expliquer le manque. Éviter de forcer une sélection.
- [ ] Traiter les descriptions et fichiers tiers comme des données non fiables. Ne jamais exécuter automatiquement leurs scripts ou leurs instructions d’installation.

Contrat de réponse proposé :

```json
{
  "query": "créer un graphique à partir d’un CSV",
  "results": [
    {
      "id": "example-data",
      "description": "Analyse et visualisation de données",
      "review_status": "approved",
      "reason": "CSV et visualisation",
      "revision": "<commit Git complet>"
    }
  ]
}
```

Le statut approved de cet exemple est fictif. Il nécessite une revue réelle avant utilisation.

## Phase 5 — Évaluer la qualité et le coût

- [ ] Préparer au moins 100 demandes variées en français et en anglais, avec des skills pertinents attendus et des cas sans bonne réponse.
- [ ] Inclure des demandes ambiguës, des synonymes, des doublons et des skills incompatibles ou non approuvés.
- [ ] Comparer recherche par nom, recherche textuelle et recherche hybride sur les mêmes demandes.
- [ ] Mesurer Recall@5, rang du premier résultat pertinent, taux de sélection incorrecte, latence médiane/P95, mémoire et tokens ajoutés au contexte.
- [ ] Séparer les demandes utilisées pour régler le classement du jeu de test final.
- [ ] Tester les mises à jour, les index corrompus et le fonctionnement hors ligne.
- [ ] Publier les mesures et conserver la méthode la plus simple qui atteint les objectifs.

Objectifs initiaux à valider sur la machine locale :

| Mesure | Cible proposée |
| --- | --- |
| Recall@5 sur le jeu de test | Au moins 90 % |
| Chargement de skills non approuvés | 0 |
| Résultats retournés au modèle | 5 maximum par défaut |
| Recherche textuelle locale P95 | Moins de 200 ms sur la machine de référence |
| Contexte de recherche | Moins de 1 500 tokens par requête |

Ces valeurs sont des objectifs de départ, sans mesure publiée à ce stade.

## Fichiers à développer

```text
catalog/agent-master-skills.json       # Liste de départ
catalog/skill-metadata.jsonl           # Métadonnées et statut de revue
scripts/build_skill_index.py           # Extraction et index local
scripts/find_skills.py                # Recherche et sortie JSON
skills/skill-catalog-discovery/        # Instructions de découverte
tests/skill_search/                     # Cas de recherche et résultats attendus
```

Garder la base générée et les éventuels vecteurs hors du dépôt si leur taille ou leur contenu le justifie. Conserver les scripts et les jeux de tests dans Git.

## Ordre de réalisation

1. Construire les métadonnées et la revue des licences.
2. Ajouter FTS5 et les tests de classement.
3. Brancher la recherche à Hermes/OMH et mesurer les tokens.
4. Ajouter les embeddings seulement si les résultats le justifient.
5. Tester les mises à jour et la reprise après erreur.

Le script actuel cherche uniquement dans les noms. Les phases ci-dessus restent à réaliser.
