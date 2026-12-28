#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=32G time=282
# FILED by research 2026-12-23T04:32:33Z from claude/research c7d9970b8e (r30 landed as c7d9970b8e, kwin's r30.patch md5 97600b683441 applied cleanly at d2d4bc59b5); the draft's LOCAL CHECK (run 4: origin/claude/research 2f37ab3f5d + the same patch, task 3: status=OK gs=ROWS-VVP, shadow SAME, smax PASS 14/14) stands: between 2f37ab3f5d and this checkout only research/tools/dynbuf/ (new), race_find.py / race_mc.py and data changed, none read by this body.
# kwin_ship_r30 (DRAFT by helper kwin 2026-12-23, NOT FILED): the 32 kwin_ship routes its checkout (0d5d53cb3f) could not
# check, at a checkout with gendport (29b26134bc) + research/data/kwin/r30.patch (helper kwin; kw_task.sh v3):
# (a) 26 routes whose packed reference is rows-only with "trims ship NONE" (mkref.py of a local edge; p8loc, comp2, comp4):
#     kwin_ship gave NO-CHECK in ~2 s (gs reason=reference-has-no-rung-trims(GS_LADDER=1-makes-them)).  Now: ship's trims
#     from the spec's TRIMS when the reference says NONE (on the 185 other routes the reference's "trim ship" lines = the
#     spec's TRIMS file, 185/185), checked by rungmd5 ship (fasm md5 = the reference's, else NO-CHECK); as a rows-only
#     reference has no recorded vvp ship run, the meas judge is margin_gate.sh / bench_gate.sh with GENSIM_SHADOW=force: the
#     generator's run AND switch_land's vvp of the same image in this task, compared byte for byte (log, verdict, benchres,
#     [0, 3 us] trace).  gs=ROWS-VVP when the shadow is SAME and the verdict line (cycles included) and lat = the
#     reference's ship row and lat_ship; else gs=ROWS-VVP-DIFFERS(<what>), status NOT-SAME.
# (b) share_test_2 s1-s4: refused by the generator at 0d5d53cb3f (DSP48E1 DPORT=1), modelled since gendport; recorded vvp
#     runs in its references, so kwin_ship's ordinary path (gs SAME against the recorded ship run).
# (c) 2 routes whose kwin_ship task FAILED on the farm at ~11 min with no output (node-side; racefind_v1's 26-33 too):
#     route 43 fold64 s4 x4, route 48 horner s1 x4; full references, kwin_ship's ordinary path, unchanged.
# SLOW_MAX as kwin_ship.  The result line gains route=<routes_kw.tsv n>.
# Tasks (task i -> routes_kw.tsv line; ROWS=5,6,8,9,10,11,12,13,14,15,16,21,40,43,48,75,76,77,78,79,112,113,114,115,120,121,122,123,144,145,146,147):
#    1  route   5  branchloop         s1 p8  est  27 min  rows-only ref, trims from the spec (gen path 23 + vvp 100 s + trace vvp 37 s + 2)
#    2  route   6  branchloop         s2 p8  est  19 min  rows-only ref, trims from the spec (gen path 16 + vvp 42 s + trace vvp 20 s + 2)
#    3  route   8  branchloop         s4 p8  est  16 min  rows-only ref, trims from the spec (gen path 13 + vvp 45 s + trace vvp 21 s + 2)
#    4  route   9  collatz            s1 p8  est  18 min  rows-only ref, trims from the spec (gen path 11 + vvp 274 s + trace vvp 31 s + 2)
#    5  route  10  collatz            s2 p8  est  32 min  rows-only ref, trims from the spec (gen path 20 + vvp 515 s + trace vvp 56 s + 2)
#    6  route  11  collatz            s3 p8  est  35 min  rows-only ref, trims from the spec (gen path 22 + vvp 629 s + trace vvp 55 s + 2)
#    7  route  12  collatz            s4 p8  est  26 min  rows-only ref, trims from the spec (gen path 16 + vvp 444 s + trace vvp 46 s + 2)
#    8  route  13  collatz64          s1 p8  est  81 min  rows-only ref, trims from the spec (gen path 37 + vvp 2447 s + trace vvp 64 s + 2)
#    9  route  14  collatz64          s2 p8  est  58 min  rows-only ref, trims from the spec (gen path 25 + vvp 1797 s + trace vvp 57 s + 2)
#   10  route  15  collatz64          s3 p8  est  49 min  rows-only ref, trims from the spec (gen path 20 + vvp 1568 s + trace vvp 42 s + 2)
#   11  route  16  collatz64          s4 p8  est  45 min  rows-only ref, trims from the spec (gen path 20 + vvp 1364 s + trace vvp 45 s + 2)
#   12  route  21  digitdiv           s1 x2  est  45 min  rows-only ref, trims from the spec (gen path 40 + vvp 126 s + trace vvp 41 s + 2)
#   13  route  40  fold64             s1 x4  est  77 min  rows-only ref, trims from the spec (gen path 64 + vvp 602 s + trace vvp 65 s + 2)
#   14  route  43  fold64             s4 x4  est  94 min  kwin_ship task FAILED on the farm (no output) (gen path 94)
#   15  route  48  horner             s1 x4  est  58 min  kwin_ship task FAILED on the farm (no output) (gen path 58)
#   16  route  75  ipow               s4 p8  est  44 min  rows-only ref, trims from the spec (gen path 40 + vvp 101 s + trace vvp 45 s + 2)
#   17  route  76  iterative_division s1 p8  est  46 min  rows-only ref, trims from the spec (gen path 36 + vvp 435 s + trace vvp 47 s + 2)
#   18  route  77  iterative_division s2 p8  est  47 min  rows-only ref, trims from the spec (gen path 37 + vvp 425 s + trace vvp 46 s + 2)
#   19  route  78  iterative_division s3 p8  est  45 min  rows-only ref, trims from the spec (gen path 36 + vvp 348 s + trace vvp 44 s + 2)
#   20  route  79  iterative_division s4 p8  est  36 min  rows-only ref, trims from the spec (gen path 27 + vvp 364 s + trace vvp 47 s + 2)
#   21  route 112  share_test_2       s1 x2  est  47 min  generator refused at 0d5d53cb3f (gen path 47.0)
#   22  route 113  share_test_2       s2 x2  est  47 min  generator refused at 0d5d53cb3f (gen path 47.0)
#   23  route 114  share_test_2       s3 x2  est  47 min  generator refused at 0d5d53cb3f (gen path 47.0)
#   24  route 115  share_test_2       s4 x2  est  47 min  generator refused at 0d5d53cb3f (gen path 47.0)
#   25  route 120  sqrtsub            s1 p8  est  31 min  rows-only ref, trims from the spec (gen path 19 + vvp 587 s + trace vvp 26 s + 2)
#   26  route 121  sqrtsub            s2 p8  est  30 min  rows-only ref, trims from the spec (gen path 17 + vvp 615 s + trace vvp 27 s + 2)
#   27  route 122  sqrtsub            s3 p8  est  28 min  rows-only ref, trims from the spec (gen path 17 + vvp 508 s + trace vvp 26 s + 2)
#   28  route 123  sqrtsub            s4 p8  est  28 min  rows-only ref, trims from the spec (gen path 17 + vvp 502 s + trace vvp 26 s + 2)
#   29  route 144  while_loop_3       s1 p8  est  22 min  rows-only ref, trims from the spec (gen path 18 + vvp 125 s + trace vvp 19 s + 2)
#   30  route 145  while_loop_3       s2 p8  est  21 min  rows-only ref, trims from the spec (gen path 16 + vvp 132 s + trace vvp 20 s + 2)
#   31  route 146  while_loop_3       s3 p8  est  21 min  rows-only ref, trims from the spec (gen path 16 + vvp 133 s + trace vvp 20 s + 2)
#   32  route 147  while_loop_3       s4 p8  est  19 min  rows-only ref, trims from the spec (gen path 15 + vvp 124 s + trace vvp 19 s + 2)
# time 282: 3 x the largest estimate (route 43: 94 min).  (a): kwin_ship's per-route estimate (its generator path, from
# the routes' generator-suite tasks) + the route's own fresh vvp of ship at TBATCH 1.2 ms and its ship trace vvp
# (gensuite_c/13-38 cost.tsv; research/data/kwin/r30_vvp.tsv) + 2 min.  bench_gate.sh bounds the shadow's vvp at
# max(1800 s, 120 x the generator's run): above every route's recorded vvp here (collatz64 s1: vvp 2447 s, generator 81 s).
# (b): the largest wall of share_test_2's generator-suite tasks up to the refusal (gensuite_x2r 12/19/20: 37.0 / 25.3 /
# 21.5 min) + 10 min.  (c): kwin_ship's per-route estimate (routes_kw.tsv est_min; its finished fold64 x4 / horner x4
# tasks ran up to 81 / 42 min).  Sum 1286 min at 2 cores = ~42.9 core-h.  mem 32G (p8 / x4 rebuilds).
# PREDICTION (before filing): (a) status OK and gs=ROWS-VVP on all 26 (the generator matched vvp on every one of these
# ship runs in gensuite_c: vvp_ship=same, ship trace IDENTICAL), lat_repro same; wrong if the spec's TRIMS does not give
# the reference's ship bits on a route (then NO-CHECK "rung ship bits fasm X, the reference judged Y"), or if this
# checkout's rebuild no longer reproduces a spec's SDF (kwin_ship at 0d5d53cb3f, done: 28 REBUILD-FAILED, none of these
# 32).  (b) status OK, gs SAME on all 4 (gendport: share_test_2 s2 SAME).  (c) status OK, gs SAME (the other seeds'
# kwin_ship rows: fold64 x4 s3 OK, s2 SHIP-FAILED at SLOW_MAX 8/10; horner x4 s2-s4 OK); fold64 s4 may be SHIP-FAILED as s2.
# Table: table_kw.py routes_kw.tsv kwin_ship --rerun kwin_ship_r30:5,6,8,9,10,11,12,13,14,15,16,21,40,43,48,75,76,77,78,79,112,113,114,115,120,121,122,123,144,145,146,147
#   (a rerun's result replaces the first's for its routes).
# LOCAL CHECK:
# helper kwin, 2026-12-23, from a worktree = origin/claude/research 29b26134bc (gendport landed) + r30.patch, by this body:
# task 3 (route 8, branchloop s4 p8, rows-only reference, "trims ship NONE"), farm-like (TASK/OUT/RUNS, JOBS=1, TMPDIR on
# /tmp, KW_KEEP=1 so the rebuild stays for the NEGs), local, load ~80 on 16 CPUs:
#   run 1 (02:01-02:24Z): toolchain.sh ok (nextpnr 8eb763d9512916cd, named in task.txt); board_rebuild OK, sdf a7054015 = the
#   spec's; ship trims from the spec's TRIMS (1 line) -> fasm 288c7753 = rungmd5 ship; gs_task NO-CHECK
#   reason=rows-only-reference(...;rungs:ship=ok;...); meas with the forced vvp shadow: shadow=SAME(log,verdict,benchres,
#   trace[0,3000000]:IDENTICAL), verdict 'PASS 14/14 cycles 991' and lat 5100 = the reference's ship row and lat_ship ->
#   status=OK gs=ROWS-VVP kwin=4438031 kwtail=563283/57314; smax PASS 14/14 kwin_smax_ps=8670829 (its 1-in-20 shadow,
#   hash-chosen: SAME). 23.5 min wall, 22.7 CPU-min (priced 16 min). It also showed a bug: sstamp's bare $2 under set -u
#   dropped the meas stamp (sim= shadow=) from the result line -- also in kw_task.sh v2's refused-route (FALLBACK) path.
#   run 2 (fixed: ${2:-}; GS_BQ = run 1's rebuild): the same numbers, result line with sim=gensim@c113d1a9/faithful/
#   29b26134bc shadow=SAME(...IDENTICAL), no kw.log error; 8.2 min wall.
# NEG: TRIMS= an empty file, or the one line with 3 for 2: gs NO-CHECK "rung ship bits fasm 035163c8, the reference judged
# 288c7753" -> status=NO-CHECK, no meas or smax run.  NEG: the reference's ship row with cycles 992 for 991: shadow SAME but
# gs=ROWS-VVP-DIFFERS(verdict(...991...!=ref_row:...992...)) -> status=NOT-SAME.
# run 3 (02:46-03:15Z): the same body at origin/claude/research 8c6f564d15 (signoff + genfast landed) + r30.patch, full
# rebuild: sdf a7054015, fasm 288c7753, the same result line (status=OK gs=ROWS-VVP kwin=4438031, shadow SAME, smax PASS
# 14/14). 28.5 min wall.
# run 4 (03:17-03:41Z): the same body at origin/claude/research 2f37ab3f5d (rcache landed) + r30.patch, full rebuild (rcache
# miss, filled): sdf a7054015, fasm 288c7753, the same result line (status=OK gs=ROWS-VVP kwin=4438031, shadow SAME, smax
# PASS 14/14). 24.1 min wall.
NAME=kwin_ship_r30; TLIM=282; ROWS="5,6,8,9,10,11,12,13,14,15,16,21,40,43,48,75,76,77,78,79,112,113,114,115,120,121,122,123,144,145,146,147"   # ROWS: a rerun's routes_kw.tsv lines, task i = the i-th (empty: task i = line i)
set -uo pipefail
T0S=$(date +%s)
TR=$TASK; [ -z "$ROWS" ] || TR=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v '^#' research/data/kwin/routes_kw.tsv | awk -F'\t' -v t="$TR" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK($TR)-in-routes_kw.tsv" > "$OUT/result.txt"; exit 0; }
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
