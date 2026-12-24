#!/bin/bash
#CLUSTER array=1-2 cores=2 mem=4G time=30
# dynbuf_milp_next1fx (FILED 2026-12-24 by cluster-research-34200543-1; drafted by helper dynedge of cluster-research-34200543-1, 2026-12-24T15:04:50Z): dynbuf_milp_next1's
# tasks 10 (binary_search@front fpga20 CP 12) and 19 (ns_search@front_val fpga20 CP 12, 24) AGAIN, on the fixture their fronts
# were made from. next1 read FIXROOT/<k>/comp/handshake_transformed.mlir from its own checkout (02396e6dce7), where flow v33
# (a909b5f2861, 2026-12-23) had changed both (and prime's, expint's); its input check (milp_in.sha256 + the fronts' vec lines)
# does not cover that file. Result: task 10 ok = a placement of the v33 circuit staged under front's name; task 19 MILP FAILED in
# 0.01 s (Dynamatic's CFG check on the v33 handshake). fixture_guard.sh (new) on all 37 next1 tasks as the farm saw them: 35
# MATCH, DIFFERS on exactly tasks 10 and 19. fixhist.sh: the previous fixture version reproduces each front (binary_search
# 07f2ae7bea, ns_search d08b5b9517; byte-equal to the sweep 3be9f8fd2ec's) -> copied to research/data/dynbuf/fixhist/<kf>.
# ROWS: research/data/dynbuf/milp_tasks_next1fx.tsv (by hand: the two rows of milp_tasks_next.tsv, fixroot changed).
# BODY: dynbuf_milp_next1's from NAME= down, with three changes: the task table; the front's hw.mlir line joins the input
# check (fronts_manifest.sha256); the FIXTURE GUARD after it (research/tools/dynbuf/fixture_guard.sh: on-merges of the fixture
# = the staged front's hw.mlir, else status=FLOW-FAILED reason=fixture-is-not-the-staged-front's-(fixture_guard.txt)).
# OUTPUT: $SHARED/dyn38/milp_out/<kf>/fpga20_<cp>.tar.gz -- REPLACES next1's 3 drifted tarballs (mv over them).
# PREDICTION ($SHARED/helpers/dynedge/keep/PREDICTION.txt P7, before its start-test): both tasks status=OK (each arm ok or
# MILP INFEASIBLE), fixture_guard MATCH.
# TIME 30 = 3 x the slowest fpga20 arm of the same kernel/fronts in arms_all.tsv (364 s, ns_search fpga20_2; JOBS=2 runs a
# task's 2 CPs at once) = 18 min, rounded up to 30; projected 0.2 task-h (0.4 core-h), bound 2 x 30 min x 2 cores = 2 core-h.
# MEM 4G, cores=2 as next1.
# START-TEST: helper dynedge st.sh (a full fresh worktree at origin/claude/research df0226347877, this file unmodified +
# milp_tasks_next1fx.tsv, the fixhist/ fixtures, fixture_guard.sh, fronts_manifest.sha256; a SCRATCH SHARED: dyn38 entries
# symlinked to $SHARED's, an EMPTY dyn38/milp_out, so nothing reaches the farm's output; LC_ALL=C, JOBS=2, 2026-12-24T14:58-15:04Z):
# task 2 (ns_search fpga20 12,24) status=OK arms=2/2 ok=2 cbc_timelimit=2, fixture_guard MATCH, inputs_check OK (with the
# front's hw.mlir line), wall 5:35, maxrss 78 MB: CP 12 hw 726353cf (70 buffers, cycles 9028), CP 24 hw aa410283 (37
# buffers, cycles 4597), both NEW placements (no staged ns_search front_val placement has that hw); task 1 (binary_search
# fpga20 12) status=OK arms=1/1, MATCH, wall 0:06 (CBC optimal in 3.9 s): hw a063f21a = the staged front__fpga20_16 placement
# (12 buffers, cycles 558; next1's v33 arm: 71 buffers, cycles 1135) -> no new placement. NEG: the same body on
# milp_tasks_next.tsv task 19 (the v33 fixture) -> status=FLOW-FAILED reason=fixture-is-not-the-staged-front's-
# (fixture_guard.txt) in 0.2 s, nothing written. Body tested = this file's from NAME= down.
# NEEDS AT THE FILING HEAD: research/data/dynbuf/milp_tasks_next1fx.tsv, research/data/dynbuf/fixhist/{binary_search@front,
# ns_search@front_val}/, research/tools/dynbuf/fixture_guard.sh, and next1's needs (cbcwrap/cbc +x, front_milp.sh with
# --dynamatic "$DYN", dynamatic_est_fifo.patch, research/data/dynbuf/milp_in.sha256, fronts_manifest.sha256).
# AFTER: stage2.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out $SHARED/dyn38/front_milp research/data/dynbuf
# (keeps staged names; ns_search's / binary_search's new placements, if any, appear), rtl scan if a store kernel (neither is in
# rtl_scan.tsv), mkreq.py new ... --wave-name <name>.
NAME=dynbuf_milp_next1fx
set -uo pipefail
TB=research/data/dynbuf/milp_tasks_next1fx.tsv; MS=research/data/dynbuf/milp_in.sha256; FMS=research/data/dynbuf/fronts_manifest.sha256; MI=milp_in; MO=milp_out; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
{ grep -F -e "  ./$MI/$KF/" -e "  ./$MI/fixhist/$KF/" $MS
  grep -F -e "  ./$FR/$K/vec.hex" -e "  ./$FR/$K/vec.src" -e "  ./$FR/$K/hw.mlir" $FMS; } > $RUNS/in.sha256
[ "$(grep -c . $RUNS/in.sha256)" -ge 3 ] || fail "no-input-lines-for-$KF"
( cd $D && sha256sum -c $RUNS/in.sha256 ) > $OUT/inputs_check.txt 2>&1 || fail "staged-input-differs-(inputs_check.txt)"
# FIXTURE GUARD (helper dynedge, 2026-12-24): the fixture must be the one the staged front was made from -- its on-merges
# circuit (front.sh's four calls, this Dynamatic) = the front's hw.mlir byte for byte (sha256-checked above), else the arms
# would place another circuit under the front's name (dynbuf_milp_next1 tasks 10 / 19: the flow-v33 fixture).
grep -qF "  ./$FR/$K/hw.mlir" $RUNS/in.sha256 || fail "no-hw.mlir-line-for-$FR/$K"
DYN=$T/dyn bash research/tools/dynbuf/fixture_guard.sh "$K" "$FX" "$D/$FR/$K" $RUNS/fxguard > $OUT/fixture_guard.txt 2>&1 \
  || fail "fixture-is-not-the-staged-front's-(fixture_guard.txt)"
# CBC through research/tools/dynbuf/cbcwrap/cbc: the same binary, the LP file's lines longer than 255 characters
# re-flowed first (CBC 2.10.12's LP reader hangs on edn_fir's fpl22 out-of-cycle MILP otherwise; same model: MPS check)
[ -x research/tools/dynbuf/cbcwrap/cbc ] || fail "no-research/tools/dynbuf/cbcwrap/cbc"
export DYN=$T/dyn DOPT_MILP=$T/bin/dynamatic-opt CBC_BIN=$PWD/research/tools/dynbuf/cbcwrap CBC_REAL=$T/cbc/bin/cbc MILP_TIMEOUT=300 K FX ALGO KF FR D MI MO
one() {
  a=${ALGO}_$1; W=$RUNS/arms/$a; mkdir -p $RUNS/arms; t0=$(date +%s)
  l=$(bash research/tools/dynbuf/front_milp.sh "$K" "$FX" "$W" "$ALGO" "$1" "$D/$MI/$KF/freq_vec.csv" "$D/$FR/$K" 2>&1 | tail -1)
  mkdir -p "$W"; echo "$l | wall_s $(( $(date +%s) - t0 ))" > "$W/line.txt"
  mkdir -p "$D/$MO/$KF"
  tar -C $RUNS/arms --exclude='*.lp' -czf "$D/$MO/$KF/$a.tar.gz.part$TASK" "$a" && mv "$D/$MO/$KF/$a.tar.gz.part$TASK" "$D/$MO/$KF/$a.tar.gz"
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
