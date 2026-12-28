#!/bin/bash
#CLUSTER array=1-37 cores=2 mem=4G time=100
# dynbuf_milp_next1 (FILED by main 2026-12-24 after dynedge's interim (start-tested); helper dynedge of cluster-research-34200543-1, 2026-12-24T12:36Z; PROGRAM 4.2 "Its best
# clock: ... sweep the target CP per kernel"; audit T272 A4-6c, the edge rule): the edge rule's NEXT CP STEPS of today's
# seed-1 picks -- Dynamatic's own timing-driven buffer placement (CBC 2.10.12, compile.sh's flags, timeout 300 CPU s per
# MILP) at the CPs pick.py --next asks for, one task per (kernel/front, algorithm): 37 tasks, 64 arms, 37 kernels
# (scope_all.tsv kernel/fronts only; no pick is a rolled MILP placement yet: f20r / f22r unrouted).
# ROWS: research/data/dynbuf/milp_tasks_next.tsv = mk_milp_tasks.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out
# research/data/dynbuf/milp_tasks_next.tsv --cps research/data/dynbuf/next_p1.tsv; next_p1.tsv = pick.py pick PLC cols_p1.tsv
# --refused refused_p1.tsv --arms ARMS --portb-cols cols_pb.tsv --portb-refused refused_pb.tsv --next next_p1.tsv (PLC md5
# 4297ae77766a, ARMS eb4ee866fdc2 as dyncol round 2; its picks = research/data/dynbuf/picks.txt byte for byte).
# 16 picks 'edge: may improve' (no tried CP below: CP 1.5 on digitdiv, digitsum, ipow, single_loop; none above: CP 150 on
# 13), 32 'refine' (a neighbour tried CP more than 1.5x away: the grid's 8|16|32|64|100 steps -> 12, 24, 48, 82).
# BODY: dynbuf_milp_r's from NAME= down (= dynbuf_milp_edn's = dynbuf_milp's + cbcwrap), only the names changed: the task
# table, the input sha256 file (research/data/dynbuf/milp_in.sha256), the fronts manifest (research/data/dynbuf/
# fronts_manifest.sha256: the on-merges fronts' vec lines), milp_in / milp_out (scope_all's dirs). OUTPUT: $SHARED/dyn38/
# milp_out/<kf>/<algo>_<cp>.tar.gz (new names only: none of these CPs has an arm), $OUT/<arm>.line, result.txt.
# PREDICTION ($SHARED/helpers/dynedge/keep/PREDICTION.txt P4, before its start-test): every task status=OK (each CP 'ok' or 'MILP INFEASIBLE'), 0 ARMS-FAILED.
# TIME 100 = ~3 x the slowest arm of the same (kernel/front, algorithm) in arms_all.tsv (1917 s: ipow@front_v20 fpl22; the
# task's <= 2 CPs run in parallel, JOBS=2); projected 2.7 task-h (5.5 core-h), bound 37 x 100 min x 2 cores = 123 core-h.
# MEM 4G as dynbuf_milp (MILP maxrss <= 150 MB locally). cores=2.
# START-TEST: helper dynedge st.sh (a full fresh worktree at origin/claude/research 117a00ff655, this file
# unmodified + milp_tasks_next.tsv / next_p1.tsv, a SCRATCH SHARED: dyn38 entries symlinked to $SHARED's, an EMPTY
# dyn38/milp_out, so nothing reaches the farm's output; LC_ALL=C, JOBS=2, CPUs 22-25, 2026-12-24T12:34-12:36Z): task 35
# (test_memory_12@front_val fpl22 24,150) status=OK arms=2/2 ok=2, inputs_check OK, wall 0:02, maxrss 43 MB (CP 24 = the
# fpl22_32 pick's hw, CP 150 = the fpl22_64 placement's: no new candidate, both edges close); task 29 (digitdiv@front
# fpl22 1.5) status=OK arms=1/1 infeasible=1, wall 0:00 (the low edge closes). NEG: task 35 with one milp_in.sha256
# hash character changed -> status=FLOW-FAILED reason=staged-input-differs-(inputs_check.txt).
# NEEDS AT THE FILING HEAD: research/data/dynbuf/milp_tasks_next.tsv (+ next_p1.tsv, its source), and dynbuf_milp_r's
# needs (research/tools/dynbuf/cbcwrap/cbc +x, front_milp.sh with --dynamatic "$DYN", dynamatic_est_fifo.patch,
# research/data/dynbuf/milp_in.sha256, research/data/dynbuf/fronts_manifest.sha256).
# AFTER: stage2.py research/data/dynbuf/scope_all.tsv $SHARED/dyn38/milp_out $SHARED/dyn38/front_milp research/data/dynbuf
# (only adds dirs), then mkreq.py f20+NAME / f22+NAME supplements for the new reps (README_all "Late arms"), alt likewise,
# then pass2 / pick again; an edge closes once its next step was tried (an infeasible CP 1.5 closes it).
NAME=dynbuf_milp_next1
set -uo pipefail
TB=research/data/dynbuf/milp_tasks_next.tsv; MS=research/data/dynbuf/milp_in.sha256; FMS=research/data/dynbuf/fronts_manifest.sha256; MI=milp_in; MO=milp_out; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
  grep -F -e "  ./$FR/$K/vec.hex" -e "  ./$FR/$K/vec.src" $FMS; } > $RUNS/in.sha256
[ "$(grep -c . $RUNS/in.sha256)" -ge 3 ] || fail "no-input-lines-for-$KF"
( cd $D && sha256sum -c $RUNS/in.sha256 ) > $OUT/inputs_check.txt 2>&1 || fail "staged-input-differs-(inputs_check.txt)"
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
