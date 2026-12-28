#!/bin/bash
for a in "gen 10101" "gen 10102" "vvp 10101" "vvp 10102"; do set -- $a; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/chk_draw.sh $1 bs1 binary_search_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/bs1/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/bs1/exp.txt $2 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/bs1/memexp.txt; done
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/bs1/job.done
