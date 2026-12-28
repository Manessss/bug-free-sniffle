[CmdletBinding()]
param([string]$Destination = (Join-Path $env:USERPROFILE 'bug-free-sniffle-backups'))

$ErrorActionPreference = 'Stop'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$target = Join-Path $Destination $stamp
New-Item -ItemType Directory -Path $target -Force | Out-Null
$manifest = [ordered]@{ created_at=(Get-Date).ToUniversalTime().ToString('o'); target=$target; excluded=@('.env','cache','snapshots','node_modules'); files=@() }
$sources = @(
    @{ name='hermes-config'; path=(Join-Path $env:USERPROFILE '.hermes'); include=@('AGENTS.md','SOUL.md','profiles','skills','mcp_servers') },
    @{ name='project'; path=(Split-Path $PSScriptRoot -Parent); include=@('README.md','docs','scripts','.env.example') }
)
foreach ($source in $sources) {
    $dest = Join-Path $target $source.name; New-Item -ItemType Directory -Path $dest -Force | Out-Null
    foreach ($relative in $source.include) {
        $from = Join-Path $source.path $relative
        if (Test-Path $from) { Copy-Item $from (Join-Path $dest $relative) -Recurse -Force; $manifest.files += "$($source.name)/$relative" }
    }
}
$manifest | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $target 'manifest.json') -Encoding UTF8
Write-Output $target
