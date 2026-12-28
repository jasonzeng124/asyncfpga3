#!/bin/bash
# tools-A/race/cocheck.sh ROUTEDIR KERNEL CLASSES.json  (shard A, 2026-11-29, FOR-RESEARCH A74; UNTRUSTED simulation)
# Checks ramco.py's clock-to-out bound on one memory route in formal's simx, at the measured band (ROUTEDIR/bs/band/m,
# the memtask decode's vectors and memory in ROUTEDIR/mt). Classes: ramco.py --classes (the binding latch bit's data
# side slow (S), its close chain fast (F), everything else M), corner as ramco chose, kappa 0, plus an extra delay X on
# EVERY RAM's CLK -> DO arc (simx "I", outside the band). X = 0 and X = slack - 300 must PASS (the bound says the word
# is captured); X = slack + 3000 and slack + 10000 are expected to FAIL (the injection reaches the race: the control
# can fail). A FAIL below the bound refutes the bound.
set -uo pipefail
O=$(readlink -f $1); K=$2; CJ=$(readlink -f $3); H=$(cd "$(dirname "$0")" && pwd); B=$(cd $H/../../tools-B/auto && pwd)
S=$O/mt; W=$O/coband; mkdir -p $W/w/m
for f in $S/w/m/*; do b=$(basename $f); case $b in net.json|net.simx|simx|gclass.txt) ;; *) ln -sf "$(readlink -f $f)" $W/w/m/$b;; esac; done
cp $O/bs/band/m/net.json $W/w/m/net.json
for f in exp.txt pairs.txt; do cp $S/$f $W/; done
ln -sfn "$(readlink -f $S/v)" $W/v
bash $B/ensure_m.sh $W > /dev/null
M=$W/w/m
P=$(cat $W/pairs.txt); WANT=$(python3 -c "print(','.join(str(int(l.split()[0],16)) for l in open('$W/exp.txt') if l.strip() and not l.startswith('//')))")
read C SL <<< $(python3 -c "import json; d=json.load(open('$CJ')); print(d['corner'], int(d['slack']))")
run() {   # $1 = X: one simx run, echoes OK / MISMATCH / NO-VERDICT / NONE
  local X=$1
  python3 - "$CJ" "$X" "$W/cls_$X.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1])); x = int(sys.argv[2])
json.dump({"S": d["S"], "F": d["F"], "I": [[n, p, x] for n, p in d["ram_do_arcs"]]}, open(sys.argv[3], "w"))
PY
  KDEN=100 timeout 2400 $M/simx $M/net.simx --periodic --maxev 300000000 --kernel $K --want "$WANT" --pairs $P --corner $C --kappa 0 \
    --classes $W/cls_$X.json --cdefault M --data0 --full --R 400000 --su 1000 --datachange broad --nextreq seq --tmax 1900000000 \
    --hostdelay 12000 --w 20 --dout 23000 --mem $W/v/mem.txt > $W/o_$X.txt 2>&1
  v=$(grep -o 'RESULT [A-Z]*\|MAXEV cap' $W/o_$X.txt | head -1 | sed 's/RESULT //; s/MAXEV cap/NO-VERDICT/'); echo ${v:-NONE}
}
for X in 0 $((SL - 300)) $((SL + 3000)) $((SL + 10000)); do
  echo "X=$X ps (slack $SL): $(run $X)"
done
if [ -n "${BISECT:-}" ]; then   # the smallest failing X between slack - 300 (PASS) and slack + 3000, to 32 ps
  lo=$((SL - 300)); hi=$((SL + 3000))
  while [ $((hi - lo)) -gt 32 ]; do mid=$(((lo + hi) / 2)); [ "$(run $mid)" = OK ] && lo=$mid || hi=$mid; done
  echo "first failure between X=$lo and X=$hi ps (bound's slack $SL ps)"
fi
exit 0
