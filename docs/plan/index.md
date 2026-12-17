# Software lifecycle plans

This directory contains three lightweight plans for the example software and the way it is maintained in this repository. Together they describe how work is developed, how repository contents are controlled, and how changes are verified.

These are project-level working documents for a small educational C++ project. They are not certification plans, do not claim compliance with an avionics standard, and are not intended to describe a production airborne system.

## The three plans

| Plan | Main question | Responsibility |
| --- | --- | --- |
| [Software Development Plan (SDP)](software-development-plan.md) | How is the example software developed and maintained? | Development activities, roles, methods and outputs |
| [Software Configuration Management Plan (SCMP)](software-configuration-management-plan.md) | How are the project's files and versions identified and controlled? | Configuration items, change control, baselines and status |
| [Software Verification Plan (SVP)](software-verification-plan.md) | How do we check that a change is correct? | Reviews, builds, tests, analysis and verification records |

## How they fit together

The SDP describes the development lifecycle and points to the SCMP for control of source, documentation and releases. The SVP describes the checks performed during that lifecycle. The SCMP identifies where the resulting records and baselines are kept.

A typical change follows this sequence:

1. Describe and track the work in a GitHub issue.
2. Implement the change on a branch and commit it to Git.
3. Open a pull request, link the issue, and request review.
4. Run the applicable automated checks and resolve findings.
5. Merge the reviewed change into `main`.
6. Publish updated documentation through GitHub Pages or create a versioned release when appropriate.

The plans describe the repository configuration observed when they were written. GitHub settings and hosted service behavior can change; repository files are the primary evidence for configuration that is stored as code.

## Project boundary and status

The example program is the small C++ application in `src/hello.cpp`. It writes `Hello World!` to standard output and returns success. The repository also contains a shell test script, GitHub Actions workflows, and a documentation site.

Each plan distinguishes between:

- **Implemented:** behavior or controls present in repository files and workflows.
- **Operational setting:** a GitHub-hosted setting or permission that must be checked in the repository UI.
- **Recommended practice:** a useful way of working that is not enforced automatically by the current repository configuration.

The plans are maintained as Markdown alongside the software. Changes to a plan follow the same issue, branch, pull-request and review workflow as other documentation changes.

## Maintenance

Review these plans when the source structure, build or test approach, GitHub workflows, release process, or repository governance changes. Keep the three plans consistent and update the [documentation index](../index.md) if the plan set or its location changes.
