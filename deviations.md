# Deviations

## Yellow Drift: Publication Dependency

The original intent was to both build and publish this repo in one pass. The current machine does not have an authenticated `gh` session, so successful GitHub publication may require either:

- a one-time `gh auth login`, or
- another GitHub credential path supplied on this machine.

The repo is still being prepared locally in full so the publish step is the only remaining external dependency.

