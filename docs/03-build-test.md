# 3. Build and test

A **workflow** (in `.github/workflows/`) is triggered by an **event** and runs **jobs** made of **steps**
on a **runner**. A step runs a command or uses an **action**.

| File | Trigger | Shows |
| --- | --- | --- |
| `build.yaml` | push | Matrix, artifacts, job dependencies (`needs`) |
| `pull-request.yaml` | pull request | Calling a reusable workflow, dependency review |
| `reusable-build.yaml` | `workflow_call` | Reusable workflow with inputs |
| `manual.yaml` | button | Inputs, job summary, safe handling of input |
| `release.yaml` | tag | Permissions, attestations, releases |
| `deployment-demo.yaml` | button | Environment-gated deployment simulation |
| `codeql.yaml` | push, pull request, schedule | Code scanning |
| `labeler.yaml` | pull request | Automating pull requests (why not `pull_request_target`?) |
| `stale.yaml` | schedule, button | Housekeeping |
| `pages.yaml` | push to `docs/`, button | Deploying to an environment |
| `report.yaml` | button, weekly | Read-only permissions, job summary, calling the API |
| `labels.yaml` | push to `labels.yml`, button | Keeping labels in a file |
| `copilot-setup-steps.yml` | button, changes to itself | Preparing the Copilot cloud agent |
| `self-hosted-runner-lab.yaml` | button | A manual-only lab for an isolated self-hosted runner |

`.github/actions/build-hello/` is a **composite action**: your own reusable set of steps.
The build workflows use Windows and Ubuntu runners. They do not use macOS runners because
those runners may be unavailable.

## Good habits
- Give each workflow only the `permissions` it needs.
- Pass untrusted input through `env`, never `${{ }}` inside a script.
- For third-party actions, consider pinning to a full commit SHA.

## Status badge
```markdown
![Build](https://github.com/aviborg/github-tutorial/actions/workflows/build.yaml/badge.svg)
```

## When it fails
Open the run under **Actions**, read the log of the red step and use **Re-run failed jobs**.

## Project lifecycle plans

The [SVP](plan/software-verification-plan.md) describes the example's functional test, build matrix,
CodeQL analysis, dependency review, documentation build and release checks. The [SDP](plan/software-development-plan.md)
explains when these checks run in the development lifecycle.
