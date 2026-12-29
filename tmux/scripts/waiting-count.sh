#!/usr/bin/env bash
set -euo pipefail

tmux list-windows -a -F '#{@agent_state}' | awk '
  { n[$1]++ }
  END {
    split("permission question error complete", order, " ")
    color["permission"] = "#e78a4e"; icon["permission"] = "\xf3\xb0\x9a\xa9 \xf3\xb0\x8c\xbe"
    color["question"]   = "#d8a657"; icon["question"]   = "\xf3\xb0\x9a\xa9 \xef\x81\x99"
    color["error"]      = "#ea6962"; icon["error"]      = "\xf3\xb0\x9a\xa9 \xef\x81\x97"
    color["complete"]   = "#a9b665"; icon["complete"]   = "\xf3\xb0\x9a\xa9 \xef\x81\x98"
    for (i = 1; i <= 4; i++) {
      s = order[i]
      if (n[s]) { printf "#[fg=%s]%s %d  ", color[s], icon[s], n[s]; any = 1 }
    }
    if (any) printf "#[default]"
  }'
