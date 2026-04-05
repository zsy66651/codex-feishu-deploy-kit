# Windows Setup Guide

This guide is for a fresh Windows machine where you want Codex Desktop and Feishu to work together with the behavior validated in this deployment kit.

## 1. Install prerequisites

Install these first:

- Node.js LTS
- Git for Windows
- standalone Codex CLI
- Feishu desktop client

Recommended checks:

```powershell
node --version
npm --version
git --version
codex --version
```

If `codex` is a broken Microsoft Store shim in a normal shell, install the standalone CLI and point the target `.env` at `%APPDATA%\\npm\\codex.cmd`.

## 2. Clone the reference repo and apply the verified overlay

From this deployment kit:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Install-CodexFeishuEnhanced.ps1 `
  -TargetRoot "$env:USERPROFILE\\codex\\codex-im-feishu-enhanced"
```

The installer will:

1. clone [`wxs135573/codex-im-feishu-enhanced`](https://github.com/wxs135573/codex-im-feishu-enhanced)
2. copy the sanitized overlay from this repo
3. create a starter `.env` if missing
4. run `npm install`

If the machine cannot clone from GitHub directly, extract the reference project manually first and rerun the installer with:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Install-CodexFeishuEnhanced.ps1 `
  -TargetRoot "C:\path\to\existing\codex-im-feishu-enhanced" `
  -SkipClone
```

## 3. Fill the target `.env`

The template is based on [`templates/target.env.example`](D:\codex_project\temp\codex-feishu-deploy-kit\templates\target.env.example).

Required values:

- `FEISHU_APP_ID`
- `FEISHU_APP_SECRET`
- `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`
- `CODEX_IM_DEFAULT_CODEX_MODEL`
- `CODEX_IM_DEFAULT_CODEX_EFFORT`

Important switches:

- `CODEX_IM_FEISHU_STREAMING_OUTPUT=true`
- `CODEX_IM_FEISHU_COMPLETION_NOTIFY=true`

Recommended Codex path:

- `CODEX_IM_CODEX_COMMAND=%APPDATA%\\npm\\codex.cmd`

## 4. Validate the target installation

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Validate-Setup.ps1 `
  -TargetRoot "$env:USERPROFILE\\codex\\codex-im-feishu-enhanced"
```

Expected checks:

- `npm run check`
- `npm test`
- optional Codex RPC probe via `check-codex-rpc.ps1`

## 5. Enable auto-start

From the target repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-autostart.ps1
```

This uses two recovery paths:

- a scheduled task
- an HKCU `Run` key fallback

The runtime wrapper also uses a mutex so duplicate launches collapse to a single live instance.

## 6. Verify the actual user flow

Perform at least these checks:

1. send `/codex help` in Feishu
2. send a normal prompt from Feishu and confirm the reply streams back
3. complete a task from Codex Desktop and confirm Feishu receives a completion card
4. click `查看全文` and confirm the full output is sent back to Feishu
5. restart Windows or kill the bot process and confirm it relaunches automatically
