#!/bin/bash
#CLUSTER array=1-211 cores=2 mem=32G time=300
# FILED by research 2026-12-23T01:20:26Z from claude/research a9a2960867 (kwin landed as a9a2960867); the draft's LOCAL CHECK (task 177, a worktree at 50388a0c84 + the same kwin.patch md5 5f5b50943d4a) stands for this checkout: the commit is that patch, applied cleanly.
# kwin_ship (DRAFT by helper kwin 2026-12-22, NOT FILED): the re-time of ours at the SHIPPED route, kernel only
# (owner 2026-12-22 22:34 UTC "ofc we should measure kernel only time"; 22:38 UTC "the headline is STATIC timing on both
# sides": ours = the kernel window per call of the route as shipped, never lines a GLS edge search trimmed).  Needs the
# switch chain (landed, 50388a0c84) + kwin.patch at the checkout (the body refuses a checkout without the kernel-window
# bench: NO-CHECK).
# Task i = line i of research/data/kwin/routes_kw.tsv (mkroutes_kw.py): 151 headline routes (ours_v30.tsv: the 37 + digitsum,
# seeds 1-4; digitsum s1 MISSING there, not tasked) + 60 validation routes (ours_val.tsv, seeds 1-4: the 15 of the 21 with a
# shipped route; complexdiv, external_integration, matvec, expint, matrix, test_constant_array have none there -- refusal
# rows; one that ships later is a routes_kw.tsv line, mkroutes_kw.py), each its shipped spec
# and the packed vvp reference of the edge task that recorded it (ship's trims, ship_m0's benchres / verdict md5s, lat_ship).
# Per task (research/data/kwin/kw_task.sh): the route rebuilt (SDF md5 = the spec's), ship's bits (fasm md5 = the
# reference's), ONE generator GLS judge at the measured band (gs_task.sh GS_RUNSEL=ship_m0 GS_TRACE=0: SAME = the recorded
# vvp ship run's BENCHRES lines and verdict byte-identical, so lat_ship reproduces) and ONE at SLOW_MAX (margin_gate.sh
# smax on the same bits), both with the kernel-window monitor (KWIN / KWTAIL lines; cells/gls/ps/kwin_sum.py: run 1 per vector).  No edge search, no
# rung below ship.  result.txt: status=OK|NO-KWIN|NOT-SAME|SHIP-FAILED|NO-CHECK set form kernel seed kwin_meas_ps
# lat_meas_ns kwin_smax_ps lat_smax_ns tail_meas_ps rtz_meas_ps tail_smax_ps rtz_smax_ps lat_rec_ns lat_repro gs sim gen gen_mode
# kwin= kwtail= (the meas run's result-line tokens) gen_md5 nextpnr sim_smax shadow_smax (kw_task.sh v2 header).
# Table: research/data/kwin/table_kw.py routes_kw.tsv kwin_ship --out-tsv research/data/kwin/ours_kw.tsv --md ...;
# Dynamatic's side (cycles x STA period x the matched margin) is helper sta's maker, which reads ours_kw.tsv.
# TC = $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as every reference; toolchain.sh first.
# share_test_2 (4 tasks): the generator refuses its DSP48E1 DPORT=1 (genbar, x2r 12/19/20); kw_task.sh then judges ship
# through margin_gate.sh / bench_gate.sh, i.e. vvp once genbar's refused-route fallback is in the checkout (else NO-CHECK).
# time 300: 3 x the largest per-task estimate from the same routes' own generator-suite farm tasks (gensuite_a/b/c/v,
# x2a/x2c/x2r cost.tsv: rebuild + oracle + mkrung + env + gen + gcc + the ship run, + env + gen + 1.5 x the ship run for
# smax + 3 min; mkroutes_kw.py): max 100 min (fold64 x4), median 16, sum
# 4994 min at 2 cores = ~166 core-h; the rebuild is 72 % of it (3304 of 4594 priced min), so
# with the routed-file cache (owner 22:05) landed first the request costs ~1/3.  share_test_2 is priced at the largest
# route (no generator history); its vvp fallback may need more.  switch_land's shadow check (about 1 run in 20, chosen by
# hash) adds a vvp run + a trace vvp to that task's smax judge, bounded at max(1800 s, 120 x the generator's run) each:
# inside 3 x for every route priced here (the largest, fold64 x4, at 100 min incl. its smax run).
# mem 32G: p8 / x4 rebuilds (memory: x8 rebuilds need 32G; p8 / u4 are not smaller).
# PREDICTION (before filing): status OK on every route but share_test_2 (NO-CHECK without the vvp fallback); gs SAME
# and lat_repro same on every OK route (the switch is byte-identical to vvp on the ship runs gensuite_a/b/c/v/x2* judged);
# the kernel window below the bench figure on every route by 36 ns per call or more (S_ISSUE + the 2-flop synchronizer),
# bench share 10-75 % (fill / crcu8 high, long loops low).
# LOCAL CHECK:
# helper kwin, 2026-12-23 01:14Z, from a worktree = origin/claude/research 50388a0c84 (switch chain landed) + kwin.patch:
# task 177 (crcu8 s1 u4, set v) run by this body, farm-like (TASK/OUT/RUNS set, JOBS=1, TMPDIR on /tmp), local:
#   toolchain.sh ok (nextpnr 8eb763d9512916cd, named in task.txt); rebuild OK (board_rebuild: sdf 1a3a305f, trimmed fasm
#   a247aa67); gs_task ship_m0 SAME (differ=0); status=OK kwin_meas_ps=271763 (12 vectors: 22.67 ns per call)
#   lat_meas_ns=864 (= lat_rec 864, lat_repro=same) PASS 12/12; smax PASS 12/12 kwin_smax_ps=510266 lat_smax_ns=1008;
#   tail_meas_ps=489817 rtz_meas_ps=41580 (40.8 / 3.47 ns per call); tokens kwin=271763 kwtail=489817/41580 before
#   sim=gensim gen=50388a0c84 ... sim_smax=gensim@f614bcd6/faithful/ea374ddf62+dirty shadow_smax=-.
#   Wall 28.1 min at load ~80 on 16 CPUs, 13.0 CPU-min (priced 7 min). Earlier runs of the same task: pre-landing tree
#   (switch_land DRAFT3) 18.2 min / 12.0 CPU-min, 2-net cut 35.8 min / 14.7 CPU-min, the same window. At x2.1 the priced
#   figure the largest task (100 min) needs 210 min: inside time=300.
NAME=kwin_ship; TLIM=300
set -uo pipefail
T0S=$(date +%s)
IFS=$'\t' read -r N ST K S F SPEC REF LREC SRC EST CSRC < <(grep -v '^#' research/data/kwin/routes_kw.tsv | awk -F'\t' -v t="$TASK" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK-in-routes_kw.tsv" > "$OUT/result.txt"; exit 0; }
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
echo "$NAME task $TASK: set $ST $K s$S $F $SPEC ref $REF lat_ship_rec $LREC source $SRC (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
GS_J=${JOBS:-2} research/data/kwin/kw_task.sh "$SPEC" "$REF" "$RUNS/kw" > "$OUT/kw.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/kw
if [ -s "$E/result.txt" ]; then sed "s/ kernel=/ set=$ST form=$F kernel=/" "$E/result.txt" > "$OUT/result.txt"
else echo "status=NO-CHECK reason=kw_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"; fi
for f in log.txt kwin_meas.txt kwin_meas.tsv kwin_lines_meas.txt kwin_smax.txt kwin_smax.tsv kwin_lines_smax.txt verdict_smax.txt benchres_smax.txt; do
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
