---
name: pien-setup-project
description: Create or update a project's facts file that the pien-* skills read (commands, scale target, rules, risk areas). Use when a project has no facts file, when the user asks to set one up, or when the facts are out of date.
---

# Set up project facts

The pien-* skills describe how to work. The project facts describe this project. Keep project
details out of the skills. The lookup rule the skills use is in `../pien-principles/SKILL.md`
("Project facts"), relative to this skill's folder.

## Create or update

1. Explore: read `AGENTS.md`, `CLAUDE.md`, README, CI config, Makefile or package scripts, test
   layout, migration folders and release docs. Read; do not assume.
2. Draft the facts from `references/template.md`. Fill what the repository shows. Mark each unknown
   as `TODO (ask)`.
3. Ask the user only the open items, one section at a time, with a recommended answer first. The
   scale target always needs the user's number; do not invent it.
4. Show the draft and let the user edit it.
5. Write the facts file. Add or update this section in the `AGENTS.md` or `CLAUDE.md` that the
   lookup finds first (for a multi-repository workspace, the workspace root file):

   ```markdown
   ## Agent skills

   Project facts for the pien-* skills: `<path to facts file>`.
   ```

   If both files are missing, ask which one to create. Do not put a local-only path in a committed
   file; use a local `AGENTS.md` or a committed facts file instead.

Link to rules that already exist (for example a checklist file) instead of copying them.
