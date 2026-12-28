[CmdletBinding()]
param([string]$Root = (Join-Path (Split-Path $PSScriptRoot -Parent) 'test-runs'))

$ErrorActionPreference = 'Stop'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$run = Join-Path $Root "m1-$stamp"
New-Item -ItemType Directory -Path (Join-Path $run 'inputs'), (Join-Path $run 'outputs'), (Join-Path $run 'evidence') -Force | Out-Null
Set-Content (Join-Path $run 'inputs/sample.txt') "synthetic fixture`nexpected-value=42`n" -Encoding UTF8
Set-Content (Join-Path $run 'task.json') (@{
    schema = 'bug-free-sniffle/test-task/v1'
    task_id = "m1-$stamp"
    synthetic = $true
    external_side_effects_allowed = $false
    expected_outputs = @('outputs/result.txt', 'evidence/manifest.json')
} | ConvertTo-Json -Depth 4) -Encoding UTF8
@{ created_at = (Get-Date).ToUniversalTime().ToString('o'); run = $run; status = 'initialized' } |
    ConvertTo-Json | Set-Content (Join-Path $run 'evidence/manifest.json') -Encoding UTF8
Write-Output $run
