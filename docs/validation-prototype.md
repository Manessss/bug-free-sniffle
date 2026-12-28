# Validation réelle du prototype

Essais réalisés le 27 décembre 2026 sous Windows, Python 3.14.5, Hermes Agent 1.1.1 (commit 4f198968), OMH 7.0.0 (build a5254beb), avec une instance OmniRoute Docker existante. Les fixtures ne contiennent que des données synthétiques. Les preuves détaillées et les sessions sont conservées localement dans `.prototype/` et ne sont pas publiées.

| Parcours | Résultat observé |
| --- | --- |
| Authentification du routeur | `/v1/models` répond avec la clé locale ; `balanced-free` est exposé. |
| Profil OMH dédié | Diagnostic : 70/70 contrôles réussis, zéro blocage, cinq avertissements facultatifs. |
| Analyse CSV réelle | Huit appels d’outils, rapport Markdown et JSON créés ; total 230, hardware 150, software 80, trois lignes. Vérification indépendante réussie. Durée initiale 95,13 s. |
| Développement depuis l’interface | Module convert.py, tests unittest et README créés. Trois tests du programme passent, puis six assertions indépendantes passent. Durée 76,21 s. |
| Reprise Hermes | Même session et même espace de travail ; inspection des fichiers existants et nouvelle validation réussie en 37,97 s. |
| Interface bureau/mobile | Soumission via formulaire Chromium, liens de livrables visibles, captures 1280 px et 390 px, aucun débordement horizontal. |
| Téléchargement | Contenu téléchargé identique à l’empreinte SHA-256 du manifeste. |
| API locale | Cinq tests HTTP passent : page applicative, téléchargement, rejet d’un POST sans jeton, rejet de Host inconnu, rejet de traversée de chemins. |
| Redémarrage | Les tâches terminées et les livrables sont relus après redémarrage du serveur. |
| Annulation réelle | Nouvelle session modèle lancée par l’API ; interruption native Hermes confirmée ; tâche enregistrée comme cancelled. |

## Reproduction

Après le setup décrit dans [le guide](prototype.md) :

```powershell
py -3 workstation.py doctor
py -3 workstation.py demo
# Lancer le serveur dans un autre terminal :
py -3 workstation.py serve
py -3 -m unittest discover -s tests -p test_http_boundaries.py -v
```

Les essais suivants nécessitent un vrai accès modèle et consomment le quota de votre routeur :

```powershell
# Dépendance facultative de test, pas de dépendance de l'application :
py -3 -m pip install playwright
py -3 -m playwright install chromium
py -3 tests/smoke_prototype.py
py -3 tests/smoke_lifecycle.py
```

Ces observations valident ce prototype sur ce poste. Elles ne démontrent ni tous les scénarios B1–B20 ni une installation Linux propre, ni les quotas, ni un basculement fournisseur, ni une délégation enfant réelle. Les fonctions non éprouvées ne sont pas marquées terminées dans les milestones.
