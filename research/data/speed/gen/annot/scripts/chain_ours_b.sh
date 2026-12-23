#!/bin/bash
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh tm12_d1 test_memory_12_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/research/data/suite/vec/test_memory_12.hex /tmp/bot/tmp/gen_annot/void.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh gather_s4 gather_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/gather/vec.hex /tmp/bot/tmp/gen_annot/void.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh lfsr_s2 lfsrfind_bench_gen /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/lfsrfind/vec.hex /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt/kernels/lfsrfind/vec.exp
echo CHAIN-B-DONE $(date -u +%FT%TZ)
