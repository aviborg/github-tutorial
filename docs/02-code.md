# 2. Code

## Branches and commits
```bash
git clone https://github.com/aviborg/github-tutorial.git
cd github-tutorial
git switch -c 12-greet-by-name
git add src/hello.cpp
git commit -m "Greet the user by name"
git push -u origin 12-greet-by-name
```
You can also create a branch from an issue with **Create a branch** in its side bar.

## Forks

A fork gives you a sandbox where you can push branches and open pull requests without write access to
the original repository. Click **Fork**, then **Create fork** on GitHub. For the setup checklist and
workflow cautions, see [Start here: fork this repository](../README.md#start-here-fork-this-repository).

To keep your fork current, use **Sync fork → Update branch** on GitHub, or fetch and merge the upstream
`main` branch locally. To contribute a fix back, open a pull request from your fork to
`aviborg/github-tutorial:main`.

## Pull requests
- The description is pre-filled from `.github/pull_request_template.md`.
- Open a **draft** while work is in progress.
- `.github/CODEOWNERS` requests reviewers automatically.
- Labels are added by `.github/workflows/labeler.yaml`.

### Reviews
Comment on lines, propose a fix with a `suggestion` block, then **Approve** or **Request changes**.
(You cannot approve your own pull request.)

### Merging
| Method | Result |
| --- | --- |
| Merge commit | Keeps all commits and adds a merge commit |
| Squash and merge | One commit on the target branch |
| Rebase and merge | Replays the commits without a merge commit |

**Auto-merge** merges as soon as all requirements are met.

## Edit in the browser and Codespaces
- Press <kbd>.</kbd> in the repository to open the web editor.
- **Code → Codespaces** starts a cloud environment defined by `.devcontainer/devcontainer.json`.

## History
Use **History** and **Blame** on a file to see who changed what, and why.

## Gists and templates
[Gists](https://gist.github.com) share single snippets. A **template repository** (see Settings) lets others
start a new repository from this one.

## Project lifecycle plans

The [SCMP](plan/software-configuration-management-plan.md) describes how branches, commits, pull requests,
reviews, tags and releases control the repository's configuration items. The [SDP](plan/software-development-plan.md)
describes the development workflow; the [SVP](plan/software-verification-plan.md) describes review and verification.
