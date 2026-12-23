#!/usr/bin/env bash
# nc.sh -- negative controls on lfsr_s1 (needs lfsr_s1/vvp, lfsr_s1/gen done with the current generator):
#   nc_p1:  the generator's run with ICBUF ic_011138's D (-> w11138, LUT c_002077 pin A5, a slack-0 arc into the marker
#           stage's handshake node) +1 ps (perturb.py on delays.bin; same binary)
#   nc_drop: the gen dump.vcd without one value line (the 100th change of the marker net n2344)
set -uo pipefail
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; R=/tmp/bot/runs/gen_vcd; GEN=$WT/research/data/speed/gen; G=$WT/cells/gls
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd
n=lfsr_s1; HW=$R/routes/$n; D=lfsrfind_bench_gen; KV=$HW/lfsrfind_kernel_bench.v; VEC=$WT/kernels/lfsrfind/vec.hex
for c in nc_p1 nc_drop; do rm -rf $R/$n/$c; mkdir -p $R/$n/$c; (cd $R/$n/gen && tar cf - --exclude=dump.vcd --exclude=eventgraph --exclude=whole.log .) | (cd $R/$n/$c && tar xf -); done
# nc_p1
cd $R/$n/nc_p1
python3 $G/ps/gsplit.py $R/$n/nc_p1 $HW/${D}_routed.json netlist_split.v keep.v > gsplit.nc.log 2>&1
XMR=$(grep -o 'tb_ps\.dut\.[A-Za-z0-9_]*' keep.v 2>/dev/null | sed 's/^tb_ps\.dut\.//' | tr '\n' ' ')
GENSIM_VCD=1 GENSIM_VCD_XMR=$XMR python3 -I $GEN/gen_sim.py code netlist_split.v gs > gs.log 2>&1
grep hash gs.log; grep hash gensim.gen.log
python3 $GEN/perturb.py netlist_split.v gs/delays.bin dp.bin w11138 1 | tee perturb.txt
cmp -l gs/delays.bin dp.bin | wc -l
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v $(cat gensim.bin) -d dp.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 \
  +VECFILE=$VEC +TBATCH=1200000 +TEND=2000000000 -vcd dump.vcd > run.log 2> gensim.err
rm -rf gs netlist_split.v dp.bin
cmp -s run.log $R/$n/vvp/run.log && echo "nc_p1 run.log IDENTICAL to vvp's" || echo "nc_p1 run.log DIFFERENT from vvp's"
python3 $GEN/vcd/vcd_cmp.py $R/$n/vvp/dump.vcd dump.vcd 5 | tee vcd_cmp.txt
# nc_drop
python3 $R/drop_line.py $R/$n/gen/dump.vcd $R/$n/nc_drop/dump.vcd n2344 100 | tee $R/$n/nc_drop/drop.txt
python3 $GEN/vcd/vcd_cmp.py $R/$n/vvp/dump.vcd $R/$n/nc_drop/dump.vcd 5 | tee $R/$n/nc_drop/vcd_cmp.txt
# the readers on both
for c in nc_p1 nc_drop; do
  $R/cons.sh $n $HW $D $KV $c
  echo "readers $c vs vvp:"
  for f in $(cd $R/$n/cons_vvp && find . -type f ! -name ran.tsv | sort); do
    cmp -s $R/$n/cons_vvp/$f $R/$n/cons_$c/$f && r=IDENTICAL || r=DIFFERENT; printf '  %-28s %s\n' $f $r
  done
done
