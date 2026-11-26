---
name: pien-plan
description: Plan a substantive feature or bug fix before coding, when the user asks for a plan or design, or when the right approach is not obvious. Do not use for explanations, lookups, status checks, reviews or small local edits.
---

# Plan

The plan is the deliverable. Do not edit source while planning. A plan does not authorize
implementation; only the user's request does (step 8). Return the plan in chat; write it to the
task notes only when the facts name a path and the user wants it stored, or when the work will
continue in another session (pien-principles "Handoff between sessions").

Paths like `../pien-principles/SKILL.md` are relative to this skill's folder.

## 1. Load context

- Read `../pien-principles/SKILL.md`, then find and read the project facts (its "Project facts"
  section).
- Read the relevant code, its direct callers and tests, and the decision records (ADRs) for that
  area if the project has them. Separate verified facts, reported symptoms and assumptions.

## 2. Triage

After that quick read: if the change is small and the approach is obvious (1-2 files, an established
pattern), say so and skip the plan. When you skip, still say in one sentence why the change fixes the
cause or meets the need at its source, not only the symptom. Do not skip when the change touches a
path whose call rate or data volume can grow, or a project risk area. Otherwise continue.

## 3. Settle the problem

- Feature: write one concrete caller example with input, observable result and errors.
- Bug: write the trigger, the expected behavior and the evidenced cause. If the cause is not
  evidenced, plan the pien-debug loop first.
- Write what is out of scope.
- Challenge the request: what problem is behind it, and could a smaller change (to the requirement,
  the data or the flow) remove the problem instead of solving it? If so, put that option to the user
  as a decision in the first round.

### Name the problem

Skip this when triage (step 2) skipped the plan. A standard name finds the known solutions and
their traps; a home-made description does not.

- List the 2-3 known problems the request could be. For each, give its standard name and the sign
  that tells it apart from the others (for example "dual write: the row is in the database, but
  no message is on the queue").
- Check each sign in the code, logs or data yourself. If no check can tell them apart, make the
  choice a first-round question.
- For the chosen problem, write 1-2 standard solutions and what the request did not mention but
  should care about (cost per retry, retries and their limit, how a stuck item is seen).
- Rewrite the problem statement in these terms. Use it in the plan and in prompts to delegates.

Done when the problem has a name, a checked sign, and a rewritten statement. If no known problem
fits, say so in one line.

### Resolve open decisions in rounds

List the decisions the plan depends on (scope, behavior, contracts, rollout, trade-offs). Facts
are your job: look them up in the code, tools or data, and never ask the user for one you can find.
Decisions are the user's.

- Each round, ask every open decision whose prerequisites are already settled. Number each one,
  give your recommended answer, and word it so that "yes" accepts the recommendation.
- Ask each decision by what it changes for the user, with one short example of each option's
  result, not by the name of a technique ("Explain in plain words, with examples"). A choice that
  does not change behavior, cost, contracts or rollout is yours: make it in step 5.
- Hold a question that depends on an answer still open in this round for a later round. While you
  look up a fact, hold only the questions that depend on it; ask the rest now.
- A question that talk cannot settle (how a screen should feel, which of two shapes reads better)
  becomes a throwaway experiment or prototype (step 5), not another round.
- If the open decisions do not fit in about four rounds, propose splitting the work first.
- After each round, recompute what is open and ask the next round.
- Done when no decision is open or silently assumed, and the user, if present, confirms that you
  both understand the change the same way. If the user is absent, state each recommendation as an
  assumption in the plan.
- If the user already authorized implementation, ask only the decisions that would stop the gate
  (step 8); take your recommendation for the rest and record it as an assumption.
- If steps 4-5 raise a new decision (for example a choice between approaches), run another round
  then.

## 4. Load model

List every path the change touches. For each path whose call rate or data volume can grow, read
`references/load-model.md` and fill its row. For every other path write one line: "not hot: <path>
(<reason>)". Done when every touched path has a row or a "not hot" line.

## 5. Choose the approach

- If one approach is clearly right, state it and why, and still write one line:
  "Rejected: <the strongest other approach>: <why not>".
- Otherwise sketch 2-3 approaches, one line each: what it does, cost under the load model, risk.
  Write a "Rejected" line for each approach you do not choose.
- Include at least one standard solution from "Name the problem", or say in one line why none
  fits.
- Choose the simplest approach that meets the target ("Choose the simplest design that meets the
  scale target"). Apply "Redesign, do not bolt on".
- If the choice depends on an unknown, plan a small throwaway experiment first and say which answer
  picks which approach.

## 6. Write the plan

- Smallest complete change, by component, with the owner of each rule and the data shape.
- Thin first slice: the smallest end-to-end path you will build and measure first.
- Slices: if the work needs more than one slice, or slices will go to delegates or other sessions,
  read `references/slices.md` and write the slice list with its blocking edges.
- Acceptance criteria, each mapped to one observable check. Every hot path has a check at the scale
  target.
- Test seams: the public interfaces where the test-first tests go, what each one catches, and why
  it is the highest seam that runs the real behavior.
- Security: new inputs, permissions and data exposure ("Guard trust boundaries").
- Contracts and rollout: every changed schema, API, event or setting, its consumers, the compatible
  steps, the deploy order, and the rollback or forward fix ("Change contracts in compatible steps").
- Steps that need separate authorization.
- Open questions: only the ones that change behavior or authorization and that the rounds above
  did not settle.
- Idempotency: for each new write, job or handler, how it behaves on retry, crash and concurrent
  runs ("Make operations idempotent").
- Decision records: mark each decision that is hard to reverse, surprising without context, and the
  result of a real trade-off as "ADR". After the user approves the plan, write each one per
  `references/adr.md`. A decision missing any of the three gets no record.

## 7. Self-check

- Every hot path has a load row and a scale check; every other touched path has a "not hot" reason.
- Every part of the design traces to a requirement or to the scale target.
- Security and contract sections are filled or say "none" with a reason.
- The plan cites by title the principles that drove the main decisions.
- The request was challenged, and the chosen approach has at least one "Rejected" line.
- The problem has a standard name (or "none fits"), and the approaches include a standard solution.
- The problem statement and each decision have a concrete example, and every term the user may not
  know has a short meaning on first use.
- With more than one slice: each slice has its blocking edges and an acceptance check, and fits one
  delegate brief.

## 8. Gate

If the user asked only for a plan (or said not to implement yet), stop after the plan.

If the user authorized implementation together with the plan (for example "do ticket X", "fix
this"), check the gate. Stop, show the plan and ask when any of these is true:

- An open decision changes behavior, or the request conflicts with the code or with itself.
- The change has a one-way door: a data migration or data fix, deleted data, a changed public
  contract (schema, API, event, setting), or a message sent outside the system.
- The change touches a risk area named in the project facts.
- A load-model cell is unknown and you cannot measure it cheaply.

Otherwise write each recommendation you chose as an assumption in the plan, say that the gate
passed, and continue with pien-implement. The implementation report repeats the plan and its
assumptions, so the user can correct them.
