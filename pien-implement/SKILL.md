---
name: pien-implement
description: Implement an authorized feature, plan or bug fix that needs coordinated code changes and verification. Handle small local edits directly. Do not use for read-only questions, reviews or documentation-only work.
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

Test-first does not fit these changes. Name the exception in the report and verify another way:

- configuration or wiring only: run the real entry point;
- schema migrations: run the migration and the tests the facts require against a disposable
  database;
- a throwaway spike or experiment: delete it, or rebuild it test-first before it stays;
- visual-only UI changes: check the rendered result.

When a delegate builds a slice, give it one slice at a time. The brief contains: the slice and its
acceptance check, the seam, the files it may write, "write the test first and paste its failing
run before you write the code", "no commit, push or branch switch", "do not edit existing tests to
make them pass", the verify commands, and a request to paste the raw output of every command it ran
(the red run, the green run, exit codes and skipped counts included). Give it the context you
already have, so it does not rediscover it. Follow the project's delegation checklist if the facts name one. Before the
next slice, check the delegate's diff, confirm the red run fails at the new test's assertion,
rerun the checks yourself, and take the measurement yourself. The delegate's summary is not evidence.

## 3. Keep it simple and safe

- Add only what a requirement or the scale target needs.
- Bound every new query, call, loop, retry, cache and concurrent task.
- Check every new input against "Guard trust boundaries".
- Change contracts in compatible steps.
- Test behavior through public interfaces. Do not mock internal collaborators. Do not compute the
  expected value the same way the code does.
- Do not edit existing tests to make them pass. If an existing test must change, say why.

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
- Exercise the real entry point when wiring, startup or integration changed. Confirm the running
  build uses this source. A build alone does not prove runtime behavior.

## 5. Report

Report in the user's language:
- the changed behavior;
- the evidence, labeled by what it proves and where it ran, including the red and green run of
  each slice's test, or the test-first exception and how you verified it instead;
- the scale numbers, and whether the target was real or assumed;
- what you did not verify;
- deviations from the plan and out-of-scope findings.

Update the task notes where the facts say. If work remains or continues in another session, update
the handoff note (pien-principles "Handoff between sessions").
