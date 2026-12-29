#!/usr/bin/env bash
if [ "$(uname -s)" = Darwin ]; then
  cpu=$(ps -A -o %cpu= | awk -v n="$(sysctl -n hw.ncpu)" '{s+=$1} END {printf "%.0f", s/n}')
  free=$(memory_pressure 2>/dev/null | awk -F': ' '/free percentage/ {gsub("%","",$2); print $2}')
  ram=$((100 - ${free:-100}))
else
  cpu=$({ head -n1 /proc/stat; sleep 1; head -n1 /proc/stat; } | awk '
    { idle = $5 + $6; total = 0; for (i = 2; i <= 9; i++) total += $i }
    NR == 1 { i0 = idle; t0 = total }
    END { dt = total - t0; printf "%.0f", dt ? 100 * (1 - (idle - i0) / dt) : 0 }')
  ram=$(awk '/^MemTotal:/ {t=$2} /^MemAvailable:/ {a=$2} END {printf "%.0f", 100 * (t - a) / t}' /proc/meminfo)
fi
printf '#[fg=#a9b665]cpu %s%%  ram %s%%#[default] ' "$cpu" "$ram"
