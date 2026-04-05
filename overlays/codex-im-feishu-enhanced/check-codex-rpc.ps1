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

$nodeExe = if (Test-Path "C:\Program Files\nodejs\node.exe") {
  "C:\Program Files\nodejs\node.exe"
} else {
  (Get-Command node -ErrorAction Stop).Source
}

$codexCommand = if ($env:CODEX_IM_CODEX_COMMAND) {
  $env:CODEX_IM_CODEX_COMMAND
} else {
  Join-Path $env:APPDATA "npm\codex.cmd"
}
$env:CODEX_IM_CODEX_COMMAND = $codexCommand

@'
const { CodexRpcClient } = require("./src/infra/codex/rpc-client");

(async () => {
  const client = new CodexRpcClient({
    env: { ...process.env },
    codexCommand: process.env.CODEX_IM_CODEX_COMMAND || "",
  });
  await client.connect();
  await client.initialize();
  const response = await client.listModels();
  const models = response?.result?.data || response?.data || response?.models || [];
  console.log(JSON.stringify({
    ok: true,
    count: Array.isArray(models) ? models.length : -1,
    first: Array.isArray(models) && models[0] ? (models[0].id || models[0].model || "") : ""
  }, null, 2));
  process.exit(0);
})().catch((error) => {
  console.error(error && error.stack ? error.stack : String(error));
  process.exit(1);
});
'@ | & $nodeExe -
