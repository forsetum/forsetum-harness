<# Standalone public-package smoke gate; Windows PowerShell 5.1 and PowerShell 7. #>
[CmdletBinding()]
param([string]$Root = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$Root = (Resolve-Path -LiteralPath $Root).Path
$work = Join-Path ([IO.Path]::GetTempPath()) ('forsetum compatibility ' + [guid]::NewGuid().ToString('N'))
$modules = @('web-fullstack','landing-page','sales-outreach','general-office','mobile-app','cli-automation','content-marketing','research-analysis','web-starter','it-infra-ops','app-maintenance','procurement-tender','hr-people-ops','education-training','supply-chain-logistics','event-project-mgmt','ui-ux-design','content-creator','digital-advertising','academic-education','health-medical','construction-civil','manufacturing-hse','culinary-fnb','agribusiness-farming','sme-business','business-growth')
function Assert([bool]$condition, [string]$message) { if (-not $condition) { throw "FAIL: $message" } }
function Inventory([string]$path) {
    $base = (Resolve-Path -LiteralPath $path).Path.TrimEnd('\','/')
    @(Get-ChildItem -LiteralPath $base -Recurse -Force | Sort-Object FullName | ForEach-Object {
        $relative = $_.FullName.Substring($base.Length) -replace '\\','/'
        if ($_.PSIsContainer) { "D $relative" } else { "F $relative $((Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash)" }
    }) -join "`n"
}
try {
    New-Item -ItemType Directory -Path $work | Out-Null
    Write-Output "OS: $([Environment]::OSVersion.VersionString)"
    Write-Output "PowerShell: $($PSVersionTable.PSVersion) Edition: $($PSVersionTable.PSEdition)"
    Write-Output "Root: $Root"
    # Exercise named forwarding and process status using the installed native interpreter.
    # A positional splat breaks Template/Target binding; a swallowed exit makes CI green.
    $wrapperFixture = Join-Path $work 'wrapper regression'
    New-Item -ItemType Directory -Path $wrapperFixture | Out-Null
    $wrapper = Join-Path $wrapperFixture 'validate-template.ps1'
    $canonical = Join-Path $wrapperFixture 'validate-harness.ps1'
    $record = Join-Path $wrapperFixture 'record.json'
    Copy-Item -LiteralPath (Join-Path $Root 'scripts/validate-template.ps1') -Destination $wrapper
    @'
[CmdletBinding(DefaultParameterSetName = 'All')]
param(
    [Parameter(ParameterSetName = 'All')][switch]$All,
    [Parameter(ParameterSetName = 'Template')][string]$Template,
    [Parameter(ParameterSetName = 'Root')][switch]$Root,
    [Parameter(ParameterSetName = 'Target')][string]$Target,
    [Parameter(ParameterSetName = 'Target')][string]$Mode = 'source'
)
[ordered]@{ParameterSet=$PSCmdlet.ParameterSetName;All=[bool]$All;Template=$Template;Root=[bool]$Root;Target=$Target;Mode=$Mode} |
    ConvertTo-Json | Set-Content -LiteralPath (Join-Path $PSScriptRoot 'record.json')
'@ | Set-Content -LiteralPath $canonical
    $interpreter = (Get-Process -Id $PID).Path
    $forwardCases = @(
        @{Label='default All';Arguments=@();Set='All'},
        @{Label='explicit All';Arguments=@('-All');Set='All'},
        @{Label='Template';Arguments=@('-Template','id');Set='Template'},
        @{Label='Root';Arguments=@('-Root');Set='Root'},
        @{Label='Target source';Arguments=@('-Target',(Join-Path $work 'target with spaces'));Set='Target'},
        @{Label='Target instantiated';Arguments=@('-Target',(Join-Path $work 'target with spaces'),'-Mode','instantiated');Set='Target'}
    )
    foreach ($case in $forwardCases) {
        if (Test-Path -LiteralPath $record) { Remove-Item -LiteralPath $record }
        $arguments = @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-File',$wrapper) + $case.Arguments
        & $interpreter @arguments | Out-Null
        Assert ($LASTEXITCODE -eq 0) "wrapper $($case.Label) process failed"
        Assert (Test-Path -LiteralPath $record) "wrapper $($case.Label) did not invoke canonical validator"
        $observed = Get-Content -LiteralPath $record -Raw | ConvertFrom-Json
        Assert ($observed.ParameterSet -eq $case.Set) "wrapper $($case.Label) parameter set"
        switch ($case.Set) {
            'All' { Assert $observed.All 'wrapper All switch lost' }
            'Template' { Assert ($observed.Template -eq 'id') 'wrapper Template value lost' }
            'Root' { Assert $observed.Root 'wrapper Root switch lost' }
            'Target' {
                Assert ($observed.Target -eq (Join-Path $work 'target with spaces')) 'wrapper spaced Target value lost'
                $expectedMode = 'source'
                if ($case.Label -eq 'Target instantiated') { $expectedMode = 'instantiated' }
                Assert ($observed.Mode -eq $expectedMode) 'wrapper Target Mode lost'
            }
        }
        Write-Output "PASS: wrapper $($case.Label) forwarding"
    }
    Set-Content -LiteralPath $canonical -Value 'exit 23'
    $process = Start-Process -FilePath $interpreter -ArgumentList @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-File',('"' + $wrapper + '"')) -Wait -PassThru
    Assert ($process.ExitCode -eq 23) 'wrapper swallowed canonical exit 23'
    Set-Content -LiteralPath $canonical -Value "throw 'expected wrapper regression failure'"
    # Isolate expected terminating diagnostics in a child process.
    $failureLog = Join-Path $wrapperFixture 'expected-error.log'
    $process = Start-Process -FilePath $interpreter -ArgumentList @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-File',('"' + $wrapper + '"')) -Wait -PassThru -RedirectStandardError $failureLog
    Assert ($process.ExitCode -ne 0) 'wrapper swallowed canonical terminating error'
    Write-Output 'PASS: wrapper canonical nonzero exit and terminating error propagation'
    $installed = Join-Path $work 'installed skill'
    & (Join-Path $Root 'scripts/build-skill.ps1') -Output $installed
    $runtime = Join-Path $installed 'runtime'
    Assert ((Inventory (Join-Path $Root 'skills/forsetum-harness/runtime')) -eq (Inventory $runtime)) 'tracked runtime drift; regenerate with build-skill.ps1'
    foreach ($name in @('init','bundle','validate-harness','validate-template')) {
        foreach ($extension in @('sh','ps1')) {
            $a = (Get-FileHash -LiteralPath (Join-Path $Root "scripts/$name.$extension")).Hash
            $b = (Get-FileHash -LiteralPath (Join-Path $runtime "scripts/$name.$extension")).Hash
            Assert ($a -eq $b) "runtime script drift: $name.$extension"
        }
    }
    $validationFixture = Join-Path $work 'manifest validation fixture'
    New-Item -ItemType Directory -Path $validationFixture -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $Root 'template') -Destination (Join-Path $validationFixture 'template') -Recurse
    New-Item -ItemType Directory -Path (Join-Path $validationFixture 'scripts') -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $Root 'scripts/validate-harness.ps1') -Destination (Join-Path $validationFixture 'scripts/validate-harness.ps1')
    foreach ($mutation in @('missing','empty','wrong-type')) {
        foreach ($language in @('en','id')) {
            $manifestPath = Join-Path $validationFixture "template/$language/manifest.json"
            $manifest = Get-Content -LiteralPath (Join-Path $Root "template/$language/manifest.json") -Raw | ConvertFrom-Json
            switch ($mutation) {
                'missing' { $manifest.modules.'web-fullstack'.PSObject.Properties.Remove('security_considerations') }
                'empty' { $manifest.modules.'web-fullstack'.security_considerations = @() }
                'wrong-type' { $manifest.modules.'web-fullstack'.security_considerations = 'not-an-array' }
            }
            $manifest | ConvertTo-Json -Depth 100 | Set-Content -LiteralPath $manifestPath -Encoding UTF8
        }
        $validator = Join-Path $validationFixture 'scripts/validate-harness.ps1'
        $stdout = Join-Path $work "invalid-$mutation.out"
        $stderr = Join-Path $work "invalid-$mutation.err"
        $arguments = @('-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-File',('"' + $validator + '"'),'-Template','en')
        $process = Start-Process -FilePath $interpreter -ArgumentList $arguments -Wait -PassThru -RedirectStandardOutput $stdout -RedirectStandardError $stderr
        Assert ($process.ExitCode -ne 0) "PowerShell validator accepted $mutation security metadata"
        $diagnostics = (Get-Content -LiteralPath $stdout -Raw) + (Get-Content -LiteralPath $stderr -Raw)
        Assert ($diagnostics.Contains('security_considerations')) "PowerShell validator did not identify $mutation security metadata"
    }
    Write-Output 'PASS: validator rejects missing, empty, and non-array security metadata'
    $cases = 0
    foreach ($lang in @('en','id')) {
        foreach ($validatorName in @('validate-harness','validate-template')) {
            $global:LASTEXITCODE = 0
            & (Join-Path $runtime "scripts/$validatorName.ps1") -Template $lang
            Assert ($? -and $LASTEXITCODE -eq 0) "$lang/$validatorName failed"
        }
        $source = Join-Path $Root "template/$lang"
        Assert ((Inventory $source) -eq (Inventory (Join-Path $runtime "template/$lang"))) "$lang runtime template drift"
        $manifest = Get-Content -LiteralPath (Join-Path $source 'manifest.json') -Raw | ConvertFrom-Json
        $ids = @($manifest.modules.PSObject.Properties.Name | Sort-Object)
        Assert (($ids -join ',') -eq (($modules | Sort-Object) -join ',')) "$lang approved 27 module inventory"
        $directories = @(Get-ChildItem -LiteralPath (Join-Path $source 'modules') -Directory -Force | Select-Object -ExpandProperty Name | Sort-Object)
        Assert (($directories -join ',') -eq (($modules | Sort-Object) -join ',')) "$lang approved 27 module directory inventory"
        foreach ($module in $modules) {
            $metadata = $manifest.modules.$module
            foreach ($field in @('name','category','description','directory','variables','readiness_checks','persona','interview_phases','domain_guardrails','security_considerations')) {
                Assert ($metadata.PSObject.Properties.Name -contains $field) "$lang/$module missing metadata: $field"
            }
            Assert ($metadata.security_considerations -is [System.Array] -and $metadata.security_considerations.Count -gt 0) "$lang/$module security_considerations must be a non-empty array"
            Assert ($metadata.PSObject.Properties.Name -notcontains 'tier') "$lang/$module contains commercial tier metadata"
            $initTarget = Join-Path $work "$lang/$module/init target"
            $bundleTarget = Join-Path $work "$lang/$module/bundle target"
            $global:LASTEXITCODE = 0
            & (Join-Path $runtime 'scripts/init.ps1') -Lang $lang -Module $module -Name 'Compatibility Fixture' -Target $initTarget | Out-Null
            Assert ($? -and $LASTEXITCODE -eq 0) "$lang/$module initializer failed"
            $global:LASTEXITCODE = 0
            & (Join-Path $runtime 'scripts/bundle.ps1') -Lang $lang -Module $module -Name 'Compatibility Fixture' -Dir $bundleTarget | Out-Null
            Assert ($? -and $LASTEXITCODE -eq 0) "$lang/$module bundler failed"
            foreach ($target in @($initTarget,$bundleTarget)) {
                Assert (Test-Path -LiteralPath (Join-Path $target 'AGENTS.md')) "$lang/$module AGENTS missing"
                Assert (Test-Path -LiteralPath (Join-Path $target 'docs/INDEX.md')) "$lang/$module index missing"
                $securityDoc = Join-Path $target 'docs/09-governance/security-governance.md'
                Assert (Test-Path -LiteralPath $securityDoc) "$lang/$module output missing universal security governance"
                $securityContent = Get-Content -LiteralPath $securityDoc -Raw
                $readinessPath = Join-Path $target 'docs/09-governance/implementation-readiness.md'
                $readinessContent = Get-Content -LiteralPath $readinessPath -Raw
                $baselineHeading = if ($lang -eq 'en') { 'Security Baseline' } else { 'Baseline Keamanan' }
                $planningGate = if ($lang -eq 'en') { 'Security assessment completed before planning' } else { 'Penilaian keamanan selesai sebelum perencanaan' }
                $implementationGate = if ($lang -eq 'en') { 'Controls and verification defined before implementation' } else { 'Kontrol dan verifikasi ditetapkan sebelum implementasi' }
                Assert ($securityContent.Contains($baselineHeading)) "$lang/$module security baseline missing"
                Assert ($readinessContent.Contains($planningGate)) "$lang/$module planning security gate missing"
                Assert ($readinessContent.Contains($implementationGate)) "$lang/$module implementation security gate missing"
                foreach ($concern in $metadata.security_considerations) {
                    Assert ($securityContent.Contains([string]$concern)) "$lang/$module security document omitted selected module concern"
                    Assert ($readinessContent.Contains([string]$concern)) "$lang/$module readiness omitted selected module concern"
                }
                Assert (-not ((Get-Content -LiteralPath (Join-Path $target 'AGENTS.md') -Raw).Contains('{{PROJECT_NAME}}'))) "$lang/$module name not interpolated"
                foreach ($item in Get-ChildItem -LiteralPath (Join-Path $source "modules/$module") -Force -Recurse -File) {
                    $relative = $item.FullName.Substring((Join-Path $source "modules/$module").Length).TrimStart("\","/")
                    Assert (Test-Path -LiteralPath (Join-Path $target $relative) -PathType Leaf) "$lang/$module overlay missing: $relative"
                    $relativeDoc = $relative -replace '\\','/'
                    if ($relativeDoc.StartsWith('docs/') -and $relativeDoc.EndsWith('.md')) {
                        $doc = $relativeDoc.Substring(5)
                        $index = Get-Content -LiteralPath (Join-Path $target 'docs/INDEX.md') -Raw
                        if ($doc -in @('INDEX.md','08-reference/template-variables.md','09-governance/implementation-readiness.md','09-governance/security-governance.md')) {
                            Assert ($index.Contains($doc)) "$lang/$module core index omitted protected document: $doc"
                        } else {
                            $section = [regex]::Match($index, '(?s)<!-- MODULE_DOCS_START -->(.*?)<!-- MODULE_DOCS_END -->')
                            Assert ($section.Success -and $section.Groups[1].Value.Contains('(' + $doc + ')')) "$lang/$module stitched index omitted module document: $doc"
                        }
                    }
                }
            }
            foreach ($target in @($initTarget,$bundleTarget)) {
                $registry = Get-Content -LiteralPath (Join-Path $target 'docs/08-reference/template-variables.md') -Raw
                foreach ($variable in $metadata.variables) {
                    Assert ($registry.Contains('{{' + $variable.key + '}}')) "$lang/$module registry omitted $($variable.key)"
                }
                $readiness = Get-Content -LiteralPath (Join-Path $target 'docs/09-governance/implementation-readiness.md') -Raw
                foreach ($check in @($metadata.readiness_checks) + @($metadata.domain_guardrails)) {
                    Assert ($readiness.Contains($check)) "$lang/$module readiness omitted: $check"
                }
            }
            Assert ((Inventory $initTarget) -eq (Inventory $bundleTarget)) "$lang/$module init/bundle mismatch"
            $cases++
            Write-Output "PASS: $lang/$module init and bundle"
        }
    }
    Assert ($cases -eq 54) 'expected 54 cases'
    $target = Join-Path $work 'conflict target'
    New-Item -ItemType Directory -Path (Join-Path $target 'docs') -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $target 'AGENTS.md') -Value 'keep agents'
    Set-Content -LiteralPath (Join-Path $target 'docs/existing.md') -Value 'keep docs'
    $before = Inventory $target
    $handoff = Join-Path $installed 'scripts/decision-handoff.ps1'
    $parameters = @{Target=$target;Lang='en';Module='web-starter';Initializer=(Join-Path $runtime 'scripts/init.ps1');Validator=(Join-Path $runtime 'scripts/validate-harness.ps1')}
    foreach ($decision in @('CANCEL','PRESERVE','SKIP','DEFER')) {
        $result = & $handoff -Decision $decision @parameters
        Assert (($result -join "`n").Contains('Mutation: none')) "$decision did not decline mutation"
        Assert ((Inventory $target) -eq $before) "$decision changed target"
    }
    $rejected = $false
    try { & $handoff -Decision APPROVE_REPLACE_WITH_BACKUP @parameters | Out-Null } catch { $rejected = $true; Write-Output "Expected rejection: $_" }
    Assert $rejected 'incomplete conflict approval accepted'
    Assert ((Inventory $target) -eq $before) 'rejected approval changed target'
    Write-Output 'PASS: installed native handoff conflict/cancellation safety'
    Write-Output 'PASS: 54 language/module cases; 108 initializer/bundler executions'
} finally {
    if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
}
