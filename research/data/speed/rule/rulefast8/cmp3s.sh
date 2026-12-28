#!/bin/bash
# cmp3s.sh (cmp3.sh, base then new one after the other) BASETREE NEWTREE ROUNDDIR BAND OUT [OLDOUT] -- rv.sh's comparison (ruleval.sh's normalizer: every file the
# rule writes + stdout, trees / out dirs replaced by one token, the WALL line and skew's which-walk line dropped) of
# NEWTREE against BASETREE (here: HEAD + rulefast7_v3), both run side by side on ROUNDDIR's rule inputs at BAND
# (research/data/speed/rule/rule_run.sh: the v30 sizer's environment, CA_JOBS from the caller); and, when OLDOUT
# (an rv.sh old-tree run of the same round, rule_BAND / stdout_BAND.txt) is given, NEWTREE against the old code too.
# Row (OUT/rows.tsv): route band vs_base vs_old cpu_base cpu_new wall_base wall_new (cpu = user + sys incl. forks)
set -uo pipefail
BT=$(cd "$1" && pwd); NT=$(cd "$2" && pwd); RD=$(cd "$3" && pwd); b=$4; O=$5; OO=${6:-}
mkdir -p "$O"; O=$(cd "$O" && pwd); RUN=$(dirname "$(readlink -f "$0")")/rule_run.sh
[ -n "$OO" ] && OO=$(cd "$OO" && pwd)
"$RUN" "$BT" "$RD" "$b" "$O/base"; "$RUN" "$NT" "$RD" "$b" "$O/new"
norm() { sed -e "s|$O/base|@OUT|g; s|$O/new|@OUT|g; s|${OO:-@@none@@}|@OUT|g; s|$BT|@TREE|g; s|$NT|@TREE|g" \
  -e "s|/tmp/bot/speed/rule/wtv3|@TREE|g; s|/tmp/bot/speed/rule/wt|@TREE|g" \
  -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
cmpd() {  # cmpd A B -> SAME(n files+stdout) | DIFFERENT:files
  local A=$1 B=$2 bad="" fl n
  fl=$( { (cd "$A/rule_$b" && find . -type f); (cd "$B/rule_$b" && find . -type f); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do [ -f "$A/rule_$b/$f" ] && [ -f "$B/rule_$b/$f" ] && cmp -s <(norm "$A/rule_$b/$f") <(norm "$B/rule_$b/$f") || bad="$bad,${f#./}"; done
  cmp -s <(norm "$A/stdout_$b.txt") <(norm "$B/stdout_$b.txt") || bad="$bad,stdout"
  n=$(echo "$fl" | wc -w)
  [ -z "$bad" ] && echo "SAME($n files+stdout)" || echo "DIFFERENT:${bad#,}"
}
vb=$(cmpd "$O/base" "$O/new"); vo=-; [ -n "$OO" ] && vo=$(cmpd "$OO" "$O/new")
cpu() { awk '{print $4 + $6}' "$1"; }; wall() { awk '{print $2}' "$1"; }
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" "$b" "$vb" "$vo" \
  "$(cpu "$O/base/time_$b.txt")" "$(cpu "$O/new/time_$b.txt")" "$(wall "$O/base/time_$b.txt")" "$(wall "$O/new/time_$b.txt")" | tee -a "$O/rows.tsv"
