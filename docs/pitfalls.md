# Pitfalls

## 1. Windows can have a broken `codex.exe` shim

On this machine, the Microsoft Store style `codex.exe` was not usable from a normal shell and returned `Access is denied`.

Safer route:

- install the standalone Codex CLI
- point the target project at `%APPDATA%\\npm\\codex.cmd`

## 2. Git may not be on PATH even after install

The target scripts should not assume `git` is already resolvable from PowerShell. This repo's helper scripts probe common Windows install locations instead of relying only on PATH.

## 3. Scheduled task registration can fail even when a Run-key fallback works

On this machine, re-registering the scheduled task hit `Access is denied`, but the HKCU `Run` entry succeeded.

Practical guidance:

- try scheduled task registration
- always write the HKCU `Run` entry as a fallback
- keep a process mutex in the wrapper so duplicate launches are safe

## 4. Global no-manual completion routing still needs one default Feishu chat

If you want completions from desktop-started work to land in Feishu without pre-binding each new workspace, you still need:

- `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`

Without it, routing falls back to explicit binding context only.

## 5. Completion cards should use the latest prompt, not the first prompt

Multi-turn threads frequently keep their original title or first preview. If you want the user-facing completion card to reflect the current task, resolve the latest user message from the resumed thread.

## 6. Full results need chunking

Feishu cards and messages have practical size limits. If you want a `查看全文` action, chunk the full assistant response before sending it.

## 7. Never publish the live `.env`

This deployment kit deliberately excludes:

- `.env`
- `sessions.json`
- bot logs
- live Feishu identifiers that would expose credentials or routing secrets

## 8. Direct GitHub access may be blocked on some machines

If `git clone` cannot reach GitHub, do not stop there. This kit supports a local fallback:

- obtain the reference project by another path
- unpack or place it locally
- rerun the installer with `-SkipClone`
