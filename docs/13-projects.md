# 13. GitHub Projects

GitHub Projects is GitHub's planning layer. It brings issues, pull requests and draft issues
together in a project that can be shown as a table, board or roadmap. A project can span
repositories and can be owned by a personal account or an organization.

Projects is deliberately flexible: it does not impose a Scrum or Kanban process. You define
the fields, views and automation that make sense for your team. The project stores planning
metadata; the issue or pull request remains the place for discussion, code links, review and
the actual work.

Official overview: [Planning and tracking with Projects](https://docs.github.com/en/issues/planning-and-tracking-with-projects).

## Projects, milestones and issue lists

These features solve related but different problems:

| Feature | Scope and purpose | Example |
| --- | --- | --- |
| Repository issue list | Find and manage issues in one repository, using filters, labels, assignees and saved views | Open bugs assigned to me |
| Milestone | Group issues and pull requests in one repository around a target or release; shows completion progress | `v1.3.0` |
| Project | Plan and report work across repositories and teams, with custom fields, multiple views, charts and automation | Product roadmap or engineering backlog |

A milestone is not a project iteration, and a project does not replace issues. Use an issue for
a unit of work, a milestone for a repository-level target, and a project when you need a
cross-repository view or additional planning metadata. The same issue can belong to a milestone
and to several projects.

## Create a project

You can create a project from your personal account or an organization:

1. Open **Projects** from your profile or organization, or use
   [github.com/new/project](https://github.com/new/project).
2. Choose **New project** and select a starting layout or template.
3. Give it a meaningful name and description.
4. Choose the owner: your user account or an organization where you have permission.
5. Add issues and pull requests from one or more repositories, or create draft issues for ideas
   that are not ready to become repository issues.

Personal projects are useful for individual planning. Organization projects are better for
shared team or portfolio planning: organization owners can manage organization-wide access,
and teams can be granted project access. Project ownership is separate from repository
ownership; adding an issue does not grant someone access to its repository.

A project can be public or private. Public visibility makes the project itself visible to
everyone, but it does not make private repository content public. A viewer still needs
permission to see an item in its source repository. Check both project permissions and
repository permissions before sharing a project.

See [creating a project](https://docs.github.com/en/issues/planning-and-tracking-with-projects/creating-projects/creating-a-project),
[project visibility](https://docs.github.com/en/issues/planning-and-tracking-with-projects/managing-your-project/managing-visibility-of-your-projects)
and [project access](https://docs.github.com/en/issues/planning-and-tracking-with-projects/managing-your-project/managing-access-to-your-projects).

## Views and layouts

A project can contain multiple saved views over the same set of items. A view changes how
you look at the work; it does not create a separate copy of the issues.

| Layout | Best for | Typical configuration |
| --- | --- | --- |
| Table | Backlog grooming, triage and detailed planning | Group by Status or Area; sort by Priority or date; hide fields not needed |
| Board | Flow and work-in-progress | Columns based on the Status single-select field |
| Roadmap | Longer-range planning and dependencies in time | Start date and target date, or iteration fields; show milestones as markers |

To add a view, use the **+** beside the view tabs. Open the view menu to rename it, change
layout, configure visible fields, sort, group and filter, then save the changes. Views can
have their own filters and layout while sharing the same project items.

Examples of useful filters:

```text
is:open
is:issue label:bug
assignee:@me
status:"In progress"
priority:High
iteration:@current
```

Filter syntax is context-sensitive: use the field names and values that exist in your project.
Use quotes when a value contains spaces. Filters, grouping and sorting help create focused
views without moving or duplicating the underlying work.

For details, see [changing a view's layout](https://docs.github.com/en/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/changing-the-layout-of-a-view)
and [filtering projects](https://docs.github.com/en/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/filtering-projects).

## Fields: the project schema

Fields are the columns that describe and organize project items. GitHub provides built-in
metadata and custom project fields. A project can have up to 50 fields in total, including
system and issue fields, so keep the schema small and purposeful.

### Built-in fields

Common built-in fields include:

- **Status** — workflow state, commonly Todo, In progress and Done.
- **Assignees** — people responsible for an issue or pull request.
- **Labels** — repository labels attached to the item.
- **Milestone** — the repository milestone associated with the issue or pull request.
- **Repository** — the source repository.
- **Title**, **Reviewers**, **Linked pull requests**, and other GitHub metadata, depending
  on the item and view.
- **Parent issue** and **Sub-issue progress** — expose native issue hierarchy when enabled.

Built-in fields reflect the underlying GitHub item where applicable. For example, changing an
issue's assignee or label updates the issue, not just a private copy of project metadata.

### Custom project fields

The standard custom field types are:

| Type | Example | Use |
| --- | --- | --- |
| Single select | Priority: Critical, High, Normal, Low | A controlled vocabulary |
| Text | Component: Navigation | Short free-form metadata |
| Number | Estimate: 5 | Numeric values |
| Date | Target date: 2027-03-31 | Planning dates |
| Iteration | Sprint 4 | Timeboxed planning periods |

A single-select field can have up to 50 options. Use descriptions and colors to make options
understandable. A custom single-select field is not a multi-select field: an item has one
selected option. People, repository, assignees, labels and milestones are represented by
built-in fields rather than arbitrary custom field types. If you need a people assignment,
use Assignees; if you need repository ownership, use Repository.

There are also **issue fields**, configured at the user or organization level and attached to
issues. Unlike project fields, issue fields belong to the issue and can be reused across
projects. Issue fields only apply to issues owned by that same user or organization; they do
not populate for pull requests, draft issues or issues from another owner. Avoid tracking the
same concept twice (for example, two independent Priority fields). Decide whether the value
belongs to the issue or only to a particular planning context.

See [understanding project fields](https://docs.github.com/en/issues/planning-and-tracking-with-projects/understanding-fields/about-fields)
and [issue fields](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/managing-issue-fields).

## A reproducible schema for this tutorial

Use this compact schema when creating a practice project called **GitHub Tutorial**:

| Field | Type / values | Purpose |
| --- | --- | --- |
| Status | Single select: Todo, In progress, In review, Done | Work state and board columns |
| Priority | Single select: Critical, High, Normal, Low | Triage |
| Area | Single select: Plan, Code, Build, Test, Release, Deploy, Operate, Monitor | DevOps stage |
| Start date | Date | Roadmap start |
| Target date | Date | Roadmap finish |
| Iteration | Iteration | Optional sprint planning |
| Assignees | Built-in | Person doing the work |
| Labels | Built-in | Repository classification |
| Repository | Built-in | Source of the work |
| Milestone | Built-in | Repository release target |

The first three custom fields are enough to begin. Add dates and iterations only when the team
will maintain them. Add the built-in fields to the table as visible columns when they are useful.

### Set up three views

1. **Backlog** — Table layout, group by Status, show Title, Status, Priority, Area, Assignees,
   Repository and Milestone. Sort by Priority.
2. **Board** — Board layout, columns based on Status. Show Priority and Assignees on cards.
3. **Roadmap** — Roadmap layout, set Start date and Target date as the date fields. Optionally
   show iterations and milestone markers.

Create the project, add these fields from the rightmost table column's **Add field** menu,
then create and configure each view. Add existing tutorial issues and pull requests with
**Add item**. For an idea that has not been accepted as repository work, add a draft issue;
convert it to a real issue when it is ready to be tracked in a repository.

### Try it in this repository

Use the repository's existing issues as project items. For example, add issues from the
Plan and Code chapters, set their Area and Priority, and include the pull requests that
implement them. The repository's milestone `v1.3.0` remains a release grouping; the Project
is the cross-cutting view of the work. The project itself is created in the GitHub UI because
project ownership, access and view configuration are account-level settings.

## Issue hierarchy and cross-project planning

Use **sub-issues** to decompose a larger issue into smaller deliverables. The parent-child
relationship is part of the issue data, not merely a text link. In a project, add the
**Parent issue** and **Sub-issue progress** fields to show the hierarchy and completion
progress. You can group a table by Parent issue or filter for the children of a particular
parent.

A project can include items from multiple repositories and can itself be related to teams
and repositories. The same issue can be present in more than one project, with project-specific
field values in each. Avoid creating duplicate issues just to show work in another view.

Projects do not provide a general-purpose dependency graph. Use issue relationships and
clear links for dependencies, and do not assume that parent-child hierarchy means one item
blocks another. Cross-project visibility also does not bypass the access rules of the source
repository.

See [parent issue and sub-issue progress fields](https://docs.github.com/en/issues/planning-and-tracking-with-projects/understanding-fields/about-parent-issue-and-sub-issue-progress-fields).

## Iterations, dates and milestones

An iteration field represents repeating timeboxes, such as weekly or two-week sprints. When
you create it, choose a start date and duration; you can add future iterations and breaks.
An item can be assigned to an iteration, and views can filter or group by the iteration.
Iterations are project planning metadata; they do not automatically create repository
milestones or enforce a Scrum process.

Use date fields for a roadmap's start and target dates. Roadmap views can display work across
a configurable timespan and show vertical markers for iterations, milestones and dates.
Keep the distinction clear:

- **Iteration** answers: in which timebox are we planning this work?
- **Milestone** answers: which repository target or release contains this issue?
- **Target date** answers: when do we currently expect this item to finish?

Avoid maintaining the same date independently in several places. A roadmap is only as useful
as the dates and iteration assignments people keep current.

See [iteration fields](https://docs.github.com/en/issues/planning-and-tracking-with-projects/understanding-fields/about-iteration-fields)
and [customizing a roadmap](https://docs.github.com/en/issues/planning-and-tracking-with-projects/customizing-views-in-your-project/customizing-the-roadmap-layout).

## Built-in workflows and automation

Open the project menu and choose **Workflows**. Built-in workflows update project fields or
manage project items when an event occurs. Review the trigger, action and filter before
enabling each workflow.

| Workflow | Trigger | Effect and important limitation |
| --- | --- | --- |
| Item added to project | An issue or pull request is added | Can set Status to Todo (or another selected option). |
| Item reopened | An issue is reopened | Can set Status to an active option. |
| Item closed | An issue is closed | Common default: set Status to Done; closing as not planned can map to a matching option when issue-status sync applies. |
| Pull request merged | A project pull request is merged | Common default: set Status to Done. |
| Pull request linked to issue | A pull request is linked to an issue | Can update the issue's Status, depending on configuration. |
| Auto-add to project | An item is created or updated and matches the configured repository and filter | Adds matching items; it does not backfill all existing matching items when first enabled. |
| Auto-archive items | An item meets the configured archive filter | Archives it from active views while retaining its project field data; items can be restored. |

Some workflows are enabled by default when a project is created. Check the actual settings:
defaults and available options can evolve. Auto-add and auto-archive use restricted filter
qualifiers, not the full project search language. Auto-add supports qualifiers such as
`is`, `label`, `reason`, `assignee` and `no`; auto-archive supports `is`, `reason`
and `updated`. Auto-add workflow counts are plan-limited. Auto-archive has a project item
limit of 50,000 across active and archived items.

### Example: automatically add labelled issues

1. Open **Workflows → Auto-add to project → Edit**.
2. Select this repository.
3. Enter the filter `is:issue label:project`.
4. Save and enable the workflow.
5. Create or update an issue with the `project` label and verify that it is added.

This workflow only catches items created or updated after it is enabled; it does not import
the existing backlog. Add existing items manually or use a one-time migration.

### Example: set new items to Todo

1. Open **Workflows → Item added to project → Edit**.
2. Select issues and pull requests as the item types.
3. Configure the Status field to Todo.
4. Save and enable the workflow.
5. Add an issue and verify its Status.

Be deliberate with **issue status sync**. When enabled, moving a project item to a Status option
with a matching issue status can close or reopen the issue. This is more than changing a
project-only field. If you want project workflow states such as In review without changing
issue open/closed state, keep the semantics clear and review the sync setting. Built-in
workflows can still run when sync is off.

For the full list and setup instructions, see [built-in automations](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/using-the-built-in-automations),
[auto-add](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/adding-items-automatically)
and [auto-archive](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/archiving-items-automatically).

## Charts, insights and reporting

Open **Insights** to view the default chart or create a chart. You can choose filters, chart
type, grouping and axes to answer questions such as:

- How many open items are in each Status?
- How is work distributed by Priority or Area?
- How many items are assigned to each person?
- How much work is assigned to each upcoming iteration?

Projects supports current charts and historical charts. Current charts describe the items
that are currently in the project; historical charts show changes over time. Archived and
deleted items are not included in insights. Charts use the fields and items available to the
project, so missing or stale field values produce misleading reports.

Do not treat a count of issues as engineering capacity, velocity or a delivery forecast.
Estimates are not normalized effort, work varies in complexity, and GitHub's charts do not
automatically account for team availability, interruptions, dependencies or risk. If you
calculate throughput or cycle time, define the measurement and time window explicitly and
validate the data before using it for commitments.

See [Insights for Projects](https://docs.github.com/en/issues/planning-and-tracking-with-projects/viewing-insights-from-your-project/about-insights-for-projects).

## Templates, copying and access

You can copy a project to reuse its views, custom fields, draft issues and their field values,
configured workflows (but not auto-add workflows), and insights. The copy does not include
the original project's items, collaborators, or team and repository links. Organization
admins can mark projects as templates so members can start from a standard configuration.
Templates can help standardize field names and workflow behavior across teams.

Project permissions are separate from repository permissions. Organization projects support
base permissions and access for teams and individuals; user projects support individual
collaborators. A person may be able to view a project but still be unable to open an item
because they lack access to its source repository. Review visibility and access before
sharing a roadmap externally.

See [copying a project](https://docs.github.com/en/issues/planning-and-tracking-with-projects/creating-projects/copying-an-existing-project),
[organization templates](https://docs.github.com/en/issues/planning-and-tracking-with-projects/managing-your-project/managing-project-templates-in-your-organization)
and [managing project access](https://docs.github.com/en/issues/planning-and-tracking-with-projects/managing-your-project/managing-access-to-your-projects).

## Automate Projects with GraphQL and GitHub Actions

Projects (the current Projects experience, often called Projects v2) is managed through the
GitHub GraphQL API. The REST API supports some project-related operations for classic Projects,
but it is not the API for managing modern Projects v2 fields, views and items. Use GraphQL
for project queries and mutations.

The GitHub CLI can send GraphQL requests with `gh api graphql`. First, find your project
number from its URL and query the project and its fields:

```bash
gh api graphql -f query='
  query($login: String!, $number: Int!) {
    user(login: $login) {
      projectV2(number: $number) {
        id
        title
        fields(first: 50) {
          nodes {
            ... on ProjectV2FieldCommon { id name }
            ... on ProjectV2IterationField {
              id name
              configuration { startDay duration }
            }
          }
        }
      }
    }
  }' -F login=YOUR_USER -F number=1
```

For an organization-owned project, replace `user(login: ...)` with
`organization(login: ...)`. The project node ID and field IDs are needed for mutations.
Do not hard-code IDs from examples; query them from the target project.

A typical automation flow is:

1. Query the project and its fields.
2. Find or create an item for an issue or pull request.
3. Read the item's node ID and the target field/option IDs.
4. Call a mutation such as `updateProjectV2ItemFieldValue`.
5. Check the mutation response and query the item again to verify the change.

Example: set a single-select field value after you have obtained the IDs:

```bash
gh api graphql -f query='
  mutation($project: ID!, $item: ID!, $field: ID!, $option: String!) {
    updateProjectV2ItemFieldValue(input: {
      projectId: $project
      itemId: $item
      fieldId: $field
      value: { singleSelectOptionId: $option }
    }) {
      projectV2Item { id }
    }
  }' \
  -F project=PROJECT_NODE_ID \
  -F item=ITEM_NODE_ID \
  -F field=FIELD_NODE_ID \
  -F option=OPTION_NODE_ID
```

For command-line queries, authenticate with `gh auth login --scopes "read:project"`;
for mutations, use `gh auth login --scopes "project"`. The classic PAT scopes are
`read:project` for read-only access and `project` for reads and writes.

In GitHub Actions, the default `GITHUB_TOKEN` is repository-scoped and cannot access
Projects v2. For an organization-owned project, GitHub recommends a GitHub App installation
token with read/write access to organization Projects (plus the required repository
permissions for the workflow's issue or pull-request operations). For a user-owned project,
a classic PAT with `project` and `repo` scopes is the documented option; store it as a
secret. Do not assume that adding `projects: write` to `permissions:` makes
`GITHUB_TOKEN` able to update a Projects v2 board. The token owner's access and
organization policy still apply. Use the least privilege needed and keep credentials out
of logs.

Important API distinctions:

- Project fields such as Status, Priority and Iteration are project-item values.
- Assignees, labels, milestones and repository are properties of the issue or pull request.
  They cannot be changed with `updateProjectV2ItemFieldValue`; use issue/pull-request
  mutations such as `addAssigneesToAssignable`, `addLabelsToLabelable` or `updateIssue`.
- REST endpoints for classic Projects do not provide equivalent coverage for Projects v2.
- GraphQL schema and permissions can evolve; check the current API reference and handle
  pagination, rate limits, partial results and mutation errors in automation.

See [using the API to manage Projects](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/using-the-api-to-manage-projects)
and [automating Projects with Actions](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/automating-projects-using-actions).

## Exercises

1. Create a personal or organization project named **GitHub Tutorial**.
2. Add the Status, Priority and Area fields from the schema above.
3. Add several issues from this repository and at least one pull request.
4. Create Backlog (table), Board and Roadmap views.
5. Add a parent issue and sub-issues, then display Parent issue and Sub-issue progress.
6. Configure Item added to project to set Status to Todo.
7. Configure Auto-add to project for issues labelled `project`, then create a new labelled issue.
8. Create an Insights chart grouped by Area or Status.
9. Copy the project and compare what is and is not included.
10. Use `gh api graphql` to query the project fields.

## Further reading

- [GitHub Projects documentation](https://docs.github.com/en/issues/planning-and-tracking-with-projects)
- [Projects quickstart](https://docs.github.com/en/issues/planning-and-tracking-with-projects/learning-about-projects/quickstart-for-projects)
- [Projects best practices](https://docs.github.com/en/issues/planning-and-tracking-with-projects/learning-about-projects/best-practices-for-projects)
- [GitHub GraphQL API: Projects](https://docs.github.com/en/graphql/reference/objects#projectv2)
