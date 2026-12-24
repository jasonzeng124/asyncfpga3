#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=16G time=440
# bp_v29s1 (2026-12-14 by research): the BACK-PRESSURE check (research/tools/bp/README.md) on the flow v29 candidate
# composition's 32 seed-1 routes not yet checked (research/data/tripfuse/v29s1_list.txt; item 74's 3 are in
# board_cut/checks): each route rebuilt byte for byte from its spec, then its GLS at the fast (x 0.046) and mid (x 0.29)
# points with the kernel's output acknowledge held 4 us from each rise.  Why: a fused region has one matched delay and
# its results leave through fork-output links; =3 splits regions, X4_ALWAYS ships x4 forms the old gate never tried.
# Body: bp_v28s1's, the list changed.  Time 440: bp_v28s1's 38 tasks took at most 8785 s.
# LOCAL CHECK before filing (this body + list + specs at b35df0a155, worktree /tmp/bot/bq/wt/bp29, npnr_a18
#   8eb763d9512916cd, JOBS=2, 2026-12-14 01:18-01:35 UTC): TASK 25 share_test_2 s1 (=3, a local rerun's route): rebuilt at
#   the spec's sdf 2ba955df, trimmed fasm 20daf219; PASS 3/3 at fast and mid, EQUIVALENT, runts 0/0/0; held 6, released 5,
#   late 5, lost 0.
# PREDICTION (written before filing): 32 / 32 rebuilt; PASS at both points on all 32; lost > 0 (reissued) only on kernels
#   whose start waits on the end join (memory kernels with out0, as fill), as bp_v28s1.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 SC_POINTS="fast:0.046:0.0 mid:0.29:0.29"; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/tripfuse/v29s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/bp/bpcheck.sh "$L" $TASK "$RUNS/bp" > "$OUT/bpcheck.log" 2>&1
cat "$RUNS/bp"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cat "$RUNS/bp"/bp_*.tsv > "$OUT/bp.tsv" 2>/dev/null
cp "$RUNS/bp"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for d in "$RUNS/bp"/run/*/*/; do
  [ -f "$d/env/run.log" ] || continue
  { echo "== $(basename "$(dirname "$d")") $(basename "$d")"; grep -E "^(BPREL|BPLOST|BPSUMMARY|BENCHRES|BENCHSUMMARY)" "$d/env/run.log" | head -n 200; tail -n 1 "$d/gate.out"; } >> "$OUT/bplines.txt"
done
exit 0
