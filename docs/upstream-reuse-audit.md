# Audit de réutilisation des capacités amont

Périmètre de cette revue : propositions récentes #119–128. Les capacités sont documentées en amont. Leur installation et leur comportement dans le profil local restent à vérifier. Le reste du backlog nécessite une revue séparée.

| Issue | Travail suivi dans | Réutilisation prévue |
| --- | --- | --- |
| #119 | #21 | OMH `research`, `web-research` et `code-review`; Hermes web/terminal; Agent Master Skills `verification-before-completion` |
| #120 | #27 | OMH `web-research`, `research`, `source-finder`; Hermes `web_search` et `web_extract`; Agent Master Skills `academic-deep-research` |
| #121 | #22 | OMH `app-debugging`, `native-debugging`, `code-review`; Hermes terminal et fichiers; Agent Master Skills `systematic-debugging`, `test-driven-development` |
| #122 | #23 | OMH `visual-qa`, `ultraqa`, `browser-operator`; Hermes navigateur; Agent Master Skills `playwright`, `webapp-testing` |
| #123 | #58 | Hermes `vision_analyze`; OMH `visual-qa`; Agent Master Skills `data-analysis` couvre les données, pas une garantie de vision |
| #124 | #100 | OMH `materials-package`, `deliverable-package`, `visual-qa`; Agent Master Skills `word-docx`, `excel-xlsx`, `pptx` sont des pistes à vérifier individuellement; Hermes terminal et fichiers |
| #125 | #57 | OMH `long-document-reading`, `data-analysis`; Agent Master Skills `pdf-extract`, `data-analysis`; Hermes fichiers et exécution de code |
| #126 | #13 | Hermes outils MCP et confirmations selon configuration; OMH `browser-operator` et mécanismes de suivi; OmniRoute assure le routage modèle, pas l’autorisation d’une écriture |
| #127 | #62 | Hermes retries et fallback configurables; OMH `ultraqa` et persistance; OmniRoute chaînes de fallback, routage et santé |
| #128 | #62 | OMH recherche, planification, DAG/Persistent et `materials-package`; Hermes outils de recherche et fichiers; OmniRoute routes compatibles et fallbacks |

## Règle de travail

1. Vérifier la version installée, le workflow et ses prérequis.
2. Tester la capacité sur une entrée représentative avec les critères du benchmark.
3. Consigner la preuve et réutiliser le résultat dans l’issue existante.
4. Si le test échoue, documenter l’écart précis avant de créer un adaptateur. Préférer configuration ou extension prise en charge.
5. Pour les skills communautaires, vérifier les licences individuelles et les dépendances. Ne pas importer de contenu restrictif.

## Sources

- [Hermes outils](https://hermesagent.com/docs/reference/tools-reference)
- [Hermes fonctionnalités](https://hermesagent.com/docs/user-guide/features/overview)
- [OMH workflows](https://github.com/rlaope/oh-my-hermes/blob/main/docs/WORKFLOWS.md)
- [OMH rôles](https://github.com/rlaope/oh-my-hermes/blob/main/docs/ROLES.md)
- [OmniRoute guide](https://github.com/ahmadkl/OmniRoute/blob/main/docs/guides/USER_GUIDE.md)
- [Agent Master Skills](https://github.com/LeoYeAI/agent-master-skills)
