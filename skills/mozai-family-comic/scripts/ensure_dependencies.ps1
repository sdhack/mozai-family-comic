<#
.SYNOPSIS
  Ensures all 10 hard-dependency copywriting, psychology, storytelling & de-AI writing skills for mozai-family-comic
  are installed locally. Automatically clones (via sparse-checkout for monorepos) or
  downloads missing skills from their GitHub repositories.
#>
param(
  [string]$SkillsRoot = "$env:USERPROFILE\.gemini\config\skills"
)

$ErrorActionPreference = "Stop"

$Dependencies = @(
  @{
    Name    = "viral-director-copywriter"
    RepoUrl = "https://github.com/sdhack/viral-director-copywriter.git"
    RawUrl  = "https://raw.githubusercontent.com/sdhack/viral-director-copywriter/main/SKILL.md"
    SubPath = ""
  },
  @{
    Name    = "product-viral-copy"
    RepoUrl = "https://github.com/sdhack/product-viral-copy.git"
    RawUrl  = "https://raw.githubusercontent.com/sdhack/product-viral-copy/main/SKILL.md"
    SubPath = ""
  },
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
    SubPath = "skills/child-family-psychology"
  },
  @{
    Name    = "viral-hooks"
    RepoUrl = "https://github.com/rediumvex/viral-hooks-skill.git"
    RawUrl  = "https://raw.githubusercontent.com/rediumvex/viral-hooks-skill/main/SKILL.md"
    SubPath = ""
  },
  @{
    Name    = "carousel-narratives"
    RepoUrl = "https://github.com/yaxeen/storytelling-skills.git"
    RawUrl  = "https://raw.githubusercontent.com/yaxeen/storytelling-skills/main/skills/carousel-narratives/SKILL.md"
    SubPath = "skills/carousel-narratives"
  },
  @{
    Name    = "claude-cognitive-toolkit"
    RepoUrl = "https://github.com/glebis/claude-cognitive-toolkit.git"
    RawUrl  = "https://raw.githubusercontent.com/glebis/claude-cognitive-toolkit/main/SKILL.md"
    SubPath = ""
  },
  @{
    Name    = "psychologist-analyst"
    RepoUrl = "https://github.com/rysweet/amplihack.git"
    RawUrl  = "https://raw.githubusercontent.com/rysweet/amplihack/main/.claude/skills/psychologist-analyst/SKILL.md"
    SubPath = ".claude/skills/psychologist-analyst"
  },
  @{
    Name    = "devpsych-study-design"
    RepoUrl = "https://github.com/brycewang-stanford/Awesome-Journal-Skills.git"
    RawUrl  = "https://raw.githubusercontent.com/brycewang-stanford/Awesome-Journal-Skills/main/Developmental-Psychology-Skills/skills/devpsych-study-design/SKILL.md"
    SubPath = "Developmental-Psychology-Skills/skills/devpsych-study-design"
  },
  @{
    Name    = "yunque-deai-zh"
    RepoUrl = "https://github.com/sdhack/yunque-deai-zh.git"
    RawUrl  = "https://raw.githubusercontent.com/sdhack/yunque-deai-zh/main/SKILL.md"
    SubPath = ""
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
    $prevPref = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
      if ($dep.SubPath) {
        git clone --quiet --depth 1 --filter=blob:none --sparse $dep.RepoUrl $tmpDir 2>$null
        if ($LASTEXITCODE -eq 0) {
          Push-Location $tmpDir
          git sparse-checkout set $dep.SubPath 2>$null
          Pop-Location
        }
        $sourceDir = Join-Path $tmpDir ($dep.SubPath -replace '/', '\')
      }
      else {
        git clone --quiet --depth 1 $dep.RepoUrl $tmpDir 2>$null
        $sourceDir = $tmpDir
      }

      if ($LASTEXITCODE -eq 0 -and (Test-Path (Join-Path $sourceDir "SKILL.md"))) {
        Copy-Item -Path "$sourceDir\*" -Destination $targetDir -Recurse -Force
        $gitMeta = Join-Path $targetDir ".git"
        if (Test-Path $gitMeta) { Remove-Item -Recurse -Force $gitMeta }
        $installed = $true
        Write-Output "[INSTALLED] '$name' installed to $targetDir via git."
      }
    }
    catch {
      if ((Get-Location).Path -eq $tmpDir) { Pop-Location }
      Write-Warning "Git clone failed for '$name', falling back to raw download: $_"
    }
    finally {
      $ErrorActionPreference = $prevPref
      if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir -ErrorAction SilentlyContinue }
    }
  }

  if (-not $installed) {
    Invoke-WebRequest -Uri $dep.RawUrl -OutFile $targetSkill -UseBasicParsing
    Write-Output "[INSTALLED] '$name/SKILL.md' downloaded to $targetDir via HTTPS."
  }
}
