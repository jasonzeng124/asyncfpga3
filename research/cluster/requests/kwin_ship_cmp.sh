#!/bin/bash
#CLUSTER array=1-10 cores=2 mem=16G time=180
# kwin_ship_cmp (DRAFT by helper table 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md)
# of the COMPLEMENT routes of the kernels whose shipped form differs across seeds, for the static table (PROGRAM 5 item 3).
# Why: the table's forms rule (research/tools/static/forms_table.py, fixed by helper table) makes a form a candidate for a
# kernel only with an OK row on the kernel's full seed set; branchloop (p8 s1,2,4 / x2 s3), ipow (x2 s1-3 / p8 s4),
# iterative_sqrt (x4 s1,3 / x2 s2,4 / x8 s2 in v32) and lfsrfind (x2 s1 / x4 s2-4) then have NO complete form until the
# other seeds of some form are timed.  This request completes x2 on all four (x2 is the only form whose complement routes
# were ever judged at the measured band with a recorded run: tfedge_cut1 / cut2, the edges of tripcut_a's x2 routes,
# which are flow v30's x2 routes -- the same SDF as x4all_a's x2 arm on lfsrfind / iterative_sqrt).
# Task i = line i of research/data/kwin/routes_cmp.tsv (mkreq_cmp.py); spec = research/data/tripfuse/board_cutall/K_sS.spec,
# reference = research/data/kwin/ref_cmp/K_sS_x2.ref (mkref.py of the edge task named; full references: gs SAME path):
#    1  h    branchloop      s1 x2  tfedge_cut1/2(full)
#    2  h    branchloop      s2 x2  tfedge_cut2/4(full)
#    3  h    branchloop      s4 x2  tfedge_cut1/3(full)
#    4  h    ipow            s4 x2  tfedge_cut1/40(full)
#    5  h    iterative_sqrt  s1 x2  tfedge_cut2/30(full)
#    6  h    iterative_sqrt  s3 x2  tfedge_cut1/45(full)
#    7  h    lfsrfind        s2 x2  tfedge_cut1/48(full)
#    8  h    lfsrfind        s3 x2  tfedge_cut1/49(full)
#    9  h    lfsrfind        s4 x2  tfedge_cut1/50(full)
#   10  neg  lfsrfind        s2 x2  NEG(one-ship-trim-added:expect-NO-CHECK)
# Per task (kw_task.sh v3, as kwin_ship): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's), ship's bits
# from the reference's trims (fasm md5 = its rungmd5 ship), the generator's meas judge (compared with the recorded vvp ship
# run: SAME) and SLOW_MAX judge, both with the kernel-window monitor.  nextpnr npnr_a18 (8eb763d9512916cd), as kwin_ship:
# these are flow v30's a18 routes, which v32 keeps for kernels it does not change.
# NOT TASKED (rows with a reason in the table until timed):
#   ipow            s1,2,3   p8  ipow s3 p8 BUILD-FAILED (pred8c128 task 15: PNR FAILED): p8 can never be complete for ipow, so s1 / s2 p8 (specs + local edges exist) are not needed; ipow is judged on x2
#   lfsrfind        s1       x4  built (x4all_a/85 u4, sdf a2569aaa, PASS 4/4, slower than x2) but never judged at the measured band with a recorded run: no reference; no board spec either (mk_board_specs.py from x4all_a/85 with u4/auto)
#   lfsrfind        s1,2,3,4 x8  built (u8m_rule.txt: PASS, slower on all 4) but no x8 spec or reference
#   iterative_sqrt  s2,4     x4  built (x4all_a/82, /84 u4: x4_sdf ec3e7..., 388b6..., slower than x2) but no reference and no board spec
#   iterative_sqrt  s1,3,4   x8  x8 BUILD-FAILED on s1 / s3 and FAIL on s4 (u8m_rule.txt): x8 can never be complete for iterative_sqrt; its s2 x8 row is not a candidate
#   branchloop      s3       p8  built (pred8_v29 local task 3, sdf 6319933b, PASS, slower than x2) but no spec and no reference (the local part's directory is not in the repo)
#   horner          s1,3     x8  built (u8m_rule.txt: PASS, slower) but no x8 spec (research/data/unroll8/specs has s2 / s4 only) and no reference
#   edn_fir         s2       u4  spec research/data/validation/specs/u4/edn_fir_s2.spec exists; no reference (the validation edges ran only the shipped form)
#   edn_fir         s1,3,4   x2  specs research/data/validation/specs/x2/edn_fir_s{1,3,4}.spec exist; no reference
# NEG (task 10): lfsrfind s2 x2 with research/data/kwin/ref_cmp/neg/lfsrfind_s2_x2_negtrim.ref (its reference plus one
# ship trim, BD_SZ_BRIDGE_I_UDUT_UANDI1=1 where the route has 5): ship's bits must miss rungmd5 ship 3a80f462 -> NO-CHECK
# with no run.  A result other than NO-CHECK on task 10 makes the request's checks void.  Not a table row (set neg).
# time 120: 3 x the largest wall of the same kind (kwin_ship's x2 routes of these kernels: iterative_sqrt s2 x2, task 81,
# wall_s 1768; lfsrfind s1 378, ipow s1-3 758-854, branchloop s3 864; this request's local start-test task 7: 2212 s on
# 2 shared CPUs).  mem 16G (x2 rebuilds; memory note: x8 needs 32G).
# PREDICTION (research 07:57 12-23, before filing): status OK / gs SAME on 9 of 9 (they are the farm's own x2 routes,
#   rebuilt from their references), SLOW_MAX PASS on 9 of 9; NEG task 10 NO-CHECK. Each x2 route's kernel window at
#   SLOW_MAX is LONGER than the mean of the same kernel's shipped non-x2 seeds, by 3-30 % (the flow picked p8 / x4 there
#   on the bench figure; lfsrfind x2 vs x4 was ~+25 % on it). Consequence, stated now: under the full-seed rule x2 becomes
#   the only complete form of ipow, branchloop, lfsrfind and iterative_sqrt, so their rows get SLOWER and are flagged
#   (the faster form is partial) until the p8 / x4 complements have references. time 180 = 3 x the 2212 s local wall, rounded up.
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_cmp.tsv kwin_ship_cmp --out-tsv ...  (the NEG line
# is printed, never a row); research/tools/static/mk_kernel_table.sh reads it once results exist.
# LOCAL CHECK:
# start-test 2026-12-23T07:08:14Z-07:49:13Z by helper table: this request file (then time=90, without kw_body.sh's AREA
# lines) in a full worktree at origin/claude/research 1f250c0fe0 + this patch, TC npnr_a18 (toolchain.sh ok, nextpnr
# 8eb763d9512916cd), JOBS=2 on 2 shared CPUs. Prediction written first (07:08:05Z, keep/PREDICTION_start_test.txt).
# task 7 (lfsrfind s2 x2, tfedge_cut1/48): status=OK gs=SAME lat_repro=same (5856 = lat_ship_rec), verdict_meas PASS_10/10,
#   kwin_meas_ps=5416157, verdict_smax PASS_10/10, kwin_smax_ps=10640718 (smax/meas 1.965), rtz_meas_ps=44373,
#   rtz_smax_ps=86518, nextpnr=8eb763d9512916cd; wall_s 2212. Predicted OK/SAME, 5856, PASS, kwin_meas 5.2-5.7 us,
#   smax/meas 1.8-2.2: held.
# task 10 (NEG, one ship trim changed): status=NO-CHECK, reason rung ship bits fasm 64992fe8, the reference judged
#   3a80f462; no run; wall_s 247. Predicted exactly that: held (the check can fail).
# kw_body.sh's AREA lines (added after the start-test) run verbatim against task 7's tree: area.tsv lfsrfind_s2_x2 ours
#   k_lut 1186 (k_dline_lut 157) k_slices 289, whole lut 5024; time raised 90 -> 120 from task 7's wall.
NAME=kwin_ship_cmp; TLIM=120; ROWS=""   # ROWS: a rerun's routes_kw.tsv lines, task i = the i-th (empty: task i = line i)
set -uo pipefail
T0S=$(date +%s)
TR=$TASK; [ -z "$ROWS" ] || TR=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v '^#' research/data/kwin/routes_cmp.tsv | awk -F'\t' -v t="$TR" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK($TR)-in-routes_cmp.tsv" > "$OUT/result.txt"; exit 0; }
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
# AREA (owner 22:47 item 2): research/tools/static/area.py on the ship rung's routed JSON (gs_task.sh's h/ship: the route
# as rebuilt, ship trims in; delay-line LUTs separate). Read by research/tools/static/collect_ours_area.py (status OK rows).
for AJ in "$E"/gs/h/ship/*_bench_gen_routed.json; do
  [ -s "$AJ" ] && python3 research/tools/static/area.py --header --side ours --label "${K}_s${S}_$F" "$AJ" > "$OUT/area.tsv" 2> "$OUT/area.err"; done
X=$E/gs/g/ship_m0; mkdir -p "$OUT/ship_m0"
for f in verdict.txt benchres.txt class.txt rc.txt gensim.err kwin.txt kwin.tsv; do [ -f "$X/$f" ] && cp "$X/$f" "$OUT/ship_m0/"; done
[ -f "$X/run.log" ] && printf 'g\tship_m0\t%s\t%s\n' "$(md5sum < "$X/run.log" | cut -c1-32)" "$(wc -l < "$X/run.log")" >> "$OUT/logmd5.tsv"
[ -f "$E/smax/env/run.log" ] && printf 'g\tship_smax\t%s\t%s\n' "$(md5sum < "$E/smax/env/run.log" | cut -c1-32)" "$(wc -l < "$E/smax/env/run.log")" >> "$OUT/logmd5.tsv"
echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
