#!/bin/bash
# d5.sh: a fresh full vvp judge of d5 META 0 (edge_task.sh judge(), as d6.sh), once d6.sh made the d5 rung
set -u
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
export TC=$SHARED/research_tc/npnr_a18
unset PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST NEXTPNR_ASYNC_GRAPH GATE_MEMEXP
R=$SHARED/helpers/gen_x7/wt; X=/tmp/bot/runs/gen_x7; K=fold64
log() { echo "$(date -u +%FT%TZ) $*" >> $X/d6.log; }
until grep -q "gen held d6 META 0" $X/d6.log 2>/dev/null; do sleep 20; done
grep -q 'fasm 4e973b3a' $X/h/d5/md5.txt || { log "d5 fasm is not 4e973b3a: no d5 vvp"; exit 1; }
cd $R; W=$X/vvp/d5_m0; mkdir -p $W; log "vvp d5 META 0 start"
( LD_PRELOAD=/usr/libexec/coreutils/libstdbuf.so _STDBUF_O=L GATE_PLUSARGS= GATE_TBATCH=62784 research/tools/margin/margin_gate.sh $X/h/d5 $K $R/kernels/fold64/vec.hex $X/exp.txt $W/meas meas < /dev/null 2>&1 | tail -1 ) > $W/verdict.txt
grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' $W/meas/env/run.log > $W/benchres_edge.txt
{ grep -E '^(BENCHRES|MEMPORT|RUNT)' $W/meas/env/run.log; echo "RAMB18 lines: $(grep -c '^RAMB18' $W/meas/env/run.log)"; } > $W/benchres.txt
log "vvp d5 META 0 done: $(head -1 $W/verdict.txt); benchres $(md5sum < $W/benchres.txt | cut -c1-8) vs farm (HEAD gen) $(md5sum < $X/farm13/g/d5_m0/benchres.txt | cut -c1-8)"
