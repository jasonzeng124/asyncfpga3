#!/usr/bin/env bash
# corpus_run.sh BIN OUT -- M7: corpus7.sh's two parts (PART=0/2; PART=1/2 with horner), each its own process group,
# CHECK mode every 8th run, 1 thread, the compat flags.  While an M7 lane (a tc/m7c nextpnr) runs, both parts are
# stopped (SIGSTOP), so M7 never takes more than 2 cores; they continue after.
D=$HOME/dev2/proj/afpga-npnr; cd $D/runs/m7 || exit 1
B=$1; O=$2; A="--mode check --check-every 8 --threads 1 --py-round --line-order cpython --set-order cpython"
setsid env PART=0/2 $D/scratch/m7/corpus7.sh $B $O $A > $O.p0.log 2>&1 &
P0=$!
setsid env HORNER=1 PART=1/2 $D/scratch/m7/corpus7.sh $B $O $A > $O.p1.log 2>&1 &
P1=$!
st=run
while kill -0 $P0 2>/dev/null || kill -0 $P1 2>/dev/null; do
  if ps -eo args | grep -v grep | grep -q "^[^ ]*tc/m7c/openxc7/bin/nextpnr-xilinx"; then
    [ $st = run ] && kill -STOP -$P0 -$P1 2>/dev/null; [ $st = run ] && st=stopped && echo "$(date -u +%T) stopped (lane running)"
  else
    [ $st = stopped ] && kill -CONT -$P0 -$P1 2>/dev/null; [ $st = stopped ] && st=run && echo "$(date -u +%T) continued"
  fi
  sleep 20
done
cat $O/summary_*.txt | grep -c "OUTCOME=SAME EXACT=SAME(8) | 0.20 VERIFY=SAME DEPS=SAME ; 0.31 VERIFY=SAME DEPS=SAME | M4=SAME(14)"
