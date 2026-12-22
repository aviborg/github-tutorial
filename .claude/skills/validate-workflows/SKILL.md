---
name: validate-workflows
description: Lint and sanity-check GitHub Actions workflows and YAML config before opening a pull request.
---
1. Install and run `actionlint` from the repository root. Fix every finding.
2. Parse every `*.yml` and `*.yaml` with a YAML parser to catch syntax errors.
3. Check each workflow: minimal `permissions`; user-controlled values (`github.event.*`, inputs) go through `env`, not into `run:` scripts; no `pull_request_target` that checks out pull request code.
4. Confirm action versions exist (`git ls-remote --tags <action repo>`).
5. Build and test locally: `g++ src/hello.cpp -o hello && bash tests/test.sh ./hello`.
