# Démarrage rapide M1

Ce projet configure Hermes + OMH autour d’un OmniRoute que l’utilisateur possède déjà. Il ne télécharge pas d’image OmniRoute, ne crée pas de conteneur et ne modifie pas le conteneur existant.

## Prérequis

- Windows PowerShell 5.1+, Git, Python 3.11+, Docker Desktop et Hermes Agent.
- Un conteneur OmniRoute déjà démarré et accessible depuis le poste.
- Une URL OpenAI-compatible, par défaut `http://localhost:20128`.

## Installation

```powershell
git clone https://github.com/mrchat345/bug-free-sniffle.git
Set-Location bug-free-sniffle
Copy-Item .env.example .env
$env:OMNIROUTE_API_BASE_URL = 'http://localhost:20128'
powershell -NoProfile -File .\scripts\install-m1.ps1
```

L’installation OMH est épinglée sur la révision indiquée dans `docs/installation-reproducible.md`. Sur Windows, installer OMH avec l’installateur officiel, puis exécuter `install-m1.ps1`. L’option `-SkipOmh` permet seulement de refaire les diagnostics.

## Vérifications

```powershell
powershell -NoProfile -File .\scripts\verify-omniroute.ps1
powershell -NoProfile -File .\scripts\test-local-tools.ps1
& "$env:LOCALAPPDATA\omh\bin\omh.cmd" doctor --no-personal-files
hermes doctor
```

Les rapports sont créés dans `reports/` et les jeux de test dans `test-runs/`; ils sont ignorés par Git. Un HTTP 401/403 sur `/v1/models` signifie que l’endpoint répond mais demande la clé locale.

## Retour arrière

```powershell
powershell -NoProfile -File .\scripts\backup-local.ps1
powershell -NoProfile -File .\scripts\restore-local.ps1 -Backup C:\Users\<vous>\bug-free-sniffle-backups\<horodatage> -WhatIf
```

Le retour arrière ne touche jamais OmniRoute. Il restaure uniquement les profils Hermes et les skills/configurations explicitement listés dans le manifeste.
