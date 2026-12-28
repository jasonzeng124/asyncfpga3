#!/bin/bash
# recmp3.sh CMPDIR [NT] [OT] (R1 pass: + dbg/foreign.txt compared as sorted lines when the order differs)
# recmp.sh CMPDIR [NT] -- cmp_rule.sh's comparison again on a finished CMPDIR (same norm, plus: in files named xray.log the
# wall-clock seconds xray_delay prints -- "nodes in N s", "nets, N s" -- become @; the only lines race_check's prjxray
# step writes that are not its result).  Prints one line per mode: mode result files
O=$(cd "$1" && pwd); OT=${3:-/tmp/bot/tmp/wt_rulefast}; NT=${2:-/tmp/bot/tmp/rf/new}
norm() {
  sed -E -e "s|$O/$1/old|@W|g; s|$O/$1/new|@W|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e 's/[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z/@TS/g' \
    -e 's/ (rule_code|code_head|code_dirty|wall_s)=[^ ]*//g' -e '/^WALL /d' -e '/^skew: walk\(\) (compiled|in Python)/d' "$2" |
  { case $2 in */xray.log) sed -E 's/ in [0-9]+ s$/ in @ s/; s/nets, [0-9]+ s$/nets, @ s/';; *) cat;; esac; }
}
for m in S J K; do
  [ -d "$O/$m/old" ] || continue
  bad=""; n=0; ord=""
  fl=$( { (cd "$O/$m/old" && find . -type f); (cd "$O/$m/new" && find . -type f); } | grep -v -E '^\./time\.txt$|^\./out/(code|log)\.txt$' | sort -u)
  for f in $fl; do
    n=$((n + 1))
    if [ -f "$O/$m/old/$f" ] && [ -f "$O/$m/new/$f" ] && cmp -s <(norm "$m" "$O/$m/old/$f") <(norm "$m" "$O/$m/new/$f"); then :
    elif [ "$f" = ./dbg/foreign.txt ] && [ -f "$O/$m/old/$f" ] && [ -f "$O/$m/new/$f" ] && cmp -s <(norm "$m" "$O/$m/old/$f" | sort) <(norm "$m" "$O/$m/new/$f" | sort); then ord="$ord dbg-order-only"
    else bad="$bad,${f#./}"; fi
  done
  res=SAME; [ -n "$bad" ] && res="DIFFERENT:${bad#,}"
  cr=$(grep -l -E 'Traceback|MemoryError|Killed' $(find "$O/$m/old" "$O/$m/new" -type f -name '*.txt') 2>/dev/null | wc -l)
  [ "$cr" -gt 0 ] && res="$res,CRASH($cr)"
  echo "$m $res files=$n$ord"
done
