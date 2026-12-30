#!/usr/bin/env sh
set -eu
trap '' PIPE
cfg="${1:-swap.yaml}"
used=$(awk '/SwapTotal/{t=$2} /SwapFree/{f=$2} END{print (t>0)?int((t-f)*100/t):0}' /proc/meminfo)
printf '| schedule | swap_pct |\n| --- | --- |\n'
awk -F': ' '/schedule:/ {print $2}' "$cfg" | while read -r sched; do
  printf '| %s | %s%% |\n' "$sched" "$used" || exit 0
done