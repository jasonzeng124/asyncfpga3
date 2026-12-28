#!/usr/bin/env bash
# neg_race.sh NAME ARCS_TSV ROUTED_JSON ADD_PS DSTPIN... -- cov34's route NEG of class A's check: race_find.py (+ race_kappa.py
# 0.13) of the head tree and of the patched tree (wt_cov34q) on the route's arcs table (xray_delay.py --arcs, the rejudge's
# own) and on a copy with ADD_PS on every timing column of the IC arcs ending at DSTPIN (the condition pin of a steer).
# Out: /tmp/bot/tmp/cov34/neg/NAME/
set -uo pipefail
NM=$1; A=$2; J=$3; ADD=$4; shift 4
O=/tmp/bot/tmp/cov34/neg/$NM; mkdir -p $O
python3 - "$A" "$O/arcs_neg.tsv" "$ADD" "$@" <<'PY' > $O/arcs_neg.txt || exit 2
import sys
src, dst, add, pins = sys.argv[1], sys.argv[2], int(sys.argv[3]), set(sys.argv[4:])
n = 0
with open(dst, "w") as o:
    for l in open(src):
        f = l.rstrip("\n").split("\t")
        if f[0] == "IC" and f[2] in pins:
            for i in (3, 4, 5, 6, 7):          # nextpnr_ps fast_min fast_max slow_min slow_max
                f[i] = str(int(f[i]) + add)
            if f[16] not in ("-1", ""):
                f[16] = str(int(f[16]) + add)  # nextpnr_emulated_ps
            n += 1
            l = "\t".join(f) + "\n"
        o.write(l)
print("arcs NEG: %d IC arc(s) +%d ps at %s" % (n, add, " ".join(sorted(pins))))
sys.exit(0 if n else 2)
PY
for t in head:/tmp/bot/tmp/wt_cov34h pat:/tmp/bot/tmp/wt_cov34q; do for a in clean:$A neg:$O/arcs_neg.tsv; do
  d=$O/${t%%:*}_${a%%:*}; rm -rf $d; mkdir -p $d
  taskset -c 21-23 python3 ${t#*:}/research/tools/race_find.py $J ${a#*:} $d/specs 20000 > $d/race.txt 2>&1; echo "rc=$?" >> $d/race.txt
  taskset -c 21-23 python3 ${t#*:}/research/tools/race_kappa.py ${a#*:} $d/specs 0.13 > $d/racek.txt 2>&1; echo "rc=$?" >> $d/racek.txt
done; done
{ cat $O/arcs_neg.txt
  for d in head_clean head_neg pat_clean pat_neg; do
    echo "== $d: $(grep -c ' corners ' $O/$d/race.txt) race row(s), skipped: $(grep -ci 'skip' $O/$d/race.txt)"
    for p in "$@"; do c=${p%/*}; grep -F "${c##*.}" $O/$d/race.txt | grep -F "${c#bridge_i.udut.}" | cut -c1-330; grep -F "${c#bridge_i.udut.}" $O/$d/racek.txt | cut -c1-250; done
  done; } > $O/cmp.txt
echo "$(date -u +%FT%TZ) neg_race $NM +$ADD"; cat $O/cmp.txt
