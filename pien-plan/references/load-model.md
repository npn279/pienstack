# Load model

Read this when the change touches a path whose call rate or data volume can grow.

One row for each such path:

| Path | Caller | Calls per minute | Rows or items per call | Cost per call (tokens / $) | Growth | Bound |
|---|---|---|---|---|---|---|

Compare the rows with the scale target ("Know the load before you choose the design" in
pien-principles). Fill unknown cells with the cheapest safe measurement (a query plan, one timed
call, a row count the user can run). Do not guess silently. A cell you cannot fill and cannot
measure cheaply stops the gate (SKILL.md step 8).
