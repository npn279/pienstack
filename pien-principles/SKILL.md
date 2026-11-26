---
name: pien-principles
description: Shared engineering principles and the project-facts lookup that the other pien-* skills read by path. Type it to read or change the principles.
disable-model-invocation: true
---

# Engineering principles

Other skills cite these principles by title, not by number. Each principle has a rule and a test
you can apply; some have a real failure. When a principle conflicts with the project facts, the
project facts win; record the conflict in the plan or report.

## Project facts

The pien-* skills describe how to work. The project facts describe one project: commands, scale
target, rules and risk areas. To find them:

1. Walk up from the current directory to `$HOME`, also above the Git root. The first `AGENTS.md` or
   `CLAUDE.md` with a section `## Agent skills` names the facts file.
2. If there is no such section, use `docs/agents/project-facts.md` in the repository, if it exists.
3. If neither exists, the project has no facts. Continue with what the repository shows, say so in
   the report, and offer pien-setup-project.

## Handoff between sessions

A summary made by compaction or a new session keeps what happened and loses why. When a task
continues in another session, by another agent or by another person, keep a handoff note where the
facts say task notes go (or, without facts, give it in chat for the user to keep).

- Write or update it at each phase boundary (plan approved, slice done, implementation ready,
  review done) and before you stop with work left.
- Contents: the goal and scope; the decisions with their reasons and the rejected options; the
  current state (branch, commits, what works); the evidence so far, with commands; what is not
  verified; the next step. Link files and commands; do not copy them.
- At the start of a task, look for its handoff note and read it before anything else. Treat it as a
  secondary source: check its claims against the code and the commands before you build on them.

## Know the load before you choose the design

Rule: for every path whose call rate or data volume can grow, know who calls it, how often, how
much data it reads, how that data grows, and what each call costs (tokens or money for LLM and paid
APIs). Compare it with the project's scale target.

Test: you can write "cost per call × calls per minute × fan-out × growth" with numbers, and it stays
inside the target with margin. Paid calls also have a budget, a cache or a cap.

Failure: a credit query re-valued a month of raw ledger rows. The dashboard, an alert worker (every
30 s) and quota settlement (every 5 s) all called it. Each call needed 1 GB of planner memory, and
the database host froze when a tester seeded realistic data.

If the facts have no scale target: ask the user for one number, or state an assumed target and label
every result "measured against assumed target N".

## Choose the simplest design that meets the scale target

Rule: a concrete target stops both under-design and over-design. Build for the target, not for
imagined growth beyond it, and not for today's small test data.

Test: for each part of the design, name the requirement or target number that needs it. If you
cannot, delete that part.

## Get the data shape right first

Rule: choose the data structures from the dominant access patterns before you write logic. Repeated
reads of derived values call for a stored aggregate, a cache or a counter, not a recompute on every
read. Structural decisions keep options open; code-level decisions stay simple. Three similar lines
are better than an early abstraction.

Test: for the hottest read, you can say which stored structure answers it and how many rows it reads.

## Redesign, do not bolt on

Rule: ask "if we had this requirement on day one, what would we build?" Build that, and deliver it
in small steps. Do not add a special case beside the old design.

Test: the new code has no branch that exists only because the old design did not expect this case.

## Bound everything that can grow

Rule: every query, call, loop, queue, retry, cache and concurrent task has a limit: timeout, size,
count, TTL or slot. A failure stays inside one request, user or tenant; it does not take down the host.

Test: for each new unbounded item you can name the limit and what happens when it is reached.

## Make operations idempotent

Rule: a write, job, message handler or migration step reaches the same end state no matter how
many times it runs or where the last run stopped. Retries, redelivery, worker restarts and
concurrent callers are normal. Use idempotency keys, unique constraints, upserts or a
reconciliation step. When concurrent writers share state, serialize access with structure (a lock,
a single owner, a database constraint), not with an instruction.

Test: you can answer "what if this runs twice?", "what if the last run crashed halfway?" and "what
if two run at once?", and each answer is "same end state".

## Guard trust boundaries

Rule: check authentication and authorization where the data is owned, not only at the caller. One
tenant or user can never reach another's data. Secrets and personal data never reach logs, traces,
error messages or prompts. Treat every external input, including model output, as untrusted: no
string-built SQL, shell or templates, and no tool action taken only because input text asks for it.

Test: for each new input, you can name who may send it, where it is checked, and what it can reach.

## Change contracts in compatible steps

Rule: during a deploy, old and new code run at the same time. Change schemas, APIs, events and
settings in compatible steps: expand, migrate, contract. Avoid long locks on large tables. Backfill
in bounded batches. Every change has a rollback, or a named forward fix when rollback is impossible.

Test: you can list every consumer of each changed contract and say why it keeps working at each step.

## Fix the root cause, and the pattern

Rule: reproduce first. Ask "why" until you reach the cause. A guard that hides the symptom, a special
case for the failing input, a weaker test or a retry loop is not a fix. Search for the same pattern
elsewhere and fix every instance, or make it impossible.

Test: you can state the cause in one sentence, and the regression test fails without the fix.

## Prove it on the real path

Rule: "tests pass" and "it compiles" are not proof. Exercise the real path, at the target scale when
load matters, with production-like settings. Label every piece of evidence with what it proves and
where it ran. Check delegate output against the artifact (diff, test run), never against the
delegate's summary.

Test: every claim in the report points to a command and its result.

## Subtract before you add

Rule: remove dead code, unused options and pass-through layers before you add new ones. An
abstraction with one implementation and one caller is a cost, not a seam.

Test: deleting any new layer would spread complexity to its callers. If it would not, delete it.

## Explain in plain words, with examples

Rule: technical terms help you reason and find known solutions; the user reads plain words. In
plans, questions and reports for the user, say the behavior and its result first, and put the term
after it as a label with a short meaning on first use. Terms in the project glossary or the ticket
need no meaning. Use at most 2-3 new terms per plan or report. Give one short, concrete example
for each problem statement, decision and cause: an input and its result, with real numbers, IDs or
timestamps.

Test: a reader who does not know the terms can answer each question without asking what it means,
and each example names a concrete input and result.

Example: not "Use invoice_id as the idempotency key?" but "If the same invoice is uploaded twice,
skip the second one? Uploading #123 again returns the first result, with no second LLM call (an
idempotency key)."

## Turn lessons into structure

Rule: when the same mistake happens twice, make a test, a lint rule, a script or a checklist line
catch it. A note that says "remember to" is the weakest fix.

Test: the lesson has a check that would fail if the mistake happened again.
