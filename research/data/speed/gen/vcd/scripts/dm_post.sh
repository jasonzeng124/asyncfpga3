#!/usr/bin/env bash
# dm_post.sh -- divmods s1: after cmp_route.sh (whose eventgraph.py runs asked for whole_dump.sh in each arm), the two
# whole-netlist redumps: whole.log, run_whole.log, dump.vcd (now the whole netlist's), the redump's timing
set -uo pipefail
R=/tmp/bot/runs/gen_vcd; WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; n=dm_s1
O=$R/$n/whole_cmp.txt
{
for a in vvp gen; do echo "== $a whole.log:"; sed "s|$R/$n/$a|WORK|g" $R/$n/$a/whole.log 2>/dev/null || echo "(none)"; echo "   dump_split.flag: $([ -f $R/$n/$a/dump_split.flag ] && echo present || echo removed)"; echo "   md5 dump before/after eventgraph: $(cat $R/$n/cons_$a/dump_before_eg.md5 | cut -c1-8) / $(cat $R/$n/cons_$a/dump_after_eg.md5 | cut -c1-8)"; done
cmp -s $R/$n/vvp/run_whole.log $R/$n/gen/run_whole.log && echo "run_whole.log IDENTICAL ($(wc -l < $R/$n/vvp/run_whole.log) lines, $(grep -c BENCHRES $R/$n/vvp/run_whole.log) BENCHRES)" || { echo "run_whole.log DIFFERENT"; diff $R/$n/vvp/run_whole.log $R/$n/gen/run_whole.log | head -6; }
echo "whole dump.vcd sizes: vvp $(stat -c %s $R/$n/vvp/dump.vcd) gen $(stat -c %s $R/$n/gen/dump.vcd)"
python3 $WT/research/data/speed/gen/vcd/vcd_cmp.py $R/$n/vvp/dump.vcd $R/$n/gen/dump.vcd
echo "gen timing.tsv:"; cat $R/$n/gen/timing.tsv
} > $O 2>&1
cat $O
