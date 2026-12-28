#!/usr/bin/env bash
# eg_pair.sh NAME RJ KV -- eventgraph.py (lane2_run's auto call, stride-2 retry) on both whole dumps, flag removed as
# whole_dump.sh removes it; outputs compared with the work dir's path normalized
set -uo pipefail
export PYTHONHASHSEED=0   # eventgraph.py l.430: a set printed in hash order
R=/tmp/bot/runs/gen_vcd; WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; n=$1; RJ=$2; KV=$3
for d in $R/whole/$n $R/whole/${n}g; do
  rm -f $d/dump_split.flag; rm -rf $d/eventgraph
  python3 $WT/research/tools/eventgraph/eventgraph.py $d auto --rj $RJ --kv $KV > $d/eventgraph.log 2>&1
  if ! grep -q 'period P = [0-9]' $d/eventgraph/check.txt 2>/dev/null; then rm -rf $d/eventgraph
    python3 $WT/research/tools/eventgraph/eventgraph.py $d auto --rj $RJ --kv $KV --stride 2 --k 6 > $d/eventgraph_s2.log 2>&1; fi
  for f in eventgraph.log eventgraph_s2.log eventgraph/nodes.tsv eventgraph/arcs.tsv eventgraph/check.txt; do
    [ -f $d/$f ] && sed "s|$d|WORK|g" $d/$f > $d/norm_$(basename $f); done
done
for f in eventgraph.log eventgraph_s2.log nodes.tsv arcs.tsv check.txt; do
  [ -f $R/whole/$n/norm_$f ] || continue
  cmp -s $R/whole/$n/norm_$f $R/whole/${n}g/norm_$f && echo "  $f IDENTICAL ($(wc -c < $R/whole/$n/norm_$f) bytes)" || echo "  $f DIFFERENT"
done
head -1 $R/whole/${n}g/norm_check.txt 2>/dev/null
