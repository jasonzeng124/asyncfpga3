#!/bin/bash
# run.sh -- the IR differentials of v2's newly rewritten kernels, as run (exitwide helper 2026-12-22). In a scratch tree with
# HEAD's bdc + kernels + v2/fe_exitmerge_v2.patch, dynamatic linked: per kernel K and tag (arm = FE_EXITMERGE=1; base =
# unset; negexit / negnexti / negpol = FE_EXITMERGE_NEG), bdc/frontend.sh's comp/clang.opt.ll is ir/K_TAG.ll. Each is
# compiled with Dynamatic's clang (main renamed) at -O0 / -O1 / -O2 and linked with the kernel's C compiled as K_ref
# (-O1 -fwrapv, a stub Integration.h with CALL_KERNEL empty) and a driver; expected values come from the C only.
#   prime: drv_prime.c (every n < 2^20, 2M random, prime squares +- 2 / 4, adjacent-prime products, the wrap region
#     [65535^2, 2^32) where the C's i * i wraps; argument 1: also 4294967291) -> out_prime.txt.
#   expint: cand_expint.py -> ubf_expint.c (gcc -O0 -fsanitize=undefined -fno-sanitize-recover=all, one fork per input)
#     -> def_expint.txt (the inputs the C is UB-free on) -> drv_expint.c -> out_expint.txt; cnt_expint.c counts the
#     mutants' agreements on the x > 1 leg; lst_expint.c lists that leg's inputs (leg_expint.txt).
#   scratch kernels src/t_w* (latches the widening takes: mul, an LCG update, shifts / xor / or, select / sext / trunc /
#     ashr, and t_wovf's `mul nsw` that overflows on the trip that breaks): run_scratch.sh (with
#     research/data/exitmerge/irdiff/mkdrv.py) -> out_scratch.txt; frontend with FE_UNROLL_MEMOK_FALLBACK=1 (4d leaves the
#     loop rolled, as v1's irdiff "rolled" tag).
CL=${CL:-dynamatic/build/llvm-project/bin/clang}; KD=${KD:-kernels}; mkdir -p bin stub/dynamatic
echo '#define CALL_KERNEL(...)' > stub/dynamatic/Integration.h
$CL -O1 -fwrapv -w -I stub -I $KD/prime -Dprime=prime_ref -Ddivides=divides_ref -Deven=even_ref -Dmain=ref_main_unused -c $KD/prime/prime.c -o bin/prime_ref.o
$CL -O1 -fwrapv -w -I stub -I $KD/expint -Dexpint=expint_ref -Dfoo=foo_ref -Dmain=ref_main_unused -c $KD/expint/expint.c -o bin/expint_ref.o
gcc -O0 -fsanitize=undefined -fno-sanitize-recover=all -w -I stub -I $KD/expint -Dexpint=expint_ub -Dfoo=foo_ub -Dmain=ub_main_unused -c $KD/expint/expint.c -o bin/expint_ub.o
gcc -O1 -w ubf_expint.c bin/expint_ub.o -fsanitize=undefined -o bin/ubf_expint
python3 cand_expint.py | bin/ubf_expint > def_expint.txt
for k in prime expint; do for t in arm base negexit negpol; do sed 's/@main(/@ir_main_unused(/' ir/${k}_$t.ll > bin/${k}_$t.x.ll
  for O in O0 O1 O2; do $CL -$O -w -c bin/${k}_$t.x.ll -o bin/${k}_${t}_$O.o
    $CL -O1 $([ $k = expint ] && echo -fwrapv) -w drv_$k.c bin/${k}_ref.o bin/${k}_${t}_$O.o -o bin/drv_${k}_${t}_$O; done; done; done
for tO in arm_O1 arm_O0 arm_O2 base_O1 negexit_O1 negpol_O1; do echo "[$tO] $(bin/drv_prime_$tO 0 | tr '\n' '|')"; done > out_prime.txt
for tO in arm_O1 arm_O0 arm_O2 base_O1 negexit_O1 negpol_O1; do echo "[$tO] $(bin/drv_expint_$tO < def_expint.txt | tr '\n' '|')"; done > out_expint.txt
