# Instructions for AI agents

This repository is a tutorial on GitHub. It is both the explanation (`docs/`) and the working example
(`.github/`, `src/hello.cpp`). Keep the two in agreement.

## Layout
- `src/hello.cpp`: the Hello World program, built by the workflows.
- `tests/test.sh <exe>`: checks the program's output.
- `.github/workflows/`: Actions; `.github/actions/build-hello/`: composite action.
- `scripts/report.sh`: Markdown report of issues, pull requests and workflow runs (`gh` and `jq`).
- `docs/`: tutorial chapters, published with GitHub Pages (Jekyll).
- `.github/labels.yml`: the label list.

## Commands
```bash
g++ src/hello.cpp -o hello && bash tests/test.sh ./hello
actionlint                       # lint workflows
```

## Rules
- Work on a branch named `<issue-number>-short-description` and open a pull request that says `Fixes #<n>`.
- Never push to `main`.
- Update `CHANGELOG.md` and the matching chapter in `docs/` when behaviour changes.
- Workflows: set minimal `permissions`, pass untrusted input through `env`, never use `pull_request_target`
  to run code from a pull request.
- Write for beginners: short sentences, no unexplained jargon.
- Never commit secrets or build output.

## Skills
Task guides are in `.claude/skills/`: `add-tutorial-chapter`, `validate-workflows`, `prepare-release`.
