#!/bin/bash
# for each route=ok-names task: diff sta.txt vs ref sta.txt after stripping the path prefix up to dyn38_
R=/tmp/bot/t270/sw/tmp/cl/results; RF=/tmp/bot/t270/research/research/data/speed/gen/suite/dyn/ref
awk -F'\t' '$17=="route=ok-names"{print $1, $2, $4, $5, $6}' tab.tsv | while read p t k s f; do
  ref=$RF/${k}_s${s}_$f.ref
  a=$(awk -v n="=== sta.txt" '$0 == n {f = 1; next} /^=== / {f = 0} f' $ref | sed -E 's/[A-Za-z0-9_]*dyn38_/dyn38_/g')
  b=$(sed -E 's/[A-Za-z0-9_]*dyn38_/dyn38_/g' $R/$p/$t/sta.txt)
  [ "$a" = "$b" ] && r=prefix-only || r=OTHER
  echo "$p $t $k s$s $f $r $(cat $R/$p/$t/notes.txt | tr '\n' ' ' | cut -c1-90)"
done
