[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = Split-Path -Parent $PSScriptRoot
& (Join-Path $root 'scripts/validate-harness.ps1') -All
if (-not $?) { throw 'Template validation failed' }
$skillRoot = Join-Path $root 'skills/forsetum-harness'
foreach ($language in @('en','id')) {
    $manifest = Get-Content -Raw (Join-Path $root "template/$language/manifest.json") | ConvertFrom-Json
    $personaRoot = Join-Path $skillRoot "references/personas/$language"
    foreach ($moduleId in $manifest.modules.PSObject.Properties.Name) {
        if (-not (Test-Path -LiteralPath (Join-Path $personaRoot "$moduleId.md") -PathType Leaf)) {
            throw "Missing $language persona reference for $moduleId"
        }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $personaRoot 'index.md') -PathType Leaf)) {
        throw "Missing $language persona index"
    }
}
foreach ($test in @('test-build-skill','test-decision-handoff')) {
    & (Join-Path $root "skills/forsetum-harness/tests/$test.ps1")
    if (-not $?) { throw "$test failed" }
}
& (Join-Path $root 'scripts/test-compatibility.ps1')
if (-not $?) { throw 'Compatibility gate failed' }
Write-Output 'PASS: standalone native PowerShell product suite'
