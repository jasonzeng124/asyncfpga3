#!/usr/bin/env bash
# T223: own C oracle on every v14a1 GLS log (memory kernels: t195/mem_check.py; scalar: t195/scalar_check.py).
A=/tmp/bot/repo/audit; R=/tmp/bot/wt-r223; G=/tmp/bot/t65; O=/tmp/bot/t223_oracle; mkdir -p $O
for f in $R/research/data/suite/board/v14_1a/*.spec; do k=$(basename $f .spec); L=$G/t205_v14a1_${k}_meas.log
  [ -f $L ] && grep -q '^DONE' $L || { echo "$k: GLS not finished"; continue; }
  if [ -f $R/kernels/$k/vec.hex ]; then V=kernels/$k/vec.hex; SRC=$R/kernels/$k/$k.c; else V=research/data/suite/vec/$k.hex
    SRC=$(ls $HOME/dynamatic/integration-test/$k/$k.c $HOME/dynamatic/integration-test/*/$k/$k.c 2>/dev/null | head -1); fi
  python3 -I $A/t205/strip_mon.py $L $O/$k.log "xsdb_bench_vec: bit - vec $V"
  case $k in if_convert|binary_search|if_loop_2) [ $(grep -c '^BENCHRES' $L) = 0 ] && { echo "$k: rerun stopped (identical route right at the measured band in T205)"; continue; };; esac
  if head -1 $R/$V | grep -q 'mems=0' || ! head -1 $R/$V | grep -q benchvec; then r=$(python3 -I $A/t195/scalar_check.py $k $SRC $HOME/dynamatic/include $O/$k.log $O/wd_$k 2>&1 | tail -1)
  else r=$(python3 -I $A/t195/mem_check.py $k $SRC $HOME/dynamatic/include $O/$k.log $R $O/wd_$k 2 2>&1 | tail -1); fi
  echo "$k: $(echo "$r" | grep -o 'own C oracle [0-9]* / [0-9]* calls right.*' || echo "$r") | hang $(grep -c HANG $L) steerviol $(grep -c 'STEERMON VIOLATION' $L) latchviol $(grep LATCHMON $L | grep -cE 'violations=[1-9]')"
done
