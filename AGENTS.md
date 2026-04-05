# AGENTS

## Mission

This repo exists to help a human or an agent reproduce a working Codex Desktop <-> Feishu bridge on another Windows machine with minimal surprises.

## Primary Sources of Truth

- [`README.md`](D:\codex_project\temp\codex-feishu-deploy-kit\README.md)
- [`docs/windows-setup.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\windows-setup.md)
- [`docs/overlay-changes.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\overlay-changes.md)
- [`docs/pitfalls.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\pitfalls.md)
- [`docs/validation.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\validation.md)
- [`refs/reference-projects.md`](D:\codex_project\temp\codex-feishu-deploy-kit\refs\reference-projects.md)
- [`skills/codex-feishu-bootstrap/SKILL.md`](D:\codex_project\temp\codex-feishu-deploy-kit\skills\codex-feishu-bootstrap\SKILL.md)

## Update Rules

1. Keep the overlay and docs in sync.
2. If you change the overlay behavior, update:
   - [`docs/overlay-changes.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\overlay-changes.md)
   - [`docs/pitfalls.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\pitfalls.md) if new risks were introduced
   - [`docs/validation.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\validation.md) with the latest checks
3. Never commit live secrets, `sessions.json`, or bot logs.
4. Prefer environment-driven paths over machine-specific hardcoded user paths.
5. Preserve the citations to the reference project and upstream project.

## Deployment Expectations

When using this repo to configure another machine, the recommended order is:

1. read [`docs/windows-setup.md`](D:\codex_project\temp\codex-feishu-deploy-kit\docs\windows-setup.md)
2. run [`scripts/Install-CodexFeishuEnhanced.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Install-CodexFeishuEnhanced.ps1)
3. fill the target `.env`
4. run [`scripts/Validate-Setup.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\scripts\Validate-Setup.ps1)
5. enable the target auto-start script

## Publication Notes

This repo is designed to be published independently from the runtime target project. It documents and automates the deployment of the reference project; it does not replace the reference project itself.

