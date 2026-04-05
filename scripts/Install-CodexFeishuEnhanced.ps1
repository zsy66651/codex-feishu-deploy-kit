param(
  [string]$TargetRoot = "${env:USERPROFILE}\codex\codex-im-feishu-enhanced",
  [string]$ReferenceRepoUrl = "https://github.com/wxs135573/codex-im-feishu-enhanced.git",
  [string]$ReferenceBranch = "main",
  [switch]$SkipClone,
  [switch]$SkipNpmInstall
)

$ErrorActionPreference = "Stop"

function Resolve-CommandPath {
  param(
    [Parameter(Mandatory = $true)]
    [string]$CommandName,
    [string[]]$Fallbacks = @()
  )

  $cmd = Get-Command $CommandName -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($cmd -and $cmd.Source) {
    return $cmd.Source
  }

  foreach ($candidate in $Fallbacks) {
    if ($candidate -and (Test-Path -LiteralPath $candidate)) {
      return $candidate
    }
  }

  throw "Unable to resolve required command: $CommandName"
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$applyOverlayScript = Join-Path $PSScriptRoot "Apply-Overlay.ps1"
$envTemplate = Join-Path $repoRoot "templates\target.env.example"

$gitExe = Resolve-CommandPath -CommandName "git" -Fallbacks @(
  "C:\Program Files\Git\cmd\git.exe"
)
$npmCmd = Resolve-CommandPath -CommandName "npm" -Fallbacks @(
  "C:\Program Files\nodejs\npm.cmd"
)

if (-not $SkipClone) {
  if (-not (Test-Path -LiteralPath $TargetRoot)) {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $TargetRoot) | Out-Null
    & $gitExe clone --branch $ReferenceBranch $ReferenceRepoUrl $TargetRoot
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $TargetRoot)) {
      throw "git clone failed. Retry with network access, or provide an existing local checkout and rerun with -SkipClone."
    }
  } elseif (-not (Test-Path -LiteralPath (Join-Path $TargetRoot "package.json"))) {
    throw "Target root exists but does not look like the runtime project: $TargetRoot"
  }
} elseif (-not (Test-Path -LiteralPath $TargetRoot)) {
  throw "SkipClone was set but target root does not exist: $TargetRoot"
}

& $applyOverlayScript -TargetRoot $TargetRoot

$targetEnv = Join-Path $TargetRoot ".env"
if (-not (Test-Path -LiteralPath $targetEnv)) {
  Copy-Item -LiteralPath $envTemplate -Destination $targetEnv
  Write-Host "Created starter .env: $targetEnv"
} else {
  Write-Host "Preserved existing .env: $targetEnv"
}

if (-not $SkipNpmInstall) {
  Push-Location $TargetRoot
  try {
    & $npmCmd install
  } finally {
    Pop-Location
  }
}

Write-Host ""
Write-Host "Install complete."
Write-Host "Next steps:"
Write-Host "1. Fill $targetEnv"
Write-Host "2. Run scripts\\Validate-Setup.ps1 -TargetRoot `"$TargetRoot`""
Write-Host "3. From the target repo, run install-autostart.ps1 once the .env is ready"
