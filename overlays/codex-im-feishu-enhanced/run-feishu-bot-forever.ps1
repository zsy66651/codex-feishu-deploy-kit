$ErrorActionPreference = "Stop"

$mutexName = "Global\CodexImFeishuEnhanced"
$mutex = New-Object System.Threading.Mutex($false, $mutexName)
$hasHandle = $false

try {
  try {
    $hasHandle = $mutex.WaitOne(0, $false)
  } catch [System.Threading.AbandonedMutexException] {
    $hasHandle = $true
  }

  if (-not $hasHandle) {
    exit 0
  }

  $projectRoot = $PSScriptRoot
  $stdoutLog = Join-Path $projectRoot "feishu-bot.stdout.log"
  $stderrLog = Join-Path $projectRoot "feishu-bot.stderr.log"
  $wrapperLog = Join-Path $projectRoot "feishu-bot.wrapper.log"

  function Resolve-ExistingPath {
    param([string[]]$Candidates)
    foreach ($candidate in $Candidates) {
      if ($candidate -and (Test-Path -LiteralPath $candidate)) {
        return $candidate
      }
    }
    return $null
  }

  $npmCmd = Resolve-ExistingPath @(
    "C:\Program Files\nodejs\npm.cmd"
    (Get-Command npm -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source -ErrorAction SilentlyContinue)
  )

  function Write-WrapperLog {
    param([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -LiteralPath $wrapperLog -Value "[$timestamp] $Message"
  }

  if (-not (Test-Path -LiteralPath $npmCmd)) {
    throw "Missing npm: $npmCmd"
  }

  Set-Location $projectRoot

  $pathParts = [System.Collections.Generic.List[string]]::new()
  foreach ($candidate in @(
    "C:\Program Files\nodejs",
    "C:\Program Files\Git\cmd",
    (Join-Path $env:APPDATA "npm")
  )) {
    if ($candidate -and (Test-Path -LiteralPath $candidate)) {
      $pathParts.Add($candidate) | Out-Null
    }
  }
  $pathParts.Add($env:Path) | Out-Null
  $env:Path = ($pathParts | Where-Object { $_ }) -join ";"

  $env:CODEX_HOME = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE ".codex" }
  $env:CODEX_IM_CODEX_SESSIONS_ROOT = if ($env:CODEX_IM_CODEX_SESSIONS_ROOT) {
    $env:CODEX_IM_CODEX_SESSIONS_ROOT
  } else {
    Join-Path $env:CODEX_HOME "sessions"
  }

  if (-not (Test-Path -LiteralPath (Join-Path $projectRoot ".env"))) {
    throw "Missing .env in $projectRoot"
  }

  Write-WrapperLog "wrapper started"

  while ($true) {
    Write-WrapperLog "launching feishu bot"
    & $npmCmd run feishu-bot 1>> $stdoutLog 2>> $stderrLog
    $exitCode = $LASTEXITCODE
    Write-WrapperLog "feishu bot exited with code $exitCode"
    Start-Sleep -Seconds 5
  }
} finally {
  if ($hasHandle) {
    $mutex.ReleaseMutex() | Out-Null
  }
  $mutex.Dispose()
}
