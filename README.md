# github DevOps Tutorial
[![Build](https://github.com/aviborg/github-tutorial/actions/workflows/build.yaml/badge.svg)](https://github.com/aviborg/github-tutorial/actions/workflows/build.yaml)

A repo to explore the features of github, start by visiting [https://aviborg.github.io/github-tutorial/](https://aviborg.github.io/github-tutorial/)
To take part, see [CONTRIBUTING.md](https://github.com/aviborg/github-tutorial?tab=contributing-ov-file#contributing).

![devops-loop](https://github.com/user-attachments/assets/a1ab7fdc-2dc6-4b83-ab5f-7d0520d5a630)

## Start here: fork this repository

**The best way to use this repository is to fork it and explore your own copy.** GitHub is learned by doing.
In your fork you can open issues, create branches and pull requests, run the workflows, change settings and
publish the site, without affecting anyone else.

1. Click **Fork** at the top right of this page, then **Create fork**.
2. Switch on what a fork starts without:
   - **Actions:** open the **Actions** tab and click **I understand my workflows, go ahead and enable them**.
     Scheduled workflows (stale issues, weekly report, CodeQL) stay off until you enable them.
   - **Issues:** **Settings → General → Features → Issues**. Tick **Discussions** too if you want to try them.
   - **Pages:** **Settings → Pages → Source: GitHub Actions**, then **Actions → Pages → Run workflow**.
     Your site appears at `https://<your-username>.github.io/github-tutorial/`.
3. Replace `aviborg` with your own username where it appears:
   - `.github/CODEOWNERS`, otherwise no reviewers are requested on your pull requests.
   - The build badge above, and the commands and links in the chapters
     (`aviborg/github-tutorial` becomes `<your-username>/github-tutorial`).
4. Explore. Open an issue, create a branch and send a pull request. When you open the pull request, change the
   **base repository** to your own fork, so you practise on your copy and not on the original.

Workflows that publish something, such as the container image or a release, publish to *your* account.
To get later changes from this repository, click **Sync fork** on your fork's main page. To send a fix back,
open a pull request to the original; see [CONTRIBUTING.md](CONTRIBUTING.md).

## What is this?

This repository is a hands-on tour of **GitHub's features**, organised along the eight stages of the
**DevOps loop** in the picture above:

**Plan → Code → Build → Test → Release → Deploy → Operate → Monitor**

It works in two ways:

- **The documentation** is published as a website: [aviborg.github.io/github-tutorial](https://aviborg.github.io/github-tutorial/).
  It explains each feature and where to find it in GitHub.
- **The repository itself is the example.** Wherever possible a feature is really used here, so you can open
  the file, read how it is set up and see it working in the Issues, Pull requests and Actions tabs.
  Features that need a setting or a paid plan are explained in the chapters instead.

## The DevOps stages and the GitHub features that support them

| Stage | What you do | GitHub features shown | Chapter |
| --- | --- | --- | --- |
| **Plan** | Decide what to build and track the work | Issues and issue forms, labels, milestones, Projects, Discussions, Wiki | [1. Plan](docs/01-plan.md), [13. Projects](docs/13-projects.md), [Project lifecycle plans](docs/plan/index.md) |
| **Code** | Write and review the change | Branches, commits, pull requests, reviews, CODEOWNERS, forks, Codespaces | [2. Code](docs/02-code.md) |
| **Build** | Turn the code into something runnable | GitHub Actions workflows, matrix builds, artifacts, reusable workflows, composite actions | [3. Build and test](docs/03-build-test.md) |
| **Test** | Check that it works before it ships | Jobs that depend on each other, CodeQL code scanning, dependency review | [3. Build and test](docs/03-build-test.md) |
| **Release** | Package a version for users | Tags, releases, generated release notes, artifact attestations | [4. Release and deploy](docs/04-release-deploy.md) |
| **Deploy** | Put it where people can use it | Environments, GitHub Pages | [4. Release and deploy](docs/04-release-deploy.md) |
| **Operate** | Keep it running and secure | Dependabot, security policy, rulesets, stale-issue automation (secrets and variables are explained) | [5. Operate and monitor](docs/05-operate.md), [6. Settings](docs/06-settings.md) |
| **Monitor** | See what is happening | Security tab, code scanning alerts, Insights, Actions run history, status badge, report script and audit log explained | [5. Operate and monitor](docs/05-operate.md), [10. Data, insights and auditability](docs/10-data-and-auditability.md) |

Extra chapters apply to every stage:
[0. Walkthrough](docs/00-walkthrough.md) (build the first project step by step),
[7. Markdown](docs/07-markdown.md),
[8. Tools](docs/08-tools.md) (GitHub CLI, search, shortcuts, API),
[9. AI agents and labels](docs/09-ai-agents.md),
[10. Data, insights and auditability](docs/10-data-and-auditability.md),
[11. GitHub Copilot](docs/11-copilot.md) (chat, completions, agents, code review and customization),
[12. GitHub Packages](docs/12-packages.md) (package registries, GHCR, multi-platform images and secure publishing),
[13. GitHub Projects](docs/13-projects.md) (fields, views, workflows, roadmaps, insights and GraphQL automation),
[14. Contribute and maintain](docs/14-contribute-maintain.md) (the contributor journey, reviews,
governance and community health).

The [project lifecycle plans](docs/plan/index.md) describe how this repository's example software is developed, configured and verified.

## How to use it

1. [Fork the repository](#start-here-fork-this-repository).
2. Read a chapter on the [website](https://aviborg.github.io/github-tutorial/), or on your own copy once you have published it.
3. Open the files it mentions in your fork.
4. Try it yourself: open an issue, start a branch, send a pull request and watch the checks run.

To take part, see [CONTRIBUTING.md](CONTRIBUTING.md). Questions are welcome; see [SUPPORT.md](SUPPORT.md).
