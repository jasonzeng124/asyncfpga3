#!/bin/bash
# cmp_chain.sh KERNEL BAND R1 R2 ... -- rule_inc's bar on one sizer run's rounds, in order: the rule of OLD (pure HEAD +
# rulefast7 v3, $WD/v3tree) and of NEW ($NEWTREE, default $WD/wt2: + rule_inc, CA_INC_DIR one directory for the whole
# chain, so round k+1 reads what round k wrote) on each round's own inputs (/tmp/bot/speed/rule/rounds/KERNEL/rN), run
# side by side; compared as rv.sh does (every file the rule writes + stdout, paths / tree roots normalized, the WALL and
# "walk() compiled" lines dropped). INC_EXTRA env is passed to NEW only (e.g. CA_INC_NEGCTL=1). OUT: $WD/runs/cmp/TAG/.
# +rN: NEW base run only (fills INCDIR), no comparison.
# Row: kernel round band SAME|DIFFERENT:files cpu_old cpu_new wall_old wall_new inc-stats
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
K=$1; B=$2; shift 2
OT=$WD/v3tree; NT=${NEWTREE:-$WD/wt2}; TAG=${TAG:-${K}_$B}
O=$WD/runs/cmp/$TAG; I=$O/incdir; rm -rf "$O"; mkdir -p "$O"
export TMPDIR=/tmp/bot/tmp/rule_inc
norm() { sed -e "s|$O/old_[a-z0-9]*|@OUT|g; s|$O/new_[a-z0-9]*|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
cpu() { awk '{print $4 + $6}' "$1"; }
wall() { awk '{print $2}' "$1"; }
for r in "$@"; do
  if [ "${r#+}" != "$r" ]; then        # +rN: fill only (NEW's base run, CA_INC_STOP=1), no comparison
    r=${r#+}; CA_INC_STOP=1 "$WD/keep/inc_run.sh" "$NT" /tmp/bot/speed/rule/rounds/$K/$r "$B" "$O/fill_$r" "$I"
    printf '%s	%s	%s	FILL	-	%s
' "$K" "$r" "$B" "$(awk '{print $4+$6}' "$O/fill_$r/time_$B.txt")" >> "$O/rows.tsv"; tail -1 "$O/rows.tsv"; continue
  fi
  RD=/tmp/bot/speed/rule/rounds/$K/$r
  "$WD/keep/inc_run.sh" "$OT" "$RD" "$B" "$O/old_$r" "" &
  env ${INC_EXTRA:-} "$WD/keep/inc_run.sh" "$NT" "$RD" "$B" "$O/new_$r" "$I" &
  wait
  bad=""
  fl=$( { (cd "$O/old_$r/rule_$B" && find . -type f); (cd "$O/new_$r/rule_$B" && find . -type f); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do cmp -s <(norm "$O/old_$r/rule_$B/$f" 2>/dev/null) <(norm "$O/new_$r/rule_$B/$f" 2>/dev/null) && [ -f "$O/old_$r/rule_$B/$f" ] && [ -f "$O/new_$r/rule_$B/$f" ] || bad="$bad,${f#./}"; done
  cmp -s <(norm "$O/old_$r/stdout_$B.txt") <(norm "$O/new_$r/stdout_$B.txt") || bad="$bad,stdout"
  n=$(echo "$fl" | wc -w)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$r" "$B" "$([ -z "$bad" ] && echo "SAME($n files+stdout)" || echo "DIFFERENT:${bad#,}")" \
    "$(cpu "$O/old_$r/time_$B.txt")" "$(cpu "$O/new_$r/time_$B.txt")" "$(wall "$O/old_$r/time_$B.txt")" "$(wall "$O/new_$r/time_$B.txt")" \
    "$(cat "$I"/*.stats.txt 2>/dev/null | tail -1 | tr ' ' ',')" >> "$O/rows.tsv"
  tail -1 "$O/rows.tsv"
done
