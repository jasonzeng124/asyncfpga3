#!/bin/bash
# nc_chain.sh NCTREE KERNEL BAND R1 R2 ... -- a negative control: NCTREE's rule (rule_inc with its check weakened on
# purpose, keep/negctl_*.patch) on the rounds in order with one CA_INC_DIR, each round compared (as cmp_chain.sh) with the
# OLD outputs cmp_chain.sh already made in $WD/runs/cmp/KERNEL_BAND/old_rN. Must come out DIFFERENT where tables went stale.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
NT=$1; K=$2; B=$3; shift 3
OT=$WD/v3tree; REF=$WD/runs/cmp/${K}_$B; O=$WD/runs/nc/$(basename $NT)_${K}_$B; I=$O/incdir; rm -rf "$O"; mkdir -p "$O"
export TMPDIR=/tmp/bot/tmp/rule_inc
norm() { sed -e "s|$REF/old_[a-z0-9]*|@OUT|g; s|$O/new_[a-z0-9]*|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
for r in "$@"; do
  "$WD/keep/inc_run.sh" "$NT" /tmp/bot/speed/rule/rounds/$K/$r "$B" "$O/new_$r" "$I"
  bad=""
  fl=$( { (cd "$REF/old_$r/rule_$B" && find . -type f); (cd "$O/new_$r/rule_$B" && find . -type f); } | sort -u)
  for f in $fl; do cmp -s <(norm "$REF/old_$r/rule_$B/$f" 2>/dev/null) <(norm "$O/new_$r/rule_$B/$f" 2>/dev/null) && [ -f "$REF/old_$r/rule_$B/$f" ] && [ -f "$O/new_$r/rule_$B/$f" ] || bad="$bad,${f#./}"; done
  cmp -s <(norm "$REF/old_$r/stdout_$B.txt") <(norm "$O/new_$r/stdout_$B.txt") || bad="$bad,stdout"
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename $NT)" "$K" "$r" "$B" "$([ -z "$bad" ] && echo SAME || echo "DIFFERENT:${bad#,}")" "$(cat "$I"/*.stats.txt 2>/dev/null | tail -1 | tr ' ' ',')" >> "$O/rows.tsv"
  tail -1 "$O/rows.tsv"
done
