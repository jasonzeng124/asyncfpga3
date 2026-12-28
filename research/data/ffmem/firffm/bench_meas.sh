#!/bin/bash
# bench_meas.sh HW WORK -- the bench's latency per call (BENCHRES latmin, 12 ns host cycles) of a rebuilt edn_fir route at
# the meas corner: research/tools/corner/fullstack_bands.sh with p_corner.sh's meas bands (the corner of the farm's
# pc_meas.txt, so latmin compares with the shipped routes' pc_meas latmin), no event graph. Starts when the s4 rebuild
# has logged its sdf check (<= 3 cores).
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/firffm; R=/tmp/bot/tmp/firffm/wt_ffm
until grep -q "arm_s4_it1 repo" $WD/rebuild.log 2>/dev/null; do sleep 30; done
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/firffm/tmp
HW=$1; W=$2; mkdir -p $W
DUMP_BAND=0.2305 DUMP_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 DUMP_BAND_CHAIN=0.2305 \
  $R/research/tools/corner/fullstack_bands.sh $HW edn_fir_bench_gen $W $R/kernels/edn_fir/vec.hex > $W.out 2>&1
rm -f $W/dump.vcd
echo "$(date -u +%FT%TZ) bench_meas $W: $(grep -c BENCHRES $W/run.log) BENCHRES, latmin $(grep -o 'latmin=[0-9]*' $W/run.log | sort | uniq -c | tr '\n' ' ')" >> $WD/chain.log
