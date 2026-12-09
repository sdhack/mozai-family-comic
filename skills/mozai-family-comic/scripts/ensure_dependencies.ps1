<#
.SYNOPSIS
  Ensures all hard-dependency skills for mozai-family-comic are installed locally.
  Automatically clones/downloads missing skills from their GitHub repositories.
#>
param(
  [string]$SkillsRoot = "$env:USERPROFILE\.gemini\config\skills"
)

$ErrorActionPreference = "Stop"

$Dependencies = @(
  @{
    Name    = "persuasion"
    RepoUrl = "https://github.com/atpaawej/persuasion.git"
    RawUrl  = "https://raw.githubusercontent.com/atpaawej/persuasion/main/SKILL.md"
    SubPath = ""
  },
  @{
    Name    = "child-family-psychology"
    RepoUrl = "https://github.com/sdhack/mozai-family-comic.git"
    RawUrl  = "https://raw.githubusercontent.com/sdhack/mozai-family-comic/main/skills/child-family-psychology/SKILL.md"
    SubPath = "skills\child-family-psychology"
  }
)

if (-not (Test-Path $SkillsRoot)) {
  New-Item -ItemType Directory -Force -Path $SkillsRoot | Out-Null
}

foreach ($dep in $Dependencies) {
  $name = $dep.Name
  $targetDir = Join-Path $SkillsRoot $name
  $targetSkill = Join-Path $targetDir "SKILL.md"
  $workspaceSkill = Join-Path (Get-Location) ".agents\skills\$name\SKILL.md"

  if ((Test-Path $targetSkill) -or (Test-Path $workspaceSkill)) {
    Write-Output "[OK] Dependency '$name' is already installed."
    continue
  }

  Write-Output "[MISSING] Dependency '$name' not found. Installing from $($dep.RepoUrl)..."
  New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

  $installed = $false
  if (Get-Command git -ErrorAction SilentlyContinue) {
    $tmpDir = Join-Path $env:TEMP ("skill_install_" + $name + "_" + [guid]::NewGuid().ToString("N").Substring(0, 8))
    try {
      git clone --depth 1 $dep.RepoUrl $tmpDir 2>&1 | Out-Null
      $sourceDir = if ($dep.SubPath) { Join-Path $tmpDir $dep.SubPath } else { $tmpDir }
      if (Test-Path (Join-Path $sourceDir "SKILL.md")) {
        Copy-Item -Path "$sourceDir\*" -Destination $targetDir -Recurse -Force
        # Remove .git metadata if full repo was cloned
        $gitMeta = Join-Path $targetDir ".git"
        if (Test-Path $gitMeta) { Remove-Item -Recurse -Force $gitMeta }
        $installed = $true
        Write-Output "[INSTALLED] '$name' installed to $targetDir via git."
      }
    }
    catch {
      Write-Warning "Git clone failed for '$name', falling back to raw download: $_"
    }
    finally {
      if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
    }
  }

  if (-not $installed) {
    Invoke-WebRequest -Uri $dep.RawUrl -OutFile $targetSkill -UseBasicParsing
    Write-Output "[INSTALLED] '$name/SKILL.md' downloaded to $targetDir via HTTPS."
  }
}
