#!/bin/bash
# tools-A/race/capscreen.sh MDIR WSDIR C_PREFIX U_PREFIX OUT KERNEL: the capture race C <- U in simx (shard A, UNTRUSTED simulation)
#  1. classes (capadv.py): U -> C data cone slow, the U <-> C handshake fast, the rest at the midpoint;
#  2. kappa sweep 0 .. 0.20, corners 0 / 1, until the first wrong answer;
#  3. negative control at kappa 0: an extra delay on every data pin of C's latches (simx "I" injection, outside the band),
#     1, 2, 4, 8, 12, 16, 24 ns until the first wrong answer at either corner: the race's simulated slack lies below it.
M=$1; WS=$2; CP=$3; UP=$4; O=$5; K=$6; H=$(cd "$(dirname "$0")" && pwd)
mkdir -p $O; python3 $H/capadv.py $M "$CP" "$UP" --out $O/cls.json > $O/capadv.txt 2>&1 || { echo "$O | capadv failed: $(tail -1 $O/capadv.txt)"; exit 0; }
s=$(bash $H/capsweep.sh $WS $O/cls.json $O/sweep $K | sed 's/.*first failure: //')
prev=0; inj="none up to 24 ns"
for X in 1000 2000 4000 8000 12000 16000 24000; do
  python3 -c "
import json,sys; d=json.load(open('$O/cls.json')); fp={x[0] for x in d['F'] if isinstance(x,list)}
d['I']=[[a,b,$X] for a,b in (x for x in d['S'] if isinstance(x,list)) if a in fp]; json.dump(d,open('$O/inj$X.json','w'))"
  r=$(bash $H/capsweep.sh $WS $O/inj$X.json $O/inj$X $K 0 | sed 's/.*first failure: //')
  case "$r" in none*) prev=$X;; *) inj="OK at +$prev ps, fails at +$X ps ($r)"; break;; esac
done
echo "$O | $(grep '^C ' $O/capadv.txt | cut -d';' -f1) | $(grep -o 'corner 0: data side.*' $O/capadv.txt | head -1 | sed 's/.*<= //') | adversary first failure: $s | injected data delay: $inj"
