#!/bin/bash
# prof10.sh -- the prof9 instrumentation (wtp:
# instr2-4 + SS/BS timers + steps 1-3) with step 4 (mk_binc.py) added: /tmp/bot/tmp/rule_dict/wtpb, horner r4 0.31.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict; R=/tmp/bot/speed/rule/rounds
echo "start $(date -u +%T)"
D=/tmp/bot/tmp/rule_dict/runs/prof10; rm -rf $D; mkdir -p $D
export TMPDIR=/tmp/bot/tmp/rule_dict RD_STATS=$D/st
$WD/tools/rule_run.sh /tmp/bot/tmp/rule_dict/wtpb $R/horner/r4 0.31 $D > $D/run.log 2>&1
cat $D/time_0.31.txt
P=$(ls $D/st.[0-9]* | head -1); for f in $D/st.[0-9]*; do [ $f = $P ] && continue; cat $f; done | awk '$1=="SS"{ss+=$2; n1++; ch+=$3} $1=="BS"{bs+=$2; n2++} END {printf "forks: stops_sync %.2f s (%d calls, %d changed), binc_sync %.2f s (%d calls)\n", ss/1e9, n1, ch, bs/1e9, n2}'
python3 $WD/tools/agg3.py $D | sed -n 1,9p
echo "end $(date -u +%T)"
