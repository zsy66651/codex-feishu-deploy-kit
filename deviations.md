# Deviations

## Yellow Drift: Publication Dependency

The original intent was to both build and publish this repo in one pass. The current machine does not have an authenticated `gh` session, so successful GitHub publication may require either:

- a one-time `gh auth login`, or
- another GitHub credential path supplied on this machine.

The repo has still been prepared locally in full, smoke-tested against a local extracted target checkout, and committed. The publish step is the only remaining external dependency.
