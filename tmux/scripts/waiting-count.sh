#!/usr/bin/env bash
set -euo pipefail

count=$(tmux list-windows -a -f '#{window_bell_flag}' -F x | wc -l | tr -d ' ')

if [ "$count" -gt 0 ]; then
  printf '#[fg=#d8a657]󰚩 %s waiting#[default]  ' "$count"
fi
