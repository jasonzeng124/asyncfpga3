#!/bin/bash
for a in "gen 10102" "vvp 10101" "vvp 10102"; do set -- $a; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/chk_draw.sh $1 lfsr lfsrfind_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/lfsr/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/lfsr/exp.txt $2; done
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/lfsr/job.done
