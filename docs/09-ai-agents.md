# 9. AI agents and labels

## Instructions for agents

| File | Read by |
| --- | --- |
| `AGENTS.md` | Most coding agents: the shared rules for this repository |
| `CLAUDE.md` | Claude Code; here it just imports `AGENTS.md` |
| `.github/copilot-instructions.md` | GitHub Copilot |

Keep the real rules in one file and let the others point to it.

## Skills and custom agents
- `.claude/skills/<name>/SKILL.md`: step-by-step guides an agent loads when the task matches the `description`.
  This repository has `add-tutorial-chapter`, `validate-workflows` and `prepare-release`.
- `.github/agents/*.agent.md`: custom Copilot agents with a small, specific role.
  This repository has `tester`, `planner`, `reviewer`, `coder`, `project-manager` and `tutorial-reviewer`.
- `.github/workflows/copilot-setup-steps.yml`: prepares the environment for the Copilot cloud agent.

## Working with agents
Assign an issue to an agent or mention it in a comment, then review the pull request like any other.
Agents should never push to `main`, and the same rulesets and checks apply to them.

## Labels
`.github/labels.yml` lists all labels, and `.github/workflows/labels.yaml` creates or updates them (run it from the
Actions tab). Write each color as a quoted six-digit hex code, such as `"000000"`, so YAML keeps the leading zeros.
Run `bash tests/test-labels.sh` to check the colors. Edit the file and merge to change a label. `.github/labeler.yml` adds labels to pull requests
by the files they touch. Labels are grouped by use: type (`bug`, `enhancement`), area (`ci`, `code`, `tutorial`),
status (`needs triage`, `in progress`, `blocked`) and `priority: high|medium|low`.
