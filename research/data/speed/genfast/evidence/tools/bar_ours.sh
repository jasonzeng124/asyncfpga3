#!/bin/bash
# bar_ours.sh LIST OUT -- ab_one.sh on every env of LIST (name kernel tbatch [extra plusargs]); shared caches per side;
# then the verdict line (bench_gate.sh's verdict code) on both sides where envs/NAME/exp.txt exists, cycles + latency sum
set -u
L=$1; O=$2; S=/tmp/bot/tmp/genfast/scripts; E=/tmp/bot/tmp/genfast/envs; V=/tmp/bot/tmp/genfast/vec
mkdir -p $O; export AB_CACHE_B=$O/cache_b AB_CACHE_N=$O/cache_n
while read -r n k tb extra; do
  [ -z "$n" ] || [ "${n:0:1}" = "#" ] && continue
  [ -s $O/$n/n/rc.txt ] && continue
  mem=""; head -1 $V/$k.hex | grep -q '^// benchvec' && mem="+MEMDUMP=1"
  stop=""; [ -s $E/$n/exp.txt ] && [ "$extra" = stop ] && stop="+STOPEXP=$E/$n/exp.txt"
  $S/ab_one.sh $n $E/$n/netlist_split.v $V/$k.hex $tb $O $mem $stop > /dev/null 2>&1
  for side in b n; do
    W=$O/$n/$side
    if [ -s $E/$n/exp.txt ]; then ( cd $W && python3 $S/verdict.py $E/$n/exp.txt run.log "VERDICT: EQUIVALENT" "" "" 2>&1 | tail -1 > verdict.txt )
    else echo "(no exp)" > $W/verdict.txt; fi
    python3 - $W/run.log > $W/sums.txt <<'PY'
import re, sys
per, cyc = {}, {}
for l in open(sys.argv[1], errors='replace'):
    d = dict(re.findall(r"(\w+)=(\S+)", l))
    if l.startswith("BENCHRES") and "batch" in d:
        try:
            per[int(d["batch"])] = int(d["latmin"]) * 12 if "latmin" in d else 0
            cyc[int(d["batch"])] = int(d["cycles"]) if d.get("cycles", "x").isdigit() else -1
        except ValueError:
            pass
print("batches=%d cycles=%d latsum_ns=%d" % (len(per), sum(cyc.values()), sum(per.values())))
PY
  done
  printf '%s\t%s\tverdict_b=%s\tverdict_n=%s\tsums_b=%s\tsums_n=%s\n' "$n" "$(grep -P "^$n\t" $O/ab.tsv | tail -1 | cut -f2)" \
    "$(head -1 $O/$n/b/verdict.txt | tr ' ' '_' | cut -c1-90)" "$(head -1 $O/$n/n/verdict.txt | tr ' ' '_' | cut -c1-90)" \
    "$(cat $O/$n/b/sums.txt | tr ' ' ',')" "$(cat $O/$n/n/sums.txt | tr ' ' ',')" >> $O/bar.tsv
  rm -f $O/$n/*/delays.bin
done < $L
