#!/bin/bash
# gs_sweep.sh B SIM OUTDIR -- generator-only sweep at META 0: 250 ps steps from 14000 down to the first FAIL, then 25 ps
B=$1; SIM=$2; OD=$3; mkdir -p $OD
v() { $SHARED/helpers/gen_s5/scripts/run_dyn.sh $B $SIM $1 0 $OD | grep -o 'VERDICT [A-Z]*' | cut -d' ' -f2; }
p=14000; last=
while [ $p -ge 3000 ]; do r=$(v $p); echo "$p $r"; [ "$r" = PASS ] || break; last=$p; p=$((p-250)); done
[ -z "$last" ] && exit
q=$((last-25)); while [ $q -gt $p ]; do r=$(v $q); echo "$q $r"; [ "$r" = PASS ] || break; q=$((q-25)); done
