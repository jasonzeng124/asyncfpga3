#!/usr/bin/env bash
# dyn_collect.sh FRONT_ROOT FRONT_WIDE_ROOT EDGE_ROOT WIDE_ROOT -- the small files of Dynamatic on the predicated collatz
# sources (PROGRAM 2026-12-04 16:00 item 3) into research/data/unroll_collatz/dyn/: per kernel the estimator runs
# (front/K/: est.txt on col18 and est_wide.txt on col_wide_rev_m16, vsim tails, hw.mlir md5, shape), per route
# (routes/K_sS/: result.txt, route.txt, toolchain.txt, gls_provenance.txt, sta.txt, edge.txt, sweep_sorted.tsv,
# flip.judge, the first-fail judges, phases.txt; the col_wide edge as wide_*), and the tables (table.md, table.tsv,
# table_wide.md, table_wide.tsv) from dyn_table.py. No bitstreams, netlists or logs over a few kB.
set -uo pipefail
FR=$1; FW=$2; ER=$3; WR=$4
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$R/research/data/unroll_collatz/dyn; T=$R/research/tools/unroll_collatz
for K in collatz collatz_x2 collatz_x4 collatz_x2sel collatz_x4sel; do
  [ -d "$FR/$K" ] || continue
  mkdir -p "$O/front/$K"
  cp "$FR/$K/est.txt" "$O/front/$K/est.txt"; cp "$FR/$K/hw_mlir_md5.txt" "$FR/$K/shape.txt" "$O/front/$K/"
  tail -3 "$FR/$K/vsim.txt" > "$O/front/$K/vsim_tail.txt"
  if [ -d "$FW/$K" ]; then cp "$FW/$K/est.txt" "$O/front/$K/est_wide.txt"; tail -3 "$FW/$K/vsim.txt" > "$O/front/$K/vsim_wide_tail.txt"; fi
done
for W in "$ER"/*_s?; do
  n=$(basename "$W"); D=$O/routes/$n; mkdir -p "$D"
  cp "$W/result.txt" "$W/phases.txt" "$W/toolchain.txt" "$D/" 2>/dev/null
  cp "$W/route/route.txt" "$D/route.txt"; cp "$W/gls/provenance.txt" "$D/gls_provenance.txt"
  md5sum < "$W/route/dynsil_top.fasm" | cut -c1-32 > "$D/fasm_md5.txt"
  cp "$W/edge/sta.txt" "$W/edge/edge.txt" "$W/edge/flip.judge" "$D/" 2>/dev/null
  cp "$W/edge/sweep/sweep_sorted.tsv" "$D/sweep_sorted.tsv" 2>/dev/null
  ff=$(grep -oP 'FIRST_FAIL \K\d+' "$W/edge/edge.txt" 2>/dev/null)
  [ -n "$ff" ] && for j in "$W"/edge/sweep/p${ff}_m*.judge; do head -6 "$j" > "$D/firstfail_$(basename "$j")"; done
  WW=$WR/$n
  if [ -d "$WW" ]; then
    cp "$WW/result.txt" "$D/wide_result.txt" 2>/dev/null; cp "$WW/edge/edge.txt" "$D/wide_edge.txt" 2>/dev/null
    cp "$WW/edge/flip.judge" "$D/wide_flip.judge" 2>/dev/null; head -1 "$WW/rtl/judge.txt" > "$D/wide_rtl_judge.txt"
    sort -n -k1,1 -k2,2 "$WW/edge/sweep/sweep.tsv" > "$D/wide_sweep_sorted.tsv" 2>/dev/null
  fi
done
python3 "$T/dyn_table.py" "$FR" "$ER" > "$O/table.md"; python3 "$T/dyn_table.py" "$FR" "$ER" --tsv > "$O/table.tsv"
python3 "$T/dyn_table.py" "$FW" "$WR" > "$O/table_wide.md"; python3 "$T/dyn_table.py" "$FW" "$WR" --tsv > "$O/table_wide.tsv"
du -sh "$O"; find "$O" -size +200k
