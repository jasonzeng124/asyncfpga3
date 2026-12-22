#!/bin/bash
# cmpab.sh OLDTREE NEWTREE ROUNDDIR BAND OUT [TAG] -- the rule (rule_run.sh: flow v30 env, CA_JOBS from the caller) of
# OLDTREE then NEWTREE on one sizer round's kept inputs, and ruleval.sh's comparison: every file the rule writes + its
# stdout, the out dirs / trees replaced by one token (SBS=1: the two runs side by side), the WALL line and skew's which-walk line dropped. Appends a row
# (round band verdict cpu_old cpu_new ratio tag) to OUT/rows.tsv.
set -uo pipefail
OT=$(cd "$1" && pwd); NT=$(cd "$2" && pwd); RD=$(cd "$3" && pwd); b=$4; O=$5; TAG=${6:-}
mkdir -p "$O"; O=$(cd "$O" && pwd); RUN=$(dirname "$(readlink -f "$0")")/rule_run.sh
if [ "${SBS:-0}" = 1 ]; then                 # side by side: both runs at once, under the same load
  "$RUN" "$OT" "$RD" "$b" "$O/old" & "$RUN" "$NT" "$RD" "$b" "$O/new" & wait
else
  "$RUN" "$OT" "$RD" "$b" "$O/old"
  "$RUN" "$NT" "$RD" "$b" "$O/new"
fi
norm() { sed -e "s|$O/old|@OUT|g; s|$O/new|@OUT|g; s|$NT|@TREE|g; s|$OT|@TREE|g" \
  -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
bad=""
fl=$( { (cd "$O/old/rule_$b" && find . -type f); (cd "$O/new/rule_$b" && find . -type f); } | sort -u)
[ -n "$fl" ] || bad="no-output"
for f in $fl; do [ -f "$O/old/rule_$b/$f" ] && [ -f "$O/new/rule_$b/$f" ] && cmp -s <(norm "$O/old/rule_$b/$f") <(norm "$O/new/rule_$b/$f") || bad="$bad,${f#./}"; done
cmp -s <(norm "$O/old/stdout_$b.txt") <(norm "$O/new/stdout_$b.txt") || bad="$bad,stdout"
cpu() { awk '{print $4 + $6}' "$1"; }
co=$(cpu "$O/old/time_$b.txt"); cn=$(cpu "$O/new/time_$b.txt")
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" "$b" \
  "$([ -z "$bad" ] && echo "SAME($(echo "$fl" | wc -w) files+stdout)" || echo "DIFFERENT:${bad#,}")" "$co" "$cn" \
  "$(awk -v a="$co" -v b="$cn" 'BEGIN{printf "%.3f", b / a}')" "$TAG" | tee -a "$O/../rows.tsv"
