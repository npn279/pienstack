# Slices and blocking edges

Read this when the work needs more than one slice, or when slices will go to delegates or other
sessions.

## Rules

- **Vertical**: each slice cuts a narrow but complete path through every layer it needs (schema,
  logic, API, UI, tests), not one layer of many features.
- **Verifiable alone**: a finished slice has an acceptance check (a command and its expected result)
  that passes on its own.
- **One brief**: each slice fits one delegate brief and one fresh context: one behavior, a handful
  of files. If it does not, split it.
- **Prefactor first**: a change that makes the next slices easy ("make the change easy, then make
  the easy change") is its own slice, first, with no behavior change.
- **Blocking edges**: each slice names the slices that must finish before it starts. A slice with
  none can start at once. Two slices that write the same files are never in progress together;
  give one an edge on the other.

## Wide refactors

One mechanical change whose blast radius covers many callers (rename a column, retype a shared
symbol) cannot land green as one vertical slice. Sequence it as expand, migrate, contract:

1. Expand: add the new form beside the old; nothing breaks.
2. Migrate: move callers in batches (per package or folder), one slice per batch, each blocked by
   the expand. CI stays green because the old form still exists.
3. Contract: delete the old form, blocked by every migrate batch.

## Format

Write the list in the plan, numbered in dependency order:

```
S1 <title>: <behavior it delivers, from the user's view>
   Blocked by: none
   Check: <command> → <expected result>
S2 ...
   Blocked by: S1
```

Name areas or modules, not exact file paths; the brief for each slice names its files when it is
written, from the code as it is then.

Ask the user in the first decision round after the list exists: is the size right, are the edges
right, should any slice merge or split? Work the frontier: any slice whose blockers are done.
