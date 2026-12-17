# 8. Tools

## GitHub CLI

Clone the tutorial repository:

```bash
gh auth login
gh repo clone aviborg/github-tutorial
cd github-tutorial
```

When working in your fork, set the fork as the local repository's default target:

```bash
gh repo set-default OWNER/REPOSITORY
gh issue create
gh pr create --fill
gh pr checks --watch
gh run list
gh release list
REPO=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
gh api "repos/$REPO"
```

Replace `OWNER/REPOSITORY` with your fork's owner and repository name. To inspect the original tutorial,
use `gh repo set-default aviborg/github-tutorial` instead.

## Keyboard shortcuts
| Key | Action |
| --- | --- |
| <kbd>?</kbd> | List shortcuts |
| <kbd>t</kbd> | Find a file |
| <kbd>.</kbd> | Open the web editor |
| <kbd>s</kbd> | Search |

## Search
`is:open is:issue label:bug`, `is:pr review-requested:@me`,
`repo:OWNER/REPOSITORY path:*.yaml matrix`

Replace `OWNER/REPOSITORY` with the repository you want to search. Use
`repo:aviborg/github-tutorial` to search the upstream tutorial.

## Other
[GitHub Desktop](https://desktop.github.com), GitHub Mobile, webhooks (**Settings → Webhooks**),
GitHub Apps and the [Marketplace](https://github.com/marketplace).
