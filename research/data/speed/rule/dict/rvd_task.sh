#!/bin/bash
# rvd_task.sh -- rv8_task.sh's check for rule_dict (research/data/speed/rule/dict/: the compiled walk's graph sync in
# the forked runs -- pins compared by text, the base run's graphs primed before the forks, two binc caches per caller;
# cells/verify/_walkc.c + research/tools/ca_fast.py), isolated: OLD = this checkout + rulefast7_v3.patch +
# rulefast8_c.patch, NEW = OLD + rule_dict.patch (NEW builds its own _walkc at first import; so does OLD), byte for byte,
# on route TASK of research/data/speed/rule/rv3_routes.txt (175: every route flow v30 ships and the u8m x8 routes).
# ruleval_v8 checks this checkout against OLD; together they cover this checkout against NEW.
#   1. research/tools/rulefast/ruleval_any.sh SPEC OLD NEW: the flow's rule (the in-place step's environment) at 0.20 and
#      0.31, every file + stdout (rule6's check, unchanged).
#   2. The knife-edge rule (research/tools/ouredge/ke_rule.sh: measured band, every guard off, trim mode), OLD vs NEW, on
#      the same rebuilt route, its prjxray SDF and its trimmed sizes: every file ke_rule writes and its log, trees / out
#      dirs replaced by one token, the WALL line and skew's which-walk line dropped (as ruleval.sh does).
# Toolchain: the list's (npnr_aNN = $SHARED/research_tc/npnr_aNN; image = the job's own $TC), checked by
# cells/verify/toolchain.sh. Writes $OUT/row.tsv: K S band0.20 band0.31 t_old t_new walk route ke ke_t_old ke_t_new.
# Safe to rerun from the top (the two trees are made afresh under $RUNS).
set -uo pipefail
P=research/data/speed/rule/rulefast7_v3.patch; P8=research/data/speed/rule/rulefast8_c.patch
P9=research/data/speed/rule/dict/rule_dict.patch
[ "$(sha256sum $P | cut -c1-16)" = 04acc999c5263bdf ] || { echo "status=FLOW-FAILED (rulefast7_v3.patch sha256)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum $P8 | cut -c1-16)" = 08efd9786de27341 ] || { echo "status=FLOW-FAILED (rulefast8_c.patch sha256)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum $P9 | cut -c1-16)" = 5aeb0defb96a47c4 ] || { echo "status=FLOW-FAILED (rule_dict.patch sha256)" > "$OUT/result.txt"; exit 0; }
read -r SPEC TCN < <(sed -n "${TASK}p" research/data/speed/rule/rv3_routes.txt)
[ -n "${SPEC:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in routes.txt)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED (toolchain.sh, TC $TCN) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
FXN=""; if [ ! -d build/frontend/$K ]; then
  mkdir -p build/frontend && cp -r cloud/fixtures/frontend/$K build/frontend/ || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
  FXN=" (build/frontend/$K from cloud/fixtures)"; fi
C0=$(pwd); OT=$RUNS/old; NT=$RUNS/new
rm -rf "$OT" "$NT"; git worktree prune
git worktree add -q --detach "$OT" HEAD && ( cd "$OT" && git apply "$C0/$P" && git apply "$C0/$P8" ) \
  && git worktree add -q --detach "$NT" HEAD && ( cd "$NT" && git apply "$C0/$P" && git apply "$C0/$P8" && git apply "$C0/$P9" ) \
  && mkdir -p "$OT/build/frontend" && cp -r "build/frontend/$K" "$OT/build/frontend/" \
  || { echo "status=FLOW-FAILED (old / new tree: worktree, git apply or build/frontend)" > "$OUT/result.txt"; exit 0; }
echo "rvd task $TASK: $SPEC, TC $TCN ($(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)), checkout $(git rev-parse --short HEAD), old = + $P + $P8, new = old + $P9$FXN" > "$OUT/task.txt"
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
git worktree remove --force "$NT" 2>/dev/null; git worktree remove --force "$OT" 2>/dev/null; git worktree prune
exit 0
