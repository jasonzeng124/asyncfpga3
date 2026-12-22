#!/bin/bash
# ptest.sh KERNEL ROUND BAND INCSRC -- the farm check's STALE step, locally: ROUND's inputs with sdf_perturb.py applied
# (every 500th nonzero INTERCONNECT +37 ps); OLD ($WD/v3tree) cold, then NEW ($WD/wt2) reading a copy of INCSRC (the
# unperturbed round's file); compared as cmp_chain.sh. Sequential (1 core).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
K=$1; r=$2; B=$3; S=$4; OT=$WD/v3tree; NT=${NEWTREE:-$WD/wt2}; O=$WD/runs/ptest/${K}_${r}_${B}$(basename ${NEWTREE:-}); I=$O/incdir
rm -rf "$O"; mkdir -p "$I" "$O/round"; cp -p "$S"/*.pkl "$I/"
export TMPDIR=/tmp/bot/tmp/rule_inc
RD=/tmp/bot/speed/rule/rounds/$K/$r
python3 "$WD/keep/sdf_perturb.py" "$RD/xray.sdf" "$O/round/xray.sdf" ${PSTRIDE:-500} ${PADD:-37} > "$O/perturb.txt"
ln -s "$RD/routed.json" "$O/round/routed.json"; cp "$RD/sizes.vh" "$O/round/"
"$WD/keep/inc_run.sh" "$OT" "$O/round" "$B" "$O/old" ""
"$WD/keep/inc_run.sh" "$NT" "$O/round" "$B" "$O/new" "$I"
norm() { sed -e "s|$O/old|@OUT|g; s|$O/new|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""; fl=$( { (cd "$O/old/rule_$B" && find . -type f); (cd "$O/new/rule_$B" && find . -type f); } | sort -u)
for f in $fl; do cmp -s <(norm "$O/old/rule_$B/$f") <(norm "$O/new/rule_$B/$f") && [ -f "$O/old/rule_$B/$f" ] && [ -f "$O/new/rule_$B/$f" ] || bad="$bad,${f#./}"; done
cmp -s <(norm "$O/old/stdout_$B.txt") <(norm "$O/new/stdout_$B.txt") || bad="$bad,stdout"
printf '%s\t%s+perturbed\t%s\t%s\t%s\t%s\t%s\n' "$K" "$r" "$B" "$([ -z "$bad" ] && echo "SAME($(echo $fl | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" \
  "$(awk '{print $4 + $6}' "$O/old/time_$B.txt")" "$(awk '{print $4 + $6}' "$O/new/time_$B.txt")" "$(cat "$O/perturb.txt") | $(cat "$I"/*.stats.txt | tail -1 | tr ' ' ',')" | tee "$O/row.tsv"
