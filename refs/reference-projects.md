# References

## Main Reference Project

- [`wxs135573/codex-im-feishu-enhanced`](https://github.com/wxs135573/codex-im-feishu-enhanced)
  - This is the primary runtime project used for the actual machine setup.
  - The overlay in this repo is designed to be applied on top of that project.

## Upstream Base

- [`Ben-Lee-2019/codex-im`](https://github.com/Ben-Lee-2019/codex-im)
  - The reference project itself builds on this upstream Codex/IM bridge.

## Official and Supporting References

- [OpenAI Codex documentation](https://developers.openai.com/codex/)
  - Used for general Codex Desktop and local agent context.
- [`@larksuiteoapi/node-sdk`](https://github.com/larksuite/node-sdk)
  - Relevant Feishu/Lark SDK used by the runtime project.

## Why This Repo Exists Separately

This repo focuses on deployment repeatability:

- how to install the runtime safely on Windows
- how to avoid the pitfalls that showed up during the real machine setup
- how to let an agent reproduce the configuration with minimal chat context

