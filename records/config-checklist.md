# Config Checklist

Use this checklist when reproducing the setup on another machine.

## Required Credentials

- [ ] `FEISHU_APP_ID`
- [ ] `FEISHU_APP_SECRET`
- [ ] `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`

## Required Software

- [ ] Node.js LTS
- [ ] Git for Windows
- [ ] standalone Codex CLI
- [ ] Feishu desktop client

## Required Runtime Settings

- [ ] `CODEX_IM_FEISHU_STREAMING_OUTPUT=true`
- [ ] `CODEX_IM_FEISHU_COMPLETION_NOTIFY=true`
- [ ] `CODEX_IM_CODEX_COMMAND` points to a working standalone Codex CLI

## Post-Install Verification

- [ ] `npm run check` passes
- [ ] `npm test` passes
- [ ] Feishu bot starts successfully
- [ ] a Feishu-originated task replies in Feishu
- [ ] a Codex Desktop-originated completion notifies Feishu
- [ ] `查看全文` returns the full result
- [ ] Windows logon auto-start works

