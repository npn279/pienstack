---
name: pien-review
description: Review a substantive code change (uncommitted diff, commit, branch or MR) or an implementation plan for concrete defects when review is requested. Use instead of a generic code review when the project has pien-* project facts. Do not use for explanations, lookups or CI status checks.
---

# Review

A review is read-only. Do not edit, fix, commit, push or post comments unless the task separately
authorizes it. Paths like `../pien-principles/SKILL.md` are relative to this skill's folder. Read it,
then find and read the project facts.

## 1. Fix the target

- Find the intent and acceptance criteria from the request, the plan, the ticket or the MR.
- Uncommitted work: staged, unstaged and new in-scope files. Branch or MR: the diff from the merge
  base to the exact head. Do not mix in unrelated working-tree changes.
- Read the whole diff and enough callers, tests and contracts to understand every changed path.
  Done when you have read every changed hunk and can name the callers of every changed public
  function, endpoint, event or schema.
- Plan: check it against the pien-plan self-check, the load model and the lenses. Report missing
  decisions as findings.

## 2. Check against the spec

Skip this step only when there is no intent beyond the diff itself; say so in the report. Make one
row for each acceptance criterion or requirement:

| Requirement (quoted) | Where in the diff | Evidence (test or run) | Status: met / partial / missing / wrong |
|---|---|---|---|

Then list behavior in the diff that no requirement asked for (scope creep). Each partial, missing or
wrong row and each unrequested behavior with a real cost is a finding.

## 3. Check against the standards

Read `references/standards.md`. Check the code the change adds or edits against the project's
documented standards (hard rules: cite the file and rule) and against its Design, Tests and
Cleanup baseline (judgement calls: "possible <item>", only with a concrete cost). Skip what lint or
formatting already enforces.

## 4. Review through the lenses

See `references/lenses.md` for the questions. Choose the lenses by size and risk:

| Change | Lenses |
|---|---|
| Under about 50 changed lines, 1-2 files, no project risk area touched | Skeptic |
| Up to about 200 lines or 5 files, no risk area touched | Skeptic, Architect |
| Larger, new architecture, a changed contract, or any project risk area touched | All three |

Use each lens on its own. For a change that needs all three lenses, run each lens in its own fresh
context (a sub-agent, if the harness has one), give it the diff, the spec table, the lens text and
the risk areas, and merge the results yourself. Without sub-agents, do one pass per lens.

- **Architect:** does the design meet the goal and the scale target? Are contracts changed in
  compatible steps?
- **Skeptic:** which inputs, states, orderings, failures or untrusted inputs break it? What is
  claimed but not proven?
- **Minimalist:** what can be deleted? What solves a problem that does not exist yet?

Add the project's risk areas from the facts. If the facts have no scale target, use the plan's
assumed target, or state one, and say so in the report.

## 5. Finding bar

Report a finding only when the change introduces it, you can describe a concrete scenario, the harm
is real (correctness, security, scale, cost or maintainability) and the author can act on it.
Exclude old problems, speculation and style nits that no documented standard covers. Check each
claim against the source. A smell is at most P2.

Severity:
- **P0:** data loss, security breach, cross-tenant access or outage.
- **P1:** wrong behavior on a normal path, or a miss of the scale target.
- **P2:** an edge-case defect, or a maintainability problem with a concrete cost.
- **P3:** minor but actionable.

## 6. External reviewer (only when the user asks)

- Use only the reviewer and model the user's rules allow. Run it read-only from the repository root
  (so it reads the project's `AGENTS.md`), with the exact scope, the three lenses, the project's risk
  areas, the spec table, the standards sources, the finding bar and the severities.
- Verify every finding against the source. Do not accept a finding or a "no findings" on the
  reviewer's word.
- Say in the report that the first pass was external and what you verified.

## 7. Report

- Findings first, most severe first. Each has a `[P0]`-`[P3]` title, a path and line, and one
  paragraph: trigger, wrong behavior, impact. Then the fix options:
  - 1-3 options (A, B, C), each with its effort, risk and effect on other code; include "leave it"
    when that is reasonable;
  - your recommendation and why, citing the principle by title;
  - how to test the fix, when it can be tested.
- If there are none, write `No findings.` Do not invent findings.
- Then: the spec table, the standards sources you checked, the lenses used and why, what you reviewed (base and head), what you
  checked, and what you did not check.

## 8. Fixing findings (only when authorized)

Apply "Fix the root cause, and the pattern" to the cause, not to the line the finding names. Add a
regression test that fails before the fix.
