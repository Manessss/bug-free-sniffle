[CmdletBinding()]
param([string]$Root = (Join-Path (Split-Path $PSScriptRoot -Parent) 'test-runs'))

$ErrorActionPreference = 'Stop'
$run = & (Join-Path $PSScriptRoot 'initialize-test-space.ps1') -Root $Root
$input = Join-Path $run 'inputs/sample.txt'
$output = Join-Path $run 'outputs/result.txt'
$text = Get-Content $input -Raw
if ($text -notmatch 'expected-value=42') { throw 'read check failed' }
Set-Content $output ($text -replace 'expected-value=42', 'expected-value=42; verified=true') -Encoding UTF8
if (-not (Select-String -Path $output -Pattern 'verified=true' -Quiet)) { throw 'write/patch check failed' }
$search = Get-ChildItem $run -Recurse -File | Select-String -Pattern 'verified=true'
if (-not $search) { throw 'search check failed' }
$execution = & powershell -NoProfile -Command "if (Test-Path -LiteralPath '$output') { exit 0 } else { exit 1 }"
if ($LASTEXITCODE -ne 0) { throw 'execution check failed' }
$result = [ordered]@{ read = $true; write = $true; patch = $true; search = $true; execute = $true; run = $run }
$result | ConvertTo-Json | Set-Content (Join-Path $run 'evidence/local-tools.json') -Encoding UTF8
$result | ConvertTo-Json
