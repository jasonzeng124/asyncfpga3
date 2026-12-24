#!/bin/bash
# md5list3.sh CMPDIR [NT] (R1 pass: dbg/foreign.txt also as sorted lines: same-sorted)
# md5list.sh CMPDIR [NT] -- per mode and arm: md5 of every compared file after recmp.sh's norm -> CMPDIR/md5_<mode>.tsv
# (file, md5 old, md5 new, same?)
O=$(cd "$1" && pwd); OT=${3:-/tmp/bot/tmp/wt_rulefast}; NT=${2:-/tmp/bot/tmp/rf/new}
norm() {
  sed -E -e "s|$O/$1/old|@W|g; s|$O/$1/new|@W|g; s|$OT|@TREE|g; s|$NT|@TREE|g" -e 's/[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z/@TS/g' \
    -e 's/ (rule_code|code_head|code_dirty|wall_s)=[^ ]*//g' -e '/^WALL /d' -e '/^skew: walk\(\) (compiled|in Python)/d' "$2" |
  { case $2 in */xray.log) sed -E 's/ in [0-9]+ s$/ in @ s/; s/nets, [0-9]+ s$/nets, @ s/';; *) cat;; esac; }
}
for m in S J K; do
  [ -d "$O/$m/old" ] || continue
  { (cd "$O/$m/old" && find . -type f); (cd "$O/$m/new" && find . -type f); } | grep -v -E '^\./time\.txt$|^\./out/(code|log)\.txt$' | sort -u |
  while read -r f; do
    a=$( [ -f "$O/$m/old/$f" ] && norm $m "$O/$m/old/$f" | md5sum | cut -c1-12 || echo MISSING)
    b=$( [ -f "$O/$m/new/$f" ] && norm $m "$O/$m/new/$f" | md5sum | cut -c1-12 || echo MISSING)
    v=$([ "$a" = "$b" ] && echo same || echo DIFF)
    if [ "$v" = DIFF ] && [ "$f" = ./dbg/foreign.txt ] && [ -f "$O/$m/old/$f" ] && [ -f "$O/$m/new/$f" ]; then
      a=$(norm $m "$O/$m/old/$f" | sort | md5sum | cut -c1-12); b=$(norm $m "$O/$m/new/$f" | sort | md5sum | cut -c1-12)
      v=$([ "$a" = "$b" ] && echo same-sorted || echo DIFF-sorted)
    fi
    printf '%s\t%s\t%s\t%s\n' "${f#./}" "$a" "$b" "$v"
  done > "$O/md5_$m.tsv"
done
