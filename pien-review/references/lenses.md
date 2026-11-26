# Review lenses

Use each lens on its own. When you give a lens to another agent, give it the full text of that lens.

## Architect (structure, scale, contracts)

- Does the design serve the stated goal, or a goal the author assumed?
- For each changed read or write path: who calls it, how often, how much data per call, how does it
  grow? Does it stay inside the scale target (real or assumed)?
- Does a hot path recompute from raw data on every read?
- Does a paid call (LLM, external API) run per request when it could run per change? Is there a
  budget, cache or cap?
- Which assumption about scale, concurrency or ordering breaks first?
- During deploy, old and new code run together. Does every changed schema, API, event or setting
  stay compatible? Is there a long lock, an unbounded backfill, or no rollback?
- Where does responsibility leak between components? Which coupling hurts when requirements change?

## Skeptic (correctness, security, proof)

- Which inputs, states or orderings break it? What about empty, very large or malformed input?
- What happens under concurrency, retries, timeouts, cancellation and partial failure?
- What if a write, job or handler runs twice, crashes halfway, or runs twice at once? Does it
  reach the same end state?
- Which errors are swallowed or unhandled?
- Which input crosses a trust boundary? Is authorization checked where the data is owned, not only
  at the caller? Can one tenant or user reach another's data?
- Do secrets or personal data reach logs, traces, errors or prompts?
- Injection: string-built SQL, shell or templates; model output or input text that triggers actions.
- Which claim is not proven by a real run? Does a test pass by construction, or only on small data?
- Is the fix at the root cause, or does it hide one case?

## Minimalist (necessity)

- What can be deleted without losing the goal?
- Which abstraction, option or layer has one caller and one implementation?
- Which part serves imagined needs beyond the scale target?
- Is this the simplest path to the outcome, or the one that felt most thorough?
