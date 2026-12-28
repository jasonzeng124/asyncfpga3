#!/bin/bash
#CLUSTER array=1-7 cores=3 mem=32G time=630
# FILED by research 2026-12-23T02:18:25Z from claude/research ed049082db (PROGRAM 5 item 4: item 77's checks, land now). START-TEST by research at f4539ec726 (this body, TASK=1, own worktree, build/frontend = cloud/fixtures, 300 s cap): toolchain + spec checks passed, the rebuild reached place and route; no verdict in 300 s (rebuilds take 15-135 min).
# sm_u8s1 (DRAFT 2026-12-22 by helper u8board, NOT filed): the per-storage bundling monitor (research/tools/regionmon/
# gen_stage_mon.py via stagemon_routes.sh: the first stage of every bd_link / bd_pipe, request / data / enable at the
# pins where they land) on the x8 board item's 7 routes (research/data/unroll8/u8s1_list.txt; specs research/data/suite/
# board/u8s1, trimmed fasm md5 filled), at bench_gate.sh's max / min / worst, with the monitor's controls (the region's
# request before its line and halfway along it). Why: audit T264 Q2 (a board item on fused-region routes needs a
# bundling check at every storage stage); an x8 trip's fused region is the largest the flow builds (up to the 128 cap).
# Body: sm_v29s1's with the list changed, mem 32G, a saver (every 5 min each corner's sum file to OUT), and lateopen_*.txt
# read from env/<corner>/stagemon.log as well (the monitor's lines left run.log after sm_v29s1; the local check below
# ran with run.log only and got empty lateopen files -- this copy line is the one change since it).
# Time 630: sm_v29s1's x4 tasks of these kernels took 1045-3275 s; x8 here is the rebuild (15-135 min) + the slowest
# of three corners side by side (1-30 min, quadrec 55-130 min, plus the monitor), so ~3.5 h at most (quadrec), x3.
# LOCAL CHECK (this body, worktree at 07b3c32572 + the u8s1 specs / list, npnr_a18 8eb763d9512916cd, run by helper u8board's
#   scheduler as TASK=1 with the route's rebuild linked in from its own rebuild of countloop s1 (16:17-17:04 UTC, 2819 s:
#   sdf 7f018892, trimmed fasm 5c183f64 CHECKED against the spec; research/data/unroll8/board/README.md)):
#   TASK 1 countloop s1, 17:28-17:38 UTC: 12 REGION / 77 PLAIN stages; bench PASS 10/10 at max / min / worst; least clmin
#   13098 / 5261 / 6741 ps, least holdmin 2363 / 877 / 1336 ps; REGION stages open 0 at max and min (worst: ulink_n40_folink
#   open 5 times, <= 397 ps); PLAIN ulink_n47 (br5, a loop-entry operand) open at max (3 times, <= 501 ps) and min (55 ps):
#   the same stage was open <= 152 ps on v29's x4 route (sm_v29s1); `either` LATE on 12 / 12 REGION stages at every
#   corner (the control fires); 585 s without the rebuild.
# PREDICTION (written before filing): 7 / 7 rebuilt to their spec's sdf and trimmed fasm; the bench PASS at all 3
#   corners on all 7; the latch's own conditions hold everywhere (clmin > 0 and holdmin > 0 on every stage of every route
#   at every corner); REGION-fed stages: no bit moves while the latch is open (open 0) at max and min on all 7 (v29's
#   35 routes: 0 of 278; PLAIN stages not predicted: v29 countloop s1's ulink_n47 / n48 <= 152 ps, and the LOCAL CHECK
#   above, read after this prediction was first written, has x8 countloop's n47 at 501 ps); `either` LATE
#   on >= 90 % of REGION stages (the negative control fires).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/unroll8/u8s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
saver() { local d c; for d in "$RUNS/sm"/run/*/; do for c in max min worst; do
  cp "$d/$c/sum_$c.txt" "$OUT/" 2>/dev/null; tail -n 2 "$d/$c.out" > "$OUT/partial_$c.out.txt" 2>/dev/null; done; done
  cp "$RUNS/sm"/bq/*.rebuild.txt "$OUT/" 2>/dev/null; }
( while sleep 300; do saver; done ) & SV=$!
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/regionmon/stagemon_routes.sh "$L" $TASK "$RUNS/sm" > "$OUT/stagemon.log" 2>&1
kill $SV 2>/dev/null; wait $SV 2>/dev/null; saver
cat "$RUNS/sm"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sm"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for d in "$RUNS/sm"/run/*/; do
  for c in max min worst; do
    cp "$d/$c/sum_$c.txt" "$d/$c/gen_$c.txt" "$OUT/" 2>/dev/null
    cat "$d/$c/env/$c/stagemon.log" "$d/$c/env/$c/run.log" 2>/dev/null | grep -h '^STAGEMON \(LATE\|OPEN\)' | head -400 > "$OUT/lateopen_$c.txt"
    grep -h '// .*bits: ' "$d/$c/env/$c/mon_gen.v" 2>/dev/null > "$OUT/bits_$c.txt"
  done
done
exit 0
