#!/usr/bin/env bash
# negrw.sh KIND -- rw check 3: research's Python (203da2033c2 + v34.1c parts, runs/rw/res) on test_memory_10 s2's round 1
# (runs/rw/ref/tm_r1's inputs) with ONE deliberate edit, as refrw.sh runs it (signoff_size.py at SLOW and FAST through
# so_dump.py, sizing on; merge_rules.py), into runs/rw/neg/tm_r1<KIND>:
#   W  research's evidence/neg1 edit on one of our muxes (their fir s1 route is not on this desktop): umux0.uxa.u's own
#      feedback wire O6 -> A4 (its I2) raised by 20000 ps at every value of soak_xray.sdf (the three corner values and
#      the FAST_MAX comment), as xray_edit.diff raised fir's umux0.uxa.u O6 -> A4
#   U  an untimeable mux: in the routed JSON, umux0.uxa.u's X_ORIG_PORT records of I2 (A4) and I3 (A1) swapped, so its
#      recorded I2 pin is not on its own output net (mux_ack_sites: "... I2 is not its own feedback" -> W-unmeasured)
# CPUs 6-7, nice 10.
set -uo pipefail
K=$1; N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; S=$N/scratch/m5c; P=$N/runs/rw/ref/tm_r1; d=$N/runs/rw/neg/tm_r1$K
CPUS=${CPUS:-6,7}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
rm -rf $d; mkdir -p $d/route/pnr
cp $P/route/pnr/sizes.vh $d/route/pnr/sizes.vh
case $K in
  W) ln -s $(readlink -f $P/route/pnr/soak_routed.json) $d/route/pnr/soak_routed.json
     python3 - $P/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf <<'PY'
import re, sys
src, dst = sys.argv[1:3]
key = "(INTERCONNECT bridge_i.udut.umux0.uxa.u/O6 bridge_i.udut.umux0.uxa.u/A4 "
out, n = [], 0
for ln in open(src):
    if key in ln:
        ln = re.sub(r"\((\d+):(\d+):(\d+)\)", lambda m: "(%d:%d:%d)" % tuple(int(x) + 20000 for x in m.groups()), ln)
        ln = re.sub(r"FAST_MAX (\d+)", lambda m: "FAST_MAX %d" % (int(m.group(1)) + 20000), ln)
        n += 1
    out.append(ln)
assert n == 1, n
open(dst, "w").writelines(out)
PY
     ;;
  U) cp $P/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf
     python3 - $(readlink -f $P/route/pnr/soak_routed.json) $d/route/pnr/soak_routed.json <<'PY'
import json, sys
src, dst = sys.argv[1:3]
d = json.load(open(src))
c = list(d["modules"].values())[0]["cells"]["bridge_i.udut.umux0.uxa.u"]
a = c["attributes"]
assert a["X_ORIG_PORT_A4"] == "I2" and a["X_ORIG_PORT_A1"] == "I3", a
a["X_ORIG_PORT_A4"], a["X_ORIG_PORT_A1"] = "I3", "I2"
json.dump(d, open(dst, "w"))
PY
     ;;
  *) echo "KIND W|U"; exit 2 ;;
esac
diff $P/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf > $d/xray_edit.diff
echo "tm_r1$K from $P: $(wc -l < $d/xray_edit.diff) diff line(s) in soak_xray.sdf" > $d/source.txt
for c in slow fast; do
  ( /usr/bin/time -f "$c %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_R=$R SO_DUMP=$d/dump_$c \
      CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
      BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
      BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      nice -n 10 taskset -c $CPUS python3 $S/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/rule_$c \
      > $d/ca_rule_$c.txt 2>&1 || echo "$c FAILED rc=$?" >> $d/time.txt ) &
done
wait
if [ -s $d/rule_slow/sizes.vh ] && [ -s $d/rule_fast/sizes.vh ]; then
  python3 $R/research/tools/auto/merge_rules.py $d/rule $d/rule_slow $d/rule_fast > $d/merge.txt 2>&1
  cp $d/rule/negative_sized.tsv $d/rule/negative_sized.premerge_dip.tsv
  python3 $R/research/tools/signoff_size.py --dip-gate $d $d/rule/negative_sized.tsv $d/rule/dip.tsv > $d/joindip.txt 2>&1 \
    || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $d/rule/negative_sized.tsv
  cp $d/rule/negative_sized.tsv $d/rule/negative_sized.pre_race.tsv
  n=$(tail -n +2 $d/rule/negative_sized.tsv | grep -c .)
  if [ "$n" = 0 ]; then echo "clean 0"; else echo "short $n"; fi > $d/status.txt
fi
echo "tm_r1$K done $(date -u +%H:%M:%S): $(cat $d/status.txt 2>/dev/null) $(tr '\n' ';' < $d/time.txt)"
