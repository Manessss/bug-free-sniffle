[CmdletBinding()]
param([string]$Output = (Join-Path (Split-Path $PSScriptRoot -Parent) 'reports/inventory.json'))

$ErrorActionPreference = 'Stop'
function VersionOf($command, [string[]]$Arguments = @('--version')) {
    $c = Get-Command $command -ErrorAction SilentlyContinue
    if (-not $c) { return $null }
    try { return ((& $c.Source @Arguments 2>&1) | Select-Object -First 1).ToString() } catch { return 'installed (version unavailable)' }
}
$python = Get-Command py,python,python3 -ErrorAction SilentlyContinue | Select-Object -First 1
$result = [ordered]@{
    generated_at = (Get-Date).ToUniversalTime().ToString('o')
    os = [System.Environment]::OSVersion.VersionString
    platform = 'Windows'
    runtimes = [ordered]@{ python = if($python){ (& $python.Source -c 'import sys; print(sys.version.split()[0])') }; node = VersionOf node; docker = VersionOf docker; git = VersionOf git }
    components = [ordered]@{ hermes = VersionOf hermes; omh = VersionOf (Join-Path $env:LOCALAPPDATA 'omh/bin/omh.cmd'); omniroute = $env:OMNIROUTE_API_BASE_URL }
    docker = @()
}
if (Get-Command docker -ErrorAction SilentlyContinue) {
    $rows = docker ps --format '{{.Names}}|{{.Image}}|{{.Status}}|{{.Ports}}' 2>$null
    $result.docker = @($rows | ForEach-Object { $p = $_ -split '\|',4; [ordered]@{ name=$p[0]; image=$p[1]; status=$p[2]; ports=$p[3] } })
}
$dir = Split-Path $Output -Parent; New-Item -ItemType Directory -Path $dir -Force | Out-Null
$result | ConvertTo-Json -Depth 8 | Set-Content $Output -Encoding UTF8
$result | ConvertTo-Json -Depth 8
