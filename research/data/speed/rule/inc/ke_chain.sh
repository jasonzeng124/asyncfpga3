#!/bin/bash
# ke_chain.sh KERNEL R1 R2 ... -- rule_inc's bar under the knife-edge rule (research/tools/ouredge/ke_rule.sh: measured
# band, every guard off, CA_TRIM=1) on one sizer run's rounds in order: OLD ($WD/v3tree) vs NEW ($WD/wt2, one CA_INC_DIR
# for the chain), side by side, CA_JOBS=1; compared as rv3_task.sh's ke step (rule/ files, ca.txt, ke_rule's stdout).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
K=$1; shift
OT=$WD/v3tree; NT=${NEWTREE:-$WD/wt2}; O=$WD/runs/ke/${TAG:-$K}; I=$O/incdir; rm -rf "$O"; mkdir -p "$O"
export TMPDIR=/tmp/bot/tmp/rule_inc
norm() { sed -e "s|$O/old_[a-z0-9]*|@OUT|g; s|$O/new_[a-z0-9]*|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
for r in "$@"; do
  RD=/tmp/bot/speed/rule/rounds/$K/$r; HW=$O/hw_$r; mkdir -p "$HW"; ln -sf "$RD/routed.json" "$HW/x_routed.json"
  for tr in old new; do
    T=$OT; IE=""; [ $tr = new ] && T=$NT && IE=$I
    ( t0=$(date +%s.%N); CA_INC_DIR=$IE KE_D=x CA_JOBS=1 /usr/bin/time -f "wall %e user %U sys %S" -o "$O/${tr}_$r.time" \
        "$T/research/tools/ouredge/ke_rule.sh" "$HW" "$RD/xray.sdf" "$RD/sizes.vh" "$O/${tr}_$r" > "$O/${tr}_$r.out" 2>&1 < /dev/null ) &
  done; wait
  bad=""
  fl=$( { (cd "$O/old_$r" && find rule ca.txt -type f 2>/dev/null); (cd "$O/new_$r" && find rule ca.txt -type f 2>/dev/null); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do [ -f "$O/old_$r/$f" ] && [ -f "$O/new_$r/$f" ] && cmp -s <(norm "$O/old_$r/$f") <(norm "$O/new_$r/$f") || bad="$bad,$f"; done
  cmp -s <(norm "$O/old_$r.out") <(norm "$O/new_$r.out") || bad="$bad,stdout"
  printf '%s\t%s\tke\t%s\t%s\t%s\t%s\n' "$K" "$r" "$([ -z "$bad" ] && echo "SAME($(echo $fl | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" \
    "$(awk '{print $4+$6}' "$O/old_$r.time")" "$(awk '{print $4+$6}' "$O/new_$r.time")" "$(cat "$I"/*.stats.txt 2>/dev/null | tail -1 | tr ' ' ',')" >> "$O/rows.tsv"
  tail -1 "$O/rows.tsv"
done
