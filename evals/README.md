# Skill selection evals

Checks that Claude Code picks the right `pien-*` skill for a prompt, and picks none when none
fits. Each case runs `claude -p` in an empty temp folder with only read-only tools and `Skill` allowed, so it
tests which skill the model chooses from the descriptions, not the quality of the work that
follows.

Run it after you change a skill's `description:` or add a skill.

## Run

```bash
evals/run.sh                       # all cases, model sonnet, up to $0.50 per case
evals/run.sh --dry-run             # print the commands, spend nothing
evals/run.sh --only debug          # cases whose id contains "debug"
evals/run.sh --model opus --budget 1
evals/run.sh --grade evals/results/<stamp>   # re-grade saved results
```

Each case calls the real API and costs money, up to the `--budget` cap. Results go to
`evals/results/<UTC stamp>/` (git-ignored): `<id>.jsonl` is the transcript, `<id>.err` is stderr.
The script exits 0 only when every case passes.

## Add a case

Add one tab-separated line to `cases.tsv`: `id`, `expect` (a skill name, or `none` when no
`pien-*` skill should run), and the prompt. Give ids a skill prefix so `--only` can select them,
and add a `none` case for each near miss you want to keep out of a skill's trigger.
