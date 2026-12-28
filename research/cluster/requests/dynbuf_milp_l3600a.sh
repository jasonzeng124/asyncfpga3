#!/bin/bash
#CLUSTER array=1-8 cores=1 mem=4G time=545
# dynbuf_milp_l3600a (DRAFT, NOT FILED; helper dynfair of cluster-research-34200543-1, generated 2026-12-23T19:45:04Z at 9a80d2e7fe + land341b n6
# + item1_rolled + item5_cbc; audit T272 A4-6d): CBC LIMIT SENSITIVITY. dynbuf_milp ran CBC 2.10.12 with Dynamatic's
# 300 CPU s per MILP; 752 of the 1619 ok MILP arms have at least one MILP stopped on that limit (incumbents, not optima).
# This re-solves a subset at 3600 s: research/data/dynbuf/milp_tasks_l3600.tsv (cbc_resolve.py default set, 103 arms =
# the 93 time-limited ok arms of the 5 kernel/fronts with no ok arm solved to optimality + the 10 largest-gap arms; 113
# time-limited MILPs; worst case 113.7 CPU h). Task N = row N, ONE CP per task. tasks 1-8 = the 8 arms with 2 or 3 time-limited MILPs (worst case 7231-10859 s = n_T x 3600 s + the rest of the 300 s run); TIME 545 = 3 x 10859 s (task 1, varshift@front_u8 fpl22 CP 8), rounded up to 5 min.
# CORES 1: front_milp.sh, CBC and the estimator are single-threaded; one CP per task, so xargs runs one arm.
# BODY: dynbuf_milp_edn's (dynbuf_milp's + research/tools/dynbuf/cbcwrap/cbc), only the names changed by mkbody.sh
# (helper dynfair keep/requests_NOT_FILED/mkbody.sh): MILP_TIMEOUT=3600, OUTPUT $SHARED/dyn38/milp_out_l3600/<kf>/<algo>_<cp>.tar.gz
# (the 300 s arms in milp_out/ are never overwritten), inputs milp_in/ + milp_in.sha256 + fronts_manifest.sha256 as
# dynbuf_milp. Every arm: the estimator against the C on every call, dyn_vsim 0 differ, CBC's verdict per MILP (line.txt).
# v34.1b: NOT affected (no route, GLS or STA; no dynsta patch loop). Filed after v34.1b only for the farm order.
# USE: compare each arm's line.txt (cbc code, cycles_sum, hw md5) with the 300 s arm's (arms_all.tsv); a changed best arm
# of a picked kernel/front is staged and routed as a pick wave; then cbc_resolve.py ... --picks <pick.py table> for the
# picked kernel/fronts (README_all.md). What it does NOT do: re-run the sweep; route anything.
# PREDICTION ($SHARED/helpers/dynfair/PREDICTION.txt, 16:19:21Z, before any 3600 s solve): status=OK on all 103 tasks;
# 15-50 % of the 113 MILPs reach 'Optimal' within 3600 s; hw md5 changes on 30-70 % of the arms; where it changes,
# cycles_sum moves <= 10 % on most arms, either sign; farm CPU 80-114 h.
# START-TEST: helper dynfair st_dynfair.sh (a full fresh worktree at origin/claude/research 2fa02a000f + land341b n6 a916bd82 + item1 +
# item5_cbc, this body unmodified, a SCRATCH SHARED with an empty dyn38/milp_out_l3600; LC_ALL=C, CPU 51 only, 1 core as the
# request): dynbuf_milp_l3600b task 103 (iterative_sqrt@front_u4 fpl22 CP 100, n_T = 1) 19:45:18-20:46:03Z: status=OK arms=1/1
# ok=1 cbc_timelimit=1; the time-limited MILP stopped on the 3600 s limit again (3600.31 CPU s, 42886 nodes, objective
# 0.02446701 = the 300 s incumbent's, gap -0.10 vs -0.11); hw 354bc881, cycles_sum 669, buffers 43 = the 300 s arm's
# (arms_all.tsv): the placement did not change on this arm; 12 calls 0 differ; wall 1:00:44, user 3601 s, maxrss 299 MB.
# l3600a (n_T 2-3) has the same body; not start-tested (its 545 min is 3 x the worst case, a CBC bound).
# MEM 4G as dynbuf_milp (MILP maxrss <= 150 MB locally).
NAME=dynbuf_milp_l3600a
set -uo pipefail
TB=research/data/dynbuf/milp_tasks_l3600.tsv; MS=research/data/dynbuf/milp_in.sha256; FMS=research/data/dynbuf/fronts_manifest.sha256; MI=milp_in; MO=milp_out_l3600; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
export DYN=$T/dyn DOPT_MILP=$T/bin/dynamatic-opt CBC_BIN=$PWD/research/tools/dynbuf/cbcwrap CBC_REAL=$T/cbc/bin/cbc MILP_TIMEOUT=3600 K FX ALGO KF FR D MI MO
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
