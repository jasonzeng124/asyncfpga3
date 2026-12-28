#!/bin/bash
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh brl_s4 branchloop_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/branchloop/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/branchloop/vec.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh horner_s2 horner_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/horner/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/horner/vec.exp
echo CHAIN-C-DONE $(date -u +%FT%TZ)
