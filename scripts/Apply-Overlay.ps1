param(
  [Parameter(Mandatory = $true)]
  [string]$TargetRoot,

  [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$overlayRoot = Join-Path $repoRoot "overlays\codex-im-feishu-enhanced"

if (-not (Test-Path -LiteralPath $overlayRoot)) {
  throw "Overlay root not found: $overlayRoot"
}

if (-not (Test-Path -LiteralPath $TargetRoot)) {
  throw "Target root not found: $TargetRoot"
}

$files = Get-ChildItem -LiteralPath $overlayRoot -Recurse -File
if (-not $files) {
  throw "No overlay files found in $overlayRoot"
}

$copied = 0

foreach ($file in $files) {
  $relativePath = $file.FullName.Substring($overlayRoot.Length).TrimStart('\')
  $destination = Join-Path $TargetRoot $relativePath
  $destinationDir = Split-Path -Parent $destination

  if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
    Copy-Item -LiteralPath $file.FullName -Destination $destination -Force
  }

  $copied += 1
  Write-Host ("{0} {1}" -f ($(if ($DryRun) { "[dry-run]" } else { "[copied]" }), $relativePath))
}

Write-Host "Overlay file count: $copied"
