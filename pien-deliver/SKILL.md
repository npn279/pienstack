---
name: pien-deliver
description: Carry out explicitly requested commits, rebases, pushes or merge/pull request creation. Do not use for status or CI checks, advice, short description edits or work without delivery authorization.
---

# Deliver

## Authorization

Commit, rebase, push, MR/PR creation, merge and deploy are separate permissions. Do only the
actions the user authorized for this task. Invoking this skill grants none of them. Authorization
for another ticket does not carry over. Finish safe preparation before you ask for a missing one.

## Before any action

- Read `../pien-principles/SKILL.md` (relative to this skill's folder), then find and read the
  project facts (its "Project facts" section). Check the branch, status, staged files and remotes. Do not stage blindly;
  preserve unrelated work.
- Tie the existing evidence to the exact content it tested. If the content changed after the
  evidence, rerun the affected checks or report what is unverified.

## Commit

Coherent commits, conventional messages, ticket ID when there is one. Keep a fix and its tests
together. Do not force-add ignored local notes.

## Rebase

Fetch and rebase onto the current base the user or project facts name. Resolve conflicts by
keeping both upstream and task behavior; never pick ours or theirs wholesale. Rerun affected checks
after relevant upstream changes. A no-op rebase keeps the evidence valid.

## Push

- Run the project's full local CI command on the exact content you push. Do not push on a failure.
- Normal push for new branches and fast-forwards. After a rewrite, inspect the remote tip and use
  `git push --force-with-lease=refs/heads/<branch>:<inspected-sha>`. Never plain force. Never
  force-update a shared base.
- Report CI only for the pushed SHA. Keep pending, running, failed and passed distinct.

## MR / PR

- Write the description in the language the project facts name (default English). Chat stays in the
  user's language.
- Contents: problem, resulting behavior, compatibility, scale evidence, validation, limits, and
  rollout steps the project facts require.
- Summary: the smallest view that makes the change clear (a call tree, a short diff sketch,
  pseudocode or a file tree), next to the text it supports.
- Evidence: before and after for the same check (the failing and passing test, the old and new
  output or timing), with the command.
- Merge danger: **Door**, one-way (hard to reverse: data migrations, deleted data, changed public
  contracts, sent messages) or two-way (a revert undoes it), with the reason; and **Blast radius**,
  who or what breaks if it is wrong.
- Write for a reader who was not in the conversation: concrete examples, no chat history, no memory citations, no secrets.

## Report

Commit hashes, rebase result, push and MR status with links, verification, and what remains
unverified. Do not continue into merge or deploy without authorization.
