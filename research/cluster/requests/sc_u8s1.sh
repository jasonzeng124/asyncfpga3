#!/bin/bash
#CLUSTER array=1-7 cores=2 mem=32G time=720
# FILED by research 2026-12-23T02:18:25Z from claude/research ed049082db (PROGRAM 5 item 4: item 77's checks, land now). START-TEST by research at f4539ec726 (this body, TASK=1, own worktree, build/frontend = cloud/fixtures, 300 s cap): toolchain + spec checks passed, the rebuild reached place and route; no verdict in 300 s (rebuilds take 15-135 min).
# sc_u8s1 (DRAFT 2026-12-22 by helper u8board, NOT filed): the corner sanity check (research/tools/corner/splitcorner.sh,
# slow x 1.0 / lines 0.854 with the whole-netlist rejudge, fast x 0.046 / lines 0.0; PROGRAM 12-01) on the x8 board
# item's 7 routes (research/data/unroll8/u8s1_list.txt: countloop / quadrec / twoloops / varshift / xorshift s1,
# horner s2, iterative_sqrt s2; specs research/data/suite/board/u8s1, trimmed fasm md5 filled, so a rebuild that is not
# the judged bits is refused). Body: sc_v29s1's with the list changed, BQ_FASM_REPORT dropped (the FASM is checked),
# mem 32G (an x8 in-place sizer OOMed at 16G, varshift edge 12-20) and a saver: every 5 min each point's last verdict
# lines go to OUT, so a task stopped at its limit still returns its gsplit verdicts.
# Time 720 (the cap; 3x the x8 estimate exceeds it on quadrec): sc_v29s1's x4 tasks of these kernels took 1505-5670 s;
# x8 rebuilds took 15-135 min locally (edge tasks) and one x8 gsplit judge 1-8 min (countloop, horner, iterative_sqrt,
# twoloops), ~20 / ~30 min (varshift, xorshift), 55-130 min (quadrec: glitch storms in its fused add chain,
# research/data/speed/vvp); the whole-netlist rejudge is ~4x gsplit. quadrec's task (est. ~9-11 h) may hit 720:
# its saver files then hold both gsplit verdicts and the whole rejudge did not finish.
# LOCAL CHECK (this body, worktree at 07b3c32572 + the u8s1 specs / list, npnr_a18 8eb763d9512916cd, run by helper u8board's
#   scheduler as TASK=1 with the route's rebuild linked in from its own rebuild of countloop s1 (16:17-17:04 UTC, 2819 s:
#   sdf 7f018892, trimmed fasm 5c183f64 CHECKED against the spec; research/data/unroll8/board/README.md)):
#   TASK 1 countloop s1, 17:04-17:23 UTC: slow PASS 10/10 on the whole netlist at 24 ns (432 cycles; gsplit 12 ns PASS 10/10,
#   688 cycles), fast PASS 10/10 (389 cycles), EQUIVALENT, runts 0 / 0 / 0 (narrowest 4171 / 1562 ps); 1101 s without the
#   rebuild (x4 countloop's whole sc_v29s1 task: 1505 s); the saver's partial files written.
# PREDICTION (written before filing): 7 / 7 rebuilt to their spec's sdf and trimmed fasm; PASS at both points,
#   EQUIVALENT, on all 7 (quadrec's slow point possibly without its whole-netlist verdict, see Time); runts 0 / 0 / 0
#   on 6 of 7; iterative_sqrt s2 shows its exit mux's select runts (umux3, as in every one of its draws), no FAIL.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/unroll8/u8s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
saver() { local d n; for d in "$RUNS/sc"/run/*/*/; do [ -d "$d" ] || continue; n=$(basename "$d")
  [ -f "$d/gate.out" ] && tail -n 1 "$d/gate.out" > "$OUT/partial_$n.gate.txt"
  [ -f "$d/whole.out" ] && { tail -n 1 "$d/whole.out"; tail -n 3 "$d/whole_24000/run.log" 2>/dev/null; } > "$OUT/partial_$n.whole.txt"; done
  cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null; }
( while sleep 300; do saver; done ) & SV=$!
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
kill $SV 2>/dev/null; wait $SV 2>/dev/null; saver
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
