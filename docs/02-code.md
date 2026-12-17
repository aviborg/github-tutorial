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
A **fork** is your own copy of a repository. Without write access, **Fork** the repository, push to your fork and
open a pull request from there.

This tutorial is best used from a fork, because there you can try every feature yourself. The steps, and what to
switch on in a fork, are in the README under
[Start here: fork this repository](https://github.com/aviborg/github-tutorial#start-here-fork-this-repository).

- **Keep it up to date:** click **Sync fork** on your fork's main page, or run `gh repo sync`.
- **Practise safely:** when you open a pull request from a branch in your fork, the **base repository** is the
  original by default. Choose your own fork to practise without sending anything to the original.
- **Send a fix back:** open the pull request against the original repository. See `CONTRIBUTING.md`.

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
