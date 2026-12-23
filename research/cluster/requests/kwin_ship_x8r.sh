#!/bin/bash
#CLUSTER array=1-6 cores=2 mem=32G time=720
# FILED by research 2026-12-23T12:34:07Z from claude/research (parent ec90a65008). The draft's LOCAL CHECK (helper complete, at 258fcc03cd / 5d295773a7) stands for the body: between those and this checkout the files this body reads that changed are cells/gls/ps/gsplit.py (the half-period read fix, ed1103290f: it changes a SLOW_MAX result only where gsplit's half-period check fires, and it moves memo keys) and research/data/kwin/kw_body.sh's KW_KEEP area fix (complete.patch itself). 
# kwin_ship_x8r (DRAFT by helper complete 2026-12-23, NOT FILED): kwin_ship_x8's routes that came back NO-CHECK because the rebuild
# was refused, re-run now that their specs are pinned (research/data/kwin/mkreq_x8r.py).  Scope: missing seeds of ours'
# partial forms (xorshift x8 3/4, quadrec x8 1/4 + task 11, iterative_sqrt x8 0/1, twoloops x8 2/4).
# Why: kwin_ship_x8 rebuilt these with the head's code and got another SDF ("NOT the route judged").  Since f3eef7a4bb
# (helper repro) their research/data/unroll8/specs/K_sS.spec carry BUILD= / PIN=.  board_rebuild.sh now rebuilds them with the
# code of their own build commit, and refuses one whose inputs differ from its PIN.
# Task i = routes_x8.tsv line ROWS[i] (ROWS=7,9,10,15,20,24):
#   1  route  7  h    iterative_sqrt  s2 x8  BUILD 5582a3614d  kwin_ship_x8: sdf 2aa9ec92, not 17bf97cb
#   2  route  9  h    quadrec         s2 x8  BUILD f965175e8f  kwin_ship_x8: sdf b80e8ac7, not 2d38b623
#   3  route 10  h    quadrec         s3 x8  BUILD f965175e8f  kwin_ship_x8: sdf a6477880, not d793bc10
#   4  route 15  h    twoloops        s4 x8  BUILD fd16ae50ad  kwin_ship_x8: sdf 7113c0cc, not 5f76be1a
#   5  route 20  h    xorshift        s1 x8  BUILD 5582a3614d  kwin_ship_x8: sdf 9f032851, not c3733279
#   6  route 24  neg  xorshift        s2 x8  BUILD -  kwin_ship_x8: (its NEG: NO-CHECK expected)
# Per task: kw_task.sh v3 as in kwin_ship_x8.  The route is rebuilt (SDF md5 = the spec's).  Ship's bits are checked (fasm =
# the reference's rungmd5 ship).  The generator's meas judge is compared with the recorded vvp run (gs SAME, four full
# references) or, for the rows-only xorshift s1, with a forced vvp shadow (gs ROWS-VVP).  The SLOW_MAX judge runs, then the
# controls (research/tools/ctl/route_ctl.sh, 22c1cfb598: every line at 1 element must FAIL, a flipped C word must fail its
# call; either BAD = CONTROL-FAILED).  Last, area.tsv (kw_body.sh with KW_KEEP=1).  Body = kw_body.sh (routes_x8.tsv, ROWS) =
# kwin_ship_x8.sh's body + AREA + controls.
# NEG (task 6): kwin_ship_x8's task 24 again, xorshift s2 x8 with research/data/kwin/neg/xorshift_s2_x8_negtrims.spec
# (TRIMS BD_SZ_BRIDGE_I_UDUT_UCMPI0=5; rows-only reference).  Ship's bits must miss rungmd5 ship 1343aab2 -> NO-CHECK
# (gs_task.sh: "rung ship NO-CHECK", no run).  Its spec has no BUILD pin.  It rebuilds by a routed-file cache hit
# (o_xorshift_s2_8d099b80_..., filled by kwin_ship_x8).  A NO-CHECK whose reason is REBUILD-FAILED, or any result other than
# NO-CHECK, makes the request's checks void.
# Context for the picks: twoloops s1 x8 (kwin_ship_x8 task 12) is SHIP-FAILED at SLOW_MAX (FAIL 1/11).  twoloops x8 cannot be
# picked whatever s4 gives, so route 15 is only a re-run (helper tlfail diagnoses s1).  quadrec x8 is complete only with
# kwin_ship_x8's task 11 (s4, running when drafted).
# time 720: the farm's cap, as kwin_ship_x8.  3 x the history is above it: kwin_ship_x8's walls for these routes were rebuilds
# alone (9768 s for iterative_sqrt s2, refused; gensuite_b rebuilt it in 223 min).  Add the generator / vvp judges, and
# ~15 min of controls (none of kwin_ship_x8's tasks ran them).  mem 32G: x8 rebuilds OOM at 16G.
# nextpnr npnr_a18 (8eb763d9512916cd): every route here was routed by it (flow v30 / v32 x8 builds).
# PREDICTION:
# PREDICTION (helper complete, 2026-12-23T11:05:48Z, before any run of kwin_ship_x8r's body and before its start-test):
#   Tasks 1-5 = kwin_ship_x8's routes 7, 9, 10, 15, 20 (iterative_sqrt s2, quadrec s2, quadrec s3, twoloops s4, xorshift s1 x8),
#   which kwin_ship_x8 refused at the rebuild (sdf 2aa9ec92 / b80e8ac7 / a6477880 / 7113c0cc / 9f032851, not the spec's).
#   Their specs now name BUILD= / PIN= (f3eef7a4bb), so board_rebuild.sh builds each with its own flow's code (5582a3614d; quadrec f965175e8f; twoloops fd16ae50ad).
#   - Rebuild: "OK -- sdf <the spec's>" on each, p ~0.85 each (expected 4 or 5 of 5).
#   - Then status=OK with ctl_fail=ok ctl_flip=ok: gs=SAME on the four full references, gs=ROWS-VVP on xorshift s1 (rows-only).
#   - kwin_smax, from each route's lat_ship_rec x its kernel's x8 kwin_smax/lat_rec on kwin_ship_x8's OK rows (median over
#     all x8 rows, 1.605, for iterative_sqrt): iterative_sqrt s2 ~5990 ns (5500-6500); quadrec s2 ~4230, quadrec s3 ~4270
#     (3950-4550); twoloops s4 ~5305 (5000-5600); xorshift s1 ~8240 (7900-8600).
#   - Task 6 (NEG = kwin_ship_x8's task 24, xorshift s2 negtrims): NO-CHECK by the rung fasm check (2bb0022a != rungmd5 ship
#     1343aab2), no run.
#   - Table: xorshift enters with x8 complete at ~0.78 (8230 / 10565). quadrec x8 complete only if task 11 (s4, still running)
#     is OK too, at ~1.45 against x4's 1.553. twoloops x8 stays out (s1 SHIP-FAILED). iterative_sqrt x8 stays 1/4.
#   Start-test (task 5, xorshift s1, local, wt at 258fcc03cd + complete's patch): its rebuild reaches "OK -- sdf c3733279"
#   with the code of BUILD 5582a3614d.
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_x8.tsv kwin_ship_x8r:7,9,10,15,20,24 ...
# (as kwin_ship_r30's ROWS); research/tools/static/mk_kernel_table.sh reads it once it has results (complete's patch: a
# kwin_ship_Qr rerun's result replaces kwin_ship_Q's for its route, as r30 for kwin_ship; area rows too).
# LOCAL CHECK:
# helper complete, 2026-12-23, local (CPUs 19-21 of a loaded node, TMPDIR /tmp/bot/tmp/cm, JOBS=2), npnr_a18 8eb763d9512916cd,
# at 258fcc03cd + complete's patch, this body run from a copy of this file (md5 8b5007b9 as generated 11:08Z; later edits: header).
# - Task 5 (route 20, xorshift s1 x8, rows-only reference), started 11:06:37Z: toolchain.sh ok; board_rebuild with the code of
#   BUILD 5582a3614d ("PIN checked"), sizer rounds 1-4 = u8b_t5's sizer_0.txt (short 36 / 10 / 11 / clean, elements 345 / 331 /
#   338 / 338), "xorshift seed 1 OK -- sdf c3733279, trimmed fasm a1ab761a, bit d9c6841b BITCFG 29d3dd34" at 11:25Z (routed-file
#   cache miss, filled); ship's bits from the spec's TRIMS = rungmd5 ship (gs_task: rungs:ship=ok).
#   Then meas with the forced vvp shadow: shadow=SAME(log,verdict,benchres,trace[0,3000000]:IDENTICAL), verdict 'PASS 19/19 cycles
#   1050' and lat 5160 = the reference's ship row -> gs=ROWS-VVP; SLOW_MAX PASS 19/19; controls ok/ok (85 s).  End 11:56:50Z:
#   status=OK kwin_meas_ps=4292619 kwin_smax_ps=8333032 lat_repro=same ctl_fail=ok ctl_flip=ok, area.tsv written, wall_s 3013
#   (rebuild ~18 min, vvp shadow ~29 min on 3 shared CPUs).  Predicted (11:05:48Z): rebuild OK, kwin_smax ~8240 (7900-8600): held.
# - Not run here: tasks 1-4 (their rebuilds are 36-163 min on the farm) and the NEG (task 6; kwin_ship_x8 ran the same line:
#   NO-CHECK by the fasm check, and its routed-file cache entry is present).
NAME=kwin_ship_x8r; TLIM=720; ROWS="7,9,10,15,20,24"   # ROWS: a rerun's routes_kw.tsv lines, task i = the i-th (empty: task i = line i)
set -uo pipefail
T0S=$(date +%s)
TR=$TASK; [ -z "$ROWS" ] || TR=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v '^#' research/data/kwin/routes_x8.tsv | awk -F'\t' -v t="$TR" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK($TR)-in-routes_x8.tsv" > "$OUT/result.txt"; exit 0; }
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED spec=$SPEC" > "$OUT/result.txt"; exit 0; }
# the kernel-window bench must be in this checkout (the switch chain + kwin.patch landed): never time a route without it
[ -f cells/gls/ps/gen_kwin_mon.py ] && grep -q 'kwin_beside' research/data/speed/gen/ext.py \
  || { echo "status=NO-CHECK reason=checkout-has-no-kernel-window-bench spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ "$ST" = v ]; then
# the validation set's fixture prelude (gensuite_v / x2_body.sh's, unchanged)
V=research/data/validation
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
  && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
  || { echo "status=NO-CHECK reason=fixture-copy-$K-$F spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ -f $V/vec/$K.hex ]; then
  [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=NO-CHECK reason=vec-copy spec=$SPEC" > "$OUT/result.txt"; exit 0; }
fi
fi
echo "$NAME task $TASK (route $N): set $ST $K s$S $F $SPEC ref $REF lat_ship_rec $LREC source $SRC (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
# KW_KEEP=1: kw_task.sh keeps the routed JSON for the AREA step below (without it kw_task.sh deletes *.json first, and
# no kwin_ship_cmp task wrote an area.tsv: 0 / 9); the large files go after AREA, as kw_task.sh deletes them
GS_J=${JOBS:-2} KW_KEEP=1 research/data/kwin/kw_task.sh "$SPEC" "$REF" "$RUNS/kw" > "$OUT/kw.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/kw
if [ -s "$E/result.txt" ]; then sed "s/ kernel=/ set=$ST form=$F route=$N kernel=/" "$E/result.txt" > "$OUT/result.txt"
else echo "status=NO-CHECK reason=kw_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"; fi
for f in log.txt kwin_meas.txt kwin_meas.tsv kwin_lines_meas.txt kwin_smax.txt kwin_smax.tsv kwin_lines_smax.txt verdict_smax.txt benchres_smax.txt verdict_meas.txt rows_check.txt; do
  [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
for f in result.txt rows.tsv notes.txt cost.tsv log.txt exp.txt build_tail.txt; do [ -f "$E/gs/$f" ] && cp "$E/gs/$f" "$OUT/gs_$f"; done
tail -3 "$E/gs/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
# AREA (owner 22:47 item 2): research/tools/static/area.py on the ship rung's routed JSON (gs_task.sh's h/ship: the route
# as rebuilt, ship trims in; delay-line LUTs separate). Read by research/tools/static/collect_ours_area.py (status OK rows).
for AJ in "$E"/gs/h/ship/*_bench_gen_routed.json; do
  [ -s "$AJ" ] && python3 research/tools/static/area.py --header --side ours --label "${K}_s${S}_$F" "$AJ" > "$OUT/area.tsv" 2> "$OUT/area.err"; done
# kw_task.sh's own cleanup (its KW_KEEP=0 branch), now that AREA has read the JSON
find "$E" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
  -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
find "$E" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
rm -rf "$E/gs/bq" "$E/gs/bin"; git worktree prune 2>/dev/null
X=$E/gs/g/ship_m0; mkdir -p "$OUT/ship_m0"
for f in verdict.txt benchres.txt class.txt rc.txt gensim.err kwin.txt kwin.tsv; do [ -f "$X/$f" ] && cp "$X/$f" "$OUT/ship_m0/"; done
[ -f "$X/run.log" ] && printf 'g\tship_m0\t%s\t%s\n' "$(md5sum < "$X/run.log" | cut -c1-32)" "$(wc -l < "$X/run.log")" >> "$OUT/logmd5.tsv"
[ -f "$E/smax/env/run.log" ] && printf 'g\tship_smax\t%s\t%s\n' "$(md5sum < "$E/smax/env/run.log" | cut -c1-32)" "$(wc -l < "$E/smax/env/run.log")" >> "$OUT/logmd5.tsv"
echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
