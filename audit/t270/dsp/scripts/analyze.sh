#!/bin/bash
# analyze.sh TAG WT K SIZES_TRIM -- on a rebuilt route (bq_TAG), make the scenario SDFs and run corner_audit --no-size:
#   a_<b>: the route's xray SDF, band b (0.20, 0.31)          b_<b>: DSP arcs at the slowest bit (dsp_sdf.py slowbit)
#   l_<b>: DSP arcs lutshape                                  c<N>: every arc at prjxray column N (xray_delay_col.py)
set -u
TAG=$1; WT=$2; K=$3; Z=$4; O=/tmp/bot/t270/dsp/an_$TAG; B=/tmp/bot/t270/dsp/bq_$TAG
D=${K}_bench_gen; HW=$B/hw/bq_${K}_$(ls $B/hw | sed 's/.*_//' | head -1); RD=$B/r/$(basename $HW)
J=$HW/${D}_routed.json; S=/tmp/bot/t270/dsp/scripts; TDIR=/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings
mkdir -p $O/sdf; X=$O/sdf/xray.sdf; cp $RD/xray.sdf $X
python3 $S/dsp_sdf.py $X $TDIR $O/sdf/slowbit.sdf slowbit > $O/dsp_slowbit.txt
python3 $S/dsp_sdf.py $X $TDIR $O/sdf/lutshape.sdf lutshape > $O/dsp_lutshape.txt
export PYTHONPATH=$SHARED/research_tc/npnr_a18/openxc7-src/prjxray
for c in 0 1 2 3; do
  XRAY_COL=$c timeout 1800 python3 $S/xray_delay_col.py --routed $HW/${D}_routed.untrimmed.json --sdf $HW/$D.sdf \
    --out $O/sdf/col$c.sdf > $O/col$c.log 2>&1

done; wait
# check: the col SDFs reproduce the route's SDF (col0 first value == xray first value; col3 == third)
python3 - $X $O/sdf/col0.sdf $O/sdf/col2.sdf $O/sdf/col3.sdf > $O/colcheck.txt <<'PY'
import re, sys
RT = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
x = RT.findall(open(sys.argv[1]).read()); cs = [RT.findall(open(f).read()) for f in sys.argv[2:]]
print("triples", len(x), [len(c) for c in cs])
for i, (name, idx) in enumerate((("col0 vs FAST_MIN", 0), ("col2 vs SLOW_MIN", 1), ("col3 vs SLOW_MAX", 2))):
    bad = sum(1 for a, b in zip(x, cs[i]) if a[idx] != b[0])
    print(name, "mismatches", bad)
PY
run() { $S/run_ca.sh $WT $J $1 $Z $O/$2 $3 --no-size; }
run $X a 0.20; run $X a 0.31
run $O/sdf/slowbit.sdf b 0.20; run $O/sdf/slowbit.sdf b 0.31
run $O/sdf/lutshape.sdf l 0.20; run $O/sdf/lutshape.sdf l 0.31
for c in 0 1 2 3; do run $O/sdf/col$c.sdf c$c 0.31; done
echo "analyze $TAG done $(date)"
