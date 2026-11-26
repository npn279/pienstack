# Delegating a slice

Read this when a delegate (another agent or model) builds a slice.

## The brief

Give the delegate one slice at a time. When the plan has a slice list, take the next slice on the
frontier (every blocker done) and never run two delegates that write the same files. The brief
contains:

- the goal in one or two sentences, and the slice with its acceptance check;
- the seam, and the files it may write (and the ones it must not);
- "write the test first and paste its failing run before you write the code";
- "no commit, push or branch switch";
- "do not edit existing tests to make them pass";
- the verify commands, and a request to paste the raw output of every command it ran (the red run,
  the green run, exit codes and skipped counts included).

Give it the context you already have, as pointers (plan, files, commands) plus the facts it cannot
find by looking, so it does not rediscover them. Follow the project's delegation checklist if the
facts name one.

## Checking the result

Before the next slice: read the delegate's diff, confirm the red run fails at the new test's
assertion, rerun the checks yourself, and take the measurement yourself. The delegate's summary is
not evidence. If the result is wrong, send a new self-contained correction brief; after three
failed rounds on one slice, take it over or split it smaller, and say so in the report.
