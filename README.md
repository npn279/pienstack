# pienstack

A set of engineering workflow skills for coding agents, shared by Claude Code, dsh, Codex and Cursor: plan, implement, review, debug, explain, deliver, retro and project setup.

## Skills

| Skill | Purpose |
| --- | --- |
| `pien-debug` | Find the root cause of a bug, failing or flaky test, wrong output or performance problem, and fix it when authorized. |
| `pien-deliver` | Carry out explicitly requested commits, rebases, pushes or merge/pull request creation. |
| `pien-explain` | Explain how code works, where something lives or should live, or why it was built this way. |
| `pien-implement` | Implement an approved plan, ticket, feature or bug fix, including small ones and delegated work. |
| `pien-plan` | Plan a substantive feature or bug fix before coding, when the user asks for a plan or design, or when the right approach is not obvious. |
| `pien-principles` | Shared engineering principles and the project-facts lookup that the other skills read by path. |
| `pien-retro` | Turn a mistake, user correction, incident or rework into a lasting fix in tests, checks, skills or project facts, or audit skills, facts and memory for stale or duplicate rules. |
| `pien-review` | Review a substantive code change or an implementation plan for concrete defects when review is requested. |
| `pien-setup-project` | Create or update a project's facts file that the `pien-*` skills read (commands, scale target, rules, risk areas). |

`pien-principles` is read by the other skills and is not invoked automatically.

## Install

```bash
./install.sh             # install or update the links
./install.sh --dry-run   # show what would change, change nothing
./install.sh --uninstall # remove this repository's links
```

The script symlinks each skill folder into the skills directory of every installed tool (`.claude`, `.dsh`, `.codex`, `.cursor`), so edits in this repository apply everywhere at once. It is safe to rerun after adding or renaming a skill: unchanged links are left alone and links to removed skills are pruned.

## Evals

`evals/run.sh` checks that each prompt in `evals/cases.tsv` triggers the expected skill. Run it
after editing a skill's `description:`. See [evals/README.md](evals/README.md); each run uses the
usage of the account `claude` is logged in with.

## Project facts

The skills find project facts through the "Project facts" section of [`pien-principles/SKILL.md`](pien-principles/SKILL.md); use [`pien-setup-project`](pien-setup-project/SKILL.md) to create or update the facts file.
