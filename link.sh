#!/bin/sh
set -eu

link() {
  if [ -L "$2" ] || [ ! -e "$2" ]; then
    mkdir -p "$(dirname "$2")"
    ln -sfn "$1" "$2"
    echo "linked $2"
  else
    echo "skipped $2: real file, move it away to link it" >&2
  fi
}

link "$HOME/.config/.zshrc" "$HOME/.zshrc"
link "$HOME/.config/agents/AGENTS.md" "$HOME/.agents/AGENTS.md"
link "$HOME/.agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link "$HOME/.agents/AGENTS.md" "$HOME/.codex/AGENTS.md"
link "$HOME/.config/agents/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"
link "$HOME/.config/claude/settings.json" "$HOME/.claude/settings.json"
link "$HOME/.config/codex/hooks.json" "$HOME/.codex/hooks.json"
