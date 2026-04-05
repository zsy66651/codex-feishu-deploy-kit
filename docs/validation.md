# Validation

This deployment kit is based on a real Windows setup that was tested locally before the overlay was exported.

## Environment Facts

- Windows host
- Node.js `v24.14.1`
- npm `11.11.0`
- standalone Codex CLI `0.118.0`

## Locally Verified Runtime Outcomes

### 1. Feishu completion notification worked

A real Codex session was completed and the bot emitted a completion notification back to Feishu.

### 2. Full-result retrieval worked

The backend path used by the `查看全文` card action was exercised and sent the full assistant result back to Feishu.

### 3. Restart recovery worked

The runtime process was interrupted and relaunched through the wrapper, and a later Codex completion was still detected and sent back to Feishu.

### 4. Global default-chat fallback worked

A previously unbound workspace produced a completion notification after the default-chat fallback and workspace auto-registration logic were enabled.

### 5. Prompt labeling fix worked

Completion cards and full-result output were updated so they display the latest prompt instead of the thread's first prompt.

## Code-Level Checks

The working runtime project passed:

```powershell
npm run check
npm test
```

The later prompt-labeling fix passed with `39` tests successful.

## Deployment Kit Smoke Test

The deployment kit itself was also exercised:

1. `Apply-Overlay.ps1 -DryRun` listed the expected overlay file set.
2. `Validate-Setup.ps1` succeeded against the live local runtime checkout.
3. `Install-CodexFeishuEnhanced.ps1 -SkipClone -SkipNpmInstall` succeeded against a local extracted copy of the target project.
4. `Validate-Setup.ps1 -SkipRpcCheck` succeeded against that smoke-test target copy and passed `39` tests.

## Known Non-Blocking Warnings

- plugin sync warnings from Codex were observed
- GitHub CLI was installed locally but not authenticated
- a direct `git clone` attempt to GitHub from this machine failed due local network reachability at the time of testing
- a later `gh auth login --web` device flow also failed on the local machine during GitHub OAuth token exchange

Neither of those warnings blocked the Feishu runtime behavior captured in this kit.
