#!/bin/bash
# job_vvp.sh -- the vvp arm's draws (base bench_gate.sh + timing wrappers), serial (1 core)
W=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; export PATH=$W/shim:$PATH SHIM_LOG=$W/shim/vvp.log; C=$W/scripts/chk_draw.sh; R=$W/routes
for k in 10101 10102; do $C vvp lfsr lfsrfind_bench_gen $R/lfsr/vec.hex $R/lfsr/exp.txt $k; done
for k in 10201 10202; do $C vvp hor2s horner_bench_gen $R/hor2s/vec.hex $R/hor2s/exp.txt $k; done
$C vvp bs1 binary_search_bench_gen $R/bs1/vec.hex $R/bs1/exp.txt 10101 $R/bs1/memexp.txt
echo DONE > $W/tmp/vvp.done
