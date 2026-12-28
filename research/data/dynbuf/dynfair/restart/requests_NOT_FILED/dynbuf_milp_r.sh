#!/bin/bash
#CLUSTER array=1-46 cores=2 mem=4G time=190
# dynbuf_milp_r (DRAFT, NOT FILED; helper dynfair of cluster-research-34200543-1, re-generated 2026-12-23T19:44:40Z at 9a80d2e7fe + land341b n6 + item1_rolled + item5_cbc; audit T272 A4-1b and
# research's decision 15:39Z; PROGRAM 4.2 "Dynamatic gets the forms ours gets, including the original rolled C"):
# dynbuf_milp's MILP sweep -- Dynamatic's own timing-driven buffer placement, fpga20 and fpl22 (CBC 2.10.12, compile.sh's
# flags, timeout 300 CPU s per MILP) at CP 2 2.5 3 4 5 6 8 16 32 64 100 -- on the ROLLED-C fronts of the 23 headline
# kernels scope_all.tsv lacks (research/data/dynbuf/rolled/scope_rolled.tsv; scope_all.tsv unchanged):
# branchloop collatz collatz64 countloop fill fir fold64 horner image_resize ipow iterative_division iterative_sqrt lfsrfind mul_example quadrec sqrtsub sumi3_mem twoloops varshift vector_rescale video_filter while_loop_3 xorshift 
# Task N = row N of research/data/dynbuf/rolled/milp_tasks_rolled.tsv (46 tasks = 23 kernel/fronts x 2 algorithms,
# 11 CPs each, 506 arms; run 2 at a time by research/tools/dynbuf/front_milp.sh; every arm: the estimator's answers
# against the C on every call, dyn_vsim of the exported Verilog 0 differ, CBC's verdict per MILP).
# INPUTS (staged by helper dynfair 2026-12-23 16:0xZ, keep/rolled/rolled_stage.sh; read-only):
#   $SHARED/dyn38/milp_in_rolled/fixhist/<k>@front/ = research/tools/dynbuf/fixhist.sh's fixture version whose on-merges
#   circuit (front.sh's four calls, cluster dynamatic-opt f5f405d02a224aac) equals the staged rolled front
#   $SHARED/dyn38/front/<k>/hw.mlir byte for byte: 23 of 23 matched (commits 07f2ae7bea, 31174bb6c7, 4fc96e310b,
#   846da55074, bec64b884a); milp_in_rolled/<k>@front/freq_vec.csv = mkfreq.py on the staged front's vectors (vec.hex);
#   sha256 of the 69 files: research/data/dynbuf/rolled/milp_in_rolled.sha256. The fronts' files:
#   research/data/dynbuf/rolled/fronts_manifest.sha256 (912 lines = research/data/dynsil/k38/front_manifest.sha256's for the
#   23 kernels, re-rooted at ./front/<k>/; sha256sum -c from $SHARED/dyn38 OK 2026-12-23T16:05:39Z).
#   $SHARED/dyn38/milp_out/<k>@front/om.tar.gz = front_milp.sh on-merges from the staged fixture, run locally: 23 of 23
#   hw.mlir = the staged front, cycles over the call set = the front's est.txt. milp_in/ is read-only (deliberately),
#   hence milp_in_rolled/ (stage2.py finds it with research/tools/dynbuf/stage2.py's milp_in* glob, item1 patch).
# BODY: dynbuf_milp_edn's = dynbuf_milp's + research/tools/dynbuf/cbcwrap/cbc (re-flows LP lines longer than 255
# characters: the same model, research/data/dynbuf/cbcwrap_check.txt; without it CBC's LP reader hung on edn_fir), with
# only the file names changed (helper dynfair keep/requests_NOT_FILED/mkbody.sh): the task table, the input sha256 file, the fronts
# manifest and the milp_in dir. OUTPUT: $SHARED/dyn38/milp_out/<k>@front/<algo>_<cp>.tar.gz, $OUT/<arm>.line, result.txt.
# PREDICTION ($SHARED/helpers/dynfair/PREDICTION.txt, appended 2026-12-23T16:1xZ, before the start-test): status=OK on all
# 46 tasks, every arm 'ok' or 'MILP INFEASIBLE', 0 failing the estimator / dyn_vsim; infeasible only at CP <= 3 on <= 6
# kernel/fronts; CBC time limit on 25-60 % of the ok arms; task wall median 10-25 min, max <= 70 min.
# v34.1b: NOT affected (no route, GLS or STA here: Dynamatic's MILP + estimator + dyn_vsim only; no dynsta patch loop, no
# collation-dependent step). Filed after v34.1b only for the farm order (dynwave's wave and v34flow's refresh first).
# TIME 190 = ~3 x the slowest dynbuf_milp task of the same 23 kernels (3641 s: twoloops front_u8b fpl22, 11 CPs; the rolled
# forms are the smallest of each kernel); START-TEST: helper dynfair st_dynfair.sh (a full fresh worktree at origin/claude/research 2fa02a000f + land341b n6 a916bd82 + item1_rolled_r2 +
# item5_cbc, this file unmodified, a SCRATCH SHARED: inputs symlinked to $SHARED's, an empty dyn38/milp_out, so nothing reaches the farm's
# output; LC_ALL=C, JOBS=2, CPUs 57,121): task 10 (fill rolled fpl22) status=OK arms=11/11 ok=11 infeasible=0 cbc_timelimit=0,
# inputs_check OK, wall 7:03, maxrss 44 MB (2026-12-23T19:45-19:52Z); task 36 (twoloops rolled fpl22) status=OK 11/11 ok, 0
# time-limited, wall 1:23, maxrss 44 MB (20:02-20:03Z). NEG (17:04Z / 17:19Z, before the restart): one milp_in_rolled.sha256
# line changed -> status=FLOW-FAILED reason=staged-input-differs-(inputs_check.txt). Both walls are below the predicted 10-60
# min (the rolled forms are small): TIME stays history-based (no farm history of a rolled MILP exists)
# MEM 4G as dynbuf_milp (MILP maxrss <= 150 MB locally; dynamatic-opt + CBC, iverilog small).
# NEEDS AT THE FILING HEAD: research/data/dynbuf/rolled/{scope_rolled.tsv, milp_tasks_rolled.tsv, milp_in_rolled.sha256,
# fronts_manifest.sha256}; research/tools/dynbuf/front_milp.sh and cbcwrap/cbc as at 9a80d2e7fe (unchanged since 8e9feae83fa);
# research/data/dynbuf/dynamatic_est_fifo.patch (applied by the body unless present).
# NEXT (after it): python3 research/tools/dynbuf/stage2.py research/data/dynbuf/rolled/scope_rolled.tsv $SHARED/dyn38/milp_out
# $SHARED/dyn38/front_milp research/data/dynbuf/rolled; rtl_scan.py on the store kernels' MILP fronts (fill image_resize mul_example vector_rescale video_filter while_loop_3 ) ->
# research/data/dynbuf/rolled/rtl_scan.tsv; mkreq.py f20 / f22 research/data/dynbuf/rolled/scope_rolled.tsv
# research/data/dynbuf/rolled/placements.tsv research/data/dynbuf/rolled research/cluster/requests --wave-name f20r / f22r.
NAME=dynbuf_milp_r
set -uo pipefail
TB=research/data/dynbuf/rolled/milp_tasks_rolled.tsv; MS=research/data/dynbuf/rolled/milp_in_rolled.sha256; FMS=research/data/dynbuf/rolled/fronts_manifest.sha256; MI=milp_in_rolled; MO=milp_out; D=$SHARED/dyn38; T=$SHARED/dynbuf_tc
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
