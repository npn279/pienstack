---
name: pien-retro
description: Turn a mistake, user correction, incident or rework into a lasting fix in tests, checks, skills or project facts, or audit skills, facts and memory for stale or duplicate rules. Use after an incident, after a large task, when the user corrects the same kind of thing again, or when asked to audit or prune.
---

# Retro

Read `../pien-principles/SKILL.md` (relative to this skill's folder; "Turn lessons into
structure"), then find and read the project facts.

## 1. Collect

Read the primary source: the session (or the one the user names), its commands, diffs and
corrections, not a summary of it. List what went wrong or cost time:

- **Mistakes**: failures, user corrections, review findings, wrong first approaches.
- **Missing or broken checks**: a mistake a test, lint rule or CI job could have caught. A check
  that exists but is not wired into CI, or that skips without failing, is itself a finding; read the
  project's check commands before you propose a new one.
- **Navigation**: time spent finding the right file, command or rule. A pointer in the facts or
  `AGENTS.md` may fix it.
- **Information access**: something the agent needed but could not read (logs, a dashboard, a
  read-only query).
- **Tool cost**: expensive or repeated tool calls that a script or a narrower command would replace.
- **No-ops**: instructions in skills, facts or memory that did not change behavior, or that are
  stale.

For each item write the symptom, the cause, and the step where it should have been caught (plan,
implement, debug, review or deliver).

## 2. Route each lesson to the strongest layer

| Lesson type | Where it goes |
|---|---|
| Can be checked by a machine | A test, lint rule, script or CI job in the project |
| Project-specific rule or number | The project facts file or its checklist |
| Domain term that was confused or misused, or that a plan settled | The Glossary in the project facts |
| Applies to every project | An pien-* skill or pien-principles, with the real failure as the example |
| User preference about how to work | The agent's memory or the user's own rules |
| One-off | Nowhere; say why |

Prefer a machine check over a written rule. If a lesson repeats an existing rule that was ignored,
make the rule stronger (an example, a checklist line, a required table) instead of writing it twice.
Keep each rule in one place; link to it from elsewhere.

When a change edits a skill, facts file, `AGENTS.md`, `CLAUDE.md`, checklist or memory, read
`references/writing-rules.md` first and apply it to the lines you add.

## 3. Prune

For every line you add to a skill, facts file or memory, look for lines in the same file that are
stale, duplicated or no-ops, and propose deleting them. A rule that a new machine check now
enforces is deleted.

## 4. Propose, then apply

Show the list, most severe first, with the target file and the exact change (additions and
deletions) for each lesson. Apply only what the user approves. Changes to shared skills affect every
project and every person who uses them; say so.

## Audit mode

Use it when the user asks to audit or prune, or offer it at the end of a retro when the same files
have grown over several retros. It reviews the documents themselves, not one session.

1. Read the skills, the project facts and linked checklists, the `AGENTS.md` or `CLAUDE.md` files
   the lookup finds, and the agent's memory index and files.
2. Check each document against `references/writing-rules.md` and list, by file:
   - **stale**: refers to code, commands, tools, people or tickets that no longer exist or have
     changed (check by looking, not from memory);
   - **duplicate**: the same rule in more than one place (keep the strongest place, link the
     others);
   - **conflict**: two rules that disagree (propose which wins and why);
   - **no-op**: a line that does not change behavior;
   - **enforced**: a rule a machine check now enforces (delete the text);
   - **promote**: a rule that keeps being broken and could become a check, or a lesson repeated in
     2 or more places that belongs in a principle.
3. Show the list with the exact change for each item, most valuable first. Apply only what the user
   approves.
