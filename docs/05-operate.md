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

## Actions runners

A **runner** is the machine that runs a workflow job. GitHub queues the job, and the runner
application receives it and runs the workflow steps. GitHub-hosted runners are managed by GitHub.
They are a good default for ordinary builds because each job gets a fresh virtual machine.
**Larger runners** are GitHub-hosted machines with more CPU, memory, or disk. Some plans also support
custom images and private networking. They are managed like hosted runners, but you choose a larger
machine and pay its listed rate.

**Self-hosted runners** are machines that your team installs and maintains. They can reach private
services or use special hardware, but your team owns the operating system, tools, network access,
updates, logs, and machine costs. GitHub does not provide the clean virtual machine that hosted
runners provide for every job. A self-hosted runner may retain files or credentials between jobs.

| Choose | When it fits | Trade-off |
| --- | --- | --- |
| GitHub-hosted | Standard builds with no special network or hardware needs | Less control over the machine; usage and limits depend on your plan |
| Larger GitHub-hosted | A hosted build needs more resources, a custom image, or supported private networking | Higher per-minute price and availability depend on plan and region |
| Self-hosted | You need private resources, custom hardware, or control over the machine | Your team secures, scales, updates, and pays for the infrastructure |

### Self-hosted runner safety

Treat every workflow that can select a self-hosted runner as code that can run on that machine.
Untrusted pull-request code can read files, use credentials available to the runner, or reach
networks that the runner can access. A compromised persistent runner can affect later jobs too.
Do not connect an always-on, privileged runner to a public repository or to workflows that run
untrusted pull requests. A read-only token does not make an unsafe machine boundary safe.

Keep runners isolated from production networks and credentials. Restrict which repositories can
use a runner, and use runner groups as access controls. Labels are routing selectors, not security
boundaries. Use them to describe operating system, architecture, and purpose; a job must match all
requested labels. If you select a runner group, the job must also be allowed to use that group.
For example:

```yaml
runs-on: [self-hosted, linux, x64]
```

In the repository, open **Settings → Actions → Runners** to add a repository runner and assign
labels. Organization and enterprise owners can create shared runners and groups, then allow only
selected repositories to use them. Prefer the narrowest scope that meets the need.

### Try a safe local runner lab

The [lab workflow](../.github/workflows/self-hosted-runner-lab.yaml) is manual-only. It does not
check out repository code, use secrets, or run for pull requests. It asks for an isolated Linux
x64 runner. The lab uses a repository-level runner, so it does not need a custom label.

1. Use a private test repository and a disposable virtual machine with no production credentials,
   sensitive files, or access to private production networks. A runner still needs network access
   to GitHub Actions to receive work.
2. In that repository, open **Settings → Actions → Runners → New self-hosted runner**. Choose
   Linux and x64, then follow GitHub's current download and registration steps. Keep the runner
   scoped to this test repository. The default `self-hosted`, `linux`, and `x64` labels are enough.
3. Start the runner, then open **Actions**, select **Self-hosted runner lab**, choose the default
   branch, and click **Run workflow**. The workflow must exist on the default branch for the
   manual run button to appear.
4. Confirm the job succeeds. Stop the runner and remove it from **Settings → Actions → Runners**.
   Delete the disposable machine after the lab.

Do not enable pull-request triggers for this workflow or add checkout, secrets, or commands that
touch other systems. A runner that is offline or does not match all labels will leave the job
queued; it will not fall back to a hosted runner.

### Scale and maintain runners

For a fixed small workload, a persistent runner can be simple to operate, but give each trust level
its own machine and clean it between jobs. For variable demand, prefer **ephemeral** runners: each
runner accepts one job and deregisters itself. Your provisioning system must still wipe or destroy
the machine; one-job registration does not clean its disk or isolate it during that job.
Just-in-time (JIT) registration creates a one-job runner configuration through GitHub's API. Do not
build autoscaling around persistent runners; a powered-off runner can still be assigned work.

For Kubernetes-based autoscaling, GitHub recommends **Actions Runner Controller (ARC)** when your
team already operates Kubernetes. ARC uses runner scale sets to create and remove short-lived
runners as jobs arrive. For non-Kubernetes infrastructure, review GitHub's Runner Scale Set Client
and its support requirements before building a custom scaler. Ephemeral systems need external log
storage because their local logs disappear when the machine is removed.

Keep the runner application and its operating system current. The runner application updates
automatically by default. If you disable that behavior for a custom image, schedule and verify
updates yourself. Current GitHub guidance gives disabled automatic updates a 63-day cutoff, and
critical security updates can block jobs sooner. Update the operating system and installed tools
separately. Check the runner's **Settings → Actions → Runners** status and the workflow's
**Actions** log. On the machine, inspect the runner's `_diag` logs. For ephemeral runners, forward
those logs before deleting the machine.

### Queues, cache, network, and cost

`runs-on` selects eligible runners; it does not reserve a machine. A job waits when no online,
idle runner matches its labels and group. If no matching self-hosted runner comes online, the job
can remain queued for up to 24 hours before failing. Set a job timeout, and use workflow
`concurrency` groups when duplicate runs should replace or wait for each other. By default, a
concurrency group keeps one running and one pending run; a newer pending run replaces the older
pending run. Concurrency is not a substitute for runner capacity. Scheduled workflows can be delayed
or dropped during busy periods, especially near the start of an hour. Check your plan's parallel-job
limits when sizing runner capacity. A matrix can create at most 256 jobs in one workflow run.

Use the Actions cache for dependencies that are expensive to download again. Choose keys that
include the operating system and dependency lockfile, and use restore keys only when an older
dependency cache is useful. On GitHub.com, the Actions cache is stored in GitHub's cloud service,
including for self-hosted runners; it is separate from files left on a persistent runner. Cache
access follows branch and repository scope rules, so do not put credentials or other secrets in a
cache. Use artifacts to pass build outputs between jobs. Check the current cache size, retention,
and billing limits for your plan.

Runners need the network access required by the runner service, actions, package registries, and
your build. If you use a proxy or private package source, configure the runner environment and
trusted certificates, then test access from the runner itself. The runner needs outbound HTTPS to
GitHub; use GitHub's endpoint list to allow only the required destinations. Proxy settings are
read when the runner starts, and containers may need separate proxy settings. Do not disable
certificate checks or broadly expose internal services to make a workflow pass. Larger runners may
offer private networking and custom machine images; confirm current plan, operating system, region,
and feature availability before choosing them.

Review **Settings → Billing and licensing → Actions** (the exact page can vary by account type),
Actions usage metrics, and workflow run minutes. Standard hosted runner charges and included usage
depend on plan and repository visibility. Larger runners are billed per minute, including for
public repositories; eligible Team and Enterprise Cloud accounts may use included compute where
available. Self-hosted runners do not have a GitHub per-minute runner charge, but the machines,
network, storage, administration, and monitoring still cost money. Compare the total cost and
maintenance effort, not just the runner-minute price.

Read GitHub's current guides: [self-hosted runners](https://docs.github.com/en/actions/reference/runners/self-hosted-runners),
[adding self-hosted runners](https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/add-runners),
[GitHub-hosted runners](https://docs.github.com/en/actions/concepts/runners/github-hosted-runners),
[larger runners](https://docs.github.com/en/actions/concepts/runners/larger-runners),
[self-hosted runner security](https://docs.github.com/en/actions/reference/security/secure-use#hardening-for-self-hosted-runners),
[autoscaling](https://docs.github.com/en/actions/reference/runners/self-hosted-runners#autoscaling),
[runner groups and labels](https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/manage-access),
[workflow concurrency](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency),
[limits](https://docs.github.com/en/actions/reference/limits),
[scheduled workflows](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule),
[dependency caching](https://docs.github.com/en/actions/concepts/workflows-and-actions/dependency-caching),
[proxy setup](https://docs.github.com/en/actions/how-tos/manage-runners/use-proxy-servers),
[runner diagnostics](https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/monitor-and-troubleshoot),
and [Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions).

## Insights
**Insights** shows Pulse, contributors, traffic, the dependency graph, forks and community standards.
See [chapter 10](10-data-and-auditability.md) for what each graph shows, how long data is kept, the audit log,
the APIs and a report script.

## Notifications
**Watch** a repository to follow it, **Star** it to bookmark it. Mention people with `@username`.

## Housekeeping
`stale.yaml` closes issues and pull requests after 90 + 14 days without activity.
