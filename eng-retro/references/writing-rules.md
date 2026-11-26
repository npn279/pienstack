# Writing rules for agent-facing documents

Apply these rules when you add to or change a skill, a project facts file, an `AGENTS.md` or
`CLAUDE.md`, a checklist, or the agent's memory.

## Always-loaded text

A skill description, an `AGENTS.md` line and a memory index line sit in context on every turn.
Each word costs on every turn, whether or not it is used.

- A description says what the skill is for and lists the distinct cases that should trigger it.
  Put the main word first. One trigger per case; drop synonyms that name the same case.
- An `AGENTS.md` or memory index line is a pointer: what the target is and when to read it. Put the
  rule itself in the target file.
- A skill that only a person starts, or that other skills only read by path, does not need to be
  model-invoked (`disable-model-invocation: true`); then its description costs nothing.

## Structure

- Steps are what the agent does, in order. Reference is consulted on demand (rules, lists, formats).
- Keep in the main file what every run needs. Move to a `references/` file what only some runs
  need, and point to it with the condition for reading it.
- Keep a concept's rule, test and exceptions under one heading.
- End every step with a done condition the agent can check ("every changed hunk read", "the test
  fails at its assertion"), not a feeling ("understand the code").

## Wording

- State the behavior you want. Write a prohibition only for a hard limit, and pair it with the
  behavior to do instead.
- Use one short, well-known word for a repeated idea (for example "red" for a test that fails on
  the bug) and use the same word everywhere.
- Give a real failure as the example for a rule that was ignored before.

## Pruning

- One rule, one place. Other files link to it.
- Do not restate what the environment already says (scripts, config, `--help`, directory layout).
  Write only what the agent cannot find by looking: the unwritten convention, the reason, the trap.
- Delete a sentence that does not change the agent's behavior compared with its default. If unsure,
  run the document and compare.
- Delete stale lines: rules for code, tools or commands that no longer exist, and rules that a
  machine check now enforces.
