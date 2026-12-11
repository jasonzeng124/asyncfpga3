#!/bin/bash
#CLUSTER array=1-36 cores=2 mem=16G time=420
# bp_v26s1 (2026-12-11 by research): the BACK-PRESSURE check (research/tools/bp/README.md) on flow v26's 36 finished
# seed-1 routes: each route rebuilt byte for byte from its spec (as splitcorner.sh / sc_v26s1), then its GLS run at the
# fast (x 0.046) and mid (x 0.29) points with the kernel's output acknowledge held 4 us from each rise (a slow consumer,
# GLS-only; a request the bench drops while i_ack is still high is reissued, and counted). Why: the suite bench is a fast
# consumer by construction, so no board or GLS run so far has held a kernel's output; a slow consumer is legal 4-phase and
# is where fold64 s2's C-element return loses a token (the negative control below).
# Sizing (owner 12-10 18:05): cores 2 (two points in parallel), time 420: sc_v26s1 (slow + fast points) took a median
# 20 min, at most 3.4 h (image_resize, its slow point); these points are faster.
# CONTROLS (local, 2026-12-10/11, the same tool at this commit): fold64 s2 (v26 spec, C-element return -398 ps) FAILS
# 0/10 fast, 1/10 mid (hold_fallback); fold64 s4, ipow s1, memsum s1, while_loop_3 s1, fill s1 PASS at both.
# LOCAL CHECK before filing (this body at 300cc56f94, worktree /tmp/bot/wt_bp, npnr_a18 8eb763d9512916cd, 2026-12-11
#   01:25-01:33 UTC): TASK 1 (binary_search s1, seed 2001): rebuilt at the spec's sdf, PASS 7/7 at fast and mid, runts
#   0/0/0, waited 7 / late 6 of 13 releases, lost 0; out files rows.tsv, bp.tsv, bplines.txt, the rebuild report.
# PREDICTION (written before filing): 36 / 36 rebuilt; PASS at both points on >= 33, every FAIL on a route whose C-element
# return gate value is negative (v26_cmp.py (3): fold64 s1 -43 ps, lfsrfind s4 not in this list); lost > 0 (reissued)
# only on kernels whose start waits on the end join (memory kernels with out0, as fill).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 SC_POINTS="fast:0.046:0.0 mid:0.29:0.29"; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/bp_v26s1_list.txt)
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
