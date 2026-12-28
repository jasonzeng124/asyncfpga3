#!/bin/bash
V=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot/wt; E=/tmp/bot/tmp/gen_annot/void.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh lfsr_s1 lfsrfind_bench_gen $V/kernels/lfsrfind/vec.hex $V/kernels/lfsrfind/vec.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh mul_s1 mul_example_bench_gen $V/research/data/suite/vec/mul_example.hex $E
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh tm12_d1 test_memory_12_bench_gen $V/research/data/suite/vec/test_memory_12.hex $E
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh gather_s4 gather_bench_gen $V/kernels/gather/vec.hex $E
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh lfsr_s2 lfsrfind_bench_gen $V/kernels/lfsrfind/vec.hex $V/kernels/lfsrfind/vec.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh brl_s4 branchloop_bench_gen $V/kernels/branchloop/vec.hex $V/kernels/branchloop/vec.exp
/tmp/bot/tmp/gen_annot/scripts/ours_gate.sh horner_s2 horner_bench_gen $V/kernels/horner/vec.hex $V/kernels/horner/vec.exp
echo CHAIN-DONE $(date -u +%FT%TZ)
