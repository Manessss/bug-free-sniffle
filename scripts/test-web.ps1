[CmdletBinding()]
param([string]$Output = '')

$ErrorActionPreference = 'Stop'
if (-not $Output) { $Output = Join-Path (Split-Path $PSScriptRoot -Parent) 'reports/web-tools.json' }
$checks = @()
function Check([string]$Name, [bool]$Ok, [string]$Detail) { $script:checks += [ordered]@{ name=$Name; ok=$Ok; detail=$Detail } }
try {
    $search = Invoke-WebRequest -Uri 'https://html.duckduckgo.com/html/?q=Hermes+Agent' -UseBasicParsing -TimeoutSec 15
    Check 'web-search' ($search.StatusCode -eq 200 -and $search.Content -match 'Hermes') "HTTP $($search.StatusCode); result page received"
} catch { Check 'web-search' $false $_.Exception.Message }
try {
    $page = Invoke-WebRequest -Uri 'https://httpbin.org/forms/post' -UseBasicParsing -TimeoutSec 15
    Check 'web-extraction' ($page.StatusCode -eq 200 -and $page.Content -match '<form') "HTTP $($page.StatusCode); HTML form extracted"
} catch { Check 'web-extraction' $false $_.Exception.Message }
$record = [ordered]@{ checked_at=(Get-Date).ToUniversalTime().ToString('o'); checks=$checks; browser_session='not_claimed'; note='HTTP extraction is validated here; interactive navigation and screenshots require a browser runtime.' }
$dir=Split-Path $Output -Parent; New-Item -ItemType Directory -Path $dir -Force | Out-Null
$record | ConvertTo-Json -Depth 6 | Set-Content $Output -Encoding UTF8
$record | ConvertTo-Json -Depth 6
if (@($checks | Where-Object { -not $_.ok }).Count) { exit 1 }
