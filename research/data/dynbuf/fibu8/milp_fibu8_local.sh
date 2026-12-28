#!/bin/bash
# milp_fibu8_local.sh -- LOCAL PART (main, cluster-research-34200543-1, 2026-12-24; weekly review 1f, fibcall's menu): the
# MILP sweep of research/data/dynbuf/fibu8/scope_fibu8.tsv (fibcall@front_val_u8, Dynamatic from the SAME u8 fixture as
# ours), run on the bot node instead of the farm: 2 tasks, 22 arms (fpga20 / fpl22 x the grid). BODY: the filed request
# research/cluster/requests/dynbuf_milp_next1fx.sh from NAME= down, VERBATIM except four assignments (sed in the commit that
# adds this file): NAME, TB = milp_tasks_fibu8.tsv, MS = milp_in_fibu8.sha256, FMS = fibu8/fronts_manifest.sha256 (the
# front_val_u8 manifest re-rooted at $SHARED/dyn38), MI = milp_in_fibu8 (milp_in/ is read-only; stage2.py finds
# frequencies in any milp_in*/ beside MILP_OUT). Run from a worktree at this commit with
# research/data/dynbuf/dynamatic_est_fifo.patch applied by the body and build/frontend = cloud/fixtures/frontend (the
# farm's), TASK=1|2 OUT RUNS JOBS=2 LC_ALL=C. Output: $SHARED/dyn38/milp_out/fibcall@front_val_u8/<algo>_<cp>.tar.gz
# (om.tar.gz: front_milp.sh on-merges with the staged front as REF, hw.mlir equal, packed by hand beside).
NAME=milp_fibu8_local
set -uo pipefail
TB=research/data/dynbuf/fibu8/milp_tasks_fibu8.tsv; MS=research/data/dynbuf/fibu8/milp_in_fibu8.sha256; FMS=research/data/dynbuf/fibu8/fronts_manifest.sha256; MI=milp_in_fibu8; MO=milp_out; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
