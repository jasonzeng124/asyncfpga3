#!/bin/bash
# rvinc_task.sh -- one route's landing check for rule_inc (CA_INC_DIR: tighten.walk tables carried across sizer rounds,
# research/data/speed/rule/inc/README.md) over the 175 v30 routes of research/data/speed/rule/rv3_routes.txt (task TASK).
# OLD = this checkout; NEW = OLD + rulefast7_v3.patch (unless HEAD already has it) + rule_inc.patch. One rule-inc
# directory ($RUNS/inc) for the whole task, as auto_size.sh would give one per task.
#   1. COLD: research/tools/rulefast/ruleval_any.sh SPEC OLD NEW (CA_INC_DIR exported: OLD has no such knob; NEW
#      starts with no file and writes one per band): every file + stdout at 0.20 and 0.31, as rv3_task.sh.
#   2. WARM: NEW again on the same inputs (every table carried), compared with step 1's OLD outputs.
#   3. STALE: the same route with research/data/speed/rule/inc/sdf_perturb.py applied to its prjxray SDF (every 50th
#      nonzero INTERCONNECT +300 ps, a stand-in for a sizer round's change): OLD cold vs NEW reading step 2's files (the
#      unperturbed route's tables: the ones that read a perturbed arc must be refused, the rest carried).
#   3n. NEGATIVE CONTROL at 0.31: NEW + negctl_nc2.patch (weights left out of the per-pin check), its file made by itself
#      on the unperturbed route, then run on the perturbed one: should come out DIFFERENT (it carries stale tables). Per
#      route it may come out SAME (the stale tables need not move an output): the campaign needs DIFFERENT on most
#      routes; a route where it is SAME is one where step 3 proves little.
#   4. KE: the knife-edge rule (research/tools/ouredge/ke_rule.sh) OLD vs NEW cold, then NEW warm, as rv3_task.sh's step 2.
# Row ($OUT/row.tsv): K S cold0.20 cold0.31 warm0.20 warm0.31 stale0.20 stale0.31 ke_cold ke_warm t_old t_cold t_warm
#   t_stale_old t_stale_new carried/stale counts, ruleval's route column, negctl_stale0.31. status=SAME only if all 8
#   comparisons are SAME (the negative control's column is reported apart: NC=DIFFERENT expected).
set -uo pipefail
P3=research/data/speed/rule/rulefast7_v3.patch; PI=research/data/speed/rule/inc/rule_inc.patch
PERT=research/data/speed/rule/inc/sdf_perturb.py; PN=research/data/speed/rule/inc/negctl_nc2.patch
read -r SPEC TCN < <(sed -n "${TASK}p" research/data/speed/rule/rv3_routes.txt)
[ -n "${SPEC:-}" ] || { echo "status=FLOW-FAILED (no line $TASK in routes.txt)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED (toolchain.sh, TC $TCN) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
FXN=""; if [ ! -d build/frontend/$K ]; then
  mkdir -p build/frontend && cp -r cloud/fixtures/frontend/$K build/frontend/ || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
  FXN=" (build/frontend/$K from cloud/fixtures)"; fi
OT=$(pwd); NT=$RUNS/new
git worktree add -q --detach "$NT" HEAD || { echo "status=FLOW-FAILED (new tree: worktree)" > "$OUT/result.txt"; exit 0; }
V3=""; if ( cd "$NT" && git apply --check "$OT/$P3" 2>/dev/null ); then
  ( cd "$NT" && git apply "$OT/$P3" ) || { echo "status=FLOW-FAILED (git apply v3)" > "$OUT/result.txt"; exit 0; }; V3=" + v3"; fi
( cd "$NT" && git apply "$OT/$PI" ) || { echo "status=FLOW-FAILED (git apply rule_inc.patch)" > "$OUT/result.txt"; exit 0; }
echo "rvinc task $TASK: $SPEC, TC $TCN ($(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)), old $(git rev-parse --short HEAD), new = old$V3 + $PI$FXN" > "$OUT/task.txt"
I=$RUNS/inc; RV=$RUNS/rv
CA_INC_DIR=$I research/tools/rulefast/ruleval_any.sh "$SPEC" "$OT" "$NT" "$RV" > "$OUT/ruleval.log" 2>&1
cp "$RV/row.tsv" "$OUT/ruleval_row.tsv" 2>/dev/null; cp "$RV/rebuild.txt" "$OUT/" 2>/dev/null
st() { cat "$I"/*.stats.txt 2>/dev/null | tr ' ' ',' | tr '\n' ';'; }
C=$RV/in/seed1
rulex() {   # rulex TREE ROUTEDIR OUTDIR BAND INCDIR -- ruleval.sh's rule() with its inputs and CA_INC_DIR as given
  local t0; t0=$(date +%s); mkdir -p "$3"
  CA_INC_DIR=$5 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2 \
    python3 "$1/research/tools/corner_audit.py" "$2" --prefix bridge_i.udut. --band "$4" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' \
      --guard-lo 0.90 --guard-hi 1.10 --out "$3/rule_$4" > "$3/stdout_$4.txt" 2>&1 < /dev/null
  echo $(( $(date +%s) - t0 )) > "$3/t_$4"
}
cmpd() {    # cmpd A B BAND -- ruleval.sh's comparison of two rule runs' outputs
  local a=$1 b=$2 x=$3 bad="" fl f
  nm() { sed -e "s|$a|@OUT|g; s|$b|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
  fl=$( { (cd "$a/rule_$x" 2>/dev/null && find . -type f); (cd "$b/rule_$x" 2>/dev/null && find . -type f); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do [ -f "$a/rule_$x/$f" ] && [ -f "$b/rule_$x/$f" ] && cmp -s <(nm "$a/rule_$x/$f") <(nm "$b/rule_$x/$f") || bad="$bad,${f#./}"; done
  cmp -s <(nm "$a/stdout_$x.txt") <(nm "$b/stdout_$x.txt") || bad="$bad,stdout"
  [ -z "$bad" ] && echo SAME || echo "DIFFERENT:${bad#,}"
}
row1=$(cut -f3,4 "$RV/row.tsv" 2>/dev/null); [ -n "$row1" ] || row1="NO-ROW	NO-ROW"
warm=(NO-INPUT NO-INPUT); stale=(NO-INPUT NO-INPUT); tw=0; tso=0; tsn=0; s_cold=$(st)
if [ -s "$C/pnr/soak_xray.sdf" ] && [ -d "$RV/old/rule_0.31" ]; then
  i=0; for b in 0.20 0.31; do rulex "$NT" "$C" "$RV/warm" "$b" "$I"; warm[$i]=$(cmpd "$RV/old" "$RV/warm" "$b"); tw=$((tw + $(cat "$RV/warm/t_$b"))); i=$((i+1)); done
  s_warm=$(st)
  P=$RUNS/pert/seed1; mkdir -p "$P/pnr"; cp "$C/pnr/soak_routed.json" "$C/pnr/sizes.vh" "$P/pnr/"
  python3 "$PERT" "$C/pnr/soak_xray.sdf" "$P/pnr/soak_xray.sdf" > "$OUT/perturb.txt"
  i=0; for b in 0.20 0.31; do
    rulex "$OT" "$P" "$RUNS/pold" "$b" "" & rulex "$NT" "$P" "$RUNS/pnew" "$b" "$I" & wait
    stale[$i]=$(cmpd "$RUNS/pold" "$RUNS/pnew" "$b"); tso=$((tso + $(cat "$RUNS/pold/t_$b"))); tsn=$((tsn + $(cat "$RUNS/pnew/t_$b"))); i=$((i+1)); done
  s_stale=$(st)
  NC=$RUNS/nctree; git worktree add -q --detach "$NC" HEAD && ( cd "$NC" && { [ -z "$V3" ] || git apply "$OT/$P3"; } && git apply "$OT/$PI" \
    && patch -s -p1 < "$OT/$PN" ) && {
    NI=$RUNS/ncinc; CA_INC_STOP=1 rulex "$NC" "$C" "$RUNS/ncfill" 0.31 "$NI"
    rulex "$NC" "$P" "$RUNS/ncnew" 0.31 "$NI"; ncs=$(cmpd "$RUNS/pold" "$RUNS/ncnew" 0.31); }
  git worktree remove --force "$NC" 2>/dev/null
fi
HW=$RV/bq/hw/bq_${K}_$S; XS=$RV/in/seed1/pnr/soak_xray.sdf; Z=$RV/in/seed1/pnr/sizes.vh
ke=NO-INPUT; kw=NO-INPUT
if [ -s "$XS" ] && [ -s "$Z" ] && [ -s "$HW/${K}_bench_gen_routed.json" ]; then
  KI=$RUNS/kinc
  KE_D=${K}_bench_gen CA_JOBS=2 "$OT/research/tools/ouredge/ke_rule.sh" "$HW" "$XS" "$Z" "$RUNS/ke_old" > "$RUNS/ke_old.out" 2>&1 < /dev/null &
  CA_INC_DIR=$KI KE_D=${K}_bench_gen CA_JOBS=2 "$NT/research/tools/ouredge/ke_rule.sh" "$HW" "$XS" "$Z" "$RUNS/ke_new" > "$RUNS/ke_new.out" 2>&1 < /dev/null &
  wait
  CA_INC_DIR=$KI KE_D=${K}_bench_gen CA_JOBS=2 "$NT/research/tools/ouredge/ke_rule.sh" "$HW" "$XS" "$Z" "$RUNS/ke_warm" > "$RUNS/ke_warm.out" 2>&1 < /dev/null
  kcmp() {
    local a=$1 b=$2 bad="" fl f
    nm() { sed -e "s|$a|@OUT|g; s|$b|@OUT|g; s|$NT|@TREE|g; s|$OT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
    fl=$( { (cd "$a" && find rule ca.txt -type f 2>/dev/null); (cd "$b" && find rule ca.txt -type f 2>/dev/null); } | sort -u)
    [ -n "$fl" ] || bad="no-output"
    for f in $fl; do [ -f "$a/$f" ] && [ -f "$b/$f" ] && cmp -s <(nm "$a/$f") <(nm "$b/$f") || bad="$bad,$f"; done
    cmp -s <(nm "$a.out") <(nm "$b.out") || bad="$bad,stdout"
    [ -z "$bad" ] && echo SAME || echo "DIFFERENT:${bad#,}"
  }
  ke=$(kcmp "$RUNS/ke_old" "$RUNS/ke_new"); kw=$(kcmp "$RUNS/ke_old" "$RUNS/ke_warm")
fi
to=$(cut -f5 "$RV/row.tsv" 2>/dev/null); tc=$(cut -f6 "$RV/row.tsv" 2>/dev/null)
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$row1" "${warm[0]}" "${warm[1]}" "${stale[0]}" "${stale[1]}" \
  "$ke" "$kw" "${to:--}" "${tc:--}" "$tw" "$tso" "$tsn" "cold:${s_cold:-};warm:${s_warm:-};stale:${s_stale:-}" "$(cut -f8 "$RV/row.tsv" 2>/dev/null)" "NC=${ncs:-NO-RUN}" > "$OUT/row.tsv"
r=$(cut -f3-11 "$OUT/row.tsv")
case "$r" in *DIFFERENT*) st=DIFFERS;; *FAILED*|*NO-*) st=NO-CHECK;; *) st=SAME;; esac
echo "status=$st $(cut -f1-11 "$OUT/row.tsv" | tr '\t' ' ')" > "$OUT/result.txt"
git worktree remove --force "$NT" 2>/dev/null; git worktree prune
exit 0
