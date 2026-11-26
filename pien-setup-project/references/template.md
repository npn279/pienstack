# Project facts: <project name>

Read by the pien-* skills. Keep each line short. Link to existing rule files instead of copying them.

## Scope

- Repositories or folders, and which ones agents may edit:
- Owners and hand-off rules for folders agents must not edit:

## Commands

- Nearest test and lint while editing:
- Full local CI before push (must mirror the CI jobs):
- Opt-in or environment-gated tests, when they are required, and the pass rule (for example skipped 0):
- Local runtime check (how to run the real entry point):
- Coding standards files the review checks (beyond lint and formatter configs):

## Scale target

The numbers every hot path must handle with margin. Plans and reviews compare the load model with these.

- Data volume (for example events per month, rows per tenant):
- Tenants, users or workspaces:
- Peak traffic (requests per second, worker frequency):
- Resource limits (database memory, container limits, timeouts):
- How to reproduce the target locally (seed script or fixture):

## Rules

- Branches, worktrees and checkout:
- Migrations and data changes:
- Release notes and rollout steps:
- Delivery: base branch, MR/PR language, required description sections:
- Delegation (which agents, which models):
- Safety (secrets, shared or paid targets):

## Glossary

Only domain terms that are easy to confuse or that agents misuse. One line each: term, meaning,
and what it is not.

-

## Risk areas

Domain rules a review must always check (for example tenant isolation, billing accuracy, signed tokens).

-

## Notes and evidence

- Where task notes, handoff notes and evidence go, and whether they are committed:
