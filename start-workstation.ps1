[CmdletBinding()]
param([int]$Port = 8766)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & py -3 workstation.py serve --port $Port
    if ($LASTEXITCODE -ne 0) { throw "Workstation exited with code $LASTEXITCODE" }
} finally { Pop-Location }
