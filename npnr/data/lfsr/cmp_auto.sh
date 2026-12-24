#!/usr/bin/env bash
# cmp_auto.sh [FILES...] -- lfsr helper: the local task's auto/ files (runs/lfsr/RUNS/auto/su_lfsrfind_1) against the farm's
# (results/v34w1p_m/7/auto on claude/cluster, fetched into runs/lfsr/farm7): md5 raw, and md5 with the task path
# (/tmp/task/runs vs runs/lfsr/RUNS), the "seconds N" timings, the compiled walk module's hash and the head/date line masked.
A=$HOME/dev2/proj/afpga-npnr/runs/lfsr/RUNS/auto/su_lfsrfind_1; F=$HOME/dev2/proj/afpga-npnr/runs/lfsr/farm7
m() { sed -e "s|$HOME/dev2/proj/afpga-npnr/runs/lfsr/RUNS|/tmp/task/runs|g" -e 's/seconds [0-9.]*/seconds X/g' \
  -e 's/_walkc-[0-9a-f]*/_walkc-X/' -e 's/^auto_size .*/auto_size X/' "$1" | md5sum | cut -c1-8; }
for f in "$@"; do
  [ -f "$A/$f" ] && [ -f "$F/$f" ] || { echo "$f: missing $( [ -f $A/$f ] || echo local) $( [ -f $F/$f ] || echo farm)"; continue; }
  r=$(cmp -s "$A/$f" "$F/$f" && echo same || echo differ); a=$(m "$A/$f"); b=$(m "$F/$f")
  echo "$f: raw $r; masked local $a farm $b $([ $a = $b ] && echo SAME || echo DIFFER)"
done
