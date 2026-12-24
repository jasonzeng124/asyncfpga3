#!/bin/bash
#CLUSTER array=1-7 cores=2 mem=32G time=330
# FILED by research 2026-12-23T12:34:07Z from claude/research (parent ec90a65008). The draft's LOCAL CHECK (helper complete, at 258fcc03cd / 5d295773a7) stands for the body: between those and this checkout the files this body reads that changed are cells/gls/ps/gsplit.py (the half-period read fix, ed1103290f: it changes a SLOW_MAX result only where gsplit's half-period check fires, and it moves memo keys) and research/data/kwin/kw_body.sh's KW_KEEP area fix (complete.patch itself). Task 5 (iterative_sqrt s2 x4) is also kwin_hr task 6, kept so that task i = routes_cpl line i (table_kw.py's mapping); the two runs must agree (the generator is deterministic): a difference is a finding.
# kwin_ship_cpl (DRAFT by helper complete 2026-12-23, NOT FILED): the GLS kernel window at ship (research/data/kwin/README.md)
# of the routes that make ours' LEADING partial forms complete, for the static table (PROGRAM 5 item 3).
# Why: the forms rule (research/tools/static/forms_table.py pick_full) picks a form only with an OK row on the kernel's full
# seed set.  In table_kt_0900Z ours' faster form is partial on lfsrfind (x4 3/4: 7942 vs x2 10570 ns on s2-4), horner (x8 2/3),
# iterative_sqrt (x4 2/4) and edn_fir (u4 3/4, no complete form at all), each only because a shipped-form route was built and
# judged by its flow but never timed (no board spec, no reference: no edge ever recorded its ship run).
# Task i = line i of research/data/kwin/routes_cpl.tsv (mkreq_cpl.py).  Specs: research/data/kwin/cpl/specs/ (mk_board_specs.py
# --all --inplace --stagefix --part-env from x4all_a's u4/auto runs and u8b_v30's local x8 part) and the validation spec;
# each rebuilt here to its recorded SDF; FASM=00000000 (the placeholder, as in 116 / 118 board_cutall specs: the bits are pinned
# by kw_task.sh's check that ship's fasm = the reference's rungmd5 ship, which the local rebuild made).  References: research/data/kwin/cpl/ref/K_sS_F.ref,
# mkref.py of research/data/kwin/cpl/shipref/NAME (cpl/shipref.sh: the rebuild, ship's bits, ONE measured-band judge of ship
# with GENSIM_SHADOW=force -- generator and vvp on the same image, SAME).  Full references: the gs SAME path.  No edge search.
# Ref column 'shipref' = SHIPREF MODE (no local reference: the x8 rebuilds take hours on the helper's 3 shared CPUs): the task
# runs cpl/shipref.sh itself first (the same steps), packs it with mkref.py, and times the route only on status=SHIP with a
# complete ship_m0, else status=NO-CHECK reason=shipref-<status>; its files are kept in OUT/shipref/ (commit the reference from
# them).  Its gs=SAME is then generator vs a vvp run of the same task, not of another machine.
#    1  h    lfsrfind        s1 x4  shipref:lfsrfind_s1_x4(full,vvp-shadow-SAME)
#    2  v    edn_fir         s2 u4  shipref:edn_fir_s2_u4(full,vvp-shadow-SAME)
#    3  h    horner          s3 x8  shipref-in-task(no-local-reference)
#    4  h    horner          s1 x8  shipref-in-task(no-local-reference)
#    5  h    iterative_sqrt  s2 x4  shipref:iterative_sqrt_s2_x4(full,vvp-shadow-SAME)
#    6  neg  lfsrfind        s1 x4  NEG(one-ship-trim-added:expect-NO-CHECK)
#    7  neg  lfsrfind        s1 x4  NEG2(shipref-mode,wrong-SDF:expect-NO-CHECK-reason=shipref-REBUILD-FAILED)
# Per task (kw_task.sh v3, as kwin_ship / kwin_ship_cmp): the route rebuilt (board_rebuild.sh INPLACE, SDF md5 = the spec's,
# BQ_FASM_REPORT=1 reports the trimmed fasm), ship's bits (fasm md5 = the reference's rungmd5 ship), the generator's meas judge
# (compared with the reference's vvp-checked ship run: SAME) and SLOW_MAX judge, both with the kernel-window monitor; the
# controls (research/tools/ctl/route_ctl.sh: every line at 1 element must FAIL, a flipped C word must fail its call; either
# BAD = CONTROL-FAILED; result tokens ctl_fail= ctl_flip=); area.tsv (kw_body.sh: KW_KEEP=1 so area.py sees the JSON).
# nextpnr npnr_a18 (8eb763d9512916cd): every route here was routed by it (x4all_a, u8b_v30, val_build).
# Every spec here names BUILD= / PIN= (research/tools/suite/pin_spec.py): board_rebuild.sh honours them since f3eef7a4bb
# (edn_fir s2 u4 does not rebuild with later code: sdf c7a6d225 at e980ecf1d0; at its BUILD 00e44cfee0 it is e6e2804c).
# Local rebuilds filled the routed-file cache for lfsrfind s1 x4, edn_fir s2 u4 and iterative_sqrt s2 x4.
# NOT TASKED (rows with a reason in the table; kernel_table.py prints the reason in its Complements list):
#   branchloop      s1     p8  NOT ENOUGH: kwin_ship_r30 task 1 refused the rebuild (sdf 50757cbd, not d4dd029b); its spec is pinned since f3eef7a4bb (BUILD=), so a re-run can rebuild it, but p8 stays partial without s3 (next line)
#   branchloop      s3     p8  BLOCKED: no spec can be made: pred8_v29 local task 3 (sdf 6319933b, PASS) left only its result line (research/data/pred8v29/results_local.txt); its auto/ (start / seed / trims) is in neither the repo nor $SHARED/local_parts: the p8 build must run again (a new route)
#   horner          s1     x4  NOT THE LEAD: kwin_ship_r30 task 15 refused the rebuild (sdf a0803fe2, not ad21f4db); pinned since f3eef7a4bb.  horner's lead is x8 (this request's horner s1 / s3 x8 tasks); an OK s1 x4 alone would add s1 to the seed set
#   quadrec         s2,3   x8  RE-RUN DRAFTED: kwin_ship_x8r (tasks 9 / 10 of kwin_ship_x8 refused the rebuild: sdf b80e8ac7 / a6477880, not 2d38b623 / d793bc10; pinned since f3eef7a4bb)
#   xorshift        s1     x8  RE-RUN DRAFTED: kwin_ship_x8r (kwin_ship_x8 task 20 refused the rebuild: sdf 9f032851, not c3733279; pinned since f3eef7a4bb)
#   twoloops        s4     x8  RE-RUN DRAFTED: kwin_ship_x8r (kwin_ship_x8 task 15 refused the rebuild: sdf 7113c0cc, not 5f76be1a); twoloops x8 still cannot be complete (s1, next line)
#   twoloops        s1     x8  IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship_x8 task 12: FAIL 1/11, meas PASS 11/11): x8 cannot be complete for twoloops with the shipped s1 route
#   xorshift        s2     x4  IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship task 149: FAIL 2/19, o_req transient): x4 cannot be complete for xorshift
#   fold64          s2     x4  IMPOSSIBLE as shipped: SHIP-FAILED at SLOW_MAX (kwin_ship task 41: FAIL 8/10)
#   fold64          s4     x4  NOT ENOUGH: kwin_ship_r30 task 14 refused the rebuild (sdf 14667727, not bbd5d0b0); pinned since f3eef7a4bb, but fold64 x4 cannot be complete (s2 SHIP-FAILED)
#   iterative_sqrt  s4     x4  POINTLESS: iterative_sqrt s2 x4 fails SLOW_MAX (this request's task, run locally at 258fcc03cd: FAIL 0/12, HANG in batch 0; meas PASS 12/12), so x4 cannot be complete whatever s4 gives (its spec is in research/data/kwin/cpl/specs/; its local rebuild matched rounds 1-2 of x4all_a/84 at BUILD 6ae9ecda73)
#   ipow            s1,2,3 p8  IMPOSSIBLE: ipow s3 p8 BUILD-FAILED (pred8c128 task 15: PNR FAILED): p8 can never be complete for ipow
# NEG1 (task 6): lfsrfind s1 x4 with research/data/kwin/cpl/ref/neg/lfsrfind_s1_x4_negtrim.ref (its reference plus one ship
# trim, BD_SZ_BRIDGE_I_UDUT_UANDI0=1): ship's bits must miss rungmd5 ship -> NO-CHECK with no run.  A result other than NO-CHECK on it
# makes the request's checks void.  Not a table row (set neg).
# NEG2 (task 7): lfsrfind s1 x4 in shipref mode with research/data/kwin/cpl/specs/neg/lfsrfind_s1_badsdf.spec (SDF=5da96555,
# the recorded md5 prefix with every bit flipped): shipref.sh's rebuild check must refuse it -> status=NO-CHECK
# reason=shipref-REBUILD-FAILED (kw_task.sh's own rebuild check would also say NO-CHECK, so only that reason passes).
# It costs one full lfsrfind rebuild (the cache key holds the SDF).  Not a table row.
# time 330: 3 x the largest wall of the same kind (kw tasks of these kernels/forms: horner x8 kwin_ship_x8 task 5 5660 s,
# task 6 2867 s; iterative_sqrt x4 kwin_ship 80 / 82 2707 / 2478 s; lfsrfind x4 85-87 446-510 s; edn_fir u4 156 / 158 / 211
# 459-529 s) plus, in shipref mode, one ship judge with the vvp shadow (horner s3's build u8b_t11: gls-sim 602 s) = 313 min,
# + 15 min for the controls (none of those tasks ran them) = 328, rounded up.  (A routed-file cache miss on the second rebuild of
# a shipref-mode task adds one rebuild, ~3000 s for horner x8: still under 330 min.)  mem 32G (x8 rebuilds: memory note, the INPLACE sizer OOMs silently at 16G).
# PREDICTION:
# PREDICTION (helper complete, 2026-12-23T10:14:14Z, before any GLS result of these routes -- shipref's ship runs and the start-test included):
#   tasked routes: status=OK, gs=SAME (the farm generator vs the reference's vvp-checked ship run), lat_repro=same, meas and
#   SLOW_MAX PASS on each.  Kernel window at SLOW_MAX: lfsrfind s1 x4 ~10930 ns (10000-12000); edn_fir s2 u4 ~998000
#   (940000-1060000); horner s3 / s1 x8 ~7190 / ~7230 (6900-7500); iterative_sqrt s2 / s4 x4 ~6640 / ~6670 (6450-6900).
#   NEG: NO-CHECK (rung ship bits fasm != rungmd5 ship), no run.
#   Table (helper complete keep/PREDICTION.txt D, 09:55:54Z): lfsrfind picks x4, ratio ~1.19 (1.15-1.22) from 1.429;
#   edn_fir enters (u4, ~1.08, PROVISIONAL: x2 partial leads on s2); horner x8 ~0.227; iterative_sqrt stays x2 at 0.330
#   (its PROVISIONAL flag goes).  Risk named now: an INPLACE route that does not rebuild at the filing commit (helper repro:
#   the rule changed after these builds, 078d2d23c0 / 0647ce6577) comes back NO-CHECK REBUILD-FAILED unless the spec's
#   BUILD= pin is honoured (repro_code.patch) or the route's rcache entry is present.
# ADDENDUM (helper complete, 2026-12-23T10:37:36Z, before any run of the shipref-mode body; after task 1's start-test at 3ee5ec8232 with the
# controls, OK 11089085 ps): shipref-mode tasks (the task makes its own reference): shipref status=SHIP, then status=OK
# gs=SAME ctl_fail=ok ctl_flip=ok, windows as above.  The shipref-mode start-test (lfsrfind s1 x4, routed-file cache hit): shipref
# SHIP lat_ship=6144, then OK with kwin_smax_ps=11089085 exactly (the same bits and generator as task 1).  NEG2: status=NO-CHECK
# reason=shipref-REBUILD-FAILED (sdf a2569aaa, not 5da96555).  horner s3 x8 at a commit without the BUILD pin: p(rebuild matches)
# ~0.6 (its round 1 at e980ecf1d0 gave the same up/down/added/removed/elements as the build, short 56 vs 55).
# Read: python3 research/data/kwin/table_kw.py research/data/kwin/routes_cpl.tsv kwin_ship_cpl --out-tsv ...  (the NEG line
# is printed, never a row); research/tools/static/mk_kernel_table.sh reads it (with cpl.patch: 'for q in x8 cmp cpl').
# LOCAL CHECK:
# helper complete, 2026-12-23, local (CPUs 19-21 of a loaded node, TMPDIR /tmp/bot/tmp/cm, JOBS=2), npnr_a18 8eb763d9512916cd,
# toolchain.sh rc 0.  Farm-like TASK / OUT / RUNS; the body run from a copy of this file (so a regeneration cannot change it mid-run).
# - References made here (cpl/shipref.sh, ship only):
#   - lfsrfind s1 x4: fresh rebuild at e980ecf1d0, 09:57-10:12Z, sizer rounds 1-3 = x4all_a/85's, "OK -- sdf a2569aaa, trimmed fasm
#     d6778d51" (routed-file cache filled); ship judge PASS 10/10 cycles 1125, lat 6144, shadow=SAME(log,verdict,benchres,trace).
#   - edn_fir s2 u4: at HEAD e980ecf1d0 the rebuild gives sdf c7a6d225 (round 1 already differs: down 43 vs 47, elements 202 vs
#     187).  At its BUILD 00e44cfee0 (repro's BUILD path): "OK -- sdf e6e2804c, trimmed fasm b7c56ddb" (cache filled); ship judge
#     PASS 8/8 cycles 87200, lat 522624, kwin_meas 522255725 ps, shadow SAME (the judge with its vvp shadow: 59 min wall here).
# - Task 1 (lfsrfind s1 x4, local reference), at 3ee5ec8232 with kw_task.sh's controls, 10:30:06-10:36:45Z: status=OK gs=SAME
#   lat_repro=same kwin_meas_ps=5718511 kwin_smax_ps=11089085 (PASS 10/10 both) ctl_fail=ok ctl_flip=ok (controls 125 s);
#   area.tsv written (5570 LUT, 198 delay-line LUTs: kw_body.sh's KW_KEEP fix).  Again from the request file (copy md5 3dd0277b,
#   with the shipref-mode block), 10:56:44-11:03:38Z: the same line, wall_s 414.
# - Shipref mode (lfsrfind s1 x4 with ref 'shipref', this body), 10:38:26-10:55:06Z: shipref SHIP (lat 6144, shadow SAME), its
#   mkref.py reference byte-identical to cpl/ref/lfsrfind_s1_x4.ref below the header; then status=OK kwin_smax_ps=11089085
#   gs=SAME ctl ok/ok, wall_s 1000.
# - NEG1 (task 6; run as task 7 of the 8-task draft, the same routes line), 10:55:06-10:56:36Z: status=NO-CHECK, "rung ship bits fasm 6db3fda0, the reference judged d6778d51", no run,
#   ctl_fail=- ctl_flip=-.
# - NEG2 (task 7; run as task 8 of the 8-task draft, the same line), at 258fcc03cd from the request file (copy), 11:31:49-11:43:44Z: a fresh rebuild with the code of BUILD
#   6ae9ecda73 (PIN checked) -> "sdf a2569aaa, not 5da96555: NOT the route judged" -> status=NO-CHECK
#   reason=shipref-REBUILD-FAILED, no reference made, wall_s 715.  (So lfsrfind s1 x4 also rebuilds fresh to a2569aaa at its BUILD.)
# - Task 2 (edn_fir s2 u4, local reference, validation prelude, arrays), at 258fcc03cd from the request file (copy md5 fcc3633c),
#   11:25:45-11:31:15Z: status=OK gs=SAME lat_repro=same kwin_meas_ps=522255725 kwin_smax_ps=1009584228 (PASS 8/8 both)
#   ctl_fail=ok ctl_flip=ok (controls 90 s), area.tsv written, wall_s 330 (routed-file cache hit).
# - iterative_sqrt s2 x4: local rebuild at BUILD 6ae9ecda73, sizer rounds 1-5 = x4all_a/82's, "OK -- sdf ec3e79c2, trimmed fasm
#   1828c4c9" (cache filled); shipref SHIP (PASS 12/12 cycles 782, lat 3972, shadow SAME).  Task 5 from the request file
#   (copy), 11:40:22-11:45:03Z: status=SHIP-FAILED -- meas PASS 12/12 (kwin 3438164 ps, gs SAME), SLOW_MAX FAIL 0/12: batch 0
#   HANG, completed=0, odata=xxxxxxxx.  So iterative_sqrt x4 cannot be complete as shipped; s4 x4 is not tasked.  A re-run at SLOW_MAX on shipref's own bits (same fasm 1828c4c9) hung again in batch 0 (generator: hang=1 at 1.2 ms). Its forced vvp shadow was stopped after 33 min with no output (it must simulate the whole 1.2 ms batch), so vvp's view of the hang is NOT shown.
NAME=kwin_ship_cpl; TLIM=330; ROWS=""   # ROWS: a rerun's routes_kw.tsv lines, task i = the i-th (empty: task i = line i)
set -uo pipefail
T0S=$(date +%s)
TR=$TASK; [ -z "$ROWS" ] || TR=$(echo "$ROWS" | tr ',' '\n' | sed -n "${TASK}p")
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v '^#' research/data/kwin/routes_cpl.tsv | awk -F'\t' -v t="$TR" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK($TR)-in-routes_cpl.tsv" > "$OUT/result.txt"; exit 0; }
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
# SHIPREF MODE (kwin_ship_cpl, research/data/kwin/mkreq_cpl.py): a route with no local reference (ref column 'shipref') gets
# one first, in this task: research/data/kwin/cpl/shipref.sh -- the rebuild (SDF md5 = the spec's), ship's bits, ONE meas
# judge of ship with GENSIM_SHADOW=force (the generator and vvp on the same image, byte for byte) -- then mkref.py of its
# directory.  Only status=SHIP with a complete ship_m0 is a reference; anything else ends the task (status=NO-CHECK
# reason=shipref-<status>).  The shipref's small files are kept in $OUT/shipref/ (the reference can be committed from them);
# kw_task.sh's rebuild then hits the routed-file cache entry that shipref's rebuild filled.  Ship only: not an edge search.
if [ "$REF" = shipref ]; then
  SRO=$RUNS/sr; research/data/kwin/cpl/shipref.sh "$SPEC" "$SRO" > "$OUT/shipref.log" 2>&1
  mkdir -p "$OUT/shipref/g/ship_m0"
  ( cd "$SRO" 2>/dev/null && for f in result.txt rows.tsv exp.txt memexp.txt log.txt rungs/ship.txt rungs/ship.md5 \
      g/ship_m0/verdict.txt g/ship_m0/benchres.txt g/ship_m0/kwin.txt; do
      [ -f "$f" ] && mkdir -p "$OUT/shipref/$(dirname "$f")" && cp "$f" "$OUT/shipref/$f"; done )
  head -1 "$SRO/g/ship_m0/meas/env.simstamp.txt" > "$OUT/shipref/g/ship_m0/simstamp.txt" 2>/dev/null
  tail -3 "$SRO/rebuild.txt" > "$OUT/shipref/rebuild_tail.txt" 2>/dev/null
  SRS=$(sed -n 's/^status=\([A-Z-]*\).*/\1/p' "$SRO/result.txt" 2>/dev/null | head -1)
  if [ "$SRS" = SHIP ] && python3 research/data/speed/gen/suite/mkref.py "$SRO" "$OUT/shipref.ref" > "$OUT/shipref_mkref.txt" 2>&1 \
     && grep -q '^complete ship_m0 yes' "$OUT/shipref.ref"; then
    REF=$OUT/shipref.ref
    echo "shipref: SHIP, reference $REF ($(sed -n 's/^rungmd5 ship //p' "$REF" | head -1); $(sed -n 's/^result //p' "$REF" | cut -c1-200))" >> "$OUT/task.txt"
    rm -rf "$SRO/bq" "$SRO/h" "$SRO/g/ship_m0/meas"; git worktree prune 2>/dev/null
  else
    echo "status=NO-CHECK reason=shipref-${SRS:-none} set=$ST form=$F route=$N kernel=$K seed=$S $(sed 's/^status=[^ ]* kernel=[^ ]* seed=[^ ]* //' "$SRO/result.txt" 2>/dev/null | head -1)" > "$OUT/result.txt"
    kill $PP 2>/dev/null; wait $PP 2>/dev/null
    rm -rf "$SRO/bq" "$SRO/h" "$SRO/g/ship_m0/meas"; git worktree prune 2>/dev/null
    echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"; cat "$OUT/result.txt" >> "$OUT/task.txt"; exit 0
  fi
fi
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
