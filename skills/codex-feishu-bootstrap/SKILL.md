---
name: codex-feishu-bootstrap
description: Deploy the verified Windows Codex Desktop <-> Feishu bridge by cloning the reference project, applying the sanitized overlay from this repo, configuring `.env`, validating the runtime, and enabling no-manual auto-start behavior.
---

# Codex Feishu Bootstrap

## Use This Skill When

- the user wants to reproduce this Codex/Feishu setup on another Windows machine
- the user wants an agent to configure the reference project with the validated local enhancements
- the user wants the deployment without having to reconstruct the original chat history

## Inputs You Need

- target install directory
- `FEISHU_APP_ID`
- `FEISHU_APP_SECRET`
- `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`
- preferred Codex model and effort

## Workflow

1. Read [`README.md`](D:\codex_project\temp\codex-feishu-deploy-kit\README.md).
2. Read [`docs/windows-setup.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\windows-setup.md).
3. Validate prerequisites:
   - Node.js
   - Git for Windows
   - standalone Codex CLI
4. Run [`scripts/Install-CodexFeishuEnhanced.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Install-CodexFeishuEnhanced.ps1).
5. Populate the target `.env` from [`templates/target.env.example`](D:\codex_project\temp\codex-feishu-deploy-kit\templates\target.env.example).
6. Run [`scripts/Validate-Setup.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Validate-Setup.ps1).
7. Enable auto-start through the target repo's `install-autostart.ps1`.
8. Validate the real user flow in Feishu and Codex Desktop.

## Rules

- Never commit real Feishu secrets.
- Prefer `%APPDATA%\\npm\\codex.cmd` over a broken Store shim.
- Preserve `CODEX_IM_FEISHU_DEFAULT_CHAT_ID` if the user wants no-manual desktop completion routing.
- If scheduled task registration fails, keep the HKCU `Run` fallback.
- If completion cards show the wrong question, confirm the latest-user-message extraction overlay is in place.

## Files That Matter Most

- [`scripts/Install-CodexFeishuEnhanced.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Install-CodexFeishuEnhanced.ps1)
- [`scripts/Apply-Overlay.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Apply-Overlay.ps1)
- [`scripts/Validate-Setup.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Validate-Setup.ps1)
- [`docs/pitfalls.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\pitfalls.md)
- [`overlays/codex-im-feishu-enhanced/`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced)
