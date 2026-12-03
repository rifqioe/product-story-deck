# Installs product-story-deck together with the two skills it calls,
# as sibling folders in one skills directory.
#
#   .\install.ps1                       # ~\.claude\skills (all projects)
#   .\install.ps1 -Dest .claude\skills  # this project only
param([string]$Dest = (Join-Path $HOME ".claude\skills"))
$ErrorActionPreference = "Stop"

New-Item -ItemType Directory -Force $Dest | Out-Null

foreach ($name in "product-story-deck", "figma-to-html-prototype", "architecture-to-simple-flow") {
  $dir = Join-Path $Dest $name
  if (Test-Path (Join-Path $dir ".git")) {
    Write-Host "update  $dir"
    git -C $dir pull --ff-only
  } elseif (Test-Path $dir) {
    Write-Host "skip    $dir (exists and is not a git clone)"
  } else {
    Write-Host "install $dir"
    git clone --depth 1 "https://github.com/rifqioe/$name.git" $dir
  }
  if ($LASTEXITCODE -ne 0) { throw "git failed for $name" }
}

Write-Host "Done. Restart Claude Code so it picks up the skills."
