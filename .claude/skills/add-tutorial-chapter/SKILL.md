---
name: add-tutorial-chapter
description: Add or extend a tutorial chapter in docs/ together with its working example. Use when asked to document a GitHub feature.
---
1. Pick the stage of the DevOps loop (Plan, Code, Build, Test, Release, Deploy, Operate, Monitor) and the chapter in `docs/` it belongs to.
2. Add a working example in the repository first (a file under `.github/`, a config, or a workflow). The chapter must point to it by path.
3. Write the section: what it is, where to click, and a "Try it" step. Keep sentences short and explain jargon.
4. Add a row to the table in `docs/index.md` if you created a new chapter, and link it with a relative `.md` link.
5. Add a line under `[Unreleased]` in `CHANGELOG.md`.
6. Run the `validate-workflows` skill if you touched any workflow.
