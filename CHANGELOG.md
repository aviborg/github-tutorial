# Changelog

Format based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Changed
- README recommends forking the repository first, with a checklist of what to switch on in a fork; the Forks section of chapter 2 is expanded.
- Expand the Plan chapter into a practical guide to issue types, forms, triage, relationships, and the issue lifecycle.
- Expand the release and deployment guide; prerelease tags now create draft prereleases for review.
- Move the Hello World source file to `src/hello.cpp` and update build and CodeQL workflows to use its new location.
- README now explains that the site showcases GitHub features along the eight DevOps stages.
- The old README walkthrough is now chapter 0 of the site.
- Docs corrected after the macOS runners were removed and the repository was renamed.

### Added
- Actions runner operations guidance with a safe self-hosted runner lab and runner selection table.
- Chapter 14 on contributing and maintaining, including CODEOWNERS, reviews, commits, triage and community health.
- Lightweight Software Development, Software Configuration Management and Software Verification plans under `docs/plan/`, describing the current tutorial example and repository workflow.
- Chapter 13 on GitHub Projects, covering fields, views, workflows, roadmaps, insights, templates, permissions and GraphQL automation.
- Chapter 12 on GitHub Packages and GHCR, with multi-platform publishing, consuming workflows, permissions, billing, lifecycle management, SBOMs and attestations.
- Dockerfile, .dockerignore, and GitHub Actions workflows to validate, publish and consume a multi-platform GHCR image.
- Chapter 11 on GitHub Copilot, covering chat, completions, agent mode, cloud coding agent, code review, customization, MCP, plans, policies, privacy, usage and responsible use.
- Copilot examples for path-specific documentation instructions and a reusable documentation-review prompt.
- Chapter 10 on GitHub data, insights and auditability, with `scripts/report.sh` and a `report.yaml` workflow.
- Add a manually triggered, environment-gated deployment simulation.
- AI agent configuration: `AGENTS.md`, `CLAUDE.md`, Copilot instructions and agent, three skills.
- Custom `tester`, `planner`, `reviewer`, `coder` and `project-manager` agents for focused repository tasks.
- More labels, defined in `.github/labels.yml` and synced by a workflow.
- GitHub Pages site built from `docs/`, deployed on every docs change.
- Tutorial chapters in `docs/`.
- Community health files, issue and pull request templates.
- Workflows for releases, code scanning, dependency review, labeling, stale issues and Pages.

### Fixed
- Preserve leading zeros in label colors when syncing labels.
- Labeler workflow no longer uses the restricted `pull_request_target` trigger.
- Repository and GitHub Pages links use the renamed `github-tutorial` repository.

## [1.0.0]

- First release: Hello World with a cross-platform build workflow.
