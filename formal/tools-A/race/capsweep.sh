#!/bin/bash
# capsweep.sh WSDIR CLS OUTDIR KERNEL [KAPPAS] (shard A, UNTRUSTED simulation): simx sweep of a classes file, as B's weaksweep (corners 0 / 1; first wrong answer)
S=$1; CLS=$2; O=$3; K=$4; KS=${5:-"0 0.03 0.06 0.10 0.15 0.20"}
mkdir -p $O; M=$S/w/m
P=$(cat $S/pairs.txt); W=$(python3 -c "print(','.join(str(int(l.split()[0],16)) for l in open('$S/exp.txt') if l.strip() and not l.startswith('//')))")
first="none up to $(echo $KS | awk '{print $NF}')"
for k in $KS; do r=""
  for c in 0 1; do
    KDEN=100 timeout 1500 $M/simx $M/net.simx --periodic --maxev 300000000 --kernel $K --want "$W" --pairs $P --corner $c --kappa $k \
      --classes $CLS --cdefault M --data0 --full --R 400000 --su 1000 --datachange broad --nextreq seq --tmax 400000000 \
      --hostdelay 12000 --w 20 > $O/o_${k}_$c.txt 2>&1
    v=$(grep -o 'RESULT [A-Z]*\|MAXEV cap' $O/o_${k}_$c.txt | head -1 | sed 's/RESULT //; s/MAXEV cap/NO-VERDICT/'); r="$r c$c:${v:-NONE}/$(grep -o 'pulses < 200 ps: [0-9]*' $O/o_${k}_$c.txt | grep -o '[0-9]*$')"
  done
  echo "kappa $k:$r" >> $O/sweep.txt
  case "$r" in *MISMATCH*|*NO-VERDICT*|*NONE*) first="kappa $k ($r)"; break;; esac
done
echo "$O | first failure: $first"
