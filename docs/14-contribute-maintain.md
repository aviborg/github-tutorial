# 14. Contribute and maintain

Good collaboration makes it easy to start, safe to review, and clear who decides what. This chapter follows a
change from a first issue to a merged pull request, then looks at the maintainer settings that support it.
The repository's short instructions are in [`CONTRIBUTING.md`](../CONTRIBUTING.md).

## Follow a contribution from issue to merge

1. **Find a task.** Open **Issues → Labels** and look for `good first issue` or `help wanted`. Read the issue,
   search for duplicates, and ask a question in the issue or a
   [Discussion](01-plan.md#discussions) if the goal is unclear. An issue tracks work; a discussion is for
   questions or open-ended conversation.
2. **Choose a working copy.** If you do not have write access, use **Fork** to make your own copy. Otherwise,
   create a topic branch from the default branch. For example, run
   `git switch -c 12-contributor-guide`.
3. **Make and check a small change.** Follow the issue's acceptance criteria. For this project's C++ example,
   run `g++ src/hello.cpp -o hello && bash tests/test.sh ./hello`. For documentation, check that links point
   to files that exist and that the instructions match the working examples.
4. **Open a pull request.** Push your branch, choose the intended base repository and branch, and open a draft
   if the work is not ready for review. The form comes from
   [`.github/pull_request_template.md`](../.github/pull_request_template.md). Replace
   `Closes #<issue-number>` with the issue number when the pull request should close an issue.
5. **Respond to review.** Read comments, ask for clarification, and push updates. Reviewers can comment,
   approve, or request changes. Approval is not the same as a successful check: both may be required by the
   repository's branch rules.
6. **Merge and close the loop.** When checks and any required reviews pass, a maintainer merges the pull
   request. This repository asks contributors to use **Squash and merge**. A `Closes #<issue-number>` line
   closes the linked issue when the pull request is merged into the default branch.

## Audit the working examples

| File | What it demonstrates |
| --- | --- |
| [`CONTRIBUTING.md`](../CONTRIBUTING.md) | The expected workflow and review policy |
| [`.github/CODEOWNERS`](../.github/CODEOWNERS) | Default and directory ownership |
| [`.github/rulesets/main.json`](../.github/rulesets/main.json) | A ruleset targeting the default branch |
| [Issue forms](01-plan.md#create-an-issue) | Bug reports and feature requests |
| [`.github/pull_request_template.md`](../.github/pull_request_template.md) | Issue reference, test notes, and contributor checklist |
| [`.github/DISCUSSION_TEMPLATE/q-a.yml`](../.github/DISCUSSION_TEMPLATE/q-a.yml) | A question-and-answer discussion prompt |

These are examples, not proof that the same settings are enabled on every fork. Rulesets and other settings
live in GitHub and must be checked in each repository.

## Assign ownership with CODEOWNERS

A `CODEOWNERS` file lists people or teams responsible for paths. This repository stores it at
`.github/CODEOWNERS`:

```text
*                   @aviborg
/.github/           @aviborg
/docs/              @aviborg
```

The `*` line is the default owner. The later lines name owners for the `.github/` and `docs/` directories.
For another project, a team can be written as `@organization/team-name`. Put multiple owners for one pattern
on the same line.

Patterns use most, but not all, of the `.gitignore` pattern syntax. Paths are case-sensitive. `!` negation
and `[ ]` character ranges do not work. Put general patterns first and specific patterns later: the last
matching pattern determines the owners for that path. The file must be on the pull request's base branch,
and each named person or team needs write access. GitHub uses the first `CODEOWNERS` file it finds in this
order: `.github/CODEOWNERS`, `CODEOWNERS` at the repository root, then `docs/CODEOWNERS`.

GitHub requests owners to review a ready-for-review pull request when changed files match their paths.
This request does not, by itself, block a merge. A ruleset or branch protection rule must require reviews,
and must enable code-owner review, to make an owner's approval mandatory. Protect the `CODEOWNERS` file
itself too; otherwise, a pull request could change who owns a path.

## Set branch and review rules

Open **Settings → Rules → Rulesets** to inspect or import this repository's example. The checked-in
`.github/rulesets/main.json` example is marked active and targets the default branch. It blocks branch
deletion and force pushes, requires changes to come through a pull request, and requires review
conversations to be resolved. Its review count is `0`; stale approvals are not dismissed; and code-owner
approval is not required. This is a useful distinction: the checked-in `CODEOWNERS` file requests a
reviewer, but the example ruleset does not require that review for a merge.

For a team that needs approval, a maintainer can set a minimum number of approving reviews. Other options
include dismissing stale approvals when new commits change the reviewed work, requiring code-owner approval,
and requiring approval from someone other than the latest pusher. Dismissing stale reviews prevents an old
approval from silently covering new changes. Choose settings that fit the team's risk and ability to review;
requiring more approvals can slow down a small project.

A separate **Require linear history** rule prevents merge commits on the protected branch. It works with
squash or rebase merging. A project can also choose one merge method in **Settings → General → Pull
Requests**. This repository asks for squash merging in `CONTRIBUTING.md`, but the ruleset does not itself
enforce that preference. See [repository settings](06-settings.md) and
[pull requests](02-code.md#pull-requests) for related steps.

## Agree on commits and signatures

Use short, clear commit messages that say what the change does, such as `Document review rules`. A team may
choose a convention such as Conventional Commits, but it should explain that choice in its contributing
guide. This repository asks for an imperative message and does not require a particular commit format.

A **DCO** (Developer Certificate of Origin) sign-off is a line such as
`Signed-off-by: Name <email>` added with `git commit -s`. It records the contributor's statement that they
have the right to submit the change under the project's terms. It is not the same as a cryptographic
signature, and a project should explain the agreement before requiring sign-offs. This repository does not
require DCO sign-offs.

A signed commit uses a signing key. GitHub shows a **Verified** label when it can verify a commit's
signature and associate it with an account. This verifies the signature, not the quality of the change, the
review, or a DCO agreement. A ruleset can require signed and verified commits, but this repository's
example does not. See GitHub's guides to
[signing commits](https://docs.github.com/en/authentication/managing-commit-signature-verification/signing-commits)
and [signature verification](https://docs.github.com/en/authentication/managing-commit-signature-verification/about-commit-signature-verification).

## Triage and welcome contributors

Maintainers keep the next step visible. Search for duplicates, ask for missing details, apply the labels in
[`.github/labels.yml`](../.github/labels.yml), and assign someone only when they have agreed to take the work.
Use **good first issue** for a small, well-scoped task with enough context for a newcomer. Use **help wanted**
when extra help is needed, and say what kind of help would be useful. Thank contributors, explain decisions,
and point to the next task when a change is not accepted. Maintainers set priorities, review and merge work
under the published policy, and moderate the community. Record important decisions in the related issue or
discussion so contributors can understand the reasoning. Follow the
[Code of Conduct](../CODE_OF_CONDUCT.md) when moderating.

Use the [issue forms](../.github/ISSUE_TEMPLATE/) to collect details and the pull request template to ask
about tests and documentation. Direct broad questions to [Discussions](01-plan.md#discussions); report
vulnerabilities using the process in [`SECURITY.md`](../SECURITY.md), not a public issue. Enable or review
these features in [repository settings](06-settings.md).

GitHub's **Insights** tab and **Insights → Community standards** can help maintainers spot missing
community files, contributor activity, and onboarding friction. On a profile, the contribution graph
summarizes qualifying activity. Open **Profile picture → Your profile → Contributions settings** to choose
whether to show private contributions without revealing private repository names. The graph is a useful
personal record, not a measure of a person's skill or the health of a project. Counts do not show whether
new contributors get timely, respectful answers. A team can also review time to first response, time to
first review, unanswered issues, and how often first-time contributors return. These measures may need
manual review; use trends to remove obstacles, not to rank people or set contribution quotas.

## Try it

1. Open **Issues → Labels** and find a small task marked `good first issue` or `help wanted`.
2. Read its description and check that the expected result is clear. Ask a question if it is not.
3. Make the change on a branch or in a fork, run the relevant checks, and open a draft pull request.
4. Fill in the template, link the issue, then mark the pull request ready for review.
5. Review the matching owner in `.github/CODEOWNERS` and compare the expected approval with the settings
   shown in `.github/rulesets/main.json`.
6. After review and checks, squash-merge the change and confirm the linked issue closes.

For more detail, see GitHub's guides to
[communities](https://docs.github.com/en/communities),
[code owners](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners),
[pull requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests),
and [rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets).
