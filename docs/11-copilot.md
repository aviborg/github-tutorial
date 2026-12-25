# 11. GitHub Copilot

GitHub Copilot is a set of AI features built into GitHub and supported development environments. It can suggest code, answer questions, edit files, work on issues in a cloud environment, and review pull requests.

Copilot is an assistant, not an authority. Treat its output like a contribution from a developer: understand it, review it, test it, and take responsibility for merging it.

## Choose the right Copilot feature

| Feature | What it does | Where it runs |
| --- | --- | --- |
| Code completions | Suggests the next lines or blocks while you type | Supported IDEs |
| Copilot Chat | Answers questions and explains code using supplied context | GitHub.com and supported IDEs |
| Edit mode | Helps make changes to selected files | Supported IDEs |
| Agent mode | Plans and carries out multi-step changes, using tools and terminal commands with your approval | Supported IDEs and Copilot CLI |
| Copilot coding agent (cloud agent) | Takes an issue or task, works in a cloud development environment, and opens a pull request | GitHub.com |
| Copilot code review | Reviews a pull request and suggests findings and fixes | GitHub.com and supported clients |
| Custom agents | Reusable specialist roles with their own instructions and tool access | Supported Copilot surfaces |
| Agent skills | Reusable task procedures that an agent can load when relevant | Supported Copilot surfaces |

These features are related, but they are not interchangeable. Chat is mainly conversational; agent mode can change your working tree; the cloud coding agent works asynchronously and creates a pull request; code review examines proposed changes.

See [Copilot plans](https://docs.github.com/en/copilot/get-started/plans) and the [feature matrix](https://docs.github.com/en/copilot/reference/copilot-feature-matrix) for current plan, client, and feature availability. Availability can also depend on organization policies and preview status.

## Code completions and Copilot Chat

In a supported IDE, Copilot can suggest code as you type. Accept, partially accept, or dismiss a suggestion. Do not accept a large suggestion without reading it.

Use Copilot Chat to ask focused questions. For example:

```text
Explain how this GitHub Actions workflow works.
Do not change any files. Point out permissions that may be broader than necessary.
```

Give Copilot context deliberately. Refer to relevant files, selected code, symbols, terminal output, or repository instructions. A more specific question usually produces a more useful answer.

### Context and knowledge sources

Copilot does not necessarily load an entire repository into every prompt. Depending on the surface, you can attach or select a repository and branch, a file, an issue, a pull request, or a Copilot Space. Copilot can retrieve relevant repository content using semantic indexing. It may also use web search when that capability is enabled by the user or administrator.

Use the smallest useful context:
- Attach a file or selected code when the question is narrow.
- Select a repository when asking about architecture or how components relate.
- Include the issue or pull request when asking about a proposed change.
- Use a Copilot Space to collect a curated set of repositories, files, issues, and notes for a shared topic.

Check the sources and references in the answer. A citation or file link helps you verify where an answer came from; it does not prove that the interpretation is correct.

See [repository indexing](https://docs.github.com/en/copilot/concepts/prompting-and-context/repository-indexing), [asking questions in GitHub](https://docs.github.com/en/copilot/how-tos/copilot-on-github/chat-with-copilot/chat-in-github), and [Copilot Spaces](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/copilot-spaces/create-copilot-spaces).

**Try it:** Open `src/hello.cpp` and ask Copilot Chat to explain the program. Then ask it to suggest a unit test. Review the suggestion before using it.

Official guides: [Using GitHub Copilot](https://docs.github.com/en/copilot/using-github-copilot) and [Copilot in your IDE](https://docs.github.com/en/copilot/how-tos/copilot-in-your-ide).

## Agent mode

Agent mode is for tasks that need several steps. It can inspect the repository, decide which files to edit, propose terminal commands, run tools, and iterate on the result.

A safe workflow is:

1. Describe the goal and constraints.
2. Ask for a plan before a broad or risky change.
3. Review the files and commands the agent proposes.
4. Allow only commands you understand and trust.
5. Inspect the complete diff.
6. Run the normal tests, linters, and security checks yourself.

Agent mode may have access to tools, files, terminals, and external services. Treat tool access as a security boundary: do not approve commands that expose secrets, delete important data, or make changes outside the task.

**Try it:** Ask agent mode to add a small test for `src/hello.cpp`. Ask it to explain its plan first, then inspect the diff and run the repository's test script.

See [Using agent mode](https://docs.github.com/en/copilot/how-tos/copilot-in-your-ide/use-copilot-agents/use-agent-mode).

## Copilot coding agent on GitHub

The cloud coding agent is available with paid Copilot plans. It is useful when a task can be described in an issue and reviewed as a pull request. Repository and organization policies can still disable it.

### Assign an issue

1. Open an issue in a repository where Copilot is enabled.
2. In the **Assignees** section, choose **Copilot**.
3. Add optional instructions, such as relevant files, design constraints, or tests to run.
4. Select a custom agent or model if those options are available.
5. Choose the interaction and tool-permission mode offered by the interface. Prefer interactive or approval-required operation; avoid automatically approving all tools, paths, and URLs unless the environment is deliberately isolated and trusted.
6. Start the task and follow its progress.
7. When it finishes, review the pull request, its commits, and its checks.

Assigning an issue to Copilot starts work and creates a pull request. Copilot receives the issue title, description, and comments that exist when it is assigned. Add later feedback to the pull request conversation.

You can also start a cloud-agent session from a prompt on GitHub and ask it to open a pull request when ready.

### Prepare the repository

This repository includes:

- `AGENTS.md` for shared instructions.
- `.github/copilot-instructions.md` for Copilot repository instructions.
- `.github/agents/tutorial-reviewer.agent.md` as a specialist review agent.
- `.github/workflows/copilot-setup-steps.yml` to prepare the cloud agent environment.

The setup workflow is optional repository setup. Add only the tools and dependencies the agent needs. Keep workflow permissions minimal and never put secrets in the setup script or its logs.

**Try it:** Open a small documentation issue, assign it to Copilot, and include a clear definition of done. When the pull request appears, check the changed files, links, examples, and Actions results before merging.

Official guides: [Kick off a task with Copilot agents](https://docs.github.com/en/copilot/how-tos/copilot-on-github/use-copilot-agents/kick-off-a-task) and [Copilot cloud agent](https://docs.github.com/en/copilot/how-tos/use-copilot-agents/cloud-agent/use-cloud-agent-on-github).

## Copilot code review

Copilot can review a pull request for bugs, edge cases, maintainability, and other concerns. Request it from the **Reviewers** section, or configure automatic reviews where your plan and repository policies allow it.

A review is a source of findings, not an approval substitute:

- Check whether each finding is real and relevant.
- Look for issues the review did not identify.
- Run tests and security tools independently.
- Do not merge solely because Copilot found no problems.

Repository instructions can help Copilot understand project conventions and review priorities. This repository's `.github/copilot-instructions.md` points to the shared rules in `AGENTS.md`, and the custom `tutorial-reviewer` agent has a read-only review role.

Code review availability, automatic-review settings, effort levels, and usage are plan- and policy-dependent. See [GitHub Copilot code review](https://docs.github.com/en/copilot/concepts/agent-capabilities/agent-powered-workflows-and-operations/code-review).

## Customize Copilot

Choose the customization that matches the scope of the guidance.

| Mechanism | Location | When to use it |
| --- | --- | --- |
| Repository-wide instructions | `.github/copilot-instructions.md` | Guidance relevant to most tasks in the repository |
| Path-specific instructions | `.github/instructions/*.instructions.md` | Rules for a particular set of files |
| Prompt files | `.github/prompts/*.prompt.md` | Reusable prompts that a developer chooses for a task |
| Custom agents | `.github/agents/*.agent.md` | A specialist role with its own instructions and tool restrictions |
| Agent skills | A skill directory containing `SKILL.md` and optional resources | A repeatable procedure an agent should load when relevant |
| MCP servers | Configured MCP server connections | Access to external tools and data |

Do not put every detail in the repository-wide instruction file. Keep always-on instructions short; use path-specific instructions, prompt files, agents, or skills for narrower jobs. Support differs between GitHub.com, VS Code, Visual Studio, JetBrains, Xcode, Eclipse, Copilot CLI, and the Copilot app. Check the current support matrix before relying on a feature.

### Repository-wide and path-specific instructions

Repository-wide instructions live in `.github/copilot-instructions.md`. This repository keeps that file short and links to `AGENTS.md`, where the shared project rules live.

Path-specific instructions use files ending in `.instructions.md` under `.github/instructions/`. A YAML frontmatter `applyTo` pattern determines which files they apply to. For example:

```markdown
---
applyTo: "docs/**/*.md"
---

Prefer practical steps and links to working examples in this repository.
Keep product availability and preview-status claims qualified and link to current official documentation.
```

The example is in [`.github/instructions/docs.instructions.md`](../.github/instructions/docs.instructions.md).

### Prompt files

Prompt files are reusable task templates, not always-on instructions. They are stored in `.github/prompts/` and end in `.prompt.md`. In supported IDEs, select the prompt from the prompt picker or reference it in chat.

This repository includes [`.github/prompts/review-docs.prompt.md`](../.github/prompts/review-docs.prompt.md), a prompt for reviewing a documentation change. Prompt-file support and setup vary by client; check the [prompt files guide](https://docs.github.com/en/copilot/concepts/prompting-and-context/prompt-files).

### Custom agents and skills

A custom agent is a specialist profile with a name, description, instructions, and optionally a restricted tool set. It is useful when a task needs a repeatable role, such as a reviewer that must not edit files.

This repository's [`tutorial-reviewer`](../.github/agents/tutorial-reviewer.agent.md) checks beginner clarity, links, examples, and workflow security. Its instructions explicitly say not to edit files.

Agent skills are different: they package a procedure and optional scripts or reference material that an agent can load when relevant. This repository has skills under `.claude/skills/`; support and discovery conventions vary between agents. Do not assume every agent automatically reads every skill format.

See [custom agents](https://docs.github.com/en/copilot/concepts/customizations/custom-agents) and [agent skills](https://docs.github.com/en/copilot/concepts/customizations/agent-skills).

### MCP tool integration

The Model Context Protocol (MCP) lets Copilot connect to external tools and data sources, such as issue trackers or internal documentation. MCP servers can expose tools as well as context. Only connect trusted servers, inspect the tools they expose, and grant the minimum access needed. A tool call can have real effects in the connected service.

See [MCP in GitHub Copilot](https://docs.github.com/en/copilot/concepts/customizations/mcp).

## Plans, policies, privacy, and usage

Copilot features are not all available on every plan or client. Plans, model availability, usage allowances, and billing can change. Check the [current plans page](https://docs.github.com/en/copilot/get-started/plans) rather than relying on old price or request-count tables.

For individuals, **Profile → Copilot settings** contains plan, feature, model, data-use, and usage controls where applicable. Model choices and availability vary by plan and policy; compare [models and pricing](https://docs.github.com/en/copilot/reference/copilot-billing/models-and-pricing) before selecting a model for a high-volume task. For organizations, owners can assign seats and configure policies that control features, agents, and models. Enterprise policies may take precedence over organization settings. See [Copilot policies](https://docs.github.com/en/copilot/concepts/enterprise/policies) and [setting up Copilot for an organization](https://docs.github.com/en/copilot/how-tos/copilot-on-github/set-up-copilot/enable-copilot/set-up-for-organization).

Before using Copilot with company code, understand the organization's terms and data controls:

- Review the applicable product terms, privacy documentation, and organization policy.
- Check whether content exclusion is available and configured for sensitive paths. Content exclusion is a policy feature for eligible Business and Enterprise customers; it is not a filesystem permission boundary.
- Do not paste credentials, private keys, personal data, or confidential material into prompts.
- Remember that repository instructions are guidance, not an access-control mechanism.
- Review usage and billing controls. Current usage is measured in GitHub AI Credits; older premium-request documentation may still apply to some legacy subscriptions.
- Check the data-use setting for your plan. GitHub's current policy says that, from April 24, 2026, interactions from individual Free and paid plans may be used to train and improve models unless the user opts out in Copilot settings. Business and Enterprise customer data is not used for model training under the applicable data protection terms.
- Understand what organization telemetry captures. Activity reports expose usage metadata; optional OpenTelemetry agent monitoring can be configured to capture identity, prompts, responses, commands, tool results, or other content. Enable only the fields needed and send them to an approved destination.

Useful references: [content exclusion](https://docs.github.com/en/copilot/concepts/security-governance-and-network-settings/content-exclusion), [individual billing](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/billing), [organization billing](https://docs.github.com/en/copilot/concepts/billing-and-usage/organizations-and-enterprises/billing), [monitoring AI credit usage](https://docs.github.com/en/copilot/how-tos/manage-and-track-spending/monitor-ai-usage), [usage limits](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/usage-limits), [individual data-use policies](https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies), [organization activity data](https://docs.github.com/en/copilot/how-tos/administer-copilot/manage-for-organization/review-activity/review-user-activity-data), and [monitoring agent activity](https://docs.github.com/en/copilot/how-tos/administer-copilot/manage-for-enterprise/manage-agents/monitor-agentic-activity).

## Responsible use and verification

AI-generated code can be incorrect, insecure, inefficient, or unsuitable for the project. It can also resemble public code. Apply the same engineering controls as for human-written code:

1. Understand the proposed change; do not merge code you cannot explain.
2. Run tests, static analysis, dependency checks, and security scanning.
3. Inspect dependencies, licenses, and any public-code references.
4. Check for secrets, unsafe commands, unexpected network access, and excessive permissions.
5. Verify behavior in the target environment.
6. Keep a human accountable for the final decision.

For safety guidance, see [responsible use of Copilot Chat](https://docs.github.com/en/copilot/responsible-use/chat) and [matching public code](https://docs.github.com/en/copilot/concepts/completions/code-referencing).

## Exercises

1. Use Copilot Chat to explain a workflow without editing it.
2. Use agent mode to make a small, testable change and inspect its diff.
3. Assign a well-scoped issue to the cloud coding agent and review the resulting pull request.
4. Request a Copilot code review and compare its findings with your own review.
5. Add a path-specific instruction or prompt file, then verify when it is applied.
6. Create a read-only custom agent and compare it with a general-purpose agent.
7. Connect an MCP server only in a test environment and inspect its available tools and permissions.
