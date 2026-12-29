#!/usr/bin/env bash
# Forwards a Claude Code or Codex hook event to agent-state.sh.
# Usage: agent-hook.sh claude|codex < hook.json
set -euo pipefail

agent=$1
IFS=$'\t' read -r event tool cwd < <(
  jq -r '[.hook_event_name, .tool_name // "-", .cwd] | @tsv'
)

case "$event:$tool" in
  PreToolUse:AskUserQuestion) state=question ;;
  PermissionRequest:AskUserQuestion) exit 0 ;;
  PermissionRequest:ExitPlanMode) state=plan_exit ;;
  PermissionRequest:*) state=permission ;;
  Stop:*) state=complete ;;
  StopFailure:*) state=error ;;
  SubagentStop:*) state=subagent_complete ;;
  UserPromptSubmit:*) state=user_message ;;
  Interrupt:* | SessionEnd:*) state=user_cancelled ;;
  *) exit 0 ;;
esac

case "$agent" in
  claude) target=${TMUX_PANE:-} ;;
  codex) target=$cwd ;;
  *) exit 64 ;;
esac

if [ -n "$target" ]; then
  "${BASH_SOURCE[0]%/*}/agent-state.sh" set "$state" "$target" "$agent" >/dev/null || true
fi

# Codex rings its own bell and requires JSON from Stop and SubagentStop.
case "$agent:$state" in
  claude:permission | claude:question | claude:error | claude:complete | claude:plan_exit)
    printf '{"terminalSequence":"\\u0007"}\n'
    ;;
  codex:complete | codex:subagent_complete) printf '{}\n' ;;
esac
