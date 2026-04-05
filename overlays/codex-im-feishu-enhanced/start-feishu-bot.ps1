$ErrorActionPreference = "Stop"

function Add-PathIfPresent {
  param([string]$Value)
  if ($Value -and (Test-Path -LiteralPath $Value)) {
    $script:pathParts.Add($Value) | Out-Null
  }
}

$script:pathParts = [System.Collections.Generic.List[string]]::new()
Add-PathIfPresent "C:\Program Files\nodejs"
Add-PathIfPresent "C:\Program Files\Git\cmd"
Add-PathIfPresent (Join-Path $env:APPDATA "npm")
$script:pathParts.Add($env:Path) | Out-Null
$env:Path = ($script:pathParts | Where-Object { $_ }) -join ";"

$env:CODEX_HOME = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE ".codex" }
$env:CODEX_IM_CODEX_SESSIONS_ROOT = if ($env:CODEX_IM_CODEX_SESSIONS_ROOT) {
  $env:CODEX_IM_CODEX_SESSIONS_ROOT
} else {
  Join-Path $env:CODEX_HOME "sessions"
}

Set-Location $PSScriptRoot

if (-not (Test-Path ".env")) {
  throw "Missing .env in $PSScriptRoot"
}

$npmCmd = if (Test-Path "C:\Program Files\nodejs\npm.cmd") {
  "C:\Program Files\nodejs\npm.cmd"
} else {
  (Get-Command npm -ErrorAction Stop).Source
}

& $npmCmd run feishu-bot
exit $LASTEXITCODE
