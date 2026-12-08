#!/usr/bin/env bash
# T259: synthesize the xblock / MC builds (own synth.sh), then T258's forks.py (depth 4) on each
A=/tmp/bot/repo/audit; export FXD=/tmp/bot/t259/rfx
{ for k in $(ls $FXD); do echo "$k x24"; done; for k in video_filter au_mc au_mc2 au_mc3; do echo "$k mc0"; done; } | \
  xargs -P ${P:-3} -L1 sh -c 'bash '$A'/t259/synth.sh $0 $1; f=/tmp/bot/t258/$1/$0/$0_bench_gen.json; [ -f $f ] && python3 '$A'/t258/forks.py $f $0_bench_gen 4 > /tmp/bot/t258/$1/$0/forks4.tsv 2>/tmp/bot/t258/$1/$0/forks4.err'
echo DONE
