#!/bin/bash
# job_gen.sh -- the switched arm's draws (newest generator), serial (1 core)
W=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; export PATH=$W/shim:$PATH SHIM_LOG=$W/shim/gen.log; C=$W/scripts/chk_draw.sh; R=$W/routes
for k in 10101 10102; do $C gen lfsr lfsrfind_bench_gen $R/lfsr/vec.hex $R/lfsr/exp.txt $k; done
for k in 10201 10202; do $C gen hor2s horner_bench_gen $R/hor2s/vec.hex $R/hor2s/exp.txt $k; done
for k in 10101 10102; do $C gen bs1 binary_search_bench_gen $R/bs1/vec.hex $R/bs1/exp.txt $k $R/bs1/memexp.txt; done
echo DONE > $W/tmp/gen.done
