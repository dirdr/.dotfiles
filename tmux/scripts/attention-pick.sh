#!/usr/bin/env bash
set -euo pipefail

rows=$(
  tmux list-windows -a \
    -F '#{session_name}:#{window_index}	#{?#{@agent_state},#{@agent_state},#{?window_bell_flag,bell,}}	#{session_name} / #{window_name}' |
    awk -F'\t' '
      BEGIN {
        rank["permission"] = 1; label["permission"] = "\033[38;2;231;138;78m\xf3\xb0\x9a\xa9 \xf3\xb0\x8c\xbe permission\033[0m"
        rank["question"]   = 2; label["question"]   = "\033[38;2;216;166;87m\xf3\xb0\x9a\xa9 \xef\x81\x99 question  \033[0m"
        rank["error"]      = 3; label["error"]      = "\033[38;2;234;105;98m\xf3\xb0\x9a\xa9 \xef\x81\x97 error     \033[0m"
        rank["complete"]   = 4; label["complete"]   = "\033[38;2;169;182;101m\xf3\xb0\x9a\xa9 \xef\x81\x98 done      \033[0m"
        rank["bell"]       = 5; label["bell"]       = "\033[38;2;124;111;100m\xe2\x97\x8f bell      \033[0m"
      }
      $2 in rank { printf "%d\t%s\t%s  %s\n", rank[$2], $1, label[$2], $3 }
    ' | sort -n | cut -f2-
)

if [ -z "$rows" ]; then
  tmux display-message "No agent waiting"
  exit 0
fi

# fzf exits non-zero on Escape: treat it as a cancel, not as "nothing waiting".
target=$(
  printf '%s\n' "$rows" |
    fzf --ansi --select-1 --delimiter='\t' --with-nth=2.. --prompt='attention> ' \
      --header=$'\033[38;2;231;138;78m\xf3\xb0\x9a\xa9 \xf3\xb0\x8c\xbe permission\033[0m  \033[38;2;216;166;87m\xf3\xb0\x9a\xa9 \xef\x81\x99 question\033[0m  \033[38;2;234;105;98m\xf3\xb0\x9a\xa9 \xef\x81\x97 error\033[0m  \033[38;2;169;182;101m\xf3\xb0\x9a\xa9 \xef\x81\x98 done\033[0m' |
    cut -f1
) || exit 0

tmux switch-client -t "$target"
