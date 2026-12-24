param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

$Mappings = @(
    @{ Source = Join-Path $Root ".claude\skills"; Destination = Join-Path $HOME ".claude\skills"; Label = "Claude Code" },
    @{ Source = Join-Path $Root ".agents\skills"; Destination = Join-Path $HOME ".agents\skills"; Label = "Codex" }
)

foreach ($Map in $Mappings) {
    if (-not (Test-Path $Map.Source)) {
        Write-Warning "Source not found: $($Map.Source)"
        continue
    }

    New-Item -ItemType Directory -Force -Path $Map.Destination | Out-Null

    Get-ChildItem -Path $Map.Source -Directory | ForEach-Object {
        $Target = Join-Path $Map.Destination $_.Name
        if ((Test-Path $Target) -and -not $Force) {
            Write-Warning "Skipping existing skill '$($_.Name)' in $($Map.Label). Use -Force only after backing it up."
        } else {
            if ((Test-Path $Target) -and $Force) {
                Write-Warning "Replacing existing skill folder: $Target"
                Remove-Item -Recurse -Force $Target
            }
            Copy-Item -Recurse -Path $_.FullName -Destination $Target
            Write-Host "Installed $($_.Name) for $($Map.Label)"
        }
    }
}

Write-Host "Installation copy complete. Restart/reload the relevant IDE and verify skill discovery."
