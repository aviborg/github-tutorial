# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added
- AI agent configuration: `AGENTS.md`, `CLAUDE.md`, Copilot instructions and agent, three skills.
- More labels, defined in `.github/labels.yml` and synced by a workflow.
- GitHub Pages site built from `docs/`, deployed on every docs change.
- Tutorial chapters in `docs/`.
- Community health files, issue and pull request templates.
- Workflows for releases, code scanning, dependency review, labeling, stale issues and Pages.

### Fixed
- Labeler workflow no longer uses the restricted `pull_request_target` trigger.
- Build workflows no longer use macOS runners, avoiding runner acquisition timeouts.

## [1.0.0]

- First release: Hello World with a cross-platform build workflow.
