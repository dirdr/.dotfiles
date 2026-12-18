#!/usr/bin/env bash
ctx=$(kubectl config current-context 2>/dev/null) || exit 0
ns=$(kubectl config view --minify -o jsonpath='{..namespace}' 2>/dev/null)
printf '#[fg=#7daea3]󱃾 %s%s#[default]  ' "$ctx" "${ns:+/$ns}"
