<#
.SYNOPSIS
  Install skills from this repository into a local agent skills directory.

.EXAMPLE
  ./scripts/install.ps1 -Platform trae
  ./scripts/install.ps1 -Platform codex -Skill frontend-design -Force
  ./scripts/install.ps1 -Target "$HOME\.dsh\skills"
#>
param(
    [ValidateSet('trae', 'codex', 'dsh', 'workbuddy', 'codeartsdoer', 'codeartswork', 'claude')]
    [string]$Platform = 'trae',
    [string]$Target,
    [string]$Skill = '*',
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $repoRoot 'skills'

$platformPaths = @{
    trae         = Join-Path $HOME '.trae-cn\skills'
    codex        = Join-Path $HOME '.codex\skills'
    dsh          = Join-Path $HOME '.dsh\skills'
    workbuddy    = Join-Path $HOME '.workbuddy\skills'
    codeartsdoer = Join-Path $HOME '.codeartsdoer\skills'
    codeartswork = Join-Path $HOME '.codeartswork\skills'
    claude       = Join-Path $HOME '.claude\skills'
}

if ([string]::IsNullOrWhiteSpace($Target)) {
    $Target = $platformPaths[$Platform]
}
New-Item -ItemType Directory -Force -Path $Target | Out-Null

$dirs = @(Get-ChildItem -LiteralPath $skillsRoot -Directory | Where-Object {
    $Skill -eq '*' -or $_.Name -eq $Skill
})
if ($dirs.Count -eq 0) {
    throw "No matching skill found: $Skill"
}

$installed = 0
$skipped = 0
foreach ($dir in $dirs) {
    $dest = Join-Path $Target $dir.Name
    if ((Test-Path -LiteralPath $dest) -and (-not $Force)) {
        Write-Host "skip (exists): $($dir.Name)  [use -Force to overwrite]"
        $skipped++
        continue
    }
    if (Test-Path -LiteralPath $dest) {
        Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -LiteralPath $dir.FullName -Destination $dest -Recurse -Force
    Write-Host "installed: $($dir.Name) -> $dest"
    $installed++
}

Write-Host ""
Write-Host "Done. installed=$installed skipped=$skipped target=$Target"
Write-Host "Restart your agent app (or start a new session) to load the new skills."
