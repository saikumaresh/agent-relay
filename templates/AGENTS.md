# AGENTS.md

Shared instructions for every coding agent on this repo: Claude Code, Codex, Gemini CLI, Cursor, OpenCode or a local model.
Keep project rules here, in one place. Tool-specific files (CLAUDE.md, GEMINI.md) only point to this file.

## Project
- What this repo is: <one line>
- How to run tests: `<test command>`
- How to run the app: `<run command>`

## Rules
- Small commits with clear messages. Never commit secrets.
- Run the tests before saying a task is done.
- Do not change files outside the task without saying why.

## The relay rule (handoff)
Any agent can stop at any moment: a usage limit, a crash, a closed laptop. So:

1. Keep `HANDOFF.md` current while you work, not only at the end.
2. When you reach about 90% of your usage limit, or the person says "hand off", stop and rewrite `HANDOFF.md` with:
   - Goal: what we are building, in one line
   - Done: what is finished and committed
   - In progress: what is half done, and which files
   - Next step: the single next action, specific enough to start without asking
   - Failing: tests or errors still open, with the command to reproduce
   - Decisions: choices made and why, so the next agent does not undo them
   - Do not touch: anything the next agent must leave alone
3. Commit or stash work in progress, then commit `HANDOFF.md`.

## When you pick up a task
1. Read this file, then `HANDOFF.md`.
2. Run `git status` and `git diff`. The last agent may have stopped mid-edit. Trust the diff over the brief if they disagree.
3. Run the tests. Then continue from "Next step".
