#!/bin/bash
# rv_new.sh OLDOUT OLDTREE NEWTREE ROUNDDIR BAND OUT -- rv.sh's comparison against an old-tree run already made
# (OLDOUT/rule_BAND, stdout_BAND.txt, time_BAND.txt from rv.sh): runs only the new tree.
set -uo pipefail
OO=$(cd "$1" && pwd); OT=$(cd "$2" && pwd); NT=$(cd "$3" && pwd); RD=$(cd "$4" && pwd); b=$5; O=$6
mkdir -p "$O"; O=$(cd "$O" && pwd)
/tmp/bot/speed/rule/rule_run.sh "$NT" "$RD" "$b" "$O/new"
norm() { sed -e "s|$OO|@OUT|g; s|$O/new|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""
fl=$( { (cd "$OO/rule_$b" && find . -type f); (cd "$O/new/rule_$b" && find . -type f); } | sort -u)
for f in $fl; do cmp -s <(norm "$OO/rule_$b/$f" 2>/dev/null) <(norm "$O/new/rule_$b/$f" 2>/dev/null) && [ -f "$OO/rule_$b/$f" ] && [ -f "$O/new/rule_$b/$f" ] || bad="$bad,${f#./}"; done
cmp -s <(norm "$OO/stdout_$b.txt") <(norm "$O/new/stdout_$b.txt") || bad="$bad,stdout"
cpu() { awk '{print $4 + $6}' "$1"; }; wall() { awk '{print $2}' "$1"; }
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" "$b" \
  "$([ -z "$bad" ] && echo "SAME($(echo "$fl" | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" \
  "$(cpu "$OO/time_$b.txt")" "$(cpu "$O/new/time_$b.txt")" "$(wall "$OO/time_$b.txt")" "$(wall "$O/new/time_$b.txt")" | tee -a "$O/rows.tsv"
