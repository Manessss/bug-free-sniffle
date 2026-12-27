# Compléments de fiabilité et d’efficacité

Ces tâches complètent les plans existants. Elles ciblent les tests de compatibilité et les cas limites qui affectent la productivité avec des modèles gratuits. Les cibles restent à mesurer sur l’installation locale.

## Créer un banc de conformité des modèles

- [ ] Tester chaque route OmniRoute avec des appels d’outils simples et multiples, arguments JSON, streaming interrompu et réponses structurées. Enregistrer les échecs par modèle et version.
- Priorité P0 · Compatibilité

## Vérifier la traduction des messages entre routes

- [ ] Rejouer des conversations synthétiques avec appels et résultats d’outils après basculement de modèle. Vérifier ordre, identifiants et absence de messages perdus.
- Priorité P0 · Compatibilité

## Définir un contrat de tâche vérifiable

- [ ] Enregistrer objectif, contraintes, critères de réussite et autorisations dans un manifeste de tâche. Vérifier que les sous-tâches héritent des contraintes.
- Priorité P0 · Exécution

## Tester les opérations idempotentes

- [ ] Attribuer un identifiant aux écritures externes lorsque le service le permet. Simuler une réponse perdue et vérifier l’état avant une éventuelle reprise.
- Priorité P0 · Exécution

## Créer des tests de compression sur longue session

- [ ] Construire des conversations longues contenant des contraintes importantes. Vérifier leur conservation et mesurer la taille du contexte après compression.
- Priorité P1 · Contexte

## Limiter et paginer les résultats d’outils

- [ ] Tester des sorties volumineuses avec limites, curseurs ou plages de lignes. Conserver un lien vers la sortie complète et signaler les données omises.
- Priorité P1 · Contexte

## Tester le cache de résultats en lecture

- [ ] Mettre en cache les lectures répétées autorisées avec clé incluant paramètres et portée. Invalider après modification et tester les données périmées.
- Priorité P1 · Contexte

## Détecter les changements de comportement des modèles

- [ ] Exécuter une petite suite de référence après changement de modèle ou fournisseur. Signaler les régressions de qualité, latence et appels d’outils.
- Priorité P1 · Modèles

## Construire une matrice de réussite par tâche

- [ ] Mesurer plusieurs essais des routes disponibles sur code, recherche, documents et outils. Choisir les routes selon succès et temps de réalisation.
- Priorité P1 · Modèles

## Créer un journal de rejeu de tâches

- [ ] Conserver événements expurgés, versions, paramètres et références de résultats. Rejouer des scénarios synthétiques sans répéter les actions externes.
- Priorité P1 · Exploitation

## Isoler les modifications concurrentes

- [ ] Tester les worktrees ou espaces séparés disponibles dans OMH. Détecter les conflits et vérifier le résultat après intégration.
- Priorité P1 · Agents

## Tester la fraîcheur des schémas MCP

- [ ] Simuler un serveur dont les outils changent ou disparaissent. Rafraîchir l’inventaire et empêcher les appels utilisant un schéma périmé.
- Priorité P1 · MCP

## Tester la confidentialité par route fournisseur

- [ ] Définir quels types de données peuvent quitter la machine. Vérifier qu’une route distante interdite ne reçoit pas de fichiers sensibles, y compris dans les logs.
- Priorité P1 · Sécurité

## Construire des fixtures de livrables

- [ ] Créer de petits jeux de fichiers attendus pour code, PDF, tableurs et slides. Comparer contenu, rendu et exigences avec des contrôles reproductibles.
- Priorité P1 · Qualité

## Ajouter une reprise des décisions utilisateur

- [ ] Enregistrer les choix et questions en attente par tâche. Après reprise, afficher le point bloquant et éviter les questions déjà résolues.
- Priorité P2 · Expérience

## Proposer des améliorations de skills après échec

- [ ] À partir d’échecs anonymisés, proposer une modification de workflow. Comparer les tests avant/après et demander une revue avant activation.
- Priorité P2 · Apprentissage

## Ordre conseillé

Commencer par la conformité des routes et le contrat de tâche. Ajouter ensuite les tests de contexte, les mesures des modèles et les contrôles de confidentialité. Les améliorations d’apprentissage viennent après la stabilisation du système.
