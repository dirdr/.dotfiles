#!/usr/bin/env bash
set -euo pipefail

waiting=$(
  tmux list-windows -a -f '#{window_bell_flag}' \
    -F '#{session_name}:#{window_index}	#{session_name} / #{window_name}	#{pane_current_path}'
)

if [ -z "$waiting" ]; then
  tmux display-message "No agent waiting"
  exit 0
fi

# fzf exits non-zero on Escape: treat it as a cancel, not as "nothing waiting".
target=$(
  printf '%s\n' "$waiting" |
    fzf --select-1 --delimiter='\t' --with-nth=2.. --prompt='attention> ' |
    cut -f1
) || exit 0

tmux switch-client -t "$target"
