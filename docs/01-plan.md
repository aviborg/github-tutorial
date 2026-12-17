# 1. Plan

# Issues

Use an issue to describe work that needs an owner or a decision: a bug, feature, or task. Use a discussion
for an open-ended question, announcement, or idea that needs conversation. Use a project item to plan or
group work across issues and pull requests; a project can also hold a draft issue that is not yet a
repository issue. Use a pull request when you have code changes to review and merge. See
[Discussions](#discussions), [Projects](#projects), and [Pull requests](02-code.md#pull-requests).

## Create an issue

First search the repository's open and closed issues. This can prevent duplicates. On the repository page,
click **Issues → New issue**, then click **Get started** beside a form or **Open a blank issue**. Write a
clear title and enough detail for someone else to understand the problem or the finished result.

This repository's chooser and working examples are in
[`.github/ISSUE_TEMPLATE/config.yml`](../.github/ISSUE_TEMPLATE/config.yml),
[the bug report form](../.github/ISSUE_TEMPLATE/bug_report.yml), and
[the feature request form](../.github/ISSUE_TEMPLATE/feature_request.yml).

- **Issue types** classify work as a task, bug, feature, or another type. They are defined in the owner or
  organization's **Settings → Code, planning, and automation → Planning → Issue types**. An account
  owner or organization administrator manages these settings. GitHub includes Task, Bug, and Feature
  types by default and allows up to 25 types per account. The type can be set in the issue's **Type**
  field or the form's top-level `type` key. The example forms set `bug` and `feature`.
- **Labels** are repository tags such as `bug`, `enhancement`, or `good first issue`. This repository's
  labels are listed in [`.github/labels.yml`](../.github/labels.yml). A label in a form is only applied
  when that label exists in the repository.
- **YAML issue forms** collect structured answers with fields such as text areas, dropdowns, and checkboxes.
  Their required keys are `name`, `description`, and `body`; optional keys include `title`, `labels`,
  `assignees`, `type`, and `projects`. GitHub's docs currently mark issue forms as public preview, so
  details may change. The form schema is not the same as a Markdown issue template, which pre-fills a
  body of text. For example, the bug form in this repository uses:

  ```yaml
  name: Bug report
  description: Something does not work
  title: "[Bug]: "
  labels: [bug]
  type: bug
  body:
    - type: textarea
      id: what
      attributes:
        label: What happened?
      validations:
        required: true
  ```
- **Template chooser:** `.github/ISSUE_TEMPLATE/config.yml` controls whether blank issues are available
  and can link to help sites with `contact_links`. Here, `blank_issues_enabled: true` allows a blank
  issue as well as the forms. To edit templates in the browser, use **Settings → Features → Issues → Set up
  templates**. A maintainer can also edit the YAML files directly; changes appear after they reach the
  default branch. A template's default project requires the person submitting it to have write access to
  that project.

## Triage and organize work

Use the issue's right sidebar to set **Assignees**, **Labels**, **Milestone**, **Projects**, and **Type**.
Assignees show who is responsible; GitHub allows up to ten per issue. You need the right repository or
project access to change these fields. In organization repositories, people with triage access or higher
can manage issues; some actions, such as pinning an issue, require write access.

A milestone groups issues and pull requests for a release or goal, such as `v1.1.0`, and shows completion
progress. In the repository, create one from **Issues → Milestones**. Labels and milestones belong to a
repository; projects can collect work from multiple repositories.

### Split work and show dependencies

Use **sub-issues** when parts of a larger issue need their own owners, discussion, or status. On the parent
issue, click **Create sub-issue** below its description, or use the adjacent menu to add an existing issue.
People with triage access or higher can manage sub-issues. GitHub supports up to 100 sub-issues per parent
and eight levels of nesting. Parent and child issues can be in different repositories.

For a short checklist, write ordinary Markdown task-list items in the issue:

```markdown
- [ ] Check the current output
- [ ] Add a test
- [ ] Update the example
```

You can reference issues in a task list, and their checkboxes follow the issue state. Use sub-issues for
work that needs its own tracking. GitHub's older tasklist blocks are retired; do not confuse them with
these simple Markdown checkboxes.

Dependencies are different from parent/child relationships. In the issue's **Relationships** sidebar,
choose **Mark as blocked by** or **Mark as blocking** to show work order. People with triage access or
higher can set dependencies. GitHub documents this feature for Free, Pro, Team, and Enterprise Cloud
plans; availability may differ on other products.

## Projects

**Projects → New project** creates a table, board, or roadmap at the personal-account or organization
level. Add issues and pull requests from one or more repositories, then group and filter them by fields
such as status, assignee, or milestone. A project item can also be a draft issue when you are still
planning and do not need a repository issue yet. People need access to the project to add or edit items.
For project charts and reporting, see [chapter 10](10-data-and-auditability.md#project-charts-and-reporting).
For a complete walkthrough of fields, views, workflows, insights, templates, permissions, and automation,
see [chapter 13: GitHub Projects](13-projects.md).

## Discussions

Use Discussions for questions, answers, announcements, and ideas that do not yet need to be tracked as
work. An issue can be converted to a discussion by someone with triage access or higher. Enable
Discussions in **Settings → General → Features**. The
[Q&A form](../.github/DISCUSSION_TEMPLATE/q-a.yml) is an example of a discussion template.

## Continue work in a pull request

Mention an issue as `#12` in a comment or description to create a reference. Use
`Closes #12`, `Fixes #12`, or `Resolves #12` in a pull request description to link the work and close the
issue when the pull request is merged into the repository's **default branch**. For an issue in another
repository, use `Closes owner/repository#12`. The closing keyword does not take effect when the pull
request targets a different branch. See [chapter 2](02-code.md#pull-requests) for creating and reviewing
pull requests.

## Keep conversations useful

- During triage, search for duplicates, ask for missing details, and use labels and assignees to make the
  next step clear. With write access, open an issue and click **Pin issue** in its right sidebar to keep
  it above the issue list. A repository can have up to three pinned issues.
- If an issue is a duplicate, comment `Duplicate of #12` to point to the original, or choose **Duplicate**
  beside **Close issue** and select the issue it duplicates. Closing an issue sets its status to **Done**,
  **Not planned**, or **Duplicate**. A duplicate timeline marker from a comment requires write access. See
  [closing an issue](https://docs.github.com/en/issues/tracking-your-work-with-issues/administering-issues/closing-an-issue)
  and [marking duplicates](https://docs.github.com/en/issues/tracking-your-work-with-issues/administering-issues/marking-issues-or-pull-requests-as-a-duplicate).
- To move an open issue, use **Transfer issue** in its sidebar. You need write access to both repositories.
  They must have the same owner or organization, and an issue from a private repository cannot be moved to
  a public repository. Comments and assignees move with the issue; labels and milestones are kept when
  their names match. The old URL redirects to the new issue.
- Use `owner/repository#12` to reference an issue in another repository. Organization Projects can bring
  issues from multiple repositories into one plan. A project is not a replacement for the issue itself.
- @mention a person or team when you need their attention. Add a reaction to acknowledge or respond
  quickly. Click **Subscribe** on an issue to follow it; you are also subscribed when you open or comment
  on an issue, are assigned, or are mentioned. You can unsubscribe from the issue or manage notifications
  in your [inbox](https://github.com/notifications).
- **Saved replies** reuse common comments across repositories. They belong to your personal account; find
  them under **Profile picture → Settings → Code, planning, and automation → Saved replies**. See
  [About saved replies](https://docs.github.com/en/get-started/writing-on-github/working-with-saved-replies/about-saved-replies).

For current limits and access requirements, check GitHub's documentation for
[issue types](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/managing-issue-types),
[sub-issues](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/adding-sub-issues),
[dependencies](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/creating-issue-dependencies),
and [issue transfers](https://docs.github.com/en/issues/tracking-your-work-with-issues/administering-issues/transferring-an-issue-to-another-repository).

## Wiki
Use the Wiki for free-form documentation in its own git repository: `<repository-url>.wiki.git`.

## Try it
1. In this repository, open **Issues → New issue → Feature request**. Create a small issue, then check
   that the form sets its `feature` type and `enhancement` label.
2. Set yourself as the assignee. Add a milestone and, if you have access to one, a project.
3. Use **Create sub-issue** to split the work into two smaller issues.
4. If you have access to a project, add the issue to table and board views. Add a Priority field and
   compare the project view with the repository's milestone.
5. Make a branch from the issue and open a pull request. Put `Closes #<issue-number>` in its description.
   Merge it into the default branch to close the issue automatically.

## Project lifecycle plans

The [project plans](plan/index.md) explain how the example is developed, how its files and releases are
controlled, and how changes are verified. See the [SDP](plan/software-development-plan.md),
[SCMP](plan/software-configuration-management-plan.md), and
[SVP](plan/software-verification-plan.md).
