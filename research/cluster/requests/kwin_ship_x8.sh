#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=32G time=720
# FILED by research 2026-12-23T04:49:27Z from claude/research 2b1811f596 (x8 landed as 2b1811f596: kwin's x8.patch md5 ef885637a02b, applied cleanly at 1edbb4231f, on r30 c7d9970b8e); the draft's LOCAL CHECK (2f37ab3f5d + r30.patch + these files: task 21 status=OK gs=ROWS-VVP shadow SAME, meas and SLOW_MAX PASS 19/19; NEG 24 NO-CHECK by the fasm check) stands: between 2f37ab3f5d and this checkout only research/tools/dynbuf/ (new), race_find.py / race_mc.py and data changed, none read by this body.
# kwin_ship_x8 (DRAFT by helper kwin 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md) of
# the x8 routes flow v32 ships (research/data/headline38/u8m_rule.txt: 23 (kernel, seed) of 7 kernels), for the
# static table (PROGRAM 5 item 3): kwin_ship's routes_kw.tsv has no x8 rows.  Needs kw_task.sh v3 (research/data/kwin/
# r30.patch) and this draft's routes_x8.tsv in the checkout.  Task i = line i of research/data/kwin/routes_x8.tsv
# (mkroutes_x8.py): spec research/data/unroll8/specs/K_sS.spec, reference ref/K_sS_u8.ref:
#    1  countloop       s1  countloop_s1(rows-only)
#    2  countloop       s2  countloop_s2(rows-only)
#    3  countloop       s3  countloop_s3(rows-only)
#    4  countloop       s4  countloop_s4(rows-only)
#    5  horner          s2  horner_s2(rows-only)
#    6  horner          s4  edge_horner_s4(full)
#    7  iterative_sqrt  s2  edge_iterative_sqrt_s2(full)
#    8  quadrec         s1  quadrec_s1(rows-only)
#    9  quadrec         s2  edge_quadrec_s2(full)
#   10  quadrec         s3  edge_quadrec_s3(full)
#   11  quadrec         s4  quadrec_s4(rows-only)
#   12  twoloops        s1  edge_twoloops_s1(full)
#   13  twoloops        s2  edge_twoloops_s2(full)
#   14  twoloops        s3  edge_twoloops_s3(full)
#   15  twoloops        s4  edge_twoloops_s4(full)
#   16  varshift        s1  varshift_s1(rows-only)
#   17  varshift        s2  varshift_s2(rows-only)
#   18  varshift        s3  edge_varshift_s3(full)
#   19  varshift        s4  edge_varshift_s4(full)
#   20  xorshift        s1  xorshift_s1(rows-only)
#   21  xorshift        s2  xorshift_s2(rows-only)
#   22  xorshift        s3  xorshift_s3(rows-only)
#   23  xorshift        s4  xorshift_s4(rows-only)
#   24  xorshift        s2  NEG(TRIMS-one-line-added:expect-NO-CHECK)
# Per task (kw_task.sh, as kwin_ship): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's; rcache may hit,
# the spec's check runs on a hit), ship's bits (fasm md5 = the reference's rungmd5 ship), the generator's meas judge and
# SLOW_MAX judge, both with the kernel-window monitor.  10 full references: gs SAME against the recorded vvp ship
# run.  13 rows-only references (local x8 edges: "run ship_m0 verdict_md5 NONE", "trims ship NONE"): ship's trims from the
# spec's TRIMS (rungmd5-checked), the meas run with switch_land's forced vvp shadow in the task, gs=ROWS-VVP when SAME and
# the verdict line / lat = the reference's ship row (r30's path).  Status / NA rules = kwin_ship's (status=OK|NO-KWIN|
# NOT-SAME|SHIP-FAILED|NO-CHECK; kwin=/kwtail= NA(why) unless whole).
# NOT TASKED: none.  ref/quadrec_s4_u8.ref is new with this draft: mkref.py from research/data/unroll8/edge_local/
# quadrec_s4 at 2f37ab3f5d (that edge was finished by hand, its STOPPED.txt; ship row PASS 10/10 cycles 546, lat 2676,
# rungmd5 ship fasm 9e9cee15; its rebuild's sdf 034eaf88 = the spec's SDF), rows-only like the other local x8 edges.
# NEG (task 24): xorshift s2 x8 with research/data/kwin/neg/xorshift_s2_x8_negtrims.spec (TRIMS = research/data/kwin/neg/xorshift_s2_x8_negtrims.txt: BD_SZ_BRIDGE_I_UDUT_UCMPI0=5, the shipped spec
# having TRIMS=-); the reference is rows-only, so ship's trims come from that spec: the bits must miss rungmd5 ship 1343aab2
# -> NO-CHECK.
# A result other than NO-CHECK on task 24 makes the request's checks void.  Not a table row (set neg).
# time 720 (the farm's cap; 3 x the x8 history is at or above it): gensuite_b (the generator suite on the 10 full-reference
# x8 routes: rebuild, mkrung, env, gcc, the generator's runs) rebuilt in 40-223 min (cost.tsv; iterative_sqrt s2 223,
# quadrec s2 / s3 91 / 86) and ran ship in up to 207 s (quadrec s3); the 13 rows-only routes add the shadow's vvp of the
# x8 ship run, which the local x8 edges ran in about 4-116 min (edge_local/*/log.txt: countloop / horner 4-5, varshift /
# xorshift 20-24, quadrec s4 96 (ship) and 116 (ke)) -- under bench_gate.sh's bound max(1800 s, 120 x the generator's run):
# quadrec s4 about 1.6-2 h of vvp against 120 x ~200 s.  Largest: iterative_sqrt s2 3 x (223 + 10) = 699 min; quadrec s4
# 3 x (91 + 116 + 10) = 651 min.  mem 32G: x8 rebuilds OOM at 16G (memory 12-20).
# PREDICTION (before filing): NO-CHECK (REBUILD-FAILED) on tasks 9, 10, 15 (quadrec s2, quadrec s3, twoloops s4): ship_v32s234x8
# at f4539ec726 rebuilt those three x8 specs to another SDF (b80e8ac7 not 2d38b623, a6477880 not d793bc10, 7113c0cc not
# 5f76be1a), as kwin_ship's 28 x2 REBUILD-FAILED routes; OK on the other 20 routes (gs SAME on the full references, ROWS-VVP
# on the 13 rows-only), lat_repro same; task 24 NO-CHECK.  Also wrong where a shadow's vvp is cut (CUT -> NOT-SAME).
# Table: table_kw.py research/data/kwin/routes_x8.tsv kwin_ship_x8 (x8 rows; the v32 headline takes the x8 row for these
# pairs in place of kwin_ship's x4 / x2 row -- a merge rule table_kw.py does not have yet).
# LOCAL CHECK:
# helper kwin, 2026-12-23, worktree = origin/claude/research 2f37ab3f5d + r30.patch + this draft's files, this body, farm-like
# (TASK/OUT/RUNS, JOBS=1, TMPDIR on /tmp, KW_KEEP=1), local, loaded node:
#   task 21 (xorshift s2 x8, rows-only reference) 03:42-04:45Z: toolchain.sh ok (nextpnr 8eb763d9512916cd); board_rebuild OK
#   (rcache miss, filled), sdf 8d099b80 = the spec's, BITCFG 38121239 = ship_v32s234x8's shipped bit; spec TRIMS=- -> fasm
#   1343aab2 = rungmd5 ship; meas with the forced vvp shadow (generator run 36 s, vvp ~30 min): shadow=SAME(log,verdict,
#   benchres,trace[0,3000000]:IDENTICAL), verdict 'PASS 19/19 cycles 1045' and lat 5124 = the reference's ship row ->
#   status=OK gs=ROWS-VVP kwin=4239692 kwtail=759046/90738; SLOW_MAX PASS 19/19 kwin_smax_ps=8201956 (x4's task 149 failed
#   SLOW_MAX 2/19 on its own route).
# NEG task 24 (GS_BQ = task 21's rebuild): TRIMS UCMPI0=5 (rebuilt 9) -> fasm 2bb0022a != 1343aab2 -> status=NO-CHECK, no run.
#   A first try with 13 was refused by mkrung.sh (a trim only shortens) -> NO-CHECK by rung FAILED, not the fasm check.
NAME=kwin_ship_x8; TLIM=720; ROWS=""   # ROWS: a rerun's routes_kw.tsv lines, task i = the i-th (empty: task i = line i)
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
GS_J=${JOBS:-2} research/data/kwin/kw_task.sh "$SPEC" "$REF" "$RUNS/kw" > "$OUT/kw.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/kw
if [ -s "$E/result.txt" ]; then sed "s/ kernel=/ set=$ST form=$F route=$N kernel=/" "$E/result.txt" > "$OUT/result.txt"
else echo "status=NO-CHECK reason=kw_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"; fi
for f in log.txt kwin_meas.txt kwin_meas.tsv kwin_lines_meas.txt kwin_smax.txt kwin_smax.tsv kwin_lines_smax.txt verdict_smax.txt benchres_smax.txt verdict_meas.txt rows_check.txt; do
  [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
for f in result.txt rows.tsv notes.txt cost.tsv log.txt exp.txt build_tail.txt; do [ -f "$E/gs/$f" ] && cp "$E/gs/$f" "$OUT/gs_$f"; done
tail -3 "$E/gs/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
X=$E/gs/g/ship_m0; mkdir -p "$OUT/ship_m0"
for f in verdict.txt benchres.txt class.txt rc.txt gensim.err kwin.txt kwin.tsv; do [ -f "$X/$f" ] && cp "$X/$f" "$OUT/ship_m0/"; done
[ -f "$X/run.log" ] && printf 'g\tship_m0\t%s\t%s\n' "$(md5sum < "$X/run.log" | cut -c1-32)" "$(wc -l < "$X/run.log")" >> "$OUT/logmd5.tsv"
[ -f "$E/smax/env/run.log" ] && printf 'g\tship_smax\t%s\t%s\n' "$(md5sum < "$E/smax/env/run.log" | cut -c1-32)" "$(wc -l < "$E/smax/env/run.log")" >> "$OUT/logmd5.tsv"
echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
