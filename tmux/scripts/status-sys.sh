#!/usr/bin/env bash
cpu=$(ps -A -o %cpu= | awk -v n="$(sysctl -n hw.ncpu)" '{s+=$1} END {printf "%.0f", s/n}')
free=$(memory_pressure 2>/dev/null | awk -F': ' '/free percentage/ {gsub("%","",$2); print $2}')
printf '#[fg=#a9b665]cpu %s%%  ram %s%%#[default] ' "$cpu" "$((100 - ${free:-100}))"
