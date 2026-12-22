#!/bin/bash
# hfull.sh ROUND FILEDIR TAG -- one full rule run (band 0.31) of horner ROUND, OLD ($WD/v3tree) vs NEW ($WD/wt2) side by
# side, NEW reading a copy of FILEDIR's rule-inc file (the previous round's base-run tables); compared as cmp_chain.sh.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
r=$1; F=$2; TAG=$3; B=0.31; K=horner
OT=$WD/v3tree; NT=$WD/wt2; O=$WD/runs/cmp/$TAG; I=$O/incdir; rm -rf "$O"; mkdir -p "$I"; cp -p "$F"/*.pkl "$I/"
export TMPDIR=/tmp/bot/tmp/rule_inc
norm() { sed -e "s|$O/old_[a-z0-9]*|@OUT|g; s|$O/new_[a-z0-9]*|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
RD=/tmp/bot/speed/rule/rounds/$K/$r
"$WD/keep/inc_run.sh" "$OT" "$RD" "$B" "$O/old_$r" "" &
"$WD/keep/inc_run.sh" "$NT" "$RD" "$B" "$O/new_$r" "$I" &
wait
bad=""
fl=$( { (cd "$O/old_$r/rule_$B" && find . -type f); (cd "$O/new_$r/rule_$B" && find . -type f); } | sort -u)
[ -n "$fl" ] || bad="no-output"
for f in $fl; do cmp -s <(norm "$O/old_$r/rule_$B/$f" 2>/dev/null) <(norm "$O/new_$r/rule_$B/$f" 2>/dev/null) && [ -f "$O/old_$r/rule_$B/$f" ] && [ -f "$O/new_$r/rule_$B/$f" ] || bad="$bad,${f#./}"; done
cmp -s <(norm "$O/old_$r/stdout_$B.txt") <(norm "$O/new_$r/stdout_$B.txt") || bad="$bad,stdout"
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$r" "$B" "$([ -z "$bad" ] && echo "SAME($(echo $fl | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" \
  "$(awk '{print $4 + $6}' "$O/old_$r/time_$B.txt")" "$(awk '{print $4 + $6}' "$O/new_$r/time_$B.txt")" "$(awk '{print $2}' "$O/old_$r/time_$B.txt")" "$(awk '{print $2}' "$O/new_$r/time_$B.txt")" \
  "$(cat "$I"/*.stats.txt 2>/dev/null | tail -1 | tr ' ' ',')" >> "$O/rows.tsv"
tail -1 "$O/rows.tsv"
