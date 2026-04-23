# BrandFlowSkillsPack v1 installer (Cursor / Claude) — Windows PowerShell
# Usage:
#   ./install.ps1              install into any detected destination(s)
#   ./install.ps1 -DryRun      show what would happen, don't copy
#   ./install.ps1 -Force       overwrite existing skills

param(
  [switch]$DryRun,
  [switch]$Force
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Src = Join-Path $ScriptDir "skills"

if (-not (Test-Path $Src)) {
  Write-Error "can't find $Src — did you unzip the pack and cd into BrandFlowSkillsPackV1?"
  exit 1
}

$Skills = @(
  "brandflow-bootstrap",
  "brandflow-section-plan",
  "brandflow-brand-moves",
  "brandflow-tokens-first",
  "brandflow-component-first",
  "brandflow-site-screenshot"
)

$CursorDir = Join-Path $HOME ".cursor\skills"
$ClaudeDir = Join-Path $HOME ".claude\skills"
$Dests = @()
if (Test-Path $CursorDir) { $Dests += $CursorDir }
if (Test-Path $ClaudeDir) { $Dests += $ClaudeDir }

if ($Dests.Count -eq 0) {
  Write-Host "No existing skills dir found at:"
  Write-Host "  $CursorDir"
  Write-Host "  $ClaudeDir"
  Write-Host ""
  $choice = Read-Host "Create one? [c]ursor / c[l]aude / [b]oth / [s]kip"
  switch ($choice.ToLower()) {
    "c" { $Dests = @($CursorDir); if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $CursorDir | Out-Null } }
    "l" { $Dests = @($ClaudeDir); if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $ClaudeDir | Out-Null } }
    "b" { $Dests = @($CursorDir, $ClaudeDir); if (-not $DryRun) {
            New-Item -ItemType Directory -Force -Path $CursorDir | Out-Null
            New-Item -ItemType Directory -Force -Path $ClaudeDir | Out-Null
          } }
    default { Write-Host "aborted."; exit 0 }
  }
}

Write-Host "Installing BrandFlowSkillsPack v1"
if ($DryRun) { Write-Host "(dry run — no files will be written)" }
Write-Host ""

$installed = 0
$skipped = 0
foreach ($dest in $Dests) {
  Write-Host "destination: $dest"
  foreach ($skill in $Skills) {
    $target = Join-Path $dest $skill
    if ((Test-Path $target) -and (-not $Force)) {
      Write-Host "  skip   $skill (already exists — rerun with -Force to overwrite)"
      $skipped++
      continue
    }
    if ($DryRun) {
      Write-Host "  would install  $skill"
    } else {
      if (Test-Path $target) { Remove-Item -Recurse -Force $target }
      Copy-Item -Recurse (Join-Path $Src $skill) $target
      Write-Host "  installed      $skill"
    }
    $installed++
  }
  Write-Host ""
}

Write-Host "Done. installed: $installed, skipped: $skipped"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  - Restart your agent (or start a new chat) so the skills get picked up."
Write-Host "  - In your repo, ask: `"bootstrap BrandFlow for this project`"."
Write-Host "    The brandflow-bootstrap skill will walk you through setting up"
Write-Host "    style-guide.md and components.md from whatever source you have"
Write-Host "    (Figma MCP, Figma Variables export, brand book PDF, live site,"
Write-Host "    or from scratch)."
Write-Host "  - For ChatGPT, paste chatgpt-system-prompt.md into a Custom GPT or Project."
