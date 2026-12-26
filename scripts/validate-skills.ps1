param(
    [string]$ProjectRoot = (Get-Location).Path
)

$ErrorActionPreference = "Continue"
$SkillRoots = @(".claude\skills", ".agents\skills")
$ExpectedGuides = @(
    "UI_TESTING", "FUNCTIONAL_TESTING", "API_TESTING", "DATABASE_TESTING",
    "AI_TESTING", "RAG_TESTING", "AUTOMATION_TESTING", "PERFORMANCE_TESTING",
    "SECURITY_TESTING", "REGRESSION_TESTING"
)
$TestingSkills = @(
    "qa", "qa-ui", "qa-functional", "qa-api", "qa-database", "qa-ai",
    "qa-rag", "qa-automation", "qa-performance", "qa-security", "qa-regression"
)

$Failures = 0
foreach ($RelativeRoot in $SkillRoots) {
    $SkillRoot = Join-Path $PSScriptRoot "..\$RelativeRoot"
    if (-not (Test-Path $SkillRoot)) {
        Write-Host "[FAIL] Missing skill root: $SkillRoot" -ForegroundColor Red
        $Failures++
        continue
    }

    Get-ChildItem -Path $SkillRoot -Directory | ForEach-Object {
        $SkillFile = Join-Path $_.FullName "SKILL.md"
        if (Test-Path $SkillFile) {
            $Content = Get-Content $SkillFile -Raw
            if ($Content -match '(?s)^---\s*\r?\nname:\s*[a-z0-9-]+\s*\r?\ndescription:.+?\r?\n---') {
                Write-Host "[PASS] $RelativeRoot\$($_.Name)\SKILL.md"
            } else {
                Write-Host "[FAIL] Invalid or missing YAML frontmatter: $SkillFile" -ForegroundColor Red
                $Failures++
            }
        } else {
            Write-Host "[FAIL] Missing SKILL.md: $SkillFile" -ForegroundColor Red
            $Failures++
        }
    }
}

foreach ($RelativeRoot in $SkillRoots) {
    $SkillRoot = Join-Path $PSScriptRoot "..\$RelativeRoot"
    foreach ($SkillName in $TestingSkills) {
        $SkillFile = Join-Path (Join-Path $SkillRoot $SkillName) "SKILL.md"
        if (-not (Test-Path $SkillFile)) {
            Write-Host "[FAIL] Missing testing skill: $SkillFile" -ForegroundColor Red
            $Failures++
            continue
        }
        $Content = Get-Content -Path $SkillFile -Raw
        if ($Content -match '(?im)^## Mandatory project-discovery (gate|prerequisite)\s*$') {
            Write-Host "[PASS] Discovery gate: $RelativeRoot\$SkillName"
        } else {
            Write-Host "[FAIL] Missing mandatory project-discovery gate: $SkillFile" -ForegroundColor Red
            $Failures++
        }
        if ($Content -match '(?im)^### Automatic template-shaped results\s*$') {
            Write-Host "[PASS] Automatic template reporting: $RelativeRoot\$SkillName"
        } else {
            Write-Host "[FAIL] Missing automatic template reporting rule: $SkillFile" -ForegroundColor Red
            $Failures++
        }
        if ($Content -match '(?i)qa-template.*recover only the missing reports') {
            Write-Host "[PASS] Report recovery fallback: $RelativeRoot\$SkillName"
        } else {
            Write-Host "[FAIL] Missing qa-template recovery fallback: $SkillFile" -ForegroundColor Red
            $Failures++
        }
    }

    $DiscoveryGuide = Join-Path (Join-Path $SkillRoot "project-discovery") "resources\PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE.md"
    if (Test-Path $DiscoveryGuide) {
        Write-Host "[PASS] Phase 0 guide: $RelativeRoot\project-discovery\resources\PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE.md"
    } else {
        Write-Host "[FAIL] Missing Phase 0 guide: $DiscoveryGuide" -ForegroundColor Red
        $Failures++
    }
}

$ClaudeTemplateSkill = Join-Path $PSScriptRoot "..\.claude\skills\qa-template\SKILL.md"
$CodexTemplateSkill = Join-Path $PSScriptRoot "..\.agents\skills\qa-template\SKILL.md"
$CodexTemplateMetadata = Join-Path $PSScriptRoot "..\.agents\skills\qa-template\agents\openai.yaml"
if ((Test-Path $ClaudeTemplateSkill) -and (Test-Path $CodexTemplateSkill)) {
    $ClaudeTemplateContent = Get-Content -Path $ClaudeTemplateSkill -Raw
    $CodexTemplateContent = Get-Content -Path $CodexTemplateSkill -Raw
    $ComparableClaudeTemplateContent = $ClaudeTemplateContent -replace '(?m)^argument-hint:.*\r?\n', ''
    $ComparableClaudeTemplateContent = $ComparableClaudeTemplateContent -replace '(?m)^disable-model-invocation:.*\r?\n', ''
    if ($ComparableClaudeTemplateContent -ceq $CodexTemplateContent) {
        Write-Host "[PASS] qa-template skill copies match"
    } else {
        Write-Host "[FAIL] qa-template skill copies differ" -ForegroundColor Red
        $Failures++
    }
    if ($ClaudeTemplateContent -match '(?im)^disable-model-invocation:\s*true\s*$') {
        Write-Host "[PASS] Claude qa-template is explicit-invocation only"
    } else {
        Write-Host "[FAIL] Claude qa-template must be explicit-invocation only" -ForegroundColor Red
        $Failures++
    }
    if ($ClaudeTemplateContent -match 'TEST_REPORT_TEMPLATE\.md' -and $ClaudeTemplateContent -match '(?i)does not execute or rerun tests') {
        Write-Host "[PASS] qa-template evidence-only reporting contract"
    } else {
        Write-Host "[FAIL] qa-template is missing its evidence-only reporting contract" -ForegroundColor Red
        $Failures++
    }
} else {
    Write-Host "[FAIL] Missing qa-template skill copy" -ForegroundColor Red
    $Failures++
}
if ((Test-Path $CodexTemplateMetadata) -and ((Get-Content -Path $CodexTemplateMetadata -Raw) -match 'allow_implicit_invocation:\s*false')) {
    Write-Host "[PASS] Codex qa-template invocation policy"
} else {
    Write-Host "[FAIL] Missing Codex qa-template invocation policy" -ForegroundColor Red
    $Failures++
}

$ClaudeGuide = Join-Path $PSScriptRoot "..\.claude\skills\project-discovery\resources\PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE.md"
$CodexGuide = Join-Path $PSScriptRoot "..\.agents\skills\project-discovery\resources\PHASE_0_PROJECT_DISCOVERY_AND_ARCHITECTURE.md"
if ((Test-Path $ClaudeGuide) -and (Test-Path $CodexGuide)) {
    $ClaudeGuideContent = Get-Content -Path $ClaudeGuide -Raw
    $CodexGuideContent = Get-Content -Path $CodexGuide -Raw
    if ($ClaudeGuideContent -ceq $CodexGuideContent) {
        Write-Host "[PASS] Phase 0 guide copies match"
    } else {
        Write-Host "[FAIL] Phase 0 guide copies differ" -ForegroundColor Red
        $Failures++
    }
}

$CodexDiscoveryMetadata = Join-Path $PSScriptRoot "..\.agents\skills\project-discovery\agents\openai.yaml"
if ((Test-Path $CodexDiscoveryMetadata) -and ((Get-Content -Path $CodexDiscoveryMetadata -Raw) -match 'allow_implicit_invocation:\s*false')) {
    Write-Host "[PASS] Codex project-discovery invocation policy"
} else {
    Write-Host "[FAIL] Missing Codex project-discovery invocation policy" -ForegroundColor Red
    $Failures++
}

$ReportTemplate = Join-Path $PSScriptRoot "..\TEST_REPORT_TEMPLATE.md"
if ((Test-Path $ReportTemplate) -and ((Get-Content -Path $ReportTemplate -Raw) -match '(?m)^## Automatic template-shaped results')) {
    Write-Host "[PASS] Automatic template delivery contract"
} else {
    Write-Host "[FAIL] Missing automatic template delivery contract in TEST_REPORT_TEMPLATE.md" -ForegroundColor Red
    $Failures++
}

foreach ($Guide in $ExpectedGuides) {
    if (Test-Path (Join-Path $ProjectRoot $Guide)) {
        Write-Host "[FOUND] Guide directory: $Guide" -ForegroundColor Green
    } else {
        Write-Host "[MISSING] Guide directory: $Guide" -ForegroundColor Yellow
    }
}

if ($Failures -gt 0) {
    Write-Host "Validation finished with $Failures skill-file error(s)." -ForegroundColor Red
    exit 1
}
Write-Host "Skill-file validation passed. Missing guide directories, if any, must be reviewed separately." -ForegroundColor Green
