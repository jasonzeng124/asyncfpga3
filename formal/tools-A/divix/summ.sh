#!/bin/bash
# summ.sh DIR: per route x config x band: verdict line, Ix GATE rows, and the n30 / n46 / index rows
for d in "$1"/*/; do r=$(basename $d); for f in $d/*_0.??/verdict.tsv; do k=$(basename $(dirname $f)); echo "== $r $k: $(grep '^# verdict' $f | cut -c1-80) | rc $(tail -n1 $(dirname $f).txt)"; grep -P '\tIx\t' $f | grep -E 'GATE|n_index_3|n_index_29|trueResult_26|falseResult_27' | awk -F'\t' '{print "   "$1, $3, $4, substr($5, index($5,"from ")+5, 60), "|", substr($5, index($5,"margin "), 400)}' | sed 's/bridge_i.udut.//g' | cut -c1-420; done; done
