# Software Configuration Management Plan (SCMP)

## 1. Purpose

This plan describes how the source code, tests, documentation, automation and releases of the GitHub DevOps Tutorial example are identified and controlled.

The repository uses Git and GitHub as its configuration-management system. This plan documents the practical controls used by this small tutorial project; it does not establish a formal industrial configuration-management organization or claim compliance with a certification standard.

## 2. Scope

Configuration management applies to the repository contents that define, build, test, document or deliver the example, including:

- C++ source and test scripts.
- GitHub Actions workflows and composite actions.
- Documentation, including the SDP, SCMP and SVP.
- Contribution guidance, issue and pull-request templates, CODEOWNERS and other repository policy files.
- Release tags, release notes and attached release assets.
- Dependency and tool references used by the workflows.

GitHub-hosted settings such as branch rulesets, Pages configuration, repository permissions and environment protection rules are not fully represented by repository files. They are operational configuration and must be inspected in the GitHub repository settings when their current state matters.

## 3. Configuration items and identification

The repository path and Git commit identify the authoritative version of a file. A commit SHA identifies a repository snapshot; a tag gives a human-readable name to a selected commit.

| Configuration item | Examples | Identification / control |
| --- | --- | --- |
| Application source | `src/hello.cpp` | Git path and commit |
| Test assets | `tests/test.sh` | Git path and commit |
| Build and analysis automation | `.github/workflows/*.yaml`, `.github/actions/` | Git path and commit |
| Documentation | `docs/**/*.md`, `README.md`, `CONTRIBUTING.md` | Git path and commit |
| Repository policy | `.github/CODEOWNERS`, templates, labels and configuration | Git path and commit; hosted settings separately |
| Release definition | Version tag, GitHub Release notes and assets | Tag, target commit and GitHub Release |
| Workflow evidence | Actions runs, logs, artifacts and attestations | GitHub run, commit/ref and artifact metadata |

A configuration item is changed through a commit. Its history can be inspected with Git log, GitHub file history and pull-request history.

## 4. Repository and version-control strategy

The repository is the single source of truth for the tutorial example. Git tracks text source, scripts, workflows and Markdown documentation. Generated executables are not intended to be committed; the root `.gitignore` excludes common build outputs such as `hello`, executable files and object files.

Work is normally performed on a topic branch and proposed through a pull request to `main`. The branch name should identify the issue or describe the change. Commits should be focused and have meaningful messages. The repository contribution guide specifies squash merging, which keeps the integrated history concise while the pull request retains the review discussion.

Contributors without write access work in a fork and submit a pull request from that fork. The default branch and repository settings are managed in GitHub.

## 5. Change control

### 5.1 Initiation and traceability

Issues are the normal place to record defects, enhancements and documentation work. An issue should describe the problem or desired outcome and include acceptance criteria where useful.

A change should reference its issue in the pull request. The pull-request template includes a `Closes #` field; GitHub closes the referenced issue automatically when a qualifying pull request is merged into the default branch. For small maintenance changes, the pull request should still explain the reason if no issue is warranted.

### 5.2 Review and integration

The normal change sequence is:

1. Create or select an issue.
2. Create a topic branch from an appropriate base.
3. Make and commit the change.
4. Open a pull request and link the issue.
5. Run the applicable automated checks.
6. Review the diff and resolve comments or failures.
7. Merge the pull request to `main`.

The contributor guide states that checks must pass, a code owner reviews the change, and pull requests are squash-merged. `.github/CODEOWNERS` assigns ownership patterns, including the whole repository and documentation. These files express the intended review practice; whether GitHub enforces approval or status checks before merge depends on hosted branch protection/ruleset settings.

Direct changes to `main` should be avoided for normal development. Emergency or administrative exceptions, if any, should be explained in the commit or issue history.

## 6. Baselines, tags and releases

The current contents of `main` identify the latest integrated development baseline. A release tag identifies a specific commit and should not be moved to represent different contents.

The release workflow is triggered by tags matching `v*.*.*`. It calls the reusable build workflow, creates build-provenance attestations for the produced files, and creates a GitHub Release. Tags containing a hyphen are handled as draft prereleases; tags without a hyphen are published as normal releases by the current workflow logic.

A release baseline is therefore identified by:

- The exact Git tag and target commit SHA.
- The GitHub Release associated with that tag.
- The release assets and their workflow provenance records.

Review the tag, workflow run, release notes and assets before treating a release as a usable baseline. The workflow configuration is stored in `.github/workflows/release.yaml`; consult it for current behavior.

## 7. Dependencies and tools

The example program currently uses only the C++ standard library. The compiler is provided by the runner environment; no C++ package lock file or third-party application dependency manifest is currently defined.

GitHub Actions dependencies are identified in workflow files by action references. The repository uses version tags for actions, rather than pinning every action to a full commit SHA. A tag reference is convenient but is not as immutable as a full SHA. Review action updates and their permissions as part of change review.

The documentation build uses GitHub's Jekyll Pages actions and the Jekyll theme/plugins configured in `docs/_config.yml`. Tool versions and hosted runner images can change over time; the workflow and action references are the configuration record for the current setup.

When a new dependency or tool is introduced, document its purpose, source, version or version-selection mechanism, and any relevant license or security considerations. Update this plan if the dependency model materially changes.

## 8. Configuration status accounting and history

Git and GitHub provide the project's configuration status information:

- Git commits record changes and authorship.
- Pull requests record the reason for a change, discussion, review and merge.
- Issues record work and defects and can be linked to pull requests.
- Tags and GitHub Releases identify published versions.
- GitHub Actions run history records workflow outcomes, logs and available artifacts.
- CodeQL alerts and dependency-review results record relevant analysis findings.

These records are distributed across the repository and GitHub UI; the project does not currently generate a separate formal configuration-status report or maintain a dedicated configuration database.

For a change or release, the useful traceability chain is issue (when applicable) → pull request → merge commit on `main` → tag/release (when applicable) → associated workflow run and outputs.

## 9. Backup, retention and recovery

The GitHub repository is the hosted canonical copy. Contributors should retain local work until it is pushed and confirmed on the remote. Do not rely on short-retention workflow artifacts as the only copy of a release output.

Workflow artifacts have workflow-defined retention and are temporary outputs. Release assets are retained with the GitHub Release according to GitHub's service behavior and repository administration. Repository administrators are responsible for understanding the account's backup and recovery arrangements; this plan does not claim an independent backup service.

If a change is incorrect, use a corrective pull request or revert commit so the history remains understandable. Do not rewrite published release history to disguise a correction. If a release must be superseded, create a new version and explain the change in its notes.

## 10. Plan maintenance

Update this plan when the repository layout, branching/merge practice, release workflow, dependency approach or GitHub-hosted controls change. Keep it consistent with the [SDP](software-development-plan.md) and [SVP](software-verification-plan.md).
