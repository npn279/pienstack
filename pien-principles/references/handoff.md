# Handoff between sessions

Keep a handoff note where the project facts say task notes go (or, without facts, give it in chat
for the user to keep).

- Write or update it at each phase boundary (plan approved, slice done, implementation ready,
  review done) and before you stop with work left.
- Contents: the goal and scope; the decisions with their reasons and the rejected options; the
  current state (branch, commits, what works); the evidence so far, with commands; what is not
  verified; the next step and the skill to run for it (for example "pien-implement, slice S3").
  Link files, plans, ADRs and commands; do not copy them. Write `<REDACTED>` for secrets, tokens
  and personal data.
- At the start of a task, look for its handoff note and read it before anything else. Treat it as a
  secondary source: check its claims against the code and the commands before you build on them.
