#!/bin/bash
# nc_final.sh KEPID -- pause the knife-edge chain's process tree (SIGSTOP, to stay within 3 cores), run the self-check
# build (/tmp/bot/tmp/rule_dict/wtc: final rule_dict + mk_selfcheck.py + mk_selfcheck_nc34.py) on usqrt r1 0.31 with
# RDC_NC=1..4 one after another, then resume the chain (SIGCONT, also on exit).
KP=$1; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict; R=/tmp/bot/speed/rule/rounds
desc() { local p=$1; echo $p; for c in $(ps -o pid= --ppid $p); do desc $c; done; }
sig() { for i in 1 2 3; do for p in $(desc $KP); do kill -$1 $p 2>/dev/null; done; done; }
trap 'sig CONT; echo "resumed $(date -u +%T)"' EXIT
sig STOP; echo "paused $(date -u +%T): $(desc $KP | tr '\n' ' ')"
export TMPDIR=/tmp/bot/tmp/rule_dict
for n in 1 2 3 4; do
  O=/tmp/bot/tmp/rule_dict/ncf/u1_nc$n; rm -rf $O; mkdir -p $O
  RDC_CHECK=$O/sc RDC_NC=$n $WD/tools/rule_run.sh /tmp/bot/tmp/rule_dict/wtc $R/usqrt/r1 0.31 $O > $O/run.log 2>&1
  echo "nc$n done $(date -u +%T): $(cat $O/time_0.31.txt)"
done
