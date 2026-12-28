#!/bin/bash
# t5.sh: a net-trace window at the onset of d6 batch 5's event storm (the HANG the 12-14 vvp was killed in), gs_task.sh
# step 6b's way: a FRESH vvp of the window (iverilog + zz_dump2.v, depth-1 nets of tb_ps.dut) vs the generator's -trace
# (HEAD + held, faithful default), cmp_trace.py on every scalar net
set -u
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
R=$SHARED/helpers/gen_x7/wt; X=/tmp/bot/runs/gen_x7; G=$R/cells/gls; PS=$G/ps; SU=$X/wth/research/data/speed/gen/suite
GEN=$X/wth/research/data/speed/gen; E=$X/genv/d6/env; Y=${Y:-$X/t5/w}; mkdir -p $Y
A=${A:-81540000}; B=${B:-81600000}
log() { echo "$(date -u +%FT%TZ) $*" >> $X/d6.log; }
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$R/kernels/fold64/vec.hex +TBATCH=62784"
[ -s $Y/dump.vvp ] || ( cd $E && $R/research/tools/compile_slot.sh iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o $Y/dump.vvp \
    $PS/tb_ps.v netlist_split.v $G/prims.v $PS/ps7_bench.v $SU/zz_dump2.v > $Y/iverilog.log 2>&1 ) || { log "t5[$A,$B] iverilog failed"; exit 1; }
log "t5[$A,$B] window [$A, $B] ps: vvp start"
( cd $Y && /usr/bin/time -f '%e s' -o vvp.time vvp -n dump.vvp $PA +TEND=2000000000 +DUMP_FROM=$A +DUMP_TO=$B > vvp.log 2>&1 )
log "t5[$A,$B] vvp done $(cat $Y/vvp.time): $(tail -1 $Y/vvp.log | cut -c1-80)"
export GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v
( cd $Y && "$(cat $X/gen_held/d6/gensim.bin)" -d $X/gen_held/d6/delays.bin $PA +TEND=$((B / 1000 + 2)) -trace gen.trace -trace-from $A -trace-end $B > gen.log 2> gen.err )
python3 $GEN/cmp_trace.py $Y/dump2.vcd $Y/gen.trace $B > $Y/cmp.txt 2>&1
log "t5[$A,$B] cmp (held gen vs fresh vvp, every scalar net): $(head -1 $Y/cmp.txt | cut -c1-200) -> $(tail -1 $Y/cmp.txt)"
nv=$(grep -c '^BENCHRES' $Y/vvp.log); [ "$(grep '^BENCHRES' $Y/vvp.log)" = "$(grep '^BENCHRES' $X/gen_held/d6_m0/run.log | head -$nv)" ] && log "t5[$A,$B] vvp bench lines in the window ($nv) = the generator's first $nv" || log "t5[$A,$B] vvp bench lines DIFFER"
