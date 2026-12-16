# 5. Operate and monitor

## Security tab
- **Security policy:** `SECURITY.md`.
- **Code scanning:** CodeQL results from `codeql.yaml`.
- **Secret scanning and push protection:** blocks committed keys and tokens.
- **Security advisories:** discuss and publish vulnerabilities privately.
- **Private vulnerability reporting:** lets others report to you in private.

## Dependabot
`.github/dependabot.yml` opens pull requests when the actions used here get new versions.
Dependabot alerts and security updates are enabled in the settings.

## Insights
**Insights** shows Pulse, contributors, traffic, the dependency graph, forks and community standards.
See [chapter 10](10-data-and-auditability.md) for what each graph shows, how long data is kept, the audit log,
the APIs and a report script.

## Notifications
**Watch** a repository to follow it, **Star** it to bookmark it. Mention people with `@username`.

## Housekeeping
`stale.yaml` closes issues and pull requests after 90 + 14 days without activity.
