# Codex Feishu Deploy Kit

`codex-feishu-deploy-kit` is a deployment companion for [`wxs135573/codex-im-feishu-enhanced`](https://github.com/wxs135573/codex-im-feishu-enhanced). It packages the real-world setup work from this Windows machine into reusable docs, overlay files, agent skill instructions, and helper scripts so the same integration can be reproduced on another machine with much less trial and error.

This repo is intentionally not a fork of the main Feishu bridge. Instead, it contains:

- a reproducible Windows setup guide
- a reusable overlay with the verified local enhancements
- a deployment skill for Codex or other agents
- records of pitfalls, validation, and design decisions

## What This Kit Covers

The packaged setup targets this workflow:

1. You can start work from Feishu or from Codex Desktop.
2. The local Codex session continues on the machine normally.
3. When a task finishes, Feishu receives a completion notification.
4. The completion notification shows a short preview first.
5. Clicking `查看全文` sends the full output back to Feishu.
6. Windows logon or process interruption should not require manual reconfiguration.

The overlay in this repo specifically captures the enhancements that were verified on this machine:

- default Feishu chat fallback for desktop-originated completions
- automatic workspace registration into the default Feishu chat
- completion cards that preview output and expose a `查看全文` action
- full-result delivery that chunks long output for Feishu
- completion cards and full-result replies that show the latest prompt, not the thread's first prompt
- Windows auto-start and crash-restart wrapper scripts

## Repository Layout

- [`README.md`](D:\codex_project\temp\codex-feishu-deploy-kit\README.md): overview and quick start
- [`AGENTS.md`](D:\codex_project\temp\codex-feishu-deploy-kit\AGENTS.md): repo instructions for agents
- [`docs/windows-setup.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\windows-setup.md): end-to-end deployment guide for a fresh Windows machine
- [`docs/overlay-changes.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\overlay-changes.md): what the overlay changes over the reference repo
- [`docs/pitfalls.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\pitfalls.md): failure modes and how to avoid them
- [`docs/validation.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\validation.md): real validation that was performed locally
- [`refs/reference-projects.md`](D:\codex_project\temp\codex-feishu-deploy-kit\refs\reference-projects.md): cited upstream projects and official references
- [`skills/codex-feishu-bootstrap/SKILL.md`](D:\codex_project\temp\codex-feishu-deploy-kit\skills\codex-feishu-bootstrap\SKILL.md): reusable deployment skill for agents
- [`scripts/Install-CodexFeishuEnhanced.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Install-CodexFeishuEnhanced.ps1): clone, overlay, and bootstrap the target project
- [`scripts/Apply-Overlay.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Apply-Overlay.ps1): apply only the verified overlay files
- [`scripts/Validate-Setup.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Validate-Setup.ps1): run post-install checks
- [`templates/target.env.example`](D:\codex_project\temp\codex-feishu-deploy-kit\templates\target.env.example): sanitized `.env` template for the target bridge
- [`overlays/codex-im-feishu-enhanced/`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced): the verified file overlay to apply on top of the reference repo

## Quick Start

### 1. Install prerequisites on the target Windows machine

- Node.js LTS
- Git for Windows
- a standalone Codex CLI install, for example `%APPDATA%\\npm\\codex.cmd`
- a Feishu app with the required bot permissions and events

### 2. Bootstrap the target project

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Install-CodexFeishuEnhanced.ps1 `
  -TargetRoot "$env:USERPROFILE\\codex\\codex-im-feishu-enhanced"
```

This clones the reference repo, applies the verified overlay, installs npm dependencies, and creates a starter `.env` if one is missing.

If GitHub access is blocked or you already have a local checkout or zip extract of the reference project, point `-TargetRoot` at that existing folder and add `-SkipClone`.

### 3. Fill the target `.env`

At minimum, configure:

- `FEISHU_APP_ID`
- `FEISHU_APP_SECRET`
- `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`
- `CODEX_IM_DEFAULT_CODEX_MODEL`
- `CODEX_IM_DEFAULT_CODEX_EFFORT`

If you want truly no-manual desktop completion routing, keep `CODEX_IM_FEISHU_DEFAULT_CHAT_ID` set to the Feishu chat that should receive default notifications.

### 4. Validate and enable auto-start

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Validate-Setup.ps1 `
  -TargetRoot "$env:USERPROFILE\\codex\\codex-im-feishu-enhanced"
```

Then, from the target repo:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-autostart.ps1
```

## For Agents

If you want Codex or another agent to perform the setup, point it at:

- [`skills/codex-feishu-bootstrap/SKILL.md`](D:\codex_project\temp\codex-feishu-deploy-kit\skills\codex-feishu-bootstrap\SKILL.md)

That skill tells the agent how to:

- validate prerequisites
- apply the overlay safely
- avoid leaking secrets
- verify completion notifications and full-result delivery
- configure the setup so Windows logon does not require manual restarting

## References

The main cited sources are:

- [`wxs135573/codex-im-feishu-enhanced`](https://github.com/wxs135573/codex-im-feishu-enhanced)
- [`Ben-Lee-2019/codex-im`](https://github.com/Ben-Lee-2019/codex-im)
- [OpenAI Codex docs](https://developers.openai.com/codex/)
- [`@larksuiteoapi/node-sdk`](https://github.com/larksuite/node-sdk)

See [`refs/reference-projects.md`](D:\codex_project\temp\codex-feishu-deploy-kit\refs\reference-projects.md) for the exact role each source played.

## Security Notes

- Do not commit real Feishu app secrets.
- Do not commit `sessions.json`, runtime logs, or `.env`.
- The overlay is sanitized for reuse, but the target machine still needs its own credentials and default Feishu chat ID.
