#!/bin/bash
#CLUSTER array=1-6 cores=2 mem=32G time=330
# FILED by research 2026-12-23T12:28:29Z from claude/research (parent 534b032129; gsplit half-read fix landed at ed1103290f). START-TEST by research at 534b032129 + this file (own worktree, build/frontend = cloud/fixtures, taskset 3 CPUs each, npnr_a18 8eb763d9512916cd, toolchain.sh ok): task 2 (NEG) 240 s: status=SHIP-FAILED, verdict_smax FAIL_1/11, kwin_smax 308703; benchres_smax / verdict_smax / kwin_lines_smax md5 = kwin_ship_x8/12's (1661b99c / bf32bf68 / 65900932). Task 1: smax PASS 11/11 cycles 1082, kwin_smax_ps=5237111 (= tlfail's whole-netlist figure exactly), 0 ack=none, split.txt 'half-period read ... 2 interior comb input(s) ... 124 cells' (HALFREAD c_014508 A6 8950 ps, c_013325 A5 6649 ps); its controls (route_ctl) were still running at filing. Fixed after the start-test: the halfread.txt capture's file glob (*split.txt) and the HALFREAD indent (capture only, no result changes).
# kwin_hr (DRAFT by research 2026-12-23T12:22:08Z, NOT FILED): the gsplit half-period-read fix (ed1103290f, research/data/gls_halfread/)
# on the shipped routes whose SLOW_MAX failure carries its signature (ack=none in kwin_lines_smax, a ~12.4 ns o_req
# pulse; helper tlfail's scan of 197 farm tasks), plus helper complete's SLOW_MAX hang, plus a negative control. Why: the
# fix says these failures are a harness-model artifact (gsplit evaluated an interior LUT at half the period before its
# input settled); a failure that survives the patch is a real finding, and these failures decide the table's
# "impossible" forms (twoloops x8, fold64 x4, xorshift x4) and item 77's twoloops s1 figures.
# Task -> route (body = kw_body.sh's, as kwin_ship_cpl; each line of the named routes file):
#    1  routes_x8.tsv  12   twoloops       s1 x8  (kwin_ship_x8/12: SHIP-FAILED, smax FAIL_1/11, ack=none)
#    2  routes_x8.tsv  12   twoloops       s1 x8  NEG: GSPLIT_NEG=nohalf (the split as before the fix)
#    3  routes_kw.tsv  41   fold64         s2 x4  (kwin_ship/41: SHIP-FAILED, smax FAIL_8/10, ack=none)
#    4  routes_kw.tsv  148  xorshift       s1 x4  (kwin_ship/148: OK, but ack=none on 30 of 38 calls)
#    5  routes_kw.tsv  149  xorshift       s2 x4  (kwin_ship/149: SHIP-FAILED, smax FAIL_2/19, ack=none)
#    6  routes_cpl.tsv 5    iterative_sqrt s2 x4  (helper complete, local at 258fcc03cd: meas PASS 12/12, SLOW_MAX HANG batch 0)
# The checkout must have the fix: no "nohalf" in cells/gls/ps/gsplit.py -> NO-CHECK.
# time 330 (= kwin_ship_cpl's, whose task 5 is task 6 here; fold64 s2's kwin_ship/41 took 4651 s, x3 = 233 min).
# mem 32G (x8 rebuilds OOM at 16G).
# Read: each task's result.txt against the farm's earlier task (results/kwin_ship_x8/12, kwin_ship/41,148,149) and
# research/data/kwin/cpl/README.md (iterative_sqrt s2); benchres_smax.txt, kwin_lines_smax.txt (ack=none count).
# PREDICTION (research, 2026-12-23T12:22:08Z, before any start-test):
#   1: status=OK, verdict_smax=PASS_11/11, kwin_smax_ps = 5237111 within 1 % (tlfail: the patched split's BENCHRES = the
#      whole netlist's), no ack=none line; meas unchanged (kwin_meas_ps=2703170, verdict_meas=PASS_11/11).
#   2: status=SHIP-FAILED, verdict_smax=FAIL_1/11, benchres_smax.txt byte-identical to kwin_ship_x8/12's, kwin_smax_ps=308703.
#      Any other result on task 2 makes task 1 uninformative (the farm path does not use the patched split).
#   3: status=OK, PASS_10/10 at smax (70 %: the same signature as task 1).
#   4: status=OK, ack=none on 0 calls; kwin_smax_ps rises 5 % or more over 13954652 (the broken run under-counted, as
#      twoloops s1's 308703 over 4 calls against 5237111 over 22).
#   5: status=OK, PASS_19/19 at smax (70 %).
#   6: no confident prediction: a hang in batch 0 is not the ack=none signature. Lean PASS (55 %).
NAME=kwin_hr; TLIM=330
set -uo pipefail
T0S=$(date +%s)
case $TASK in 1|2) RF=research/data/kwin/routes_x8.tsv; TR=12;; 3) RF=research/data/kwin/routes_kw.tsv; TR=41;; 4) RF=research/data/kwin/routes_kw.tsv; TR=148;; 5) RF=research/data/kwin/routes_kw.tsv; TR=149;; 6) RF=research/data/kwin/routes_cpl.tsv; TR=5;; *) RF=/dev/null; TR=0;; esac
[ "$TASK" = 2 ] && export GSPLIT_NEG=nohalf
grep -q '"nohalf"' cells/gls/ps/gsplit.py || { echo "status=NO-CHECK reason=checkout-has-no-gsplit-halfread" > "$OUT/result.txt"; exit 0; }
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v "^#" "$RF" | awk -F'\t' -v t="$TR" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK($TR)-in-$RF" > "$OUT/result.txt"; exit 0; }
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED spec=$SPEC" > "$OUT/result.txt"; exit 0; }
[ -f cells/gls/ps/gen_kwin_mon.py ] && grep -q 'kwin_beside' research/data/speed/gen/ext.py \
  || { echo "status=NO-CHECK reason=checkout-has-no-kernel-window-bench spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ "$ST" = v ]; then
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
GS_J=${JOBS:-2} KW_KEEP=1 research/data/kwin/kw_task.sh "$SPEC" "$REF" "$RUNS/kw" > "$OUT/kw.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/kw
if [ -s "$E/result.txt" ]; then sed "s/ kernel=/ set=$ST form=$F route=$N kernel=/" "$E/result.txt" > "$OUT/result.txt"
else echo "status=NO-CHECK reason=kw_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"; fi
for f in log.txt kwin_meas.txt kwin_meas.tsv kwin_lines_meas.txt kwin_smax.txt kwin_smax.tsv kwin_lines_smax.txt verdict_smax.txt benchres_smax.txt verdict_meas.txt rows_check.txt; do
  [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
for f in result.txt rows.tsv notes.txt cost.tsv log.txt exp.txt build_tail.txt; do [ -f "$E/gs/$f" ] && cp "$E/gs/$f" "$OUT/gs_$f"; done
tail -3 "$E/gs/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
for AJ in "$E"/gs/h/ship/*_bench_gen_routed.json; do
  [ -s "$AJ" ] && python3 research/tools/static/area.py --header --side ours --label "${K}_s${S}_$F" "$AJ" > "$OUT/area.tsv" 2> "$OUT/area.err"; done
find "$E" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' \
  -o -name '*.vcd' -o -name '*.trace' -o -name 'delays*.bin' -o -name 'gensim' -o -name 'net_gen.c' -o -name '*.frames' \) -delete 2>/dev/null
find "$E" -type d \( -name fid -o -name gls_cache \) -prune -exec rm -rf {} + 2>/dev/null
rm -rf "$E/gs/bq" "$E/gs/bin"; git worktree prune 2>/dev/null
X=$E/gs/g/ship_m0; mkdir -p "$OUT/ship_m0"
for f in verdict.txt benchres.txt class.txt rc.txt gensim.err kwin.txt kwin.tsv; do [ -f "$X/$f" ] && cp "$X/$f" "$OUT/ship_m0/"; done
[ -f "$X/run.log" ] && printf 'g\tship_m0\t%s\t%s\n' "$(md5sum < "$X/run.log" | cut -c1-32)" "$(wc -l < "$X/run.log")" >> "$OUT/logmd5.tsv"
[ -f "$E/smax/env/run.log" ] && printf 'g\tship_smax\t%s\t%s\n' "$(md5sum < "$E/smax/env/run.log" | cut -c1-32)" "$(wc -l < "$E/smax/env/run.log")" >> "$OUT/logmd5.tsv"
# the half-period check's own lines from every split gsplit wrote (SLOW_MAX and meas)
find "$RUNS" -name "*split.txt" -exec grep -H "half-period read\|^ *HALFREAD" {} + > "$OUT/halfread.txt" 2>/dev/null
[ "$TASK" = 2 ] && echo "NEG: GSPLIT_NEG=$GSPLIT_NEG" >> "$OUT/task.txt"
echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
