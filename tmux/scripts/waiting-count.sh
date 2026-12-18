#!/usr/bin/env bash
set -euo pipefail

count=$(tmux list-windows -a -f '#{window_bell_flag}' -F x | wc -l | tr -d ' ')

if [ "$count" -gt 0 ]; then
  printf '#[fg=yellow]● %s waiting#[default] ' "$count"
fi
