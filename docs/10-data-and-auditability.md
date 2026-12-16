# 10. Data, insights and auditability

GitHub records a lot about what happens in your repositories. This chapter shows **where to find it**,
**who can see it**, **how long it is kept** and **how to get it out** for your own reports.

## Two kinds of data

| | Repository Insights | Audit log |
| --- | --- | --- |
| **Question it answers** | What is happening in this project? | Who changed which settings or access, and when? |
| **Scope** | One repository | An organization (or an enterprise) |
| **Who sees it** | Anyone who can see the repository, for most graphs | Organization owners only |
| **Where** | Repository → **Insights** | Organization → **Settings → Audit log** |
| **Personal accounts** | Yes | No, there is no organization audit log for a personal account |
| **Retention** | Depends on the graph (see below) | Events from the last 180 days |

Insights is about *activity and delivery*. The audit log is about *governance*. Do not use one to answer
the other's questions.

## Repository Insights

Open **Insights** above the file list.

| Graph | Shows |
| --- | --- |
| **Pulse** | Open and merged pull requests, open and closed issues, and the top 15 committers to the default branch. Pick the period (the default is seven days). |
| **Contributors** | Commits per person over time |
| **Community** | Which community files are present: README, code of conduct, contributing, licence, templates |
| **Traffic** | Views, clones, popular files and where visitors come from. The traffic API returns the last 14 days, so save the numbers if you want a longer history. |
| **Commits, Code frequency** | Activity over time |
| **Dependency graph** | What the repository depends on, and what depends on it |
| **Network, Forks** | How the repository and its forks relate |

**Plan caveats.** On GitHub Free, Pulse, Contributors, Traffic, Commits, Code frequency and Network are only
available for **public** repositories. With GitHub Pro, Team and Enterprise Cloud every graph is available
for public and private repositories. Some contributor, commit and code frequency graphs are not available
for repositories with 10,000 commits or more.

## Actions: run history and usage

- **Actions tab:** every run with status, duration, logs and artifacts. Filter by workflow, branch, actor or status.
- **Job summary:** a Markdown page at the bottom of a run, written to `$GITHUB_STEP_SUMMARY`. `manual.yaml` and
  `report.yaml` both use it.
- **API:** `GET /repos/{owner}/{repo}/actions/runs`, used in the example below.
- **Organization level:** organizations can view Actions metrics and usage across repositories.
  See [Actions metrics](https://docs.github.com/en/actions/concepts/metrics).

Remember that run logs and artifacts are deleted after a retention period. This repository sets
`retention-days: 1` on its build artifacts to keep storage small.

## Security dashboards

- **Security tab (repository):** code scanning alerts (CodeQL), Dependabot alerts and secret scanning alerts.
- **Dependency graph and SBOM:** what you depend on, exportable as a software bill of materials.
- **Security overview (organization):** the same alerts across all repositories, with coverage and trends.

What you see depends on which features are enabled and on your plan. Some are free for public repositories
and paid for private ones. See [chapter 5](05-operate.md) for how this repository uses them.

## Project charts and reporting

**Insights** inside a GitHub Project builds charts from the project's fields: for example items per status,
or work per iteration. You can save several charts and filter them. A project's data can also be exported
and read through the API. See [chapter 1](01-plan.md) for Projects.

## The audit log

For organizations. Only **owners** can open it: **Organization → Settings → Audit log**.

- **Retention:** events from the last **180 days**. The page shows the last three months by default; use a
  `created:` range to look further back.
- **Search qualifiers:** `action:`, `actor:`, `user:`, `repo:`, `operation:` and `created:`, for example
  `action:team.create created:>=2026-11-01`. Free text search is not supported.
- **Export:** the **Export** menu downloads JSON or CSV. Filter first: an export is limited to
  100 MB compressed or 10 minutes of processing.
- **API:** `GET /orgs/{org}/audit-log` is available for organizations on **GitHub Enterprise Cloud**.
- **Enterprise audit log:** enterprises have their own, wider log with extra options such as streaming.
  See the enterprise administration docs.

Try the optional `--org` flag of the report script to see what your token is allowed to read.

## APIs for reporting

GitHub has a **REST API** and a **GraphQL API**. REST is simpler for reports like the one below; GraphQL can
fetch many related objects in one request. In a terminal, `gh api` handles authentication for you.

### Rate limits

| Caller | Primary limit per hour |
| --- | ---: |
| Not signed in | 60 (per IP address) |
| Personal access token or `gh auth login` | 5,000 |
| `GITHUB_TOKEN` in Actions | 1,000 per repository (15,000 on Enterprise Cloud) |
| GitHub App installation | At least 5,000, more for large installations |

There are also **secondary limits** that can trigger even when you have requests left: for example at most
100 concurrent requests, and generally 80 content-creating requests per minute. They can change without notice.

Every response has these headers: `x-ratelimit-limit`, `x-ratelimit-remaining`, `x-ratelimit-used`,
`x-ratelimit-reset` (a Unix timestamp) and `x-ratelimit-resource`. `GET /rate_limit` shows the same numbers
and does not count against your limit.

**When you hit a limit** you get HTTP `403` or `429`:

1. Primary limit (`x-ratelimit-remaining` is `0`): wait until `x-ratelimit-reset`.
2. Secondary limit: wait `retry-after` seconds if the header is present, otherwise at least one minute.
3. Still failing: wait longer each time (exponential backoff) and stop after a few tries.
4. Never keep sending requests while limited. Your integration may be blocked.

`scripts/report.sh` does exactly this. A permission error (also HTTP 403) is **not** retried.

### Pagination

Most list endpoints return at most 100 items per page (`per_page=100`). The `link` header points to the next
page. `gh api --paginate` follows it for you.

```bash
# Number of open issues (pull requests are also returned by this endpoint, so filter them out)
gh api --paginate 'repos/aviborg/github-tutorial/issues?state=open&per_page=100' \
  --jq '.[] | select(.pull_request == null) | .number' | wc -l

# Failed workflow runs in the last week
gh api --paginate 'repos/aviborg/github-tutorial/actions/runs?status=failure&per_page=100' \
  --jq '.workflow_runs[] | [.name, .created_at] | @tsv'

# How many requests are left
gh api rate_limit --jq '.resources.core'
```

## Webhooks

The APIs are for *asking*. **Webhooks** are for *being told*: GitHub sends an HTTP request to your server
whenever an event happens, such as `push`, `pull_request`, `issues` or `workflow_run`. Use them to stream
activity into your own analytics instead of polling.

- Add one under **Settings → Webhooks** (repository or organization).
- Check the `X-Hub-Signature-256` header against your secret before trusting a payload.
- **Recent deliveries** on the webhook page shows each request and response, and lets you redeliver.
- A webhook only reports what happens *after* you add it. To fill in history, use the API.
- Webhooks tell you about *events in your repositories*. They are not an audit log of administration changes.

## Retention, privacy, access and export

| Data | Who can see it | How long | How to get it out |
| --- | --- | --- | --- |
| Insights graphs | Depends on plan and visibility (above) | Varies, traffic is 14 days | API, or copy the numbers |
| Workflow runs, logs, artifacts | People with access to the repository | Configurable retention period | Download, or API |
| Audit log | Organization owners | 180 days | JSON or CSV export, API on Enterprise Cloud |
| Security alerts | People with the right role | While the alert exists | API, SBOM export |
| Projects | People with access to the project | Until deleted | Project export, API |
| Your account data | You | N/A | [Request an archive](https://docs.github.com/en/get-started/archiving-your-github-personal-account-and-public-repositories/requesting-an-archive-of-your-personal-accounts-data) |

**Privacy.** Reports contain usernames and sometimes email addresses or IP addresses (in audit logs, where an
owner may choose to show them). Treat exported data as personal data: store it only as long as you need it,
restrict who can read it, and do not publish it. Never put tokens in a report or a workflow log.

**Access.** Give a report only the token permissions it needs. In a workflow, set `permissions:` as in
`report.yaml`. A fine-grained personal access token with read-only access to one repository is enough for the script.

## Hands-on: a report from the command line

`scripts/report.sh` creates a Markdown report of open issues (by label), open pull requests and workflow runs
(per workflow: runs, failures, average duration).

```bash
gh auth login
scripts/report.sh aviborg/github-tutorial --days 14
```

You can also run it in GitHub: **Actions → Repository report → Run workflow**. The result appears in the job
summary. It also runs every Monday.

### What needs which access

| Data | Needed |
| --- | --- |
| Open issues, pull requests | Read access to the repository (public repositories: none) |
| Workflow runs | Read access to the repository, `actions: read` for a `GITHUB_TOKEN` |
| Traffic (views, clones) | Push access, not used by the script |
| Audit log (`--org`) | Organization owner, and GitHub Enterprise Cloud for the API |
| Cross-repository Actions metrics, security overview | Organization membership with the right role |

## Limits to remember

- A query for workflow runs returns at most 1,000 runs. Use a shorter `--days`, or several queries.
- The audit log goes back 180 days only. Export it regularly if you need more.
- Traffic data goes back 14 days only.
- Free plans do not show every graph for private repositories.
- Secondary rate limits are not published in detail and can change.
- The audit log, enterprise features and some dashboards cannot be tried in a personal repository.
  That is why this chapter explains them and the example only uses what a repository can provide.

## Further reading
- [Viewing activity and data for your repository](https://docs.github.com/en/repositories/viewing-activity-and-data-for-your-repository)
- [Reviewing the audit log for your organization](https://docs.github.com/en/organizations/keeping-your-organization-secure/managing-security-settings-for-your-organization/reviewing-the-audit-log-for-your-organization)
- [Rate limits for the REST API](https://docs.github.com/en/rest/using-the-rest-api/rate-limits-for-the-rest-api)
- [REST API](https://docs.github.com/en/rest)
