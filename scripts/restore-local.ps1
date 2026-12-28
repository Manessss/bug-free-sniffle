[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][string]$Backup, [string]$Target = (Join-Path $env:USERPROFILE '.hermes'))

$ErrorActionPreference = 'Stop'
$manifestPath = Join-Path $Backup 'manifest.json'
if (-not (Test-Path $manifestPath)) { throw "Backup manifest not found: $manifestPath" }
$hermes = Join-Path $Backup 'hermes-config'
if ($PSCmdlet.ShouldProcess($Target, 'restore selected Hermes configuration')) {
    foreach ($item in @('AGENTS.md','SOUL.md','profiles','skills','mcp_servers')) {
        $from = Join-Path $hermes $item
        if (Test-Path $from) { Copy-Item $from (Join-Path $Target $item) -Recurse -Force }
    }
    Write-Output "Restored selected non-secret Hermes configuration from $Backup"
}
