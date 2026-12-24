#!/bin/bash
#CLUSTER array=1-154 cores=2 mem=4G time=150
# dynbuf_milp (READY TO FILE, NOT FILED; helper dynbuf2 of cluster-research-34200543-1, 2026-12-23T08:40:24Z; PROGRAM 4.2 "Its best
# clock" / section 5 item 3): the LOCAL PART of dynbuf_all moved to the farm (the node's cores are taken): Dynamatic's
# own timing-driven buffer placement, fpga20 and fpl22 (Dynamatic's MILP, CBC 2.10.12, compile.sh's flags, timeout 300
# CPU s per MILP) at the target CP grid 2 2.5 3 4 5 6 8 16 32 64 100 (no extension: a kernel whose pick sits at CP 2 or
# 100 gets the next step in a follow-up), for each of the 77 kernel/fronts of dynbuf_all's scope
# (research/data/dynbuf/scope_all.tsv: every headline / validation kernel with a Dynamatic front, in every form the
# static table routes). Task N = row N of research/data/dynbuf/milp_tasks.tsv: one (kernel/front, algorithm), its CPs
# run 2 at a time by research/tools/dynbuf/front_milp.sh (the staged on-merges front's vectors; every arm: the
# estimator's answers against the C on every call, dyn_vsim of the exported Verilog 0 differ, CBC's verdict per MILP).
# REUSED, NOT RERUN: on-merges and fpga20 CP 3 of every kernel/front, run locally 2026-12-23 07:24-08:25Z with the same
# tools and binaries (on-merges = the staged front's hw.mlir byte for byte on all 77), packed in the same layout in
# $SHARED/dyn38/milp_out/<kf>/{om,fpga20_3}.tar.gz; the table leaves those CPs out (1617 arms here, 154 there).
# INPUTS (staged by helper dynbuf2, checked by every task): $SHARED/dynbuf_tc: bin/dynamatic-opt (CBC build of
# Dynamatic c312dff3, e8164b4f73e11b89), dyn/build/bin/dynamatic-opt (copy of the cluster binary, f5f405d02a224aac),
# lib/libclang.so.18git (e21ef765aee8fe8d; both binaries find it by RUNPATH $ORIGIN/../lib, checked with an empty
# environment), cbc/bin/cbc (static, a6ea6ffd55de4598), dyn/data (Dynamatic's data/, tree sha256 37df77bc678674b6);
# $SHARED/dyn38/milp_in/<kf>/freq_vec.csv (mkfreq.py on the staged front's vectors = Dynamatic's frequency profiler on
# every fixture with cf IR) and milp_in/fixhist/ (3 kernel/fronts' older fixtures), sha256 in
# research/data/dynbuf/milp_in.sha256; the staged fronts' vec.hex / vec.src, sha256 in fronts_manifest.sha256.
# CHECK of the copy: memsum on-merges and fpga20 CP 3 with DYN=$SHARED/dynbuf_tc/dyn = the local arms byte for byte
# (hw.mlir, export.mlir, v/, vsim.txt, shape.txt; est.txt but its path line).
# OUTPUT: each arm packed to $SHARED/dyn38/milp_out/<kf>/<algo>_<cp>.tar.gz (front.sh's K-dir layout + line.txt + the
# MILP logs; one file per arm: the scratch file count); $OUT/<algo>_<cp>.line = the arm's line; result.txt.
# Safe to rerun (an arm is recomputed and its tar replaced by rename).
# PREDICTION (research/data/dynbuf/PREDICTION_milp.txt, written 2026-12-23T08:38:59Z, before the start-test): status=OK on every
# task (each CP has a line: "ok" or "MILP INFEASIBLE"), 0 arms failing the estimator / dyn_vsim / lowering; infeasible
# only at the low CPs (expint, varshift at CP <= 3 and at most 2 more kernel/fronts at CP 2); CBC time limit on 35-60 %
# of the arms with CP <= 8; median 4-8 distinct placements per kernel/front; task wall median < 15 min, max < 50 min.
# TIME 150 = ~3 x the worst task estimated from the local arms (11 CPs, 2 at a time: 6 rounds x 411 s, the slowest
# local arm = 41 min); start-test below. MEM 4G: MILP maxrss <= 150 MB locally (dynamatic-opt + CBC), iverilog small.
# START-TEST: 2026-12-23T08:40:39Z-08:42:24Z, task 106 (memsum@front fpl22, 11 CPs), full worktree at
# origin/claude/research 8a34e44552 + these files, CPUs 22-24, a short TMPDIR, JOBS=2: status=OK arms=11/11 ok=11
# infeasible=0 failed=0 est=applied, inputs_check 3 x OK; wall 105 s, user+sys 180 s, maxrss 44 MB; the 11 tars in
# milp_out (the farm recomputes them). NEGATIVE CONTROL: the same task with memsum's milp_in.sha256 line changed ->
# status=FLOW-FAILED reason=staged-input-differs. Timing sample of the slowest task (task 1, branchloop@front_v20
# fpga20, the longest local CP 3 MILP): running at hand-off on the same 3 shared CPUs, reported separately.
# NEEDS AT THE FILING HEAD: research/data/dynbuf/{milp_tasks.tsv, milp_in.sha256, fronts_manifest.sha256} and
# research/tools/dynbuf/front_milp.sh with the staged-Dynamatic change (dynbuf_tools.patch applied and committed); the
# estimator's FIFO model research/data/dynbuf/dynamatic_est_fifo.patch is applied by this body unless present.
# NEXT (helper dynbuf2 / README_all.md): stage2.py reads milp_out, stages every distinct placement to
# $SHARED/dyn38/front_milp, mkreq.py writes the route waves f20 / f22 (dynbuf_f20*, dynbuf_f22*).
NAME=dynbuf_milp
set -uo pipefail
TB=research/data/dynbuf/milp_tasks.tsv; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
fail() { echo "status=FLOW-FAILED reason=$1" > "$OUT/result.txt"; cat "$OUT/result.txt"; exit 0; }
chk() { [ "$(sha256sum "$1" 2> /dev/null | cut -c1-16)" = "$2" ] || fail "$(basename "$1")-is-not-$2"; }
chk $T/bin/dynamatic-opt e8164b4f73e11b89
chk $T/dyn/build/bin/dynamatic-opt f5f405d02a224aac
chk $T/lib/libclang.so.18git e21ef765aee8fe8d
chk $T/cbc/bin/cbc a6ea6ffd55de4598
[ "$(cd $T/dyn/data && find . -type f | sort | xargs sha256sum | sha256sum | cut -c1-16)" = 37df77bc678674b6 ] || fail "dyn-data-differs"
$T/bin/dynamatic-opt --version > /dev/null 2>&1 && $T/dyn/build/bin/dynamatic-opt --version > /dev/null 2>&1 || fail "dynamatic-opt-does-not-run"
P=research/data/dynbuf/dynamatic_est_fifo.patch
if git apply -R --check $P 2> /dev/null; then EST=present
elif git apply --check $P 2> /dev/null && git apply $P; then EST=applied
else fail "dynamatic_est_fifo.patch-neither-applies-nor-is-present"; fi
grep -q -- '--dynamatic "$DYN"' research/tools/dynbuf/front_milp.sh || fail "front_milp.sh-lacks-the-staged-Dynamatic-change"
IFS=$'\t' read -r _ KF K F FR FX ALGO CPS < <(grep -v '^#' $TB | awk -F'\t' -v n="$TASK" '$1 == n')
[ -n "${KF:-}" ] || fail "no-row-$TASK"
case $FX in SHARED:*) FX=$D/${FX#SHARED:};; esac
{ grep -F -e "  ./milp_in/$KF/" -e "  ./milp_in/fixhist/$KF/" research/data/dynbuf/milp_in.sha256
  grep -F -e "  ./$FR/$K/vec.hex" -e "  ./$FR/$K/vec.src" research/data/dynbuf/fronts_manifest.sha256; } > $RUNS/in.sha256
[ "$(grep -c . $RUNS/in.sha256)" -ge 3 ] || fail "no-input-lines-for-$KF"
( cd $D && sha256sum -c $RUNS/in.sha256 ) > $OUT/inputs_check.txt 2>&1 || fail "staged-input-differs-(inputs_check.txt)"
export DYN=$T/dyn DOPT_MILP=$T/bin/dynamatic-opt CBC_BIN=$T/cbc/bin MILP_TIMEOUT=300 K FX ALGO KF FR D
one() {
  a=${ALGO}_$1; W=$RUNS/arms/$a; mkdir -p $RUNS/arms; t0=$(date +%s)
  l=$(bash research/tools/dynbuf/front_milp.sh "$K" "$FX" "$W" "$ALGO" "$1" "$D/milp_in/$KF/freq_vec.csv" "$D/$FR/$K" 2>&1 | tail -1)
  mkdir -p "$W"; echo "$l | wall_s $(( $(date +%s) - t0 ))" > "$W/line.txt"
  mkdir -p "$D/milp_out/$KF"
  tar -C $RUNS/arms --exclude='*.lp' -czf "$D/milp_out/$KF/$a.tar.gz.part$TASK" "$a" && mv "$D/milp_out/$KF/$a.tar.gz.part$TASK" "$D/milp_out/$KF/$a.tar.gz"
  cp "$W/line.txt" "$OUT/$a.line"
}
export -f one
echo "$CPS" | tr ',' '\n' | xargs -P "${JOBS:-2}" -I{} bash -c 'one {}' > $OUT/xargs.log 2>&1
n=$(echo "$CPS" | tr ',' '\n' | grep -c .); got=$(ls $OUT/*.line 2> /dev/null | wc -l)
ok=$(cat $OUT/*.line 2> /dev/null | grep -c '| ok |'); inf=$(cat $OUT/*.line 2> /dev/null | grep -c 'MILP INFEASIBLE')
tl=$(cat $OUT/*.line 2> /dev/null | grep '| ok |' | grep -c 'cbc [^|]*T')
st=OK; [ "$got" = "$n" ] && [ $((ok + inf)) = "$n" ] || st=ARMS-FAILED
echo "status=$st kf=$KF algo=$ALGO arms=$got/$n ok=$ok infeasible=$inf failed=$((got - ok - inf)) cbc_timelimit=$tl est=$EST" > $OUT/result.txt
cat $OUT/result.txt
