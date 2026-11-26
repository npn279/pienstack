# Code standards

pien-implement reads this before writing code; pien-review checks the diff against it. Look only
at code the change adds or edits.

## Sources

Find every file in the repository that says how code should be written: `CONTRIBUTING.md`,
`CODING_STANDARDS.md`, style or architecture docs, the coding rules in `AGENTS.md` or `CLAUDE.md`,
and the standards files the project facts name. Lint and formatter configs show what tooling already
enforces; skip those rules in review.

A documented project rule is a hard rule: cite the file and the rule. Everything below is a
baseline of judgement calls. Where a project rule allows something the baseline would flag, the
project rule wins. In review, report a baseline item only when it has a concrete cost in this
change, and name it as "possible <item>".

## Design

Smells (Fowler, *Refactoring*), each with its usual fix:

- **Unclear name**: a name that does not say what the thing does or holds. Rename; if no honest name
  comes, the design is unclear.
- **Duplicated logic**: the same logic shape in more than one place in the change. Extract it and
  call it from both.
- **Feature envy**: a function that uses another module's data more than its own. Move it to the
  data.
- **Data clump**: the same few fields or parameters travel together. Give them one type.
- **Primitive obsession**: a string or number stands in for a domain concept with rules (an ID
  kind, a currency amount, a status). Give the concept its own type, validated once at creation.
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

Structure:

- **Shallow module**: the interface is nearly as complex as what it hides. Prefer deep modules: a
  lot of behavior behind a small interface. Deletion test: if deleting the module would spread its
  complexity to the callers, it earns its place; if the complexity just moves, inline it.
- **Hypothetical seam**: an interface, port or adapter with only one implementation. One adapter is
  indirection; add the seam when a second one (often production plus test) exists.
- **Scattered state**: booleans or phase flags that must stay in sync, or an if/else chain that
  grows one branch per feature. Encode the domain in a structure (a state machine, a typed model, a
  map or registry, a reducer) so invalid states cannot be written. Keep plain code when the shape is
  local and unlikely to grow.
- **Wide state scope**: prefer return values over mutation, locals over fields, fields over module
  state, module state over globals. Derive a value instead of keeping two copies in sync. A reader
  should find "where does X come from?" and "what can change X?" in under a minute.
- **Validation in the wrong place**: parse external data (requests, CLI arguments, config,
  environment, files, database rows, model output) into typed domain values where it enters, and
  trust those types inside: no repeated validation or redundant null checks in internal code. Keep
  business rules in plain functions without framework or transport types; the shell around them
  stays thin.
- **Impossible states allowed**: in a typed language, make the type system reject invalid
  combinations and unhandled variants, and derive types from the schema that owns the shape
  instead of writing a parallel copy.
- **Hidden dependencies**: a function that creates its own clients, clocks or connections. Pass
  them in, and return results instead of mutating inputs, so the code can be tested at its
  interface.
- **Growing file or function**: the change pushes a file past about 1,000 lines or a function past
  about 100 lines (the project facts may set other limits). Split the new part out first (a
  module, a helper, a subcomponent) and then add to it. Size already over the limit before the
  change is old debt: mention it, do not count it as a finding. Generated files, fixtures and
  data tables are exempt.
- **Legacy API left behind**: when an internal API is replaced and no external user depends on it,
  migrate every caller and delete the old API in the same change. External contracts follow
  "Change contracts in compatible steps" in pien-principles instead.

## Tests

- Test behavior through the public interface: return values, errors, state the caller can read
  back, and effects on outside systems. Private helpers, call order and intermediate data are
  implementation.
- Check each test against two imagined edits. Break the behavior (a wrong value, a skipped or
  doubled effect): the test must fail. Change the internals and keep every observable result: the
  test must pass. Rewrite or delete a test that fails either check.
- Take expected values from the requirement or a worked example, never by recomputing them the way
  the code does.
- Verify through the interface, not a side channel: read a created user back with the API, not
  with a direct database query.
- Mock only at system boundaries: third-party APIs, time, randomness, and sometimes the file
  system or database (prefer a local test database). Never mock your own modules. For external
  calls, prefer one function per operation over one generic request function, so each fake returns
  one shape.
- Name tests by the behavior ("checkout rejects an empty cart"), not by the method or mechanism.
- Assert the error type that callers branch on, not the message text, unless the text is a promise
  to users.
- When a module is deepened or replaced, move the tests to the new interface and delete the tests
  that only pinned the old internals.

## Cleanup

Before verify, and in review, remove what does not belong in the diff:

- debug prints, tagged temporary logs, commented-out code, unused imports and helpers;
- comments that restate the code; keep comments that say why (a constraint, a trap, a link to a
  decision);
- defensive checks or try/catch on paths whose inputs are already trusted;
- casts or suppressions (`any`, `# type: ignore`, lint disables) that only silence a real type or
  lint error; a needed suppression carries its reason on the same line;
- deep nesting that early returns would flatten;
- style that differs from the surrounding file.

Keep behavior unchanged while cleaning, and rerun the checks afterwards.
