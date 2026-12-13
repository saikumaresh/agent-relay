#!/usr/bin/env bash
# setup.sh: make every agent read the same AGENTS.md, and add a HANDOFF.md.
# Run once in your project root:  bash /path/to/agent-relay/setup.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

[ -f AGENTS.md ] || cp "$HERE/templates/AGENTS.md" AGENTS.md
[ -f HANDOFF.md ] || cp "$HERE/templates/HANDOFF.md" HANDOFF.md

# Claude Code and Gemini CLI read their own file names. Point them at AGENTS.md
# with an import line, so rules live in one place.
for f in CLAUDE.md GEMINI.md; do
  if [ ! -f "$f" ]; then
    printf '@AGENTS.md\n' > "$f"
    echo "created $f -> imports AGENTS.md"
  elif ! grep -q '@AGENTS.md' "$f"; then
    printf '\n@AGENTS.md\n' >> "$f"
    echo "added @AGENTS.md import to existing $f"
  fi
done
echo "done. Edit AGENTS.md with your project's test and run commands."
