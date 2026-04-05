# Overlay Changes

This overlay is applied on top of [`wxs135573/codex-im-feishu-enhanced`](https://github.com/wxs135573/codex-im-feishu-enhanced). It captures the verified local changes that made the workflow behave the way it was requested on this Windows machine.

## Behavior Changes

### 1. Desktop completions can fall back to a default Feishu chat

When a thread finishes without a thread-level Feishu chat context, the overlay can route the completion notification to `CODEX_IM_FEISHU_DEFAULT_CHAT_ID`.

Relevant files:

- [`overlays/codex-im-feishu-enhanced/src/app/codex-event-service.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\app\codex-event-service.js)
- [`overlays/codex-im-feishu-enhanced/src/infra/config/config.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\infra\config\config.js)

### 2. New workspaces are auto-registered into the default chat flow

This makes the setup much closer to "no manual bind first" for desktop-driven work on the same machine.

Relevant files:

- [`overlays/codex-im-feishu-enhanced/src/app/codex-event-service.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\app\codex-event-service.js)
- [`overlays/codex-im-feishu-enhanced/src/domain/session/binding-context.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\domain\session\binding-context.js)
- [`overlays/codex-im-feishu-enhanced/src/infra/storage/session-store.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\infra\storage\session-store.js)

### 3. Completion cards preview output and expose `查看全文`

Instead of only posting a thread title or a short summary, the completion card includes:

- the latest prompt
- a preview snippet
- a `查看全文` button that returns the full assistant output

Relevant files:

- [`overlays/codex-im-feishu-enhanced/src/presentation/card/builders.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\presentation\card\builders.js)
- [`overlays/codex-im-feishu-enhanced/src/app/card-action-config.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\app\card-action-config.js)
- [`overlays/codex-im-feishu-enhanced/src/app/command-dispatcher.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\app\command-dispatcher.js)

### 4. Full results are chunked for Feishu

Long assistant outputs are split into multiple messages so the full result remains readable in Feishu instead of being truncated.

Relevant files:

- [`overlays/codex-im-feishu-enhanced/src/domain/thread/thread-service.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\domain\thread\thread-service.js)
- [`overlays/codex-im-feishu-enhanced/src/infra/codex/message-utils.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\infra\codex\message-utils.js)

### 5. Completion titles show the latest prompt, not the thread's first prompt

This fixes a common multi-turn thread bug where the run-finished card pointed at the wrong user question.

Relevant files:

- [`overlays/codex-im-feishu-enhanced/src/app/codex-event-service.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\app\codex-event-service.js)
- [`overlays/codex-im-feishu-enhanced/src/domain/thread/thread-service.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\domain\thread\thread-service.js)
- [`overlays/codex-im-feishu-enhanced/src/infra/codex/message-utils.js`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\src\infra\codex\message-utils.js)

### 6. Windows auto-start and crash recovery are packaged

The overlay includes:

- an auto-start installer
- a wrapper loop that restarts the bot after exit
- a global mutex so only one live instance runs

Relevant files:

- [`overlays/codex-im-feishu-enhanced/install-autostart.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\install-autostart.ps1)
- [`overlays/codex-im-feishu-enhanced/run-feishu-bot-forever.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\run-feishu-bot-forever.ps1)
- [`overlays/codex-im-feishu-enhanced/start-feishu-bot.ps1`](D:\codex_project\temp\codex-feishu-deploy-kit\overlays\codex-im-feishu-enhanced\start-feishu-bot.ps1)

