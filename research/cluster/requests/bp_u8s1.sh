#!/bin/bash
#CLUSTER array=1-7 cores=2 mem=32G time=630
# FILED by research 2026-12-23T02:18:25Z from claude/research ed049082db (PROGRAM 5 item 4: item 77's checks, land now). START-TEST by research at f4539ec726 (this body, TASK=1, own worktree, build/frontend = cloud/fixtures, 300 s cap): toolchain + spec checks passed, the rebuild reached place and route; no verdict in 300 s (rebuilds take 15-135 min).
# bp_u8s1 (DRAFT 2026-12-22 by helper u8board, NOT filed): the BACK-PRESSURE check (research/tools/bp/README.md) on the x8
# board item's 7 routes (research/data/unroll8/u8s1_list.txt; specs research/data/suite/board/u8s1, trimmed fasm md5
# filled): each route rebuilt byte for byte from its spec, then its GLS at the fast (x 0.046) and mid (x 0.29) points
# with the kernel's output acknowledge held 4 us from each rise. Why: an x8 trip is one fused region with one matched
# delay whose results leave through fork-output links; no x8 route has been held back by its consumer.
# Body: bp_v29s1's with the list changed, BQ_FASM_REPORT dropped (the FASM is checked), mem 32G, and a saver (every
# 5 min each point's last verdict line to OUT).
# Time 630: bp_v29s1's x4 tasks of these kernels took 1129-3141 s; x8 here is the rebuild (15-135 min) + the slower of
# two gsplit runs side by side (1-30 min, quadrec 55-130 min; the 4 us holds add simulated time), so ~3.5 h at most
# (quadrec), x3.
# LOCAL CHECK (this body, worktree at 07b3c32572 + the u8s1 specs / list, npnr_a18 8eb763d9512916cd, run by helper u8board's
#   scheduler as TASK=1 with the route's rebuild linked in from its own rebuild of countloop s1 (16:17-17:04 UTC, 2819 s:
#   sdf 7f018892, trimmed fasm 5c183f64 CHECKED against the spec; research/data/unroll8/board/README.md)):
#   TASK 1 countloop s1, 17:23-17:28 UTC: PASS 10/10 at fast (4605 cycles) and mid (4673), EQUIVALENT, runts 0 / 0 / 0;
#   held 20, released 19, waited 19, late 0, lost 0, reissued 0 at both points; 283 s without the rebuild.
# PREDICTION (written before filing): 7 / 7 rebuilt; PASS at both points on all 7, EQUIVALENT; runts 0 / 0 / 0 on 6 of 7
#   (iterative_sqrt s2: its exit mux's select runts, as in its draws); lost 0 (bp_v29s1's x4 routes of these kernels:
#   lost 0, reissued 0; none has a start that waits on the end join).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 SC_POINTS="fast:0.046:0.0 mid:0.29:0.29"; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/unroll8/u8s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
saver() { local d n; for d in "$RUNS/bp"/run/*/*/; do [ -d "$d" ] || continue; n=$(basename "$d")
  [ -f "$d/gate.out" ] && tail -n 1 "$d/gate.out" > "$OUT/partial_$n.gate.txt"; done
  cp "$RUNS/bp"/bq/*.rebuild.txt "$OUT/" 2>/dev/null; }
( while sleep 300; do saver; done ) & SV=$!
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/bp/bpcheck.sh "$L" $TASK "$RUNS/bp" > "$OUT/bpcheck.log" 2>&1
kill $SV 2>/dev/null; wait $SV 2>/dev/null; saver
cat "$RUNS/bp"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cat "$RUNS/bp"/bp_*.tsv > "$OUT/bp.tsv" 2>/dev/null
cp "$RUNS/bp"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for d in "$RUNS/bp"/run/*/*/; do
  [ -f "$d/env/run.log" ] || continue
  { echo "== $(basename "$(dirname "$d")") $(basename "$d")"; grep -E "^(BPREL|BPLOST|BPSUMMARY|BENCHRES|BENCHSUMMARY)" "$d/env/run.log" | head -n 200; tail -n 1 "$d/gate.out"; } >> "$OUT/bplines.txt"
done
exit 0
