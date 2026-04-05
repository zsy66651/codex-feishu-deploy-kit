param(
  [string]$TargetRoot = "${env:USERPROFILE}\codex\codex-im-feishu-enhanced",
  [switch]$SkipRpcCheck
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

if (-not (Test-Path -LiteralPath $TargetRoot)) {
  throw "Target root not found: $TargetRoot"
}

$npmCmd = Resolve-CommandPath -CommandName "npm" -Fallbacks @(
  "C:\Program Files\nodejs\npm.cmd"
)

Push-Location $TargetRoot
try {
  & $npmCmd run check
  & $npmCmd test

  $rpcCheck = Join-Path $TargetRoot "check-codex-rpc.ps1"
  if ((-not $SkipRpcCheck) -and (Test-Path -LiteralPath $rpcCheck)) {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $rpcCheck
  }
} finally {
  Pop-Location
}

Write-Host "Validation finished successfully."
