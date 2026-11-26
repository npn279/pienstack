---
name: pien-explain
description: Explain how code works, where something lives or should live, or why it was built this way, so the user understands it. Use for walkthroughs, onboarding, "how does X work", "why is X like this" and "where should this go" about the user's code. Do not use for bug hunts, reviews or general concepts unrelated to the code.
---

# Explain

An explanation is read-only. Do not edit, fix, commit or push. Paths like
`../pien-principles/SKILL.md` are relative to this skill's folder.

## 1. Aim

- Read `../pien-principles/SKILL.md` ("Explain in plain words, with examples"), then find and read
  the project facts (its "Project facts" section), including the Glossary and the Decisions folder.
- Sort the question: **how** (runtime flow, structure), **where** (placement, ownership, layer) or
  **why** (rationale, history). One question can be several.
- Read from the conversation why the user asks (about to change it, reviewing it, debugging it, new
  to it) and what they already know. Put the depth there; skip what they plainly know.

Done when you can write in one line what the user should understand at the end.

## 2. Find the facts

- **How**: start where a user or caller touches the code (an endpoint, a command, a job, a UI
  action). Follow one concrete input through every hop to its result, noting `file:line` for each.
  Read the tests for the intended behavior.
- **Where**: find the modules that already own similar data and rules, and who calls them. Check
  the project rules, ADRs and the existing layering. Name the owner by the data it owns.
- **Why**: answer from the record, not from the code. Read the history of the lines (`git log -L`,
  `git blame`), the commit messages, the MR or PR discussion, the ADRs and the tickets, and cite
  them. Mark your own reading as "inferred". Say what the record does not answer.
- When a claim is cheap to check by running something read-only (a test, a script against a
  fixture, a query on a local copy), run it instead of guessing. Never run anything with side
  effects on shared, production or paid targets.
- For a large area, give each subsystem to its own fresh context (a sub-agent, if the harness has
  one) with the question and "return findings with `file:line`"; merge the results yourself.

Done when every claim you will make has a `file:line`, a commit, ADR or ticket, or a command and
its output, or is labeled "inferred" or "unknown".

## 3. Explain

- Lead with the answer in one or two sentences: what the thing is in general terms (its standard
  name, if it has one), then what it does here.
- Then walk one concrete case with real values: the input, each hop and what it changes, the
  result. Example: "POST /checkout with `{apple: 1}` → `checkout()` reads stock 10
  (`shopkit/checkout.py:6`) → writes 9 (`:9`) → creates order #1."
- Use the Glossary terms. A new term gets a short meaning on first use; at most 2-3 new terms.
- For three or more moving parts, draw a short series of small diagrams (Mermaid or text), each
  adding one part to the last, instead of one diagram with everything.
- Keep verified, inferred and unknown apart, and show the references inline.
- Give the smallest complete answer, then stop. End with the 2-3 threads worth going deeper on
  (for example "the error path", "why there is no lock") and follow the user's choice. A list of
  functions is reference, not explanation.

Write in the user's language.

## 4. Hand off

- A defect or risk found along the way: report it with its location and a one-line trigger, and
  offer pien-debug or pien-review. Do not fix it.
- A term the user and the code use differently, or a decision with no record: offer a Glossary
  line or an ADR (pien-retro routes it).
