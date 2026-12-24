#!/bin/bash
# rv8_task.sh -- rv3_task.sh (unchanged but for the NEW tree) for rulefast8: the sizing rule of this checkout (OLD) and of
# this checkout + rulefast7_v3.patch + rulefast8_c.patch (NEW: v3, then tighten.walk / path_to in cells/verify/_walkc.c,
# median_hop incremental, lap_cut fingerprint reuse; NEW builds its own _walkc at first import), byte for byte, on route
# TASK of
# research/data/speed/rule/rv3_routes.txt: every route the v30 headline ships (research/data/headline38/ours_v30.tsv's
# spec column: x2 / x4 / p8, 4 seeds) and the u8m x8 routes (research/data/unroll8/specs/), 175 in all. (rule6's 61
# routes, research/data/glsfast/routes.txt, are v14 / v16 routes that HEAD's bdc no longer rebuilds byte for byte: brhash
# s2 gave sdf 14f3659e, not 29173a5a; xorshift s1's npnr_a13 has no yosys at its old path.)
#   1. research/tools/rulefast/ruleval_any.sh SPEC OLD NEW (ruleval.sh, using the rebuilt route even when its md5 is not
#      the spec's, recorded in the row): the flow's rule (the in-place step's environment, as vbuild.sh /
#      size_step.sh run it), at 0.20 and 0.31 -- rule6's check, unchanged.
#   2. The knife-edge rule (research/tools/ouredge/ke_rule.sh: the measured band, every guard off, trim mode, as our edge
#      runs it), OLD vs NEW, on the same rebuilt route, its prjxray SDF and its trimmed sizes (ruleval.sh's inputs):
#      every file ke_rule writes and its log, after replacing the trees / out dirs by one token and dropping the WALL
#      line and skew's "walk() compiled / in Python" line (as ruleval.sh does).
# The toolchain is the list's (npnr_aNN = $SHARED/research_tc/npnr_aNN; image = the job's own $TC), checked by
# cells/verify/toolchain.sh. Writes $OUT/row.tsv: K S band0.20 band0.31 t_old t_new walk ke ke_t_old ke_t_new.
set -uo pipefail
P=research/data/speed/rule/rulefast7_v3.patch; P8=research/data/speed/rule/rulefast8_c.patch
[ "$(sha256sum $P | cut -c1-16)" = 04acc999c5263bdf ] || { echo "status=FLOW-FAILED (rulefast7_v3.patch sha256)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum $P8 | cut -c1-16)" = 08efd9786de27341 ] || { echo "status=FLOW-FAILED (rulefast8_c.patch sha256)" > "$OUT/result.txt"; exit 0; }
read -r SPEC TCN < <(sed -n "${TASK}p" research/data/speed/rule/rv3_routes.txt)
[ -n "${SPEC:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in routes.txt)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED (toolchain.sh, TC $TCN) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
# rebuild_prefix.sh copies build/frontend (untracked) into its tree; a fresh checkout has none: the committed fixture
# (cloud/fixtures/frontend/K) is supplied when build/frontend/K is missing (noted in task.txt). Whether the rebuilt route
# is the spec's (its md5s) is recorded in the row (route=...); old and new code always read the same inputs.
FXN=""; if [ ! -d build/frontend/$K ]; then
  mkdir -p build/frontend && cp -r cloud/fixtures/frontend/$K build/frontend/ || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
  FXN=" (build/frontend/$K from cloud/fixtures)"; fi
OT=$(pwd); NT=$RUNS/new
git worktree add -q --detach "$NT" HEAD && ( cd "$NT" && git apply "$OT/$P" && git apply "$OT/$P8" ) \
  || { echo "status=FLOW-FAILED (new tree: worktree or git apply)" > "$OUT/result.txt"; exit 0; }
echo "rv8 task $TASK: $SPEC, TC $TCN ($(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)), old $(git rev-parse --short HEAD), new = + $P + $P8$FXN" > "$OUT/task.txt"
RV=$RUNS/rv
research/tools/rulefast/ruleval_any.sh "$SPEC" "$OT" "$NT" "$RV" > "$OUT/ruleval.log" 2>&1
cp "$RV/row.tsv" "$OUT/ruleval_row.tsv" 2>/dev/null; cp "$RV/rebuild.txt" "$OUT/" 2>/dev/null
HW=$RV/bq/hw/bq_${K}_$S; XS=$RV/in/seed1/pnr/soak_xray.sdf; Z=$RV/in/seed1/pnr/sizes.vh
ke="NO-INPUT"; kto=-; ktn=-
if [ -s "$XS" ] && [ -s "$Z" ] && [ -s "$HW/${K}_bench_gen_routed.json" ]; then
  for tr in old new; do
    T=$OT; [ $tr = new ] && T=$NT; t0=$(date +%s)
    KE_D=${K}_bench_gen CA_JOBS=2 "$T/research/tools/ouredge/ke_rule.sh" "$HW" "$XS" "$Z" "$RUNS/ke_$tr" > "$RUNS/ke_$tr.out" 2>&1 < /dev/null
    echo $(( $(date +%s) - t0 )) > "$RUNS/ke_$tr.t"
  done
  kto=$(cat "$RUNS/ke_old.t"); ktn=$(cat "$RUNS/ke_new.t")
  norm() { sed -e "s|$RUNS/ke_old|@OUT|g; s|$RUNS/ke_new|@OUT|g; s|$NT|@TREE|g; s|$OT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
  bad=""
  fl=$( { (cd "$RUNS/ke_old" && find rule ca.txt -type f 2>/dev/null); (cd "$RUNS/ke_new" && find rule ca.txt -type f 2>/dev/null); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do
    [ -f "$RUNS/ke_old/$f" ] && [ -f "$RUNS/ke_new/$f" ] && cmp -s <(norm "$RUNS/ke_old/$f") <(norm "$RUNS/ke_new/$f") || bad="$bad,$f"
  done
  cmp -s <(norm "$RUNS/ke_old.out") <(norm "$RUNS/ke_new.out") || bad="$bad,stdout"
  [ -z "$bad" ] && ke=SAME || ke="DIFFERENT:${bad#,}"
  tail -1 "$RUNS/ke_new.out" > "$OUT/ke_new_tail.txt"
fi
row=$(cat "$RV/row.tsv" 2>/dev/null); [ -n "$row" ] || row="$K	$S	NO-ROW"
printf '%s\t%s\t%s\t%s\n' "$row" "$ke" "$kto" "$ktn" > "$OUT/row.tsv"
case "$row$ke" in *DIFFERENT*) st=DIFFERS;; *FAILED*|*NO-*) st=NO-CHECK;; *) st=SAME;; esac
echo "status=$st $(tr '\t' ' ' < "$OUT/row.tsv")" > "$OUT/result.txt"
git worktree remove --force "$NT" 2>/dev/null; git worktree prune
exit 0
