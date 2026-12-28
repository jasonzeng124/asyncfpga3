#!/bin/bash
#CLUSTER array=1-20 cores=1 mem=4G time=60
# dynbuf_milp_edn (FILED by research 2026-12-23T14:12:11Z, parent cc85d2987f; drafted by helper dynbuf3 of cluster-research-34200543-1, 2026-12-23T13:58:00Z; PROGRAM 4.2 "Its best clock"):
# the 20 fpl22 arms of edn_fir that dynbuf_milp left missing -- tasks 28 (edn_fir@front_val) and 88 (@front_val_u4)
# TIMEOUT at 150 min: CP 2 finished (INFEASIBLE in 0.1 s), CP 2.5 / 3 ran 150 min without finishing, CP 4-100 never
# started. Task N = row N of research/data/dynbuf/milp_tasks_edn.tsv: ONE CP per task (2.5 3 4 5 6 8 16 32 64 100 x the
# two fronts), dynbuf_milp's body unchanged but for the tasks file and the CBC wrapper below.
# WHY THEY HUNG (helper dynbuf3, reproduced locally): not the MILP time limit. CBC honours "sec 300" on the CFDFC-union
# MILP (#3: "Stopped on time limit" at 300.0 CPU s); the next one, fpl22's out-of-cycle MILP (#4, 13 channels, 33 kB),
# never starts solving: CBC 2.10.12's LP reader prints "### CoinLpIO::scan_next(): End inserted" and makes no progress
# (649 CPU s in the probe; with "sec 30", "preprocess off" or "cuts off" alike; SIGINT ignored). The same file with its
# one 1024-character "General" line split in two (one space turned into a newline: same tokens, same bytes) solves to
# optimality in 0.00 s. Deterministic: the out-of-cycle channel set does not depend on CP, so every CP >= 2.5 of both
# fronts reaches the same file. None of the 1751 staged arms' CBC logs has the reader warning (cbc_endinserted_scan.txt).
# FIX (general, no kernel named): CBC is called through research/tools/dynbuf/cbcwrap/cbc, which re-flows an LP file's
# lines longer than 255 characters to <= 200 at spaces and then runs the same CBC binary. The model is unchanged: CBC's
# own MPS export of the model it read is byte-identical with and without the wrapper (edn_fir MILP #3: 295730 bytes;
# MILP #4: wrapper = hand split), and a one-coefficient change makes that check fail (cbcwrap_check.txt). Every staged
# arm ran without the wrapper; it changes no model, so the arms stay comparable.
# PREDICTION (written 2026-12-23T13:31:55Z, before this request's start-test result): status OK on all 20 tasks (each CP has a
# line, "ok" or "MILP INFEASIBLE"); MILP #3 stopped by CBC's limit (cbc ...T1) on most arms, #4 solved; start-test against it: status, #3 and #4 as predicted; wall 5:26, BELOW the predicted 8-25 min; cycles_sum 1.32x fpga20's at CP 2.5 (31232, 24 buffers), just OUTSIDE the predicted 0.7-1.3x (one arm).
# TIME 60: 3x the slowest single fpl22 arm of dynbuf_milp (1047 s wall; these 20 have no finished history: they hung) = 52 min, rounded up to 60 (the start-test arm: 326 s, 300 of them CBC's limit on MILP #3; if every MILP of an arm hit the limit, ~25 min). MEM 4G and the inputs as dynbuf_milp. cores=1: one arm per task, CBC / dynamatic-opt /
# the estimator are single-threaded.
# START-TEST: task 1 (edn_fir@front_val fpl22 CP 2.5) at head 8e33bad5ab, CPUs 54-55, 2026-12-23T13:32:19Z-13:37:45Z: status=OK arms=1/1 ok=1 cbc_timelimit=1 est=applied; MILP #3 "Stopped on time limit" at 300.07 CPU s, MILP #4 optimal in 0.00 s, no "End inserted" in any of its 5 CBC logs; 57 buffers (FIFO_BREAK_NONE 3, ONE_SLOT_BREAK_DV 28, ONE_SLOT_BREAK_R 26), cycles_sum 41256, 8 calls 0 differ; wall 5:26, user 317 s, maxrss 91 MB.
# NEEDS AT THE FILING HEAD: research/data/dynbuf/milp_tasks_edn.tsv, research/tools/dynbuf/cbcwrap/cbc (+x), and
# dynbuf_milp's own needs (milp_in.sha256, fronts_manifest.sha256 with the on-merges fronts' vec lines, front_milp.sh).
# AFTER: stage2.py again (it stages only new placements, never rewrites one), mkreq.py f22 for edn_fir's new rows (a
# dynbuf_f22 part of their own, as the other parts were filed: no row of the filed parts changes).
# NOTE: the body writes each arm to $SHARED/dyn38/milp_out/<kf>/<arm>.tar.gz (a local start-test too); the start-test's
# arm (task 1) was copied to helper dynbuf3's keep/ and removed from milp_out, with the front_milp/front_val__fpl22_2.5/
# edn_fir dir a stage2 re-run had staged from it, so the farm's arm is the one staged (CBC's time-limited incumbent
# need not repeat).
NAME=dynbuf_milp_edn
set -uo pipefail
TB=research/data/dynbuf/milp_tasks_edn.tsv; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
# CBC through research/tools/dynbuf/cbcwrap/cbc: the same binary, the LP file's lines longer than 255 characters
# re-flowed first (CBC 2.10.12's LP reader hangs on edn_fir's fpl22 out-of-cycle MILP otherwise; same model: MPS check)
[ -x research/tools/dynbuf/cbcwrap/cbc ] || fail "no-research/tools/dynbuf/cbcwrap/cbc"
export DYN=$T/dyn DOPT_MILP=$T/bin/dynamatic-opt CBC_BIN=$PWD/research/tools/dynbuf/cbcwrap CBC_REAL=$T/cbc/bin/cbc MILP_TIMEOUT=300 K FX ALGO KF FR D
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
