#!/bin/bash
# FAST-corner GLS runs of the start-test's shipped route (su_test_memory_18_1_0, sdf 08ca8b85) with a PRIVATE rt_ext.c that
# prints every RAM clock edge (RAMTRACE; /tmp/bot/tmp/m2p/ramtrace_diag.patch), tree /tmp/bot/tmp/m2ps2 (8cca605118d +
# the diagnostic only). The same gate, vectors, expected values from the C and array read-back as the suite's vertex runs.
#   f0: every arc at FAST_MIN (the collision race's corner: the earliest the store's port-B clock can follow a load's)
#   f1: chains FAST_MIN, the rest FAST_MAX     f2: chains FAST_MAX, the rest FAST_MIN   (the fast sign-off vertices)
R=/tmp/bot/tmp/m2ps2; RU=/tmp/bot/tmp/m2p_runs; HW=$RU/hw/su_test_memory_18_1_0; D=test_memory_18_bench_gen
O=$RU/suite/test_memory_18_1; F=/tmp/bot/tmp/m2p/fast; mkdir -p $F
export TMPDIR=/tmp/bot/tmp/m2p TC=$SHARED/research_tc/npnr_a21 GATE_NRUNS=3 GATE_MEMEXP=$O/memexp.txt GATE_RUNTS=1
cd $R || exit 2
# corner_tri.py fast refuses this route's SDF (one INTERCONNECT has FAST_MIN 387 > FAST_MAX 327), so the fast vertices
# f1 / f2 are not run; f0 = bench_gate.sh's COL=min (GLS_SDF_FIELD=min: the triple's first field, FAST_MIN, on every arc)
V=research/data/suite/vec/test_memory_18.hex; [ -f kernels/test_memory_18/vec.hex ] && V=kernels/test_memory_18/vec.hex
W=$F/f0; rm -rf $W; mkdir -p $W; cp $RU/r/su_test_memory_18_1_0/xray.sdf $W/xray.sdf
rm -f $F/trace_f0.raw; g=$(RAMTRACE_FILE=$F/trace_f0.raw research/tools/eventgraph/bench_gate.sh $HW $D $W $R/$V $O/exp.txt min 2>&1 | tail -1)
echo "f0 every arc FAST_MIN (COL=min) :: $g" >> $F/results.txt
cp $W/min/run.log $F/run_f0.log 2>/dev/null || cp $W/*/run.log $F/run_f0.log 2>/dev/null
python3 /tmp/bot/tmp/m2p/ramtrace.py $F/trace_f0.raw 3000 > $F/trace_f0.txt 2>&1
grep -c '^RAMB18 ' $F/run_f0.log > $F/ramb18_lines_f0.txt 2>/dev/null
echo "DONE $(date -u +%H:%M:%SZ)" >> $F/results.txt
# control: the same run from the arm's own tree (unmodified rt_ext.c): its verdict and run.log must equal f0's
R2=/tmp/bot/tmp/m2p_runs/wt_t2p; W=$F/f0c; rm -rf $W; mkdir -p $W; cp $RU/r/su_test_memory_18_1_0/xray.sdf $W/xray.sdf
g=$(cd $R2 && research/tools/eventgraph/bench_gate.sh $HW $D $W $R2/$V $O/exp.txt min 2>&1 | tail -1)
echo "f0c (control, unmodified tree) every arc FAST_MIN (COL=min) :: $g" >> $F/results.txt
cp $W/min/run.log $F/run_f0c.log 2>/dev/null
echo "run.log f0 vs f0c: $(cmp $F/run_f0.log $F/run_f0c.log > /dev/null 2>&1 && echo identical || echo DIFFER)" >> $F/results.txt
echo "DONE2 $(date -u +%H:%M:%SZ)" >> $F/results.txt
