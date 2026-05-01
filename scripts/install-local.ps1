param(
  [Parameter(Mandatory = $true)]
  [string]$TargetPath,

  [switch]$Force
)

$ErrorActionPreference = 'Stop'

$root = Resolve-Path (Join-Path $PSScriptRoot '..')
$target = Resolve-Path $TargetPath

function Copy-DirectoryContents {
  param(
    [string]$Source,
    [string]$Destination
  )

  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
    $dest = Join-Path $Destination $_.Name
    if (Test-Path $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -LiteralPath $_.FullName -Destination $dest -Recurse -Force
  }
}

$skillsSource = Join-Path $root 'skills'
$rulesSource = Join-Path $root 'agent-rules'
$templatesSource = Join-Path $root 'templates'

foreach ($toolSkills in @('.claude/skills', '.codex/skills', '.agent/skills')) {
  Copy-DirectoryContents -Source $skillsSource -Destination (Join-Path $target $toolSkills)
}

Copy-DirectoryContents -Source $rulesSource -Destination (Join-Path $target 'agent-rules')

foreach ($toolRules in @('.claude/rules', '.codex/rules', '.agent/rules')) {
  Copy-DirectoryContents -Source (Join-Path $templatesSource $toolRules) -Destination (Join-Path $target $toolRules)
}

$rootFiles = @('AGENTS.md', 'CLAUDE.md')
foreach ($file in $rootFiles) {
  $src = Join-Path $templatesSource $file
  $dest = Join-Path $target $file

  if ((Test-Path $dest) -and -not $Force) {
    Write-Host "Skipped existing $file. Use -Force to overwrite."
    continue
  }

  Copy-Item -LiteralPath $src -Destination $dest -Force
}

$skillCount = (Get-ChildItem $skillsSource -Directory | Measure-Object).Count
Write-Host "Installed $skillCount skills into $target"
Write-Host "Configured Claude, Codex and Antigravity local workspace files."

