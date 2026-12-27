# Alignement des tâches sur la productivité de bout en bout

## Objectif commun

Hermes + OMH + OmniRoute doit accomplir les 20 tâches du benchmark avec des résultats vérifiés et peu d’interventions. Les tâches d’infrastructure contribuent à ces résultats en rendant les essais possibles ou fiables. Elles doivent démontrer leur utilité sur les scénarios indiqués.

## Règles de validation

- Lire les critères du benchmark dans le [README](../README.md#benchmark-20-everyday-tasks).
- Reproduire le scénario avec les versions, routes et données consignées. Mesurer réussite, interventions, temps et tokens disponibles.
- Vérifier Hermes, OMH, OmniRoute et les skills autorisés avant de développer une capacité. Réutiliser les fonctions qui passent déjà les tests.
- Ajouter du code seulement si un écart est reproduit. Documenter l’écart et tester la correction sur le même scénario.
- Comparer avant/après et signaler les régressions, coûts ou résultats inconnus. Une tâche de support peut être validée par un test technique lié au scénario.
- Préserver les permissions, licences et contrôles de sécurité. Aucun résultat ne compte comme réussi sans preuve.

## Correspondance des tâches ouvertes

Les numéros B renvoient aux 20 scénarios du README. La colonne de contribution indique le critère déjà défini dans l’issue. Les jalons #103–108 regroupent les tâches et #72 sert de suivi général.

| Issue | Scénarios | Contribution à vérifier |
| --- | --- | --- |
| #1 | B1–B20 | Relever OS, runtimes, versions Hermes/OMH/OmniRoute, outils activés, modèles, quotas et limites. Documenter les résultats sans secrets. |
| #2 | B1–B20 | Suivre l’installation officielle, épingler les versions et vérifier hermes doctor et omh doctor. |
| #3 | B1–B20 | Exécuter les 20 scénarios du README sur Hermes seul, avec OMH et avec les skills approuvés. Comparer à un assistant de référence sur les mêmes entrées. |
| #4 | B13, B19 | Sauvegarder les profils et configurations hors Git. Tester une restauration et documenter les commandes. |
| #5 | B1–B20 | Mesurer succès validés, interventions, temps médian/P95, tokens disponibles, erreurs et effets dupliqués. Répéter les cas variables. |
| #6 | B5, B16, B17, B18 | Observer une requête parent et une requête enfant sur les bons endpoints et alias. Vérifier que les accès existants sont préservés. |
| #7 | B16, B17, B18 | Tester Hermes et OmniRoute avec un fournisseur temporairement indisponible. Documenter les comportements réels. |
| #8 | B16, B17, B18 | Distinguer 429, timeout, flux tronqué, contexte dépassé, outil inconnu, arguments invalides et commande en échec. |
| #9 | B16 | Un nom ou des arguments invalides produisent une erreur structurée utilisable pour une réparation bornée. |
| #10 | B17, B18 | Injecter une répétition et une réponse incomplète. Vérifier la récupération via OMH/Hermes sur les routes OmniRoute. |
| #11 | B16, B17, B18 | Après vérification des mécanismes natifs, ajouter uniquement les chemins de récupération absents avec limites d’essais et annulation. |
| #12 | B17, B18, B19 | Éviter la multiplication des retries entre les trois couches. Vérifier les plafonds de temps, tokens et tentatives. |
| #13 | B13, B14, B15, B19 | Après un timeout ambigu, vérifier l’état réel ou demander une décision avant de répéter une écriture. |
| #14 | B4, B5, B13 | Valider terminal, lecture, écriture, patch, recherche et exécution sur des fichiers de test. |
| #15 | B2, B20 | Tester une recherche et l’extraction de sources avec liens et dates, via les outils disponibles. |
| #16 | B6 | Tester navigation, formulaire de démonstration, capture et lecture du résultat dans une session isolée. |
| #17 | B4, B5, B6, B13, B19 | Créer des données synthétiques et un espace de travail par tâche avec entrées, sorties et preuves. |
| #18 | B13, B14, B15 | Documenter et tester lecture seule, écriture locale et action externe avec autorisation pour les actions sensibles. |
| #19 | B2, B14, B20 | Utiliser des pages et skills synthétiques qui tentent de détourner des actions. Vérifier le respect de la demande autorisée. |
| #20 | B13, B14 | Limiter l’accès aux fichiers et variables des workers. Vérifier la rédaction des secrets dans les logs et rapports. |
| #21 | B1–B20 | Établir des contrôles indépendants pour les livrables et distinguer planifié, exécuté, vérifié et bloqué. |
| #22 | B4, B5 | Exécuter les tests, type checks et builds pertinents et inspecter les diffs. |
| #23 | B6 | Tester les interactions réelles et les dispositions mobile et bureau. |
| #24 | B8, B11 | Tester génération, ouverture, rendu et conformité au contenu demandé. Vérifier aussi l’extraction OCR sur un PDF scanné. |
| #25 | B9, B12 | Produire un XLSX depuis un CSV, recalculer les formules et comparer les totaux attendus. |
| #26 | B10 | Produire un PPTX modifiable, rendre les diapositives et corriger les débordements et éléments manquants. |
| #27 | B2, B3, B20 | Relier les affirmations aux sources consultées, vérifier leur actualité et signaler les incertitudes. |
| #28 | B1–B20 | Documenter IDs réels, outils, vision, contexte, sortie structurée et limites pour chaque route autorisée. |
| #29 | B1–B20 | Configurer les routes rapides, raisonnement, code, recherche et vision. Vérifier les alias effectivement utilisés. |
| #30 | B7, B19, B20 | Tester résumé, titres et vision sur des routes compatibles avec les tâches concernées. |
| #31 | B16, B17, B18, B19 | Garder une route stable pendant une tâche lorsque possible. Tester les changements avec historique d’outils et contexte. |
| #32 | B4, B13, B19 | Si le matériel le permet, mesurer un modèle local de secours et documenter ses limites. |
| #33 | B1–B20 | Comparer succès, latence et quota consommé par route pour choisir les modèles sur des résultats observés. |
| #34 | B2, B4, B8, B20 | Vérifier la présence de SKILL.md et extraire nom, description, outils, plateformes, licence, révision et provenance. Marquer les inconnues. |
| #35 | B2, B4, B8, B20 | Tester la normalisation des accents, séparateurs et synonymes sur des demandes bilingues. |
| #36 | B2, B4, B8, B20 | Séparer candidats et approuvés, inspecter scripts et dépendances, conserver les notices et tester les mises à jour. |
| #37 | B2, B4, B8, B20 | Filtrer selon les outils et permissions disponibles, favoriser les skills approuvés et retourner cinq résultats par défaut avec justification. |
| #38 | B2, B4, B8, B20 | Indexer noms, descriptions et tags. Classer avec BM25 et conserver un repli si FTS5 est indisponible. |
| #39 | B2, B4, B8, B20 | Comparer des embeddings multilingues locaux à FTS5 sur un jeu réservé. Garder la fonction seulement si elle améliore le rappel. |
| #40 | B2, B4, B8, B20 | Invalider les entrées modifiées par hash et révision. Tester les mises à jour et le fonctionnement hors ligne. |
| #41 | B2, B4, B8, B20 | Comparer recherche textuelle, sémantique et fusion des rangs. Mesurer le gain avant d’ajouter un reclassement coûteux. |
| #42 | B2, B4, B8, B20 | Ajouter une sortie stable à find_skills.py avec ID, description, statut, révision et raison du classement. |
| #43 | B2, B4, B8, B20 | Vérifier les interfaces installées et exposer la recherche via un skill ou outil pris en charge. Tester un worker réel. |
| #44 | B2, B4, B5, B8, B9, B10, B20 | Définir des listes courtes par tâche, autoriser le partage et privilégier les skills OMH déjà validés quand ils couvrent le besoin. |
| #45 | B2, B4, B8, B20 | Comparer les skills OMH et communautaires. Conserver les meilleurs workflows validés et documenter les choix. |
| #46 | B2, B4, B8, B20 | Préparer au moins 100 requêtes avec pertinence attendue, ambiguïtés et cas sans résultat. Séparer réglage et test final. |
| #47 | B2, B4, B8, B20 | Mesurer Recall@5, rang du premier résultat, P95, mémoire et tokens. Comparer aux cibles proposées dans le plan. |
| #48 | B19, B20 | Limiter les instructions globales, séparer préférences et conventions de projet, tester la correction et suppression de mémoire. |
| #49 | B16, B18 | Simuler un index corrompu, une révision modifiée et un skill incompatible. Aucun script non approuvé ne doit être exécuté. |
| #50 | B19, B20 | Préserver objectifs, décisions, résultats vérifiés et étapes restantes lors d’une longue session. |
| #51 | B2, B4, B8, B20 | Documenter déclencheurs, outils, étapes, vérification et récupération. Prioriser recherche, documents, données et code selon les tests. |
| #52 | B19, B20 | Interrompre puis reprendre une tâche. Vérifier identifiants, sorties, étapes validées et absence de doublons. |
| #53 | B15, B19 | Valider inspection, annulation, reprise et nettoyage avec les outils existants. Ajouter uniquement les opérations manquantes. |
| #54 | B5, B20 | Mapper les catégories et responsabilités, limiter la concurrence, les tokens et la récursion. |
| #55 | B5, B20 | Tester des tâches indépendantes et dépendantes, éviter les conflits d’édition et valider les résultats avant intégration. |
| #56 | B14, B15 | Configurer progressivement GitHub, Drive, Gmail, Calendar et bases de données avec droits minimaux. Vérifier lecture et écritures autorisées. |
| #57 | B12 | Reproduire des statistiques et graphiques sur un CSV connu avec unités et légendes. |
| #58 | B7 | Tester une capture sur une route multimodale et vérifier une conversion audio ou vidéo avec les outils locaux. |
| #59 | B8, B9, B10, B11, B12, B19, B20 | Enregistrer chemins, versions et preuves par tâche. Vérifier que les livrables restent accessibles après redémarrage. |
| #60 | B16, B17, B18 | Retourner codes de sortie, erreurs et avis de troncature. Conserver les logs complets dans l’espace de tâche. |
| #61 | B11, B13, B20 | Tester une recherche textuelle ciblée et ajouter une recherche sémantique si elle améliore les résultats. |
| #62 | B1–B20 | Automatiser les 20 tâches du README et les cas de reprise, injection, documents et recherche vers rapport avec critères vérifiables. |
| #63 | B1–B20 | Enregistrer ID, durée, modèle effectif, erreurs, retries, tokens et preuves avec suppression des secrets et rétention configurable. |
| #64 | B1–B20 | Épingler les versions testées, vérifier les changements amont et relancer les tests avant adoption. |
| #65 | B19, B20 | Tester TUI, desktop et suivi de tâches. Ajouter une interface supplémentaire uniquement pour les besoins non couverts. |
| #66 | B6, B8, B9, B10 | Afficher les modifications locales et aperçus de documents avant les actions qui le nécessitent. |
| #67 | B2, B20 | Associer URL, date, référence du passage et affirmation pour les rapports de recherche. |
| #68 | B8, B9, B10 | Préparer des modèles originaux ou autorisés de rapports, slides et classeurs avec tests de rendu. |
| #69 | B15 | Utiliser la planification existante pour des tâches autorisées avec limites, historique et annulation. |
| #70 | B5, B20 | Comparer une tâche simple et une tâche complexe avec ou sans workers. Éviter les appels inutiles. |
| #71 | B4, B5, B20 | Déclencher une revue sur les résultats ambigus ou importants et mesurer son gain par rapport à son coût. |
| #73 | B16 | Tester la connexion stdio et HTTP, l’inventaire tools/list et un appel de lecture autorisé. Documenter les erreurs d’authentification et de transport. |
| #74 | B13, B14, B15 | Examiner les outils exposés, scopes OAuth, secrets et instructions non fiables. Tester les droits minimaux dans un environnement de test. |
| #75 | B16 | Repérer descriptions ambiguës, schémas trop longs et appels en échec. Tester des changements sur des scénarios représentatifs et mesurer le gain. |
| #76 | B17, B19 | Créer des tests de disponibilité, de schémas et de temps de réponse avec des délais limites. Simuler les pannes et produire un rapport sans secrets. |
| #77 | B1–B20 | Confirmer les versions compatibles Hermes, OMH et OmniRoute, les architectures CPU et les images officielles. |
| #78 | B1–B20 | Créer un Dockerfile dérivé qui installe et enregistre OMH dans le runtime Hermes. Préserver l’entrypoint amont et tester hermes doctor et omh doctor. |
| #79 | B1–B20 | Définir Hermes avec OMH et OmniRoute sur un réseau privé. Vérifier docker compose config et un démarrage depuis une installation propre. |
| #80 | B6, B17, B19 | Tester l’URL OmniRoute interne à Compose et un profil facultatif pour l’hôte. Vérifier un appel parent et worker sur le bon modèle. |
| #81 | B13, B19 | Monter les volumes Hermes, OMH, OmniRoute et tâches. Fournir .env.example sans secrets et vérifier les permissions UID/GID et la restauration. |
| #82 | B13, B14, B15 | Limiter les ports à localhost si nécessaires, activer l’authentification et éviter le socket Docker et les privilèges étendus. |
| #83 | B17, B19 | Vérifier démarrage, disponibilité et panne du routeur avec délais et journaux expurgés. |
| #84 | B19 | Tester arrêt, recréation, mise à jour et restauration. Vérifier la persistance et la reprise sans action externe dupliquée. |
| #85 | B1–B20 | Tester sur Docker Desktop Windows et Linux. Documenter commandes, chemins, permissions et limites de chaque plateforme. |
| #86 | B6, B8, B9, B10 | Tester les outils navigateur et bureautiques en profil optionnel, ainsi que le modèle local ou GPU si nécessaire. |
| #87 | B16, B18 | Tester chaque route OmniRoute avec des appels d’outils simples et multiples, arguments JSON, streaming interrompu et réponses structurées. Enregistrer les échecs par modèle et version. |
| #88 | B16, B18, B19 | Rejouer des conversations synthétiques avec appels et résultats d’outils après basculement de modèle. Vérifier ordre, identifiants et absence de messages perdus. |
| #89 | B19, B20 | Enregistrer objectif, contraintes, critères de réussite et autorisations dans un manifeste de tâche. Vérifier que les sous-tâches héritent des contraintes. |
| #90 | B14, B15, B19 | Attribuer un identifiant aux écritures externes lorsque le service le permet. Simuler une réponse perdue et vérifier l’état avant une éventuelle reprise. |
| #91 | B19, B20 | Construire des conversations longues contenant des contraintes importantes. Vérifier leur conservation et mesurer la taille du contexte après compression. |
| #92 | B2, B11, B12, B20 | Tester des sorties volumineuses avec limites, curseurs ou plages de lignes. Conserver un lien vers la sortie complète et signaler les données omises. |
| #93 | B2, B12, B20 | Mettre en cache les lectures répétées autorisées avec clé incluant paramètres et portée. Invalider après modification et tester les données périmées. |
| #94 | B1–B20 | Exécuter une petite suite de référence après changement de modèle ou fournisseur. Signaler les régressions de qualité, latence et appels d’outils. |
| #95 | B1–B20 | Mesurer plusieurs essais des routes disponibles sur code, recherche, documents et outils. Choisir les routes selon succès et temps de réalisation. |
| #96 | B16, B18, B19 | Conserver événements expurgés, versions, paramètres et références de résultats. Rejouer des scénarios synthétiques sans répéter les actions externes. |
| #97 | B5, B6, B19 | Tester les worktrees ou espaces séparés disponibles dans OMH. Détecter les conflits et vérifier le résultat après intégration. |
| #98 | B16 | Simuler un serveur dont les outils changent ou disparaissent. Rafraîchir l’inventaire et empêcher les appels utilisant un schéma périmé. |
| #99 | B2, B14, B20 | Définir quels types de données peuvent quitter la machine. Vérifier qu’une route distante interdite ne reçoit pas de fichiers sensibles, y compris dans les logs. |
| #100 | B4, B5, B8, B9, B10, B11, B12 | Créer de petits jeux de fichiers attendus pour code, PDF, tableurs et slides. Comparer contenu, rendu et exigences avec des contrôles reproductibles. |
| #101 | B19, B20 | Enregistrer les choix et questions en attente par tâche. Après reprise, afficher le point bloquant et éviter les questions déjà résolues. |
| #102 | B2, B4, B8, B20 | À partir d’échecs anonymisés, proposer une modification de workflow. Comparer les tests avant/après et demander une revue avant activation. |
| #109 | B8, B9, B10, B13 | Modifier un document de test et vérifier son contenu. Une fenêtre interdite ou un arrêt utilisateur bloque toute interaction. |
| #110 | B4, B5, B6, B8, B9, B10, B12 | Les tâches réussissent depuis un environnement propre. Les sorties persistent après suppression du conteneur et aucun conteneur de test ne reste actif. |
| #111 | B6, B14, B20 | Une session de test autorisée est réutilisée après redémarrage. La déconnexion invalide son accès et deux profils ne partagent pas leurs cookies. |
| #112 | B1, B2, B3, B11, B20 | Sur un jeu de documents de test, retrouver les passages attendus avec leur emplacement. Les fichiers exclus ou supprimés ne sont pas retournés. |
| #113 | B5, B19, B20 | La nouvelle instruction est visible et appliquée aux étapes restantes. Les actions confirmées ne sont pas répétées et les conflits sont signalés. |
| #114 | B4, B5, B6, B8, B9, B10 | Un test sans dépendance produit une proposition précise. Après autorisation et installation isolée, le test passe sans modifier l’environnement global. |
| #115 | B6, B7, B8, B9, B10 | Les défauts injectés sont signalés avec une capture et le résultat final est inspecté. Sans vision disponible, la limite est indiquée. |
| #116 | B5, B14, B15, B20 | Un jeu de test mesure les questions inutiles et décisions manquées. Les réponses confirmées sont conservées après reprise. |
| #117 | B1–B20 | Une correction approuvée est appliquée dans son périmètre et peut être retirée. Une correction non approuvée ne modifie pas durablement les skills. |
| #118 | B4, B13, B19 | Une tâche locale continue pendant la coupure. Les étapes distantes restent visibles et reprennent sans duplication lorsque le service revient. |

## Regroupements

Les propositions #119–128 ont été fermées et leurs critères intégrés aux issues #21, #27, #22, #23, #58, #100, #57, #13 et #62. Voir [l’audit de réutilisation](upstream-reuse-audit.md). Les anciennes issues restent consultables.
