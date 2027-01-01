# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Changed
- README now explains that the site showcases GitHub features along the eight DevOps stages.
- The old README walkthrough is now chapter 0 of the site.
- Docs corrected after the macOS runners were removed and the repository was renamed.

### Added
- AI agent configuration: `AGENTS.md`, `CLAUDE.md`, Copilot instructions and agent, three skills.
- Custom `tester`, `planner`, `reviewer`, `coder` and `project-manager` agents for focused repository tasks.
- More labels, defined in `.github/labels.yml` and synced by a workflow.
- GitHub Pages site built from `docs/`, deployed on every docs change.
- Tutorial chapters in `docs/`.
- Community health files, issue and pull request templates.
- Workflows for releases, code scanning, dependency review, labeling, stale issues and Pages.

### Fixed
- Labeler workflow no longer uses the restricted `pull_request_target` trigger.
- Repository and GitHub Pages links use the renamed `github-tutorial` repository.

## [1.0.0]

- First release: Hello World with a cross-platform build workflow.
