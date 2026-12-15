# 4. Release and deploy

## Tags and releases
A tag names a commit. A release adds notes and downloadable files to a tag.

```bash
git switch main && git pull
git tag -a v1.1.0 -m "Version 1.1.0"
git push origin v1.1.0
```
`release.yaml` then builds for Linux and Windows and publishes the release.
`.github/release.yml` groups the generated notes by pull request label.

Version numbers follow [Semantic Versioning](https://semver.org): `MAJOR.MINOR.PATCH`.

Verify that a downloaded file was built here:
```bash
gh attestation verify hello-linux --repo aviborg/github-tutorial
```

## Packages
GitHub Packages hosts containers (`ghcr.io`), npm, Maven, NuGet and RubyGems packages.
This project has nothing to package, so there is no example.

## Environments
**Settings → Environments**: a deployment target can have required reviewers, a wait timer and its own secrets.

## Pages
1. **Settings → Pages → Source: GitHub Actions**.
2. Push a change to `docs/` on `main`, or run **Actions → Pages → Run workflow**.

The site is built by Jekyll from `docs/` (`_config.yml` sets the theme).

The site is published at `https://aviborg.github.io/github-tutorial/`.
