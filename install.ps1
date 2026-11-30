<#
.SYNOPSIS
  learn-by-building-skills installer for Windows (PowerShell).

.DESCRIPTION
  Installs every folder in .\skills into your personal skills directory so the
  skills work in ALL your projects, then creates ~\.ai-learning from the templates.
  Default mode uses directory junctions (no admin rights needed), so `git pull`
  updates your skills instantly.

.PARAMETER Copy
  Copy skills instead of linking them (re-run after git pull).

.PARAMETER Force
  Replace an existing skill with the same name.

.PARAMETER Uninstall
  Remove the skills this repo installed. Your learning logs are kept.

.EXAMPLE
  .\install.ps1
  .\install.ps1 -Copy
  .\install.ps1 -Uninstall

.NOTES
  Env overrides: SKILLS_DIR (default ~\.copilot\skills), AI_LEARNING_DIR (default ~\.ai-learning)
  If scripts are blocked, run once:  powershell -ExecutionPolicy Bypass -File .\install.ps1
#>
[CmdletBinding()]
param(
  [switch]$Copy,
  [switch]$Force,
  [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'

$Src        = $PSScriptRoot
$SkillsDest = if ($env:SKILLS_DIR)      { $env:SKILLS_DIR }      else { Join-Path $HOME '.copilot\skills' }
$LearnDest  = if ($env:AI_LEARNING_DIR) { $env:AI_LEARNING_DIR } else { Join-Path $HOME '.ai-learning' }
$Marker     = '.installed-by-learn-by-building-skills'

$skills = @(Get-ChildItem -Directory -Path (Join-Path $Src 'skills') -ErrorAction SilentlyContinue)
if ($skills.Count -eq 0) { throw "No skills found in $Src\skills" }

function Test-IsLink($path) {
  $item = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
  return ($null -ne $item -and $item.LinkType -in @('Junction', 'SymbolicLink'))
}

function Remove-Target($path) {
  if (Test-IsLink $path) {
    # Delete only the link, never the repo files it points to.
    (Get-Item -LiteralPath $path -Force).Delete()
  } else {
    Remove-Item -LiteralPath $path -Recurse -Force
  }
}

# ---------- uninstall ----------
if ($Uninstall) {
  foreach ($s in $skills) {
    $target = Join-Path $SkillsDest $s.Name
    if (-not (Test-Path -LiteralPath $target)) { continue }
    if ((Test-IsLink $target) -or (Test-Path (Join-Path $target $Marker)) -or $Force) {
      Remove-Target $target
      Write-Host "removed  $($s.Name)"
    } else {
      Write-Host "skip     $($s.Name) (not installed by this repo; use -Force)"
    }
  }
  Write-Host "Learning logs in $LearnDest were kept."
  return
}

# ---------- install skills ----------
New-Item -ItemType Directory -Force -Path $SkillsDest | Out-Null

foreach ($s in $skills) {
  $target = Join-Path $SkillsDest $s.Name

  if (-not (Test-Path -LiteralPath (Join-Path $s.FullName 'SKILL.md'))) {
    Write-Host "skip     $($s.Name) (no SKILL.md)"
    continue
  }

  if (Test-Path -LiteralPath $target) {
    if ((Test-IsLink $target) -or (Test-Path (Join-Path $target $Marker)) -or $Force) {
      Remove-Target $target
    } else {
      Write-Host "skip     $($s.Name) (already exists and was not installed by this repo; use -Force)"
      continue
    }
  }

  if (-not $Copy) {
    try {
      New-Item -ItemType Junction -Path $target -Target $s.FullName | Out-Null
      Write-Host "linked   $($s.Name)"
      continue
    } catch {
      Write-Host "         link failed, copying $($s.Name) instead"
    }
  }

  Copy-Item -LiteralPath $s.FullName -Destination $target -Recurse
  New-Item -ItemType File -Path (Join-Path $target $Marker) -Force | Out-Null
  Write-Host "copied   $($s.Name)"
}

# ---------- learning logs (never overwritten) ----------
New-Item -ItemType Directory -Force -Path $LearnDest | Out-Null
foreach ($f in Get-ChildItem -File -Path (Join-Path $Src 'learning-templates') -Filter *.md -ErrorAction SilentlyContinue) {
  $dest = Join-Path $LearnDest $f.Name
  if (-not (Test-Path -LiteralPath $dest)) {
    Copy-Item -LiteralPath $f.FullName -Destination $dest
    Write-Host "created  $dest"
  }
}

Write-Host ""
Write-Host "Done. Skills: $SkillsDest"
Write-Host "      Logs:   $LearnDest"
Write-Host "Restart VS Code (or reload the window), then type / in Copilot chat to find the skills."