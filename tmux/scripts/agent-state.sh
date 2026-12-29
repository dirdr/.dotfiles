#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
  clear)
    tmux set-option -wu -t "$2" @agent_state 2>/dev/null || true
    exit 0
    ;;
  set) ;;
  *) exit 64 ;;
esac

event=$2
target=${3%/}
agent=${4:-opencode}

case "$event" in
  permission | question | error) state=$event ;;
  complete | plan_exit) state=complete ;;
  subagent_complete) state=subagent ;;
  user_message | session_started | user_cancelled) state= ;;
  *) exit 0 ;;
esac

# The target is a pane id or a directory. OpenCode and Codex can run hooks from
# a shared server whose $TMUX_PANE belongs to another pane, so they pass a
# directory.
tmux list-panes -a -F '#{pane_id}	#{window_id}	#{window_active}	#{session_attached}	#{pane_current_command}	#{pane_current_path}' |
  while IFS=$'\t' read -r pane window active attached cmd path; do
    if [[ $target == %* ]]; then
      [ "$pane" = "$target" ] || continue
    else
      [ "$cmd" = "$agent" ] || continue
      [ "$path" = "$target" ] || continue
    fi
    if [ -z "$state" ]; then
      tmux set-option -wu -t "$window" @agent_state
    elif [ "$active" = 1 ] && [ "$attached" -gt 0 ]; then
      continue
    elif [ "$state" = subagent ] && [ -n "$(tmux show-options -wqv -t "$window" @agent_state)" ]; then
      # A finishing subagent must not hide a state that needs the user.
      continue
    else
      tmux set-option -w -t "$window" @agent_state "$state"
    fi
  done

tmux list-clients -F '#{client_name}' | while read -r client; do
  tmux refresh-client -S -t "$client"
done
