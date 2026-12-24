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
