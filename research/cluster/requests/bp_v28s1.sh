#!/bin/bash
#CLUSTER array=1-38 cores=2 mem=16G time=260
# bp_v28s1 (2026-12-11 by research): the BACK-PRESSURE check (research/tools/bp/README.md) on the flow v28 candidate's 38
# seed-1 routes (research/data/suite/board/bp_v28s1_list.txt -> research/data/suite/board/v28): each route
# rebuilt byte for byte from its spec, then its GLS run at the fast (x 0.046) and mid (x 0.29) points with the kernel's
# output acknowledge held 4 us from each rise (a slow consumer, GLS-only). Why: v27's split link C-element was adopted
# because v26's fold64 s2 lost a token under back-pressure (its C-element return beat a 1.3-2.1 ns hold loop); v27's
# fold64 s2 passes locally (research/data/bp); this is every seed-1 route of the new flow.
# Sizing (owner 12-10 18:05): cores 2 (two points in parallel); time 260: bp_v26s1's 36 tasks took a median 0.38 h, at
# most 1.4 h.
# LOCAL CHECK before filing (this body + list + specs on 1d7ed47af4, worktree /tmp/bot/wt_bq28, npnr_a18 8eb763d9512916cd,
#   2026-12-11 19:58-20:08 UTC): xorshift s1 (x4, fold_v28a's searched route; TASK 37 then, 38 in the final list): rebuilt
#   at the spec's sdf e3b7774d, trimmed fasm 52011c47 (filled); PASS 19/19 at fast and mid, EQUIVALENT, runts 0/0/0;
#   held 38, released 37, waited 35-36, late 1-2, lost 0.
# PREDICTION (written before filing): 38 / 38 rebuilt; PASS at both points on all 38 (no v27 / v28 route ships a
#   negative C-element return: suite_v27 0 final NEG); lost > 0 (reissued) only on kernels whose start waits on the end
#   join (memory kernels with out0, as fill).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 SC_POINTS="fast:0.046:0.0 mid:0.29:0.29"; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/bp_v28s1_list.txt)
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
