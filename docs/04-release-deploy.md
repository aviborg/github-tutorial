# 4. Release and deploy

Release makes a version available to users. Deployment puts a version in an
environment where it can be used. A tag identifies a commit; a release adds
notes and downloadable assets to that tag. A deployment is a separate step.

## Tags, versions and releases

[Semantic Versioning](https://semver.org) uses `MAJOR.MINOR.PATCH`: increase
MAJOR for incompatible changes, MINOR for compatible features, and PATCH for
compatible fixes. A suffix such as `-rc.1` identifies a release candidate.
Projects can use other conventions; document yours and do not reuse a version
for different contents.

In **Code → Releases → Draft a new release**, choose an existing tag or create
one, enter a title and notes, attach files, and publish. Notes explain changes,
breaking changes and upgrade steps. **Generate release notes** lists merged
pull requests and contributors. In this repository,
`.github/release.yml` groups pull requests by label and excludes some labels.
Edit that file to change categories, exclusions or the catch-all category.
Review generated notes; they are not a substitute for upgrade instructions.
See [generated release notes](https://docs.github.com/en/repositories/releasing-projects-on-github/automatically-generated-release-notes).

A **draft** is not published to users. A **prerelease** marks a public release
as not ready for general use. **Latest** identifies the release recommended
as current; GitHub can select it automatically or you can set it explicitly.
A draft can also be marked as a prerelease before publishing.
If [immutable releases](https://docs.github.com/en/code-security/concepts/supply-chain-security/immutable-releases)
are enabled, published release assets and the tag cannot be changed. Create a
draft, add every asset, then publish it. Title and notes can still be edited.
Deleting an immutable release does not let you reuse its tag name.

## Try the release workflow

`.github/workflows/release.yaml` runs for pushed tags matching `v*.*.*`.
It calls `.github/workflows/reusable-build.yaml` to build and test Linux and
Windows binaries. It downloads the temporary workflow artifacts, attests them,
then attaches `hello-linux` and `hello-windows.exe` to a release with generated
notes. Its publish job needs `contents: write` to create the release and
`id-token: write` plus `attestations: write` for provenance. Other jobs keep
read-only permissions. See [Actions security habits](03-build-test.md#good-habits).
Protect release tags and review the workflow and code before pushing one:
the tag selects the code that runs with release permissions.

In a repository where you have permission to publish, start from a reviewed
commit on `main`. Choose an unused version:

```bash
git switch main
git pull
git tag -a v1.1.0-rc.1 -m "Version 1.1.0 release candidate 1"
git push origin v1.1.0-rc.1
```

In **Actions → Release**, inspect the run. In **Releases**, open the draft,
check its notes and both assets, then publish it as a prerelease if ready.
Tags containing a hyphen create a draft marked as a prerelease; this simple
rule is not full semantic-version validation. A tag such as `v1.1.0` without
a hyphen publishes immediately as a normal release. Use a new tag for the
final version; do not move the release-candidate tag.
`--verify-tag` ensures the tag already exists rather than silently creating it.
This workflow does not automatically deploy a release.

## Check what you download

An artifact attestation records provenance: a signed claim about specific
bytes and the workflow that attested them. After downloading `hello-linux`
from a release, verify it with the GitHub CLI:

```bash
gh attestation verify hello-linux \
  --repo aviborg/github-tutorial \
  --signer-workflow aviborg/github-tutorial/.github/workflows/release.yaml \
  --source-ref refs/tags/v1.1.0-rc.1
```

Replace the repository, workflow and tag with the values you expect. Check the
result and commit against your own trust policy before running the file.
Verification is not proof that the source, dependencies or build process are
safe. Here the publish job attests files downloaded from a separate build job;
verification alone does not prove how those files were built. Someone who can
change the trusted workflow may also produce a valid attestation. Attestations require
supported GitHub plans and tooling; see
[verification guidance](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations/use-artifact-attestations#verifying-artifact-attestations-with-the-github-cli).
Do not treat a missing or failed verification as success.

A SHA-256 checksum detects changed bytes only if its expected value comes from
a trusted, independently authenticated source. A checksum downloaded beside
an asset can be replaced along with it. For example, compare the result of
`sha256sum hello-linux` with a trusted published checksum.
A software bill of materials (SBOM) lists components and dependencies; it is
not a vulnerability scan or proof of safety. A project can generate an SBOM,
publish it and checksums as release assets, and attest the SBOM. This example
does not generate either file. See
[GitHub's attestation guide](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations/use-artifact-attestations)
for SBOM attestations and their verification.

## Packages, release assets and workflow artifacts

| Storage | Use |
| --- | --- |
| Release assets | Downloadable files attached to a versioned release, such as these binaries. |
| Workflow artifacts | Files passed between jobs or saved from a run; they expire according to retention settings. They are not a permanent release. |
| [GitHub Packages](https://docs.github.com/en/packages) | Versioned packages or container images for package managers and registries, with their own access controls. |

This project publishes release assets and now also demonstrates a GHCR container image. For the package workflow, access model, publishing and consumption examples, see [12. GitHub Packages](12-packages.md). Choose the format your users install, and grant package publishing permissions only when needed.

## Environments and deployment history

An **environment** names a deployment target and can hold its own secrets and
variables. Protection rules can require a reviewer, impose a wait timer, or
restrict deployment branches and tags. Jobs wait for applicable rules before
running or receiving environment secrets. Features depend on repository
visibility and plan; see [environment availability and rules](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments).

Try a protected deployment without changing an external service:

1. In **Settings → Environments → New environment**, create `delivery-demo`
   before running the workflow. A missing environment may otherwise be created
   without the intended protection rules.
2. Select **Required reviewers**, choose a reviewer, and optionally prevent
   self-review. Only one listed reviewer must approve. Add a **Wait timer**
   if desired. Under **Deployment branches and tags**, select branches and
   allow `main`. Save the rules. Check plan availability if an option is absent.
3. Once `.github/workflows/deployment-demo.yaml` is on the default branch, open
   **Actions → Deployment demo → Run workflow**, select `main`, and run it.
   If approval is required, a different eligible reviewer can use **Review
   deployments** on the run. A timer or branch restriction can also delay or
   block it. Never assume a rule exists until you have configured it.
4. The job only prints a message; it does not deploy files or use secrets.
   Open the repository's **Deployments** view to inspect its environment,
   deployment history and statuses. The demo's environment URL points to the
   workflow run, not to an application. GitHub records status as the job
   progresses; a real deployment can instead link to its deployed application.

Protect workflow changes and the permitted branches as well as the environment.
Environment rules are not a replacement for code review.
See [managing environments](https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/manage-environments).

## GitHub Pages

1. Set **Settings → Pages → Build and deployment → Source** to **GitHub Actions**.
2. Push a change to `docs/` or `.github/workflows/pages.yaml` on `main`, or
   run **Actions → Pages → Run workflow** on `main`.

`.github/workflows/pages.yaml` builds `docs/` with Jekyll, uploads a Pages
artifact and deploys it to the `github-pages` environment. Its deployment
output supplies the site URL. The example site is
<https://aviborg.github.io/github-tutorial/>. Pages has its own Actions
permissions; a successful release does not automatically update the site.

For a custom domain, verify the domain for your account or organization first,
add it under **Settings → Pages → Custom domain**, and configure DNS with your
provider as described in [the Pages domain guide](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site).
Avoid wildcard DNS records and remove stale DNS records if the site is
disabled. After DNS and certificate provisioning finish, enable **Enforce
HTTPS** in Pages settings. See [domain verification](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/verifying-your-custom-domain-for-github-pages)
and [HTTPS](https://docs.github.com/en/pages/getting-started-with-github-pages/securing-your-github-pages-site-with-https).

## Recovery and release cadence

Plan rollback before deployment: keep a known-good version and its assets,
redeploy it through the same approvals, and check deployment status and health.
Database changes may need a separate backward-compatible recovery plan.
Do not overwrite a published version to roll back.

For an urgent fix, branch from the supported release, test the fix, publish a
new patch version, then bring the fix back to the main development branch.
A **release train** instead collects reviewed changes for scheduled releases;
unfinished changes wait for the next train. Automate builds, tests, notes and
publishing, but keep review, version ownership and rollback decisions explicit.


## Project lifecycle plans

The [SCMP](plan/software-configuration-management-plan.md) describes how tags, commits, releases and
assets identify controlled versions of the example. The [SVP](plan/software-verification-plan.md)
describes the checks and records used before integration and release. See the [plan index](plan/index.md)
for the complete set.
