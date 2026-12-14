# 6. Settings

These live in GitHub, not in files, so a maintainer has to set them.

## Checklist
- [ ] **General:** description, topics, website and social preview image
- [ ] **General → Features:** Issues, Discussions, Projects, Wiki
- [ ] **General → Pull Requests:** allow squash merging, auto-merge, delete head branches
- [ ] **General:** Template repository
- [ ] **Rules → Rulesets → New ruleset → Import:** `.github/rulesets/main.json`
- [ ] **Advanced Security:** private vulnerability reporting, Dependabot alerts, secret scanning, push protection
- [ ] **Pages:** Source = GitHub Actions
- [ ] **Actions → General:** default workflow permissions = read

## Secrets and variables
**Settings → Secrets and variables → Actions**. Use a *secret* for passwords and a *variable* for other values.

```yaml
env:
  TOKEN: ${{ secrets.MY_TOKEN }}
  GREETING: ${{ vars.GREETING }}
```

## Access
**Collaborators** invites people. Organisations also offer teams and fine-grained roles.

## Sponsorship and licence
- `.github/FUNDING.yml` adds a **Sponsor** button, for example `github: [your-username]`.
- A `LICENSE` file tells others what they may do. Without one, all rights are reserved.
  Use **Add file → Create new file → LICENSE → Choose a license template**.
