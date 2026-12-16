# 1. Plan

Planning starts with issues: describe the work, discuss it, assign ownership and track its progress.
GitHub adds labels and milestones at repository level, and Projects when you need flexible views
across issues, pull requests and repositories.

## Issues

An issue describes a bug, an idea or a task. Go to **Issues → New issue** to see the forms defined in
`.github/ISSUE_TEMPLATE/`.

- Assign people, and add labels and a milestone.
- Break large issues into **sub-issues**.
- `#12` links to an issue; `Closes #12` in a pull request closes it on merge.

## Labels and milestones

**Issues → Labels** and **Issues → Milestones**. A milestone groups issues towards a goal, such as
`v1.1.0`, and shows repository-level progress. It is not a cross-repository planning board.

## Projects

**Projects → New project** creates a planning space that can show issues, pull requests and draft
issues as a table, board or roadmap. Projects can span repositories and add custom fields, saved
views, charts and automation. Use a milestone for a repository target and a Project for a
cross-repository backlog, team plan or roadmap.

For a complete walkthrough—including a reusable field schema, table/board/roadmap views,
sub-issues, built-in workflows, insights, templates, permissions and GraphQL automation—see
[13. GitHub Projects](13-projects.md).

## Discussions

For questions and ideas that are not tasks. Enable under **Settings → General → Features**.
`.github/DISCUSSION_TEMPLATE/q-a.yml` adds a form to the Q&A category.

## Wiki

Free-form documentation in its own git repository: `<repository-url>.wiki.git`.

## Try it

1. Create the milestone `v1.1.0`.
2. Open a feature request and add it to the milestone.
3. Create a Project and add the issue to a table and board view.
4. Add a Priority field and compare the project view with the repository's milestone.