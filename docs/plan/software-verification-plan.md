# Software Verification Plan (SVP)

## 1. Purpose

This plan describes how changes to the tutorial's example software and supporting repository are checked before integration and release.

Verification is practical and lightweight: review the change, compile the C++ program, execute the output check, inspect automated analysis, and verify documentation changes. The plan records the current automated checks and defines sensible acceptance criteria for this example.

This is not a certification verification plan. The project is a small mock-up and makes no claim of DO-178 compliance, production avionics suitability, or independent verification independence.

## 2. Verification scope and objectives

Verification covers:

- The behavior of `src/hello.cpp`.
- Compilation on the supported Windows and Ubuntu GitHub-hosted runner environments.
- The output check implemented by `tests/test.sh`.
- Pull-request build and dependency-review automation.
- CodeQL analysis configured for C/C++ and GitHub Actions.
- Documentation changes and the Jekyll build/deployment process.
- Release build outputs and their provenance records.

The objectives are to detect incorrect program output, compilation failures, broken repository automation, obvious source or workflow security issues, and documentation errors before a change is accepted.

## 3. Verification approach and responsibilities

Verification activities are performed throughout the development lifecycle described in the [SDP](software-development-plan.md).

| Activity | When | Responsible party | Record |
| --- | --- | --- | --- |
| Developer self-check | Before opening or updating a pull request | Contributor | Local command results and pull-request description |
| Peer / code-owner review | During pull-request review | Reviewer / maintainer | Review comments and approval state |
| Automated build and test | Push and pull-request workflows | GitHub Actions | Workflow run, job logs and artifacts |
| Dependency review | Pull request | GitHub Actions | Dependency-review job result |
| Static analysis | Push, pull request and scheduled run on `main` | CodeQL workflow | Code scanning results and workflow run |
| Documentation build and deployment | Push to `main` affecting `docs/`, or manual dispatch | GitHub Actions / maintainer | Pages workflow run and deployment status |
| Release build and provenance | Version tag push | GitHub Actions / maintainer | Release workflow, assets and attestations |

The contributor performs initial checks. A reviewer evaluates the change and its evidence. Automation provides repeatable checks but does not replace review or the maintainer's release decision.

## 4. Verification of the example program

### 4.1 Program behavior

The current source is a minimal C++ program:

- It writes exactly `Hello World!` to standard output.
- It does not append a newline.
- It returns exit status zero.

There are no command-line inputs, persistent data, external services or project-specific runtime dependencies.

### 4.2 Test script

`tests/test.sh` accepts the path to an executable, captures standard output, removes carriage-return characters, and compares the result with the exact string `Hello World!`. It exits non-zero on a mismatch and prints `OK` on success.

Run it locally from the repository root:

```bash
g++ src/hello.cpp -o hello
bash tests/test.sh ./hello
```

The test is a functional output check. It does not measure performance, memory use, portability beyond the tested environments, or correctness for behavior that the program does not implement.

### 4.3 Test cases and acceptance criteria

| ID | Test / check | Expected result | Pass criterion |
| --- | --- | --- | --- |
| SW-01 | Compile `src/hello.cpp` with the configured `g++` toolchain | Executable is produced | Compiler exits successfully |
| SW-02 | Run the executable and capture standard output | `Hello World!` with no additional characters | Output comparison in `tests/test.sh` succeeds |
| SW-03 | Check process result | Program exits successfully | Exit status is zero |
| SW-04 | Run build/test jobs on Ubuntu and Windows | Both matrix targets build and execute | All required matrix jobs complete successfully |
| SW-05 | Review a source or workflow change | Change meets issue intent and does not introduce an unjustified risk | Reviewer records approval and comments are resolved |
| DOC-01 | Build the Jekyll documentation site | Site builds without fatal errors | Pages build job succeeds |
| DOC-02 | Check changed Markdown links and navigation | Internal links resolve and new pages are discoverable | Manual or automated link check finds no known broken links |
| SEC-01 | Run configured CodeQL analysis | Analysis completes and findings are reviewed | No unreviewed finding is accepted as harmless by assumption |
| DEP-01 | Run dependency review on a pull request | Dependency changes are evaluated by the action | Job succeeds or findings are explicitly investigated |

For the current program, SW-01 through SW-03 are the primary functional verification cases. The other cases apply when the relevant source, workflow, dependency or documentation is changed.

## 5. Existing automated checks

### 5.1 Push build workflow

`.github/workflows/build.yaml` runs on pushes. It builds on Windows and Ubuntu, uploads each executable as a workflow artifact, then downloads and executes it. This workflow checks compilation and execution, but its test step runs the executable directly; it does not call `tests/test.sh` to compare the exact output.

### 5.2 Pull-request workflow

`.github/workflows/pull-request.yaml` runs on pull requests. It calls `.github/workflows/reusable-build.yaml` and runs the dependency-review action.

The reusable workflow invokes `.github/actions/build-hello/action.yml`. That composite action compiles `src/hello.cpp` and runs `tests/test.sh`, so the pull-request build includes the exact output comparison on Ubuntu and Windows.

### 5.3 CodeQL

`.github/workflows/codeql.yaml` analyzes C/C++ and GitHub Actions on pushes to `main`, pull requests targeting `main`, and a weekly schedule. C/C++ analysis uses a manual build of `src/hello.cpp`. Findings are reported through GitHub code scanning. A completed scan is evidence that the configured analysis ran; it is not proof that the software is defect-free.

### 5.4 Documentation

`.github/workflows/pages.yaml` builds `docs/` with the Jekyll Pages build action and deploys the Pages artifact. It is triggered by changes to `docs/**` or the Pages workflow on `main`, and can also be started manually.

The Pages workflow is not a pull-request documentation preview: the current trigger does not build every documentation pull request. Contributors should check Markdown links and relevant content before requesting review; the maintainer can inspect the Pages run after merge. No separate documentation lint or link-check workflow is currently defined.

### 5.5 Release

`.github/workflows/release.yaml` calls the reusable build workflow for a version tag, then attests the produced release files and creates a GitHub Release. The workflow run, release assets and attestations are useful verification and provenance records. An attestation establishes provenance claims about the artifacts; it does not establish that the source or requirements are correct.

## 6. Review and static analysis

Reviewers should check:

- The implementation matches the issue and its acceptance criteria.
- The change is limited to the intended scope and remains understandable.
- The source compiles and the relevant test cases are exercised.
- Tests fail when their expected behavior is deliberately violated, where practical.
- Workflow permissions, triggers, untrusted inputs and third-party actions are appropriate.
- Documentation and changelog entries are updated where needed.
- No secrets, generated binaries or unrelated files are introduced.

CodeQL and dependency review provide additional automated analysis. Findings must be investigated and either fixed or explicitly assessed with a reason; a green workflow alone is not a substitute for considering the changed code.

## 7. Defect handling and regression

Record a defect as a GitHub issue with steps to reproduce, observed behavior, expected behavior and relevant logs or workflow links. Label and prioritize it as appropriate.

A correction should include a focused change and a regression check that would detect the original failure. Link the pull request to the issue and confirm the applicable build, test and analysis jobs have completed. If the defect affects a released version, document the affected version and create a new corrective release rather than silently changing the existing release.

## 8. Verification records and traceability

The project does not currently maintain a separate formal verification database or signed test report. Verification records are held in:

- Pull-request descriptions, reviews and comments.
- GitHub Actions runs, job logs, artifacts and summaries.
- CodeQL code-scanning results and dependency-review results.
- Git commits and issue-to-pull-request references.
- Release records, release assets and provenance attestations.
- Documentation build and deployment history.

For a change, retain a useful traceability path from the issue (if one exists) to the pull request, review, workflow runs and merge commit. For a release, also identify the tag and release workflow run.

## 9. Completion and release criteria

A change is ready to merge when:

- Its purpose and acceptance criteria are clear.
- The relevant review is complete and outstanding comments are resolved.
- Required repository checks pass; any failure or skipped check is understood and documented.
- Functional tests relevant to the change pass.
- Documentation and changelog updates are included where appropriate.

A release is ready when the release tag points to the intended reviewed commit, the release workflow completes successfully, expected assets are present, and release notes are reviewed. The maintainer remains responsible for deciding whether to publish or promote a release.

The exact checks required by GitHub before merge depend on the repository's current rulesets and branch protection settings. This plan does not assume that a workflow is a required status check unless that setting has been verified.

## 10. Plan maintenance

Review this plan when the program behavior, tests, build matrix, analysis configuration, Pages workflow or release process changes. Keep it aligned with the [SDP](software-development-plan.md) and [SCMP](software-configuration-management-plan.md).
