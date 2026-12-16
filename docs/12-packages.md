# 12. GitHub Packages and Container Registry

GitHub Packages hosts versioned software packages and container images. It is a registry: it stores published versions so developers, workflows, and deployment systems can consume them.

Do not confuse three different kinds of storage:

| Feature | Purpose | Typical lifetime |
| --- | --- | --- |
| [GitHub Releases](04-release-deploy.md#tags-versions-and-releases) | Distribute a named software release and its downloadable files | Long-lived, tied to a release |
| [Actions artifacts](03-build-test.md) | Pass files between jobs or retain run output | Temporary; retention is configurable |
| GitHub Packages | Publish reusable packages and container images for installation or deployment | Versioned; managed separately from workflow runs |

A release may link to a package version, but the release asset and package are separate objects. Publishing a workflow artifact does not publish a package.

## Supported registries

GitHub Packages supports the following registries and clients:

| Ecosystem | Registry / endpoint | Client |
| --- | --- | --- |
| JavaScript | npm — `https://npm.pkg.github.com` | `npm` |
| Ruby | RubyGems — `https://rubygems.pkg.github.com/NAMESPACE` | `gem` |
| Java | Apache Maven — `https://maven.pkg.github.com/OWNER/REPOSITORY` | `mvn` |
| Java | Gradle — `https://maven.pkg.github.com/OWNER/REPOSITORY` | `gradle` |
| .NET | NuGet — `https://nuget.pkg.github.com/OWNER/index.json` | `dotnet` |
| Containers | GitHub Container Registry — `ghcr.io` (Docker and OCI images) | Docker / OCI tools |

See [Introduction to GitHub Packages](https://docs.github.com/en/packages/learn-github-packages/introduction-to-github-packages) and [working with a package registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry) for supported formats, endpoints, and client configuration. Availability can vary by GitHub product; for example, Maven and Gradle registries are not available on GitHub Enterprise Cloud with data residency.

The rest of this chapter uses GHCR because container images provide a compact, runnable example and use standard OCI tooling.

## Names, versions, tags and digests

A GHCR image name has this form:

```text
ghcr.io/NAMESPACE/IMAGE_NAME:TAG
```

For this repository, the example image is:

```text
ghcr.io/aviborg/github-tutorial:main
```

- **Namespace** is the personal account or organization that owns the package.
- **Image name** identifies the package.
- **Tag** is a human-friendly reference such as `main`, `v1.2.0`, or `sha-a1b2c3d`.
- **Digest** identifies exact content by cryptographic hash, for example `sha256:...`.

Tags are convenient labels and can be moved to another image. A digest identifies immutable image content. Use a digest when a deployment must consume exactly the image that was reviewed and tested. Do not treat `latest` as a stable version.

An OCI image can contain layers, a configuration, and a manifest. A multi-platform image is represented by an image index (often called a manifest list) that points to platform-specific manifests. Docker selects the matching platform when pulling the image.

Inspect a published image and its platforms:

```bash
docker buildx imagetools inspect ghcr.io/aviborg/github-tutorial:main
```

Pull a specific version:

```bash
docker pull ghcr.io/aviborg/github-tutorial:v1.2.0
```

For repeatable deployments, pin the digest rather than a mutable tag:

```bash
docker pull ghcr.io/aviborg/github-tutorial@sha256:REPLACE_WITH_VERIFIED_DIGEST
```

Replace the example digest with the digest reported by the registry. Never copy a placeholder literally.

## Publish the example image

This repository includes a small multi-stage [Dockerfile](../Dockerfile). It compiles `src/hello.cpp` and copies the resulting executable into a small runtime image. The final image runs as a non-root user and includes OCI metadata labels for its source repository, description, and license.

The workflow [`.github/workflows/publish-container.yaml`](../.github/workflows/publish-container.yaml) publishes the image to GHCR. A separate [container build check](../.github/workflows/container-check.yaml) builds both platforms on pull requests without publishing anything. The `.dockerignore` file keeps repository metadata and documentation out of the Docker build context.

The publishing workflow:

- On pushes to `main`, it publishes a `main` tag.
- On version tags matching `v*.*.*`, it publishes the version tag.
- It also adds a commit-SHA tag.
- It builds `linux/amd64` and `linux/arm64` images using Buildx and QEMU.
- It generates an SBOM and BuildKit provenance metadata.
- It creates a GitHub artifact attestation for the resulting image digest.

The workflow is intentionally separate from the binary release workflow. A release asset is not the same thing as a container image.

### Workflow permissions

The publishing job grants only the permissions it needs:

```yaml
permissions:
  contents: read
  packages: write
  attestations: write
  id-token: write
  artifact-metadata: write
```

- `contents: read` checks out the source.
- `packages: write` permits publishing to GHCR.
- `attestations: write` permits publishing an artifact attestation.
- `id-token: write` permits obtaining the OIDC identity used to sign provenance.
- `artifact-metadata: write` permits registry artifact metadata records where supported.

Set permissions at job level when possible. If a workflow declares permissions, unspecified permissions become `none`; do not grant broad write access to every job. The workflow logs in with the automatically generated `GITHUB_TOKEN`, not a long-lived personal token.

See [publishing Docker images](https://docs.github.com/en/actions/tutorials/publish-packages/publish-docker-images) and [publishing and installing packages with Actions](https://docs.github.com/en/packages/managing-github-packages-using-github-actions-workflows/publishing-and-installing-a-package-with-github-actions).

### First publication and package visibility

The first publication creates the package. A new GHCR package is private by default, even if its source repository is public.

After the first successful workflow run:

1. Open the repository's **Packages** section, or open the package from your profile.
2. Open the package settings.
3. Review its visibility and access permissions.
4. If this tutorial image should be publicly pullable, change visibility to **Public** and confirm the change.

Do not make an image public if it contains proprietary code, internal configuration, credentials, or data. Check every layer: deleting a file in a later layer does not remove it from an earlier image layer.

When a package is linked to a repository, it can inherit the repository's permissions. Publishing with the repository's `GITHUB_TOKEN` normally links the package to that repository automatically. The Dockerfile also sets `org.opencontainers.image.source`, which helps GHCR associate an image pushed outside Actions with its source repository.

If a package with the same namespace and name already exists but is not connected to the workflow repository, the workflow token may not have permission to publish to it. Connect the repository or grant it the appropriate package access first.

See [connecting a repository to a package](https://docs.github.com/en/packages/learn-github-packages/connecting-a-repository-to-a-package).

## Consume an image in GitHub Actions

The manual workflow [`.github/workflows/consume-container.yaml`](../.github/workflows/consume-container.yaml) demonstrates a consumer. It accepts an image tag, grants the job `packages: read`, authenticates using `GITHUB_TOKEN`, pulls the image, runs it, and checks its output.

To try it:

1. Open **Actions → Consume container**.
2. Choose **Run workflow**.
3. Enter `main` as the image tag (or another tag that has already been published).
4. Start the workflow and inspect the pull and run steps.

If the package is private, the consuming repository must have access. For a granular-permission package, open the package settings and add the consuming repository under **Manage Actions access**, with at least read access. A workflow's `packages: read` permission does not override package-level access controls.

For a public GHCR image, anonymous pulls are allowed. The workflow still demonstrates authenticated access so the same example can consume private packages when access is configured.

## Use GHCR from a developer machine

For a private package, create a **personal access token (classic)** with only the required scope. GitHub Packages registry authentication currently documents classic PAT scopes for command-line clients:

- `read:packages` to pull.
- `write:packages` to publish.
- `delete:packages` (together with read access) to delete package versions.

Your account must also have the corresponding package access. Organization SSO authorization may be required for the token.

Store the token in an environment variable or approved secret manager. Do not put it directly in a command, commit it, or save it in shell history.

```bash
echo "$GHCR_TOKEN" | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin
docker pull ghcr.io/aviborg/github-tutorial:main
docker run --rm ghcr.io/aviborg/github-tutorial:main
docker logout ghcr.io
```

For a public GHCR image, login is not required to pull:

```bash
docker pull ghcr.io/aviborg/github-tutorial:main
```

Use a token only for the operation you need. A developer's personal token should not be used by a GitHub Actions workflow when the built-in `GITHUB_TOKEN` can do the job.

See [authenticating to GitHub Packages](https://docs.github.com/en/packages/learn-github-packages/about-permissions-for-github-packages) and [working with the Container registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry).

## Package permissions and visibility

There are two permission models:

- **Repository-scoped permissions:** the package inherits visibility and permissions from a linked repository.
- **Granular permissions:** the package has its own visibility and access list, independent of a linked repository.

The registry determines which models are supported:

| Registry | Permission model |
| --- | --- |
| Container (GHCR) | Granular permissions or linked repository |
| npm | Granular permissions or linked repository |
| NuGet | Granular permissions or linked repository |
| RubyGems | Granular permissions or linked repository |
| Apache Maven | Repository-scoped only |
| Gradle | Repository-scoped only |

For granular packages, roles are **Read**, **Write**, and **Admin**. Read permits download; Write permits upload and download; Admin can also manage package settings and access. Package administrators can grant access to users and teams, including external collaborators when organization policies allow it, and can grant a repository access for its Actions workflows.

A public GHCR package can be pulled anonymously. Most other GitHub Packages registries require authentication even for public packages. Do not assume that public visibility means every registry can be consumed without credentials.

When a package inherits permissions from a repository, changing repository visibility can affect package access. When granular permissions are enabled, manage the package's access list explicitly. Review the [permissions documentation](https://docs.github.com/en/packages/learn-github-packages/about-permissions-for-github-packages) before choosing a model for an organization.

## Link package metadata and repository documentation

A package page should help consumers identify what they are installing. Provide:

- A clear package description.
- A README with purpose, installation, supported platforms, examples, and support information.
- A license that matches the actual contents.
- A source repository link.
- Version and compatibility information.

For GHCR, OCI labels can provide the source URL, description, and license. The example Dockerfile sets:

```dockerfile
LABEL org.opencontainers.image.source="https://github.com/aviborg/github-tutorial" \
      org.opencontainers.image.description="A small C++ example used by the GitHub DevOps tutorial" \
      org.opencontainers.image.licenses="MIT"
```

The license label is metadata, not a license grant. Include the actual license file in the repository and ensure the declared license is correct. Connecting the package to the repository makes repository information, including its README, visible from the package page.

For multi-platform images, the package description is associated with the image index/manifest annotations. See [the Container registry metadata guidance](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry).

## Retention, deprecation, deletion and restore

Treat package versions as published interfaces. A consumer may depend on an old version long after it was published.

- Publish a new version instead of silently replacing a version consumers rely on.
- Mark old versions as deprecated in release notes or package documentation and explain the replacement.
- Keep a documented retention policy. For containers, use tags that distinguish releases from temporary branch and commit builds.
- Before deleting a version, check which deployments, workflows, and users may still pull it.
- Restrict deletion to package administrators and automate cleanup only with explicit allow-lists and safeguards.

GitHub supports deleting package versions and restoring them within **30 days**, provided the package namespace is still available. Public packages and versions with more than 5,000 downloads have additional deletion restrictions; GitHub Support may be needed. Deletion can break downstream builds and deployments.

There is no substitute for an explicit retention design. If you automate cleanup with the Packages REST API, test it against a disposable package first, preserve release tags, and log every deletion. The API-based workflow deletion and restoration capability is documented as preview functionality and may change.

See [deleting and restoring a package](https://docs.github.com/en/packages/learn-github-packages/deleting-and-restoring-a-package) and the [Packages REST API](https://docs.github.com/en/rest/packages).

## Storage, bandwidth and billing

GitHub Packages billing depends on package visibility, registry, plan, and how the package is accessed. Public packages are free. Private packages have plan-specific included storage and data-transfer allowances; additional usage may be billed. Package storage shares the included storage pool with GitHub Actions artifacts.

The published billing documentation currently states that Container registry image storage and bandwidth are free, with at least one month's notice before a policy change. Do not assume that this applies to every GitHub Packages registry or will remain unchanged forever.

For private packages, the current included monthly allowances are:

| Plan | Storage | Data transfer |
| --- | ---: | ---: |
| GitHub Free / Free for organizations | 500 MB | 1 GB |
| GitHub Pro / Team | 2 GB | 10 GB |
| GitHub Enterprise Cloud | 50 GB | 100 GB |

These are plan allowances, not a promise that every registry is free. Package storage shares the allowance with GitHub Actions artifacts. Additional private-package storage and data transfer can be billed; check the current billing page and configure budgets.

Downloads performed by GitHub Actions using `GITHUB_TOKEN` are treated differently from downloads authenticated with a personal access token. Check the current billing page and account budgets before publishing large images or designing high-volume distribution.

See [GitHub Packages billing](https://docs.github.com/en/billing/concepts/product-billing/github-packages) and [usage included with each plan](https://docs.github.com/en/billing/reference/product-usage-included).

## SBOMs, provenance and supply-chain security

A container tag tells you which name was used; it does not prove where the image came from or what went into it.

The publishing workflow demonstrates three complementary outputs:

- **SBOM:** the Software Bill of Materials records components in the image. It helps consumers understand the dependency inventory; it is not itself a vulnerability scan.
- **Build provenance:** BuildKit provenance records information about how the image was built.
- **Artifact attestation:** GitHub signs a statement about the image digest and the workflow identity. The attestation is pushed to the registry.

The attestation uses the image's fully qualified name and digest, not a tag. Tags can move; the digest identifies the exact image being attested.

Consumers can verify the attestation with GitHub CLI:

```bash
docker login ghcr.io
gh attestation verify \
  oci://ghcr.io/aviborg/github-tutorial:main \
  --repo aviborg/github-tutorial
```

Verify against the repository and workflow you actually trust. A valid attestation says that the identified workflow produced or attested the subject; it does not prove the source code, dependencies, build environment, or workflow itself is safe. Protect workflow files, pin third-party Actions to reviewed commit SHAs, restrict token permissions, and review the resulting SBOM and provenance. The example uses major-version tags for readability; pin every third-party Action to a reviewed full commit SHA in a production workflow, and use Dependabot to propose updates. Artifact attestations are available on current GitHub plans, but private or internal repositories require GitHub Enterprise Cloud; on Free, Pro, and Team they are limited to public repositories.

See [artifact attestations](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations/use-artifact-attestations), [verifying container image attestations](https://docs.github.com/en/actions/how-tos/secure-your-work/use-artifact-attestations/use-artifact-attestations#verifying-artifact-attestations), and [Docker Buildx provenance and SBOM](https://docs.docker.com/build/metadata/attestations/).

## Exercises

1. Inspect the Dockerfile and identify the build and runtime stages.
2. Run **Publish container** after the workflow is on `main`; inspect the generated tags and image platforms.
3. Open the package page and review its visibility, linked repository, README, and access settings.
4. If the image is intended to be public, change its visibility and pull it without authenticating.
5. Run **Consume container** with the `main` tag and inspect its `packages: read` permission.
6. Pull the image locally, inspect its manifest, and compare tag-based and digest-based references.
7. Verify the image attestation and inspect its SBOM and provenance.
8. Explain why a package's access list and the workflow's `permissions:` block are both relevant.
9. Propose a retention policy that preserves release images while cleaning up temporary development tags.

