# Software Development Plan (SDP)

## 1. Purpose

This plan describes how the example software in this repository is developed, changed, reviewed and delivered. It is intended to make the repository's working practices understandable and repeatable for contributors to the GitHub DevOps Tutorial.

The plan applies to the example program, its tests, build and release automation, and supporting documentation. It is proportionate to a small demonstration project maintained in a public GitHub repository.

## 2. Scope and project context

The repository has two related outputs:

1. A small C++ example used to demonstrate source control, builds, tests, releases and related GitHub features.
2. A documentation website that explains GitHub capabilities and points to working examples in the repository.

The example software is deliberately simple. The current program is `src/hello.cpp`; it writes the literal text `Hello World!` to standard output and returns zero. It uses the C++ standard library and has no project-specific third-party runtime dependency.

This plan does not define a production avionics development process. The repository is a tutorial and mock-up. No certification, safety, security assurance, or regulatory compliance claim is made by following this plan.

### 2.1 In scope

- `src/hello.cpp` and the executable built from it.
- `tests/test.sh`, which checks the program's output.
- Build and test workflows and the composite build action under `.github/`.
- Documentation under `docs/`, including these plans.
- Repository-level contribution, review and release practices.

### 2.2 Out of scope

- Production deployment of the example as a service.
- Hardware, embedded targets or real-time behavior.
- Formal safety assessment, certification evidence or independent certification authority.
- A formal requirements-management, risk-management or quality-management system.

## 3. Lifecycle and development approach

Development is iterative and change-driven. Work is normally initiated by an issue, implemented on a short-lived branch, reviewed through a pull request, and integrated into `main`.

The normal flow is:

1. **Plan:** describe the change, expected outcome and acceptance criteria in an issue. Use labels and a milestone or Project where useful.
2. **Implement:** create a branch, make a focused change, and commit related source, tests and documentation.
3. **Verify:** run the relevant local checks and the GitHub Actions checks triggered by the pull request.
4. **Review:** have the change reviewed; address comments and update the pull request.
5. **Integrate:** merge the approved pull request. The repository contribution guide specifies squash merging.
6. **Deliver:** documentation changes on `main` trigger the Pages workflow. Version tags trigger the release workflow.

Small changes may use a lightweight version of this sequence, but changes should remain traceable to an issue or a clearly explained pull request.

## 4. Software structure and development environment

### 4.1 Relevant repository items

| Item | Purpose |
| --- | --- |
| `src/hello.cpp` | C++ Hello World program |
| `tests/test.sh` | Checks the executable's standard output |
| `.github/actions/build-hello/action.yml` | Composite action that compiles and tests the example |
| `.github/workflows/build.yaml` | Push-triggered Windows and Ubuntu build/test matrix |
| `.github/workflows/reusable-build.yaml` | Reusable Ubuntu and Windows build/test workflow |
| `.github/workflows/pull-request.yaml` | Pull-request build and dependency-review jobs |
| `.github/workflows/codeql.yaml` | CodeQL analysis for C/C++ and GitHub Actions |
| `.github/workflows/release.yaml` | Tag-triggered build, provenance attestation and GitHub Release |
| `.github/workflows/pages.yaml` | Builds and deploys the documentation site |
| `docs/` | Tutorial chapters and project plans |

The table identifies the main development and verification elements, not every file in the repository.

### 4.2 Tools

The program is built with `g++` on GitHub-hosted Windows and Ubuntu runners. A contributor needs Git and a C++ compiler compatible with the source. Bash is used by the test script and composite action; the Windows workflow uses a Bash shell for its test step.

The documentation site is built with Jekyll through GitHub Pages Actions. GitHub Actions supplies the hosted execution environment; the repository does not currently define a pinned local toolchain or a separate package/dependency lock file for the C++ example.

A local build and test can be performed from the repository root:

```bash
g++ src/hello.cpp -o hello
bash tests/test.sh ./hello
```

On Windows, use a compatible compiler and executable suffix as appropriate, or use the repository's hosted workflow as the reference environment.

## 5. Roles and responsibilities

The project is small, so one person may perform several roles. Responsibilities are:

| Role | Responsibility |
| --- | --- |
| Maintainer | Sets project direction, prioritizes issues, maintains repository settings and decides when changes are ready to merge or release |
| Contributor / developer | Understands the issue, implements the change, updates tests and documentation, and responds to review |
| Reviewer | Checks that the change meets its intent, is understandable, and has appropriate verification |
| Automation | Runs the checks defined in GitHub Actions and records their results |

The repository's `.github/CODEOWNERS` file requests the repository owner for review of changes, including all files and the documentation. GitHub permissions, branch protection and required-review settings are hosted configuration and must be checked in **Settings**; the presence of a CODEOWNERS file alone does not prove that a review is technically required.

## 6. Development practices

### 6.1 Source code

- Keep the example intentionally small and readable.
- Prefer standard C++ facilities and avoid adding dependencies without a clear tutorial benefit.
- Keep compiler output and test behavior deterministic.
- Make changes focused and explain non-obvious decisions in code comments or documentation.
- Do not commit generated executables or temporary build output.

### 6.2 Documentation

Documentation is maintained as source alongside the code. Update the relevant tutorial chapter when a repository example, workflow or user-visible behavior changes. Use relative links for links between documentation files and check that they resolve.

The three plans in `docs/plan/` are maintained with the same review process as other documentation. When a workflow changes, update the plan's description of implemented behavior rather than leaving a proposed process presented as if it were already active.

### 6.3 Change review

Pull requests should state what changed, how it was tested and which issue they address. The repository pull-request template includes a change summary, test description and checklist. The contributor guide says all checks must pass, a code owner reviews the change, and changes are squash-merged.

Reviewers should consider correctness, clarity, scope, test adequacy, security implications of workflow changes, and whether documentation and the changelog need updates.

## 7. Build, test and analysis automation

The current automation includes:

- `build.yaml`: builds on pushes using Windows and Ubuntu matrix jobs, uploads the executables as short-retention workflow artifacts, then downloads and runs them.
- `pull-request.yaml`: calls the reusable build workflow and runs dependency review.
- `reusable-build.yaml` and `.github/actions/build-hello/action.yml`: compile `src/hello.cpp` and invoke `tests/test.sh` on Ubuntu and Windows.
- `codeql.yaml`: analyzes C/C++ and GitHub Actions; the C/C++ analysis uses a manual build.
- `release.yaml`: builds and tests for a version tag, attests the resulting release files, and creates a GitHub Release.
- `pages.yaml`: builds the Jekyll site from `docs/` and deploys it to GitHub Pages.

The exact triggers, permissions, action versions and runner images are defined by the workflow files. The list above is a summary; consult those files for the current configuration.

## 8. Development outputs

Typical outputs are:

- Updated source, tests, scripts or workflow files committed to Git.
- A pull request with discussion, review and automated-check results.
- Updated documentation and, where appropriate, a changelog entry.
- Workflow artifacts used to pass executables between jobs.
- A GitHub Pages deployment for documentation changes merged to `main`.
- A version tag and GitHub Release with built executables and provenance attestations when a release is created.

The source and its history remain in Git. Workflow artifacts are temporary job outputs, whereas release assets are associated with a versioned release. Configuration identification and retention are described in the [SCMP](software-configuration-management-plan.md); verification records and acceptance criteria are described in the [SVP](software-verification-plan.md).

## 9. Plan maintenance

The maintainer reviews this plan when the example's structure, toolchain, development workflow, roles or delivery mechanism changes. The plan itself is configuration-controlled documentation and changes through a pull request.
