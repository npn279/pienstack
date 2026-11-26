# Decision records (ADR)

Read this when the approved plan has a decision marked "ADR".

## When

Write a record only when all three are true:

1. **Hard to reverse**: changing your mind later costs real work or data.
2. **Surprising without context**: a future reader would ask "why did they do it this way?"
3. **A real trade-off**: there were genuine alternatives and you chose one for specific reasons.

If any is missing, write nothing; the plan or the commit message is enough.

## Where

The folder the project facts name under "Decisions". Without one, use `docs/adr/` in the
repository and create it only when the first record is written. Name files
`NNNN-<slug>.md`, numbered after the highest existing one.

## Format

```markdown
# NNNN: <decision as a short statement>

Status: accepted (<date>)

## Context
The problem and the forces, with one concrete example.

## Decision
What we do.

## Rejected
- <option>: <why not>

## Consequences
What becomes easier, what becomes harder, and what would make us revisit this.
```

Keep it under one screen. Link the plan, ticket or MR; do not copy them. A later decision that
replaces this one gets its own record, and this one's status becomes "superseded by NNNN".
