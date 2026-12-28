# Périmètre demandé : framework OMH et visuel Omher

Le propriétaire demande explicitement l’ajout **des deux composants**, sans remplacer l’un par l’autre :

| Composant | Livrable attendu |
| --- | --- |
| Framework Oh My Hermes (OMH) | Plugin et skills enregistrés dans Hermes, avec les fonctions amont d’orchestration, de routage, de mémoire et de vérification configurées et testées. |
| Application graphique Omher | Application officielle du projet Oh My Hermes installée sur Windows et reliée au même runtime et profil Hermes/OMH. |
| Hermes Agent | Moteur commun d’exécution et de sessions ; réutiliser l’existant. |
| OmniRoute | Passerelle externe déjà lancée par l’utilisateur dans Docker ; conserver ses comptes et sa configuration. |

## Ce qui ne suffit pas à satisfaire la demande

Hermes Desktop standard avec le plugin OMH peut constituer une base de test fonctionnelle, mais ce n’est pas l’application Omher. La Webapp Hermes, le TUI OMH et une interface prototype ne constituent pas non plus une substitution au visuel Omher demandé. Ils peuvent rester disponibles comme interfaces facultatives.

## Critères d’acceptation

- Installer séparément le framework OMH et Omher depuis leurs sources/distributions officielles, avec versions et révisions consignées.
- Distinguer clairement les raccourcis « Hermes + OMH » et « Omher — Oh My Hermes ».
- Relier Omher au profil Hermes/OMH retenu et aux routes réelles de l’OmniRoute existant.
- Vérifier installation, connexion puis exécution réelle ; produire et contrôler un livrable de test. Une fenêtre ouverte ou un diagnostic seul ne prouve pas le parcours complet.
- Tester les sessions, le suivi des tâches et les capacités de reprise disponibles dans Omher, en indiquant les limites constatées.
- Conserver les accès existants, les secrets hors Git et les données locales ; réutiliser les moteurs Hermes et OMH, sans créer un second orchestrateur.
- Faire l’installation et le diagnostic depuis le terminal ; utiliser le navigateur seulement si indispensable.
- Garder le suivi ouvert tant que l’un des deux composants manque ou reste non validé.

## Suivi

L’[issue #65](https://github.com/mrchat345/bug-free-sniffle/issues/65) est le suivi de référence pour l’intégration complète. Le framework configuré et les essais réussis de Hermes Desktop constituent des preuves partielles, pas une affirmation qu’Omher est déjà installé et validé.
