# agent-relay

Hit your AI coding agent's usage limit mid-task? Hand the task to another agent without starting over.

Claude Code, Codex, Gemini CLI, Cursor, OpenCode or a free local model: they all pick up from the same two files in your repo.

Companion kit for **Claude Hit Its Limit. Codex Finished the Job. One File Made It Work.** by Sai Kumaresh ([Substack](https://saikumaresh.substack.com/p/claude-hit-its-limit-codex-finished)).

## The idea

Your agent does not remember your project. Your repo does.

| File | Job |
|---|---|
| `AGENTS.md` | Shared rules every agent reads. Codex reads it natively. `CLAUDE.md` and `GEMINI.md` just import it. |
| `HANDOFF.md` | The baton: goal, done, in progress, next step, failing tests, decisions, do-not-touch. |
| git | The truth. The next agent checks the diff, because the last one may have stopped mid-edit. |

And one rule, written into `AGENTS.md` so every agent follows it: **write the baton at 90%, not 100%.** A limited agent cannot write anything.

## Set up (once per repo)

```bash
git clone https://github.com/saikumaresh/agent-relay ~/agent-relay
cd your-project
bash ~/agent-relay/setup.sh
```

This adds `AGENTS.md` and `HANDOFF.md` from `templates/`, and creates `CLAUDE.md` and `GEMINI.md` that import `AGENTS.md` (or adds the import to ones you already have). Fill in your test and run commands in `AGENTS.md`.

## Hand off

```bash
~/agent-relay/relay.sh codex "Claude hit the 5-hour limit mid auth refactor"
```

`relay.sh` appends a live git snapshot (branch, uncommitted changes, last commits) to `HANDOFF.md`, copies a start prompt to your clipboard on macOS, and launches the next agent with it.

| Agent | Command | Notes |
|---|---|---|
| Claude Code | `relay.sh claude` | starts with the prompt |
| Codex | `relay.sh codex` | starts with the prompt |
| Gemini CLI | `relay.sh gemini` | starts with the prompt |
| OpenCode | `relay.sh opencode` | paste the prompt |
| Cursor | `relay.sh cursor` | open the folder, paste the prompt |
| Local model | `relay.sh local` | Claude Code on an Ollama model; set `RELAY_LOCAL_MODEL` |

## The relay ladder

When one runner stops, go down the ladder:

1. **Same tool, next window.** Limits reset. If the task can wait, wait.
2. **Another vendor.** Codex, Claude Code, Gemini CLI. Same files, same rules.
3. **A local model.** Free and private, slower and weaker. Good for tests, docs, refactors and finishing a clearly written next step.

### Local model notes

- Ollama connects Claude Code and Codex in one command: `ollama launch claude --model <model>` or `ollama launch codex --model <model>`.
- Claude Code on non-Claude models works through Ollama but is not supported by Anthropic.
- Set a context length of at least 32k to 64k in Ollama, or the agent runs out of room.
- Agent harnesses carry their own large system prompts. Lighter ones such as OpenCode leave more room for your code on a small local context.
- Pick a coding model that fits your memory. A 24 GB laptop runs a mid-size coding model; the largest ones want 32 GB or more.

## License

MIT
