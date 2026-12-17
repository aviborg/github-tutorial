# github DevOps Tutorial
[![Upstream build](https://github.com/aviborg/github-tutorial/actions/workflows/build.yaml/badge.svg)](https://github.com/aviborg/github-tutorial/actions/workflows/build.yaml)

A repo to explore the features of GitHub. Start with the [tutorial website](https://aviborg.github.io/github-tutorial/).
To take part, see [CONTRIBUTING.md](CONTRIBUTING.md).

![devops-loop](https://github.com/user-attachments/assets/a1ab7fdc-2dc6-4b83-ab5f-7d0520d5a630)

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

## Start here: fork this repository

**The best way to explore the tutorial is to create your own fork.** The original repository is a read-only
example for most visitors. In your fork you have a separate sandbox where you can create issues, branches
and pull requests, experiment with settings, and run workflows without changing the original project.

1. Click **Fork** near the top-right of this repository.
2. On the **Create a new fork** page, choose your owner and repository name, then click **Create fork**.
3. Open your new fork and use that copy for the exercises. You can also clone it locally with GitHub Desktop
   or `gh repo clone OWNER/REPOSITORY`.

GitHub's guide: [Fork a repository](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/fork-a-repo).

### Set up your fork

Forks start with some repository features and workflows disabled. Configure the features you want to practise:

- **Actions:** open the **Actions** tab and choose **I understand my workflows, go ahead and enable them**.
  Read the workflow notes below before enabling them.
- **Issues and Discussions:** open **Settings → General → Features** and enable **Issues** and, if wanted,
  **Discussions**.
- **Pages:** to publish your own copy of the tutorial site, open **Settings → Pages** and set
  **Build and deployment → Source** to **GitHub Actions**. The Pages workflow deploys changes to `docs/`
  on your fork's default branch; the site URL will belong to your fork's owner.
- **Rulesets:** rulesets and other settings on the original repository are not copied as active settings
  into your fork. See [6. Settings](docs/06-settings.md) for the settings you can configure yourself.

### Before enabling or running workflows

Review the files in `.github/workflows/` and decide which automation you want in your sandbox:

- **Build, pull-request checks and CodeQL** are useful for trying the normal development workflow.
- **Publish container** (`publish-container.yaml`) publishes an image to GHCR on pushes to `main` and version tags.
  In a fork it publishes under your own `ghcr.io/OWNER/REPOSITORY` namespace. Disable this workflow if you do
  not want to publish a package from your fork.
- **Release** (`release.yaml`) creates a GitHub Release when you push a tag matching `v*.*.*`. Do not push
  version tags unless you intend to create a release in your fork.
- **Stale** (`stale.yaml`) can label and close inactive issues and pull requests. Do not manually run it
  unless you want that behavior in your fork.
- **Repository report** (`report.yaml`) is read-only and creates a weekly report; it does not change issues.
  Scheduled workflows are disabled by default in public forks. Leave scheduled workflows disabled unless
  you specifically want them.

GitHub does not copy secrets from the original repository into your fork. For pull requests from forks,
secrets are not passed to workflows and the `GITHUB_TOKEN` has read-only permissions. See
[workflow events and fork restrictions](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#workflows-in-forked-repositories).

### Keep your fork in sync

Use **Sync fork → Update branch** on your fork's GitHub page to bring in changes from the original repository.
If you make a fix that should go back to the tutorial, create a branch in your fork and open a pull request
targeting `aviborg/github-tutorial`'s `main` branch. The [fork workflow in chapter 2](docs/02-code.md#forks)
covers the Git steps.

### Links and badges in a fork

The build badge and tutorial website link near the top of this README deliberately point to the **original**
`aviborg/github-tutorial` repository and its published site. They show the upstream project's status and
documentation, not your fork's. Use the **Actions** tab in your fork to see its workflow runs; after setting
up Pages, use the URL shown under **Settings → Pages** for your own site.

Some GitHub CLI examples also use the upstream repository as their example target. When running those
commands against your fork, replace `aviborg/github-tutorial` with your own `OWNER/REPOSITORY`.
Internal documentation links are relative and will open the corresponding files in your fork.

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
[13. GitHub Projects](docs/13-projects.md) (fields, views, workflows, roadmaps, insights and GraphQL automation).

The [project lifecycle plans](docs/plan/index.md) describe how this repository's example software is developed, configured and verified.

## How to use it

1. **Fork this repository** and configure the features you want to explore (see [Start here](#start-here-fork-this-repository)).
2. Read a chapter on the [tutorial website](https://aviborg.github.io/github-tutorial/).
3. Open the files it mentions in your fork.
4. Try it yourself: open an issue, start a branch, send a pull request and watch the checks run.

To take part in the original project, see [CONTRIBUTING.md](CONTRIBUTING.md). Questions are welcome; see [SUPPORT.md](SUPPORT.md).
