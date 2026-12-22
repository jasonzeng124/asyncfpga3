#!/bin/bash
# nccmp.sh REFDIR NCDIR BAND TAG -- cmpab2.sh's comparison of a self-check / negative-control run (NCDIR, made by
# rule_run.sh with RDC_CHECK=NCDIR/sc) against a reference OLD run (REFDIR = a bar row's old/), plus the self-check
# totals: SC (graph rows checked / bad) and BC (binc stop rows checked / bad).  Row: tag band verdict cpu_ref cpu_nc
# sc_rows sc_bad bc_rows bc_bad.
set -uo pipefail
A=$(cd "$1" && pwd); B=$(cd "$2" && pwd); b=$3; TAG=$4
norm() { sed -e "s|$A|@OUT|g; s|$B|@OUT|g; s|/[^ ]*/wt[cn]\?\b|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""
fl=$( { (cd "$A/rule_$b" && find . -type f); (cd "$B/rule_$b" && find . -type f); } | sort -u)
for f in $fl; do [ -f "$A/rule_$b/$f" ] && [ -f "$B/rule_$b/$f" ] && cmp -s <(norm "$A/rule_$b/$f") <(norm "$B/rule_$b/$f") || bad="$bad,${f#./}"; done
cmp -s <(norm "$A/stdout_$b.txt") <(norm "$B/stdout_$b.txt") || bad="$bad,stdout"
cpu() { awk '{print $4 + $6}' "$1"; }
sc=$(cat "$B"/sc.* 2>/dev/null | awk '$1=="SC"{r+=$3; x+=$4} $1=="BC"{s+=$2; y+=$3} END{printf "%d\t%d\t%d\t%d", r, x, s, y}')
printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$TAG" "$b" "$([ -z "$bad" ] && echo "SAME($(echo "$fl" | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" \
  "$(cpu "$A/time_$b.txt")" "$(cpu "$B/time_$b.txt")" "$sc"
