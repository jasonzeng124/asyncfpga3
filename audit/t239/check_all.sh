#!/usr/bin/env bash
# T239: own C oracle on every v14a1r1 GLS log (scalar kernels: t195/scalar_check.py; the vector file from vecs.txt).
A=/tmp/bot/repo/audit; R=/tmp/bot/wt-r239; G=/tmp/bot/t65; O=/tmp/bot/t239_oracle; mkdir -p $O
while read k vabs vrel; do L=$G/t205_v14a1r1_${k}_meas.log
  [ -f $L ] && grep -q '^DONE' $L || { echo "$k: GLS not finished"; continue; }
  if [ -f $R/kernels/$k/$k.c ]; then SRC=$R/kernels/$k/$k.c; else SRC=$(ls $HOME/dynamatic/integration-test/$k/$k.c $HOME/dynamatic/integration-test/*/$k/$k.c 2>/dev/null | head -1); fi
  python3 -I $A/t205/strip_mon.py $L $O/$k.log "xsdb_bench_vec: bit - vec $vrel"
  if head -1 $vabs | grep -q benchvec && ! head -1 $vabs | grep -q 'mems=0'; then r=$(python3 -I $A/t195/mem_check.py $k $SRC $HOME/dynamatic/include $O/$k.log $R $O/wd_$k 2 2>&1 | tail -1)
  else r=$(python3 -I $A/t195/scalar_check.py $k $SRC $HOME/dynamatic/include $O/$k.log $O/wd_$k 2>&1 | tail -1); fi
  echo "$k [$vrel]: $(echo "$r" | grep -o 'own C oracle [0-9]* / [0-9]* calls right.*' || echo "$r" | cut -c1-160) | hang $(grep -c HANG $L) steerviol $(grep -c 'STEERMON VIOLATION' $L) latchviol $(grep LATCHMON $L | grep -cE 'violations=[1-9]') verdict $(grep -oE 'VERDICT: [A-Z ]+[A-Z]' $L | sort -u | tr '\n' ' ')"
done < $A/t239/vecs.txt
