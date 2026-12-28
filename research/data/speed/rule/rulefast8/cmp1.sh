#!/bin/bash
# cmp1.sh NEWTREE ROUNDDIR BAND OUT OLDOUT -- cmp3.sh's comparison of NEWTREE's rule run against an existing run OLDOUT
# (rule_BAND / stdout_BAND.txt; e.g. the earlier helper's old-code run), NEWTREE only (negative controls, fallback).
set -uo pipefail
NT=$(cd "$1" && pwd); RD=$(cd "$2" && pwd); b=$3; O=$4; OO=$(cd "$5" && pwd)
mkdir -p "$O"; O=$(cd "$O" && pwd); RUN=$(dirname "$(readlink -f "$0")")/rule_run.sh
"$RUN" "$NT" "$RD" "$b" "$O/new"
norm() { sed -e "s|$O/new|@OUT|g; s|$OO|@OUT|g; s|$NT|@TREE|g" \
  -e "s|/tmp/bot/speed/rule/wtv3|@TREE|g; s|/tmp/bot/speed/rule/wt|@TREE|g" \
  -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""
fl=$( { (cd "$OO/rule_$b" && find . -type f); (cd "$O/new/rule_$b" && find . -type f); } | sort -u)
for f in $fl; do [ -f "$OO/rule_$b/$f" ] && [ -f "$O/new/rule_$b/$f" ] && cmp -s <(norm "$OO/rule_$b/$f") <(norm "$O/new/rule_$b/$f") || bad="$bad,${f#./}"; done
cmp -s <(norm "$OO/stdout_$b.txt") <(norm "$O/new/stdout_$b.txt") || bad="$bad,stdout"
cpu() { awk '{print $4 + $6}' "$1"; }
printf '%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" "$b" \
  "$([ -z "$bad" ] && echo "SAME($(echo "$fl" | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" "$(cpu "$O/new/time_$b.txt")" \
  "$(grep -m1 '^skew: walk()' "$O/new/stdout_$b.txt" | cut -c1-40)" | tee -a "$O/rows.tsv"
