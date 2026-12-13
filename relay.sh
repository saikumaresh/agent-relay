#!/usr/bin/env bash
# relay.sh: hand the current task to another coding agent without starting over.
#
#   relay <agent> ["why you are switching"]
#   agents: claude | codex | gemini | opencode | cursor | local
#
# It appends a live git snapshot to HANDOFF.md, then starts the next agent with
# one instruction: read AGENTS.md and HANDOFF.md, check the diff, continue.
# Set RELAY_LOCAL_MODEL (default qwen3-coder) for the local option, which runs
# Claude Code on a local Ollama model.
set -euo pipefail
AGENT="${1:-}"; WHY="${2:-switching agents}"
[ -z "$AGENT" ] && { sed -n '2,11p' "$0"; exit 1; }
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "run inside a git repo"; exit 1; }
[ -f HANDOFF.md ] || { echo "no HANDOFF.md here. Run setup.sh first."; exit 1; }

{
  echo
  echo "## Relay snapshot ($(date '+%Y-%m-%d %H:%M')), to $AGENT: $WHY"
  echo "Branch: $(git branch --show-current) @ $(git log -1 --format='%h %s')"
  echo
  echo "Uncommitted changes:"
  echo '```'
  git status --short || true
  git diff --stat || true
  echo '```'
  echo "Last commits:"
  echo '```'
  git log -5 --format='%h %s (%cr)' || true
  echo '```'
} >> HANDOFF.md

PROMPT="You are taking over a task from another coding agent. Read AGENTS.md, then HANDOFF.md (the newest relay snapshot is at the end). Run git status and git diff, because the last agent may have stopped mid-edit. Run the tests. Then continue from Next step, and keep HANDOFF.md updated as you go."

command -v pbcopy >/dev/null && printf '%s' "$PROMPT" | pbcopy && echo "(start prompt copied to clipboard)"
echo "Handing off to $AGENT. Snapshot added to HANDOFF.md."

case "$AGENT" in
  claude)   exec claude "$PROMPT" ;;
  codex)    exec codex "$PROMPT" ;;
  gemini)   exec gemini -i "$PROMPT" ;;
  opencode) echo "Paste the start prompt once OpenCode opens."; exec opencode ;;
  cursor)   echo "Open this folder in Cursor and paste the start prompt into the agent chat."; exit 0 ;;
  local)    MODEL="${RELAY_LOCAL_MODEL:-qwen3-coder}"
            echo "Starting Claude Code on local model $MODEL via Ollama. Paste the start prompt once it opens."
            exec ollama launch claude --model "$MODEL" ;;
  *) echo "unknown agent: $AGENT"; exit 1 ;;
esac
