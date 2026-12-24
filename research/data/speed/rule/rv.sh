#!/bin/bash
# rv.sh OLDTREE NEWTREE ROUNDDIR OUT [BANDS] -- ruleval.sh's comparison (every file the rule writes + stdout, paths and
# tree roots normalized, the which-walk line dropped) on one sizer round's own rule inputs (ROUNDDIR: xray.sdf,
# routed.json, sizes.vh as size_step.sh hands them to corner_audit), at each band (default "0.20 0.31").
# Runs old then new per band, RV_PAR=1 runs old and new side by side. CA_JOBS from the caller (default 1).
# Row (OUT/rows.tsv): route band SAME|DIFFERENT:files cpu_old cpu_new wall_old wall_new (s; cpu = user + sys incl. forks)
set -uo pipefail
OT=$(cd "$1" && pwd); NT=$(cd "$2" && pwd); RD=$(cd "$3" && pwd); O=$4; BANDS=${5:-0.20 0.31}
mkdir -p "$O"; O=$(cd "$O" && pwd); RUN=/tmp/bot/speed/rule/rule_run.sh
norm() { sed -e "s|$O/old|@OUT|g; s|$O/new|@OUT|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e '/^WALL /d' -e '/^skew: walk() \(compiled\|in Python\)/d' "$1"; }
cpu() { awk '{print $4 + $6}' "$1"; }
wall() { awk '{print $2}' "$1"; }
for b in $BANDS; do
  if [ "${RV_PAR:-0}" = 1 ]; then "$RUN" "$OT" "$RD" "$b" "$O/old" & "$RUN" "$NT" "$RD" "$b" "$O/new" & wait
  else "$RUN" "$OT" "$RD" "$b" "$O/old"; "$RUN" "$NT" "$RD" "$b" "$O/new"; fi
  bad=""
  fl=$( { (cd "$O/old/rule_$b" && find . -type f); (cd "$O/new/rule_$b" && find . -type f); } | sort -u)
  [ -n "$fl" ] || bad="no-output"
  for f in $fl; do cmp -s <(norm "$O/old/rule_$b/$f" 2>/dev/null) <(norm "$O/new/rule_$b/$f" 2>/dev/null) && [ -f "$O/old/rule_$b/$f" ] && [ -f "$O/new/rule_$b/$f" ] || bad="$bad,${f#./}"; done
  cmp -s <(norm "$O/old/stdout_$b.txt") <(norm "$O/new/stdout_$b.txt") || bad="$bad,stdout"
  n=$(echo "$fl" | wc -w)
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$(basename "$(dirname "$RD")")/$(basename "$RD")" "$b" \
    "$([ -z "$bad" ] && echo "SAME($n files+stdout)" || echo "DIFFERENT:${bad#,}")" \
    "$(cpu "$O/old/time_$b.txt")" "$(cpu "$O/new/time_$b.txt")" "$(wall "$O/old/time_$b.txt")" "$(wall "$O/new/time_$b.txt")" >> "$O/rows.tsv"
done
cat "$O/rows.tsv"
