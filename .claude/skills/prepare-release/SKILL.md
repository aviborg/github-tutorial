---
name: prepare-release
description: Prepare a new version of the tutorial for release. Use when asked to cut or prepare a release.
---
1. Choose the next version following Semantic Versioning.
2. In `CHANGELOG.md`, rename `[Unreleased]` to the new version with today's date and add an empty `[Unreleased]` above it.
3. Open a pull request with that change. Do not tag yourself.
4. Tell the maintainer to tag after merge: `git tag -a vX.Y.Z -m "Version X.Y.Z" && git push origin vX.Y.Z`. The `release.yaml` workflow publishes the release.
