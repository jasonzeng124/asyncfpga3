#!/usr/bin/env bash
# cpu_ab.sh -- one sizing step's CPU, HEAD's band rule vs the patched corner rule, on the same shipped route, one process
# each (CA_JOBS=1), as size_step.sh runs them (flow env from the spec: CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10)
. /tmp/bot/tmp/ss/tools/so_env.sh
export CA_JOBS=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_FAST=1
HD=/tmp/bot/tmp/ss/bq/wt/ss; PT=/tmp/bot/tmp/wt_sosize; O=/tmp/bot/tmp/ss/cpu_ab; mkdir -p $O
for n in lfsr_s1 mul_s1; do d=/tmp/bot/tmp/ss/before/$n/seed1
  for b in 0.20 0.31; do
    /usr/bin/time -o $O/${n}_head_$b.time -f "%e s wall %U+%S cpu" python3 $HD/research/tools/corner_audit.py $d --prefix bridge_i.udut. \
      --band $b --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/${n}_head_$b > $O/${n}_head_$b.txt 2>&1
    echo "$n head band $b: $(head -1 $O/${n}_head_$b.time) | $(grep -h '^proposal' $O/${n}_head_$b.txt | head -1 | cut -c1-80)"
  done
  for c in slow fast; do
    BD_RAM_GUARD_PS= /usr/bin/time -o $O/${n}_pat_$c.time -f "%e s wall %U+%S cpu" python3 $PT/research/tools/signoff_size.py $d --corner $c \
      --prefix bridge_i.udut. --out $O/${n}_pat_$c > $O/${n}_pat_$c.txt 2>&1
    echo "$n patched corner $c: $(head -1 $O/${n}_pat_$c.time) | $(grep -h '^proposal' $O/${n}_pat_$c.txt | head -1 | cut -c1-80)"
  done
done
echo "cpu_ab done $(date -u +%T)"
