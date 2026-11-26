---
name: pien-implement
description: Implement an approved plan, ticket, feature or bug fix, including small ones and work handed to a delegate agent. Handle only unplanned trivial edits (a typo, a rename) directly. Do not use for read-only questions, reviews or documentation-only work.
---

# Implement

Implementation does not authorize commit, rebase, push, MR or deploy. Paths like
`../pien-principles/SKILL.md` are relative to this skill's folder.

## 1. Prepare

- Read `../pien-principles/SKILL.md`, then find and read the project facts (its "Project facts"
  section).
- Use the branch and checkout rules from the facts. Preserve unrelated changes.
- If there is no approved plan and the work is substantive, run pien-plan steps 3-5 (problem and
  open decisions, load model, approach) and its gate (step 8) before you edit. Edit only if the gate
  passes; otherwise stop and ask. For a bug whose cause is not evidenced, run pien-debug first.
- Delegation: if the user's own rules name a delegate (another agent or model), follow them;
  otherwise do the work yourself. The skill does not assume any tool.

## 2. Build in thin slices

- Build the smallest end-to-end path first, test-first (see "Test first" below).
- For a hot path, measure the first slice at the scale target before you add variants: seed data at
  that volume and record time, memory, and query or call counts (tokens for LLM calls). If the facts
  have no target, use the plan's assumed target and label the results "measured against assumed
  target N".
- If the measurement misses the target, stop and return to the approach. Do not tune around a wrong
  design.
- Then add the next slice. Each slice keeps the system working.
- A slice is done when its test went red for the right reason and then green, the measurement (for
  a hot path) is recorded, and you have read its diff.

### Test first

Each slice is one red-green-refactor cycle at a public seam:

1. **Red**: write one test for the slice's behavior at the seam the plan names. Run it and show that
   it fails at its assertion, for the reason the slice will fix. A failure from an import error,
   missing fixture or typo is not red; fix the test and run it again.
2. **Green**: write only the code that makes this test pass. Run it and show that it passes.
3. **Refactor**: clean up the slice's code and test names with the tests still green. Leave changes
   outside the slice to review.

Choose the seam yourself: the highest public interface that runs the real behavior (an endpoint, a
command, a public function, a job entry point), preferring seams that existing tests already use.
Write in the plan or report why that seam catches the behavior. Ask the user only when the seam
choice changes scope or behavior.

Test-first does not fit configuration or wiring only, schema migrations, throwaway spikes, or
visual-only UI changes. For those, read `references/test-first-exceptions.md`, name the exception
in the report and verify the way it says.

When a delegate builds a slice, read `references/delegation.md` first.

## 3. Keep it simple and safe

- Before the first slice, read `../pien-review/references/standards.md`, then the project standards
  files it tells you to find. Write new code to those rules and avoid the smells it lists; review
  checks the same list.
- Add only what a requirement or the scale target needs.
- Bound every new query, call, loop, retry, cache and concurrent task.
- Check every new input against "Guard trust boundaries".
- Change contracts in compatible steps.
- Test behavior through public interfaces. Do not mock internal collaborators. Do not compute the
  expected value the same way the code does.
- Do not edit existing tests to make them pass. If an existing test must change, say why.
- Before verify, clean the diff: remove debug prints, tagged temporary logs, commented-out code,
  unused imports and helpers, and comments that only restate the code. Keep comments that say why
  (a constraint, a trap, a link to the decision).

Scope:

- Change only what the plan or request covers. When you find a problem outside it (a bug, dead
  code, a missing test elsewhere), write it in the report with its location; leave the code as it
  is.
- When the plan turns out wrong or incomplete (a wrong assumption, a missed caller, a measurement
  that misses the target), stop and say what is wrong and what you propose. Do not depart from the
  plan silently. A small, obvious correction that does not change behavior, contracts or scope may
  go ahead; list it in the report.

## 4. Verify

- Run tests and scripts only against mocks, temporary resources or a disposable local target.
  Shared, production or paid targets need explicit authorization for that target.
- While editing: the nearest tests and lint.
- Before you report ready: the project's full local CI command, the opt-in tests the facts require
  for the touched area (with the pass rule the facts name), and the scale check for hot paths.
- If a failure looks unrelated, reproduce it on an unchanged baseline before you call it unrelated.
- Exercise the real entry point when wiring, startup or integration changed, using the "Run the app"
  steps in the project facts when they exist. Confirm the running build uses this source. A build
  alone does not prove runtime behavior.

## 5. Independent review

The author of a change cannot be its only reviewer. Choose by the pien-review lens table:

- **Skeptic-only size** (under about 50 changed lines, 1-2 files, no risk area, no changed
  contract): read the whole diff once more against the plan and the Skeptic lens yourself.
- **Anything larger**: run pien-review on the diff in a fresh context that did not write the code
  (a sub-agent, if the harness has one). Give it pointers (the plan, the diff range, the facts
  path), not your summary of the change. Check each finding against the source.

Fix P0 and P1 findings that fall inside the plan and the authorization, then rerun the affected
checks. Report the rest. If no fresh context is available, do one pass per lens yourself and label
the report "self-review only; no independent reviewer ran".

## 6. Report

Report in the user's language:
- the changed behavior;
- the evidence, labeled by what it proves and where it ran, including the red and green run of
  each slice's test, or the test-first exception and how you verified it instead;
- the scale numbers, and whether the target was real or assumed;
- the review: who reviewed (fresh context or self), the findings fixed, and the findings left open;
- what you did not verify;
- deviations from the plan and out-of-scope findings.

Update the task notes where the facts say. If work remains or continues in another session, update
the handoff note (pien-principles "Handoff between sessions").
