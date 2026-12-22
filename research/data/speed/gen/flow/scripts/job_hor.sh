#!/bin/bash
for a in "gen 10201" "gen 10202" "vvp 10201" "vvp 10202"; do set -- $a; /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/scripts/chk_draw.sh $1 hor2s horner_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/hor2s/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/hor2s/exp.txt $2; done
echo DONE > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_flow/routes/hor2s/job.done
