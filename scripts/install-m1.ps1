[CmdletBinding()]
param([switch]$SkipOmh, [switch]$SkipTools)

$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
Push-Location $repo
try {
    & (Join-Path $PSScriptRoot 'inventory.ps1')
    & (Join-Path $PSScriptRoot 'verify-omniroute.ps1')
    if (-not $SkipTools) { & (Join-Path $PSScriptRoot 'test-local-tools.ps1') | Out-Null }
    if (-not $SkipOmh) {
        $omh = Join-Path $env:LOCALAPPDATA 'omh/bin/omh.cmd'
        if (-not (Test-Path $omh)) { throw "OMH is not installed. Install it from the pinned official installer before rerunning." }
        & $omh setup --core --scope project --profile hermes-retained --no-interactive --skip-test --default-executor hermes --memory-mode review-first
        if ($LASTEXITCODE -ne 0) { throw "OMH setup failed with exit code $LASTEXITCODE" }
        & $omh doctor --no-personal-files
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "OMH doctor reported attention items. The report above is preserved; this can be caused by a host Hermes profile or by a provider not yet authenticated."
        }
    }
    Write-Host 'M1 installation completed. OmniRoute was not created, started, or changed.' -ForegroundColor Green
} finally { Pop-Location }
