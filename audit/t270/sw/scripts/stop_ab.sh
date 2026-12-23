#!/bin/bash
# stop_ab.sh K S FRONT OUT -- audit T270 sw: the SHIPPED Dynamatic path at the chain tree (build38.sh, gls38.sh which now
# builds the generator, edge38.sh -> sweep38.sh -> gensim.sh run) run twice on ONE build dir: DYN38_STOP=1 (the default)
# and DYN38_STOP=0 (dg_task's setting).  Compares edge.txt (TSV row without sim_wall_s, and the text line) and every
# sweep row's (period, META, verdict).  Uses the chain worktree's tools; DYN38_J=2.
set -uo pipefail
K=$1; S=$2; FR=$3; O=$(mkdir -p "$4" && cd "$4" && pwd)
R=/tmp/bot/t270/sw/wt; D38=$R/research/tools/dyn38
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
B=$O/dyn38/${K}_s$S; rm -rf "$B"; mkdir -p "$O/dyn38"
unset WRAP38_PORTB DYN38_WIDE_ARGS
t0=$(date +%s)
"$D38/build38.sh" "$SHARED/dyn38/$FR/$K" "$K" "$B" "$S" > "$O/build.log" 2>&1 || { echo "BUILD FAILED: $(tail -1 "$O/build.log")"; exit 1; }
"$D38/gls38.sh" "$B" "$B/gls" > "$O/gls.log" 2>&1 || { echo "GLS FAILED: $(tail -1 "$O/gls.log")"; exit 1; }
echo "build+gls $(( $(date +%s) - t0 )) s; calls $(wc -l < "$B/vec.exp")"
for st in 1 0; do
  t0=$(date +%s)
  DYN38_J=2 DYN38_STOP=$st "$D38/edge38.sh" "$B" "$O/edge_stop$st" > "$O/edge_stop$st.log" 2>&1; echo "edge DYN38_STOP=$st rc=$? $(( $(date +%s) - t0 )) s"
done
e2() { sed -n 2p "$1" | cut -f1-15,17; }
cmp -s <(e2 "$O/edge_stop1/edge.txt") <(e2 "$O/edge_stop0/edge.txt") && echo "edge.txt TSV row (no sim_wall_s): IDENTICAL" || { echo "edge.txt TSV row: DIFFERS"; diff <(e2 "$O/edge_stop1/edge.txt") <(e2 "$O/edge_stop0/edge.txt"); }
cmp -s <(sed -n 1p "$O/edge_stop1/edge.txt") <(sed -n 1p "$O/edge_stop0/edge.txt") && echo "edge.txt text line: IDENTICAL" || echo "edge.txt text line: DIFFERS"
cmp -s <(cut -f1-3 "$O/edge_stop1/sweep/sweep_sorted.tsv") <(cut -f1-3 "$O/edge_stop0/sweep/sweep_sorted.tsv") && echo "sweep rows (period, META, verdict): IDENTICAL ($(wc -l < "$O/edge_stop0/sweep/sweep_sorted.tsv") rows)" || { echo "sweep rows (period, META, verdict): DIFFER"; diff <(cut -f1-3 "$O/edge_stop1/sweep/sweep_sorted.tsv") <(cut -f1-3 "$O/edge_stop0/sweep/sweep_sorted.tsv") | head; }
echo "rows whose columns 4-12 differ (stopped FAIL rows): $(paste <(cut -f1-12 "$O/edge_stop1/sweep/sweep_sorted.tsv") <(cut -f1-12 "$O/edge_stop0/sweep/sweep_sorted.tsv") | awk -F'\t' '{d = 0; for (i = 4; i <= 12; i++) if ($i != $(i + 12)) d = 1; n += d} END {print n + 0}')"
echo "stopped runs (judge says stopped): $(grep -l 'stopped at call' "$O"/edge_stop1/sweep/*.judge 2>/dev/null | wc -l); GENSIM- rows: $(awk -F'\t' '$3 ~ /^GENSIM-/' "$O"/edge_stop1/sweep/sweep.tsv | wc -l)"
echo "wall sum stop1 $(awk -F'\t' '{s += $13} END {print s}' "$O/edge_stop1/sweep/sweep.tsv") s, stop0 $(awk -F'\t' '{s += $13} END {print s}' "$O/edge_stop0/sweep/sweep.tsv") s"
# keep it small
find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' -o -name '*.frames' -o -name 'delays*.bin' -o -name gensim -o -name 'net_gen.c' \) -delete 2>/dev/null
find "$O" -type d \( -name fid -o -name rtl -o -name v -o -name gensim_cache \) -prune -exec rm -rf {} + 2>/dev/null
