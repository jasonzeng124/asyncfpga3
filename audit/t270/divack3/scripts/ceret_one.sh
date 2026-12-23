#!/bin/bash
# ceret_one.sh NAME SDF JSON: ce_return (fast_min, dut prefix, as suite_one.sh / ceret_gate) + ceret_gate.py with
#   old tree, new tree unset, new tree CERET_PRUNE_DEAD=1; outputs in runs/ceret/NAME/{old,unset,set}.{tsv,log,gate}
N=$1; S=$2; J=$3; B=/tmp/bot/t270/divack3; O=$B/runs/ceret/$N; mkdir -p $O
for v in old unset set; do
  case $v in old) T=$B/trees/old; X="";; unset) T=$B/trees/new; X="";; set) T=$B/trees/new; X="CERET_PRUNE_DEAD=1";; esac
  env $X timeout 1200 python3 $T/research/tools/ce_return.py $J $S --corner fast_min --dut-prefix bridge_i.udut. --tsv $O/$v.tsv > $O/$v.log 2>&1; echo "rc $?" >> $O/$v.log
  env $X timeout 1200 python3 $T/research/tools/ceret_gate.py $J $S --tsv $O/${v}_gate.tsv > $O/$v.gate 2>&1; echo "rc $?" >> $O/$v.gate
done
