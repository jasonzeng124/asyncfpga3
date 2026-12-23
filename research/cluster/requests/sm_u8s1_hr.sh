#!/bin/bash
#CLUSTER array=1-3 cores=3 mem=32G time=630
# FILED by research 2026-12-23T12:31:16Z from claude/research (parent 94f45315d6). START-TEST by research at 94f45315d6 + this file + the two pinned specs (own worktree, build/frontend = cloud/fixtures, taskset 19-21, npnr_a18 8eb763d9512916cd): task 2 wrote list.txt = research/data/suite/board/u8s1/xorshift_s1.spec (ROWS mapping right), passed the nohalf check, and board_rebuild took 'code of BUILD 5582a3614d4f ..., input ... xorshift.mlir md5 06f1aad4, PIN checked'; rcache miss (key carries FASM a1ab761a), so a full rebuild was running at filing. The rest of the body is sm_u8s1's, unchanged.
# sm_u8s1_hr (DRAFT by research 2026-12-23T12:29:25Z, NOT FILED): sm_u8s1's body (the per-storage bundling monitor at bench_gate.sh's
# max / min / worst) re-run on 3 of its 7 routes. Task i = line ROWS[i] of research/data/unroll8/u8s1_list.txt:
#    1  line 3  twoloops s1        sm_u8s1/3 judged inside the gsplit half-read artifact (bench max FAIL 7/11, hold_fallback;
#                                  stage rows at max: late on 6 stages, ulink_n46 open 766 ps): re-measured with the fix (ed1103290f)
#    2  line 5  xorshift s1        sm_u8s1/5 REBUILD-FAILED (spec unpinned); spec now carries the unroll8 spec's BUILD 5582a3614d / PIN
#    3  line 7  iterative_sqrt s2  sm_u8s1/7 REBUILD-FAILED (the same); BUILD 5582a3614d / PIN copied likewise
# Why: board item 77 needs its stage-monitor rows measured outside the artifact, and on every route of the set.
# The checkout must have the fix (no "nohalf" in cells/gls/ps/gsplit.py -> rows.tsv says so, no run).
# time 630 / mem 32G: sm_u8s1's.
# PREDICTION (research, 2026-12-23T12:29:25Z, before the start-test):
#   1: rebuilt (sdf 74c3cb5c); bench PASS 11/11 at max, min and worst; no hold_fallback; REGION stages open 0 at max and min;
#      the max row's "late on 6 stages" goes (the stage is late only because the bench acknowledged early) -- 60 %.
#   2: rebuilt to sdf c3733279 (helper complete rebuilt it at BUILD 5582a3614d); bench PASS at all 3 corners; REGION open 0
#      at max and min.
#   3: rebuilt to the spec's sdf at BUILD 5582a3614d (70 %; not tried before); bench PASS at all 3 corners.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/unroll8/u8s1_list.txt)
ROWS="3,5,7"; TR=$(echo "$ROWS" | tr "," "\n" | sed -n "${TASK}p")
grep -q '"nohalf"' cells/gls/ps/gsplit.py || { echo "checkout has no gsplit half-read fix" > "$OUT/rows.tsv"; exit 0; }
L=$RUNS/list.txt; echo "${SP[$(( TR - 1 ))]}" > "$L"
saver() { local d c; for d in "$RUNS/sm"/run/*/; do for c in max min worst; do
  cp "$d/$c/sum_$c.txt" "$OUT/" 2>/dev/null; tail -n 2 "$d/$c.out" > "$OUT/partial_$c.out.txt" 2>/dev/null; done; done
  cp "$RUNS/sm"/bq/*.rebuild.txt "$OUT/" 2>/dev/null; }
( while sleep 300; do saver; done ) & SV=$!
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/regionmon/stagemon_routes.sh "$L" $TR "$RUNS/sm" > "$OUT/stagemon.log" 2>&1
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
