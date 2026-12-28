[CmdletBinding()]
param(
    [string]$BaseUrl = $env:OMNIROUTE_API_BASE_URL,
    [string]$Container = $env:OMNIROUTE_CONTAINER,
    [string]$Output = (Join-Path (Split-Path $PSScriptRoot -Parent) 'reports/omniroute.json')
)

$ErrorActionPreference = 'Stop'
if (-not $BaseUrl) { $BaseUrl = 'http://localhost:20128' }
$BaseUrl = $BaseUrl.TrimEnd('/')
$record = [ordered]@{ checked_at = (Get-Date).ToUniversalTime().ToString('o'); base_url = $BaseUrl; container = $Container; existing_instance_only = $true; checks = @() }
function Add-Check([string]$Name, [bool]$Ok, [string]$Detail) { $script:record.checks += [ordered]@{ name = $Name; ok = $Ok; detail = $Detail } }

if ($Container -and (Get-Command docker -ErrorAction SilentlyContinue)) {
    $state = docker inspect $Container --format '{{.State.Status}}|{{if .State.Health}}{{.State.Health.Status}}{{end}}' 2>$null
    Add-Check 'docker-container' ($LASTEXITCODE -eq 0 -and $state) ($state -replace '\|',' health=')
}
try {
    $response = Invoke-WebRequest -Uri "$BaseUrl/v1/models" -UseBasicParsing -TimeoutSec 10
    $json = $response.Content | ConvertFrom-Json
    $count = @($json.data).Count
    Add-Check 'models-endpoint' $true "HTTP $($response.StatusCode); models=$count"
} catch {
    $status = $_.Exception.Response.StatusCode.value__
    if ($status -eq 401 -or $status -eq 403) { Add-Check 'models-endpoint' $true "HTTP $status; endpoint reachable, credentials required" }
    else { Add-Check 'models-endpoint' $false $_.Exception.Message }
}
$dir = Split-Path $Output -Parent; New-Item -ItemType Directory -Path $dir -Force | Out-Null
$record | ConvertTo-Json -Depth 8 | Set-Content $Output -Encoding UTF8
$record | ConvertTo-Json -Depth 8
if (@($record.checks | Where-Object { -not $_.ok }).Count) { exit 1 }
