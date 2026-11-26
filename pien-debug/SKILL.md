---
name: pien-debug
description: Find the root cause of a bug, failing or flaky test, wrong output or performance problem, and fix it when authorized. Use when something is broken, failing, intermittent, slow or unexpected and the failure has not been reproduced; reading the code is not evidence.
---

# Debug

Paths like `../pien-principles/SKILL.md` are relative to this skill's folder. Read it ("Fix the root
cause, and the pattern" and "Prove it on the real path"), then find and read the project facts.

## Authorization

- **Cause only** (the user asked why, or for the cause and how to fix it, but did not ask you to
  apply the fix): stop after step 4 and give the step 4 report. Keep the repository unchanged: run read-only probes, and put repro scripts, harnesses and
  copies of the code under test in a temporary folder outside the repository. If finding the cause
  needs an edit inside the repository (a log line, a failing test), ask first.
- **Fix**: edits, temporary logs and the fix need implementation authorization.
- Debugging grants no commit or push.

## Redact

Write `<REDACTED>` in place of every secret, token, signed header, password or personal value in
the commands, output and captured payloads you show. Read credentials from environment variables in
the loop, so they never appear in the command. Quote only the lines that carry the signal. If the
redacted output is not enough to find the cause, say so and ask.

## 1. Build a feedback loop

Make one command that drives the real bug path and checks the user's exact symptom. The loop is
done when it is:

- **red**: it fails on this bug, with the user's symptom, and will pass once the bug is fixed (not
  "it ran without error");
- **tight**: it runs in seconds and gives the same verdict every run;
- runnable by you, without a person in the loop;
- already run once, with the command and its (redacted) result shown.

When the project facts have "Run the app" steps, start from them to reach the real path. Ways to
build it, in order: a failing test at the right seam, an HTTP call to a local server, a CLI
run with a fixture, a replay of a captured payload, a small harness, a loop of many random inputs, a
bisect script between a good and a bad state, or a diff of old and new versions on the same input.

Read code only to find where to drive the bug path. Do not commit to a cause before the loop is red.

- **Build, test or environment failure**: suspect state before code. Check, in order: environment
  (versions, missing dependencies, stale caches, environment files the tool picks up), configuration,
  leftover files (locks, temporary files, partial writes), whether the running build or image comes
  from this source, and only then the code.
- **Performance problem**: the loop is a baseline measurement (timing, memory, query plan, call
  count) at realistic data volume. Measure first, fix second.
- **Intermittent bug**: raise the reproduction rate (repeat the trigger many times, run in parallel,
  add load, narrow timing windows) until the loop goes red often enough to debug against.
- **No loop possible** (production only, logs only): say what you tried. Rank hypotheses from the
  evidence you have, label the result "not reproduced", and ask for access, a redacted artifact or
  permission to add temporary instrumentation.

## 2. Reproduce and minimise

Confirm that the loop shows the user's symptom, not a nearby failure. Cut inputs, data and steps one
at a time, re-running the loop after each cut, until every remaining part is needed for the failure.

## 3. Hypothesise

First name the 2-3 known failure classes the symptom could be (for example N+1 query, lost
update, cache stampede, poison message, stale build), each with the observation that tells it apart
from the others. A named class brings its usual causes, probes and places where the same pattern
hides.

Then write 3-5 ranked hypotheses. Each states a prediction: "if X is the cause, changing Y makes the
bug go away." Show the list to the user if they are present; do not wait if they are not.

## 4. Test hypotheses

Change one thing at a time; each probe tests one prediction. Tag every temporary log with a unique
prefix (for example `[DEBUG-a4f2]`) so one search removes all of them.

When two fixes or probes that share one premise have failed, suspect the premise. Write it as one
sentence ("the worker receives each message once"), find an observation that would differ if it
were false, and make it before the next fix.

Stop here if the user asked only for the cause, or for the cause and how to fix it. The report
contains:

- the cause in one sentence, with its evidence (the loop command and its redacted result), and a
  short timeline of one concrete case ("10:00:01 worker A takes #123; 10:00:31 the timeout ends and
  the queue redelivers; worker B also processes #123"), written per "Explain in plain words, with
  examples" in pien-principles;
- the proposed root-cause fix, not a guard around the symptom ("Fix the root cause, and the
  pattern");
- other places with the same pattern;
- the seam for the regression test;
- the risk of the fix: one-way doors, changed contracts, project risk areas.

If the fix is substantive, offer pien-plan for it.

## 5. Fix (when authorized)

- Apply "Fix the root cause, and the pattern".
- Write the regression test at a seam that runs the real bug pattern. Watch it fail, apply the fix,
  watch it pass. If you forced the failure by changing code or a fixture, diff against the original
  to confirm the change took effect. If no such seam exists, report that as a finding.

## 6. Clean up and record

- Re-run the original (not minimised) loop. Remove the tagged logs and throwaway code.
- Write the confirmed cause in the commit or MR text.
- If this kind of bug can recur, run pien-retro.
