# Standards check

## Sources

Find every file in the repository that says how code should be written: `CONTRIBUTING.md`,
`CODING_STANDARDS.md`, style or architecture docs, the coding rules in `AGENTS.md` or `CLAUDE.md`,
and the standards files the project facts name. Lint and formatter configs show what tooling already
enforces; skip those rules in review.

A documented project rule is a hard rule: cite the file and the rule. Where a project rule allows
something the smell list below would flag, the project rule wins.

## Smell list

Smells are judgement calls, never hard violations. Report one only when it has a concrete cost in
this change, and name it as "possible <smell>". Look only at code the change adds or edits.

- **Unclear name**: a name that does not say what the thing does or holds. Rename; if no honest name
  comes, the design is unclear.
- **Duplicated logic**: the same logic shape in more than one place in the change. Extract it and
  call it from both.
- **Feature envy**: a function that uses another module's data more than its own. Move it to the
  data.
- **Data clump**: the same few fields or parameters travel together. Give them one type.
- **Primitive obsession**: a string or number stands in for a domain concept with rules (an ID
  kind, a currency amount, a status). Give the concept its own type.
- **Repeated switch**: the same branching on the same kind appears in several places. Use one map
  or one polymorphic call.
- **Shotgun surgery**: one logical change needs scattered edits across many files. Gather what
  changes together into one module.
- **Divergent change**: one module changes for several unrelated reasons. Split it.
- **Speculative generality**: parameters, hooks or layers for needs nobody has. Delete them.
- **Message chain**: a caller walks `a.b().c().d()`. Hide the walk behind one call on the first
  object.
- **Middle man**: a layer that only passes calls on. Call the real target.
- **Refused bequest**: a subclass or implementation that ignores most of what it inherits. Use
  composition.
