#!/bin/bash
# analyze2.sh TAG WT K SIZES_TRIM -- after analyze.sh: the same scenarios with nextpnr's false DSP arcs deleted
# (dsp_sdf.py +nofalse): an_<b> (as is), bn_<b> (slowbit), ln_<b> (lutshape), c<N>n (prjxray column N).
set -u
TAG=$1; WT=$2; K=$3; Z=$4; O=/tmp/bot/t270/dsp/an_$TAG; B=/tmp/bot/t270/dsp/bq_$TAG
D=${K}_bench_gen; HW=$(ls -d $B/hw/bq_${K}_*); J=$HW/${D}_routed.json; S=/tmp/bot/t270/dsp/scripts
TDIR=/home/afpga/dev2/lib/xray/prjxray-db/zynq7/timings; X=$O/sdf/xray.sdf
python3 $S/dsp_sdf.py $X $TDIR $O/sdf/nofalse.sdf asis+nofalse > $O/dsp_nofalse.txt
python3 $S/dsp_sdf.py $X $TDIR $O/sdf/slowbit_nofalse.sdf slowbit+nofalse > $O/dsp_slowbit_nofalse.txt
python3 $S/dsp_sdf.py $X $TDIR $O/sdf/lutshape_nofalse.sdf lutshape+nofalse > $O/dsp_lutshape_nofalse.txt
for c in 0 1 2 3; do python3 $S/dsp_sdf.py $O/sdf/col$c.sdf $TDIR $O/sdf/col${c}n.sdf asis+nofalse > $O/dsp_col${c}n.txt; done
run() { $S/run_ca.sh $WT $J $1 $Z $O/$2 $3 --no-size; }
run $O/sdf/nofalse.sdf an 0.20; run $O/sdf/nofalse.sdf an 0.31
run $O/sdf/slowbit_nofalse.sdf bn 0.20; run $O/sdf/slowbit_nofalse.sdf bn 0.31
run $O/sdf/lutshape_nofalse.sdf ln 0.20; run $O/sdf/lutshape_nofalse.sdf ln 0.31
for c in 0 1 2 3; do run $O/sdf/col${c}n.sdf c${c}n 0.31; done
echo "analyze2 $TAG done $(date)"
