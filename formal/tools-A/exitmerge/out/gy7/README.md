# gy7: step 4h's exit block X, folded by --canonicalize, miscompiled by lower-cf-to-handshake (A110)

The flow is research's frontend.sh at e16fce0a4e with fe_exitmerge_v2.patch (md5 54d8d835, fe_exitmerge.py md5
cb0e9f8f), FE_UNROLL_N=1, FE_EXITMERGE=1, and Dynamatic's own binaries. The result is wrong values on bdc's zero-delay
RTL, then a hang. Step 4h's output IR is right. The control (same flow, no 4h) passes.

## The kernel
- gx7 (gen_w.py 7 s) failed in the RTL batch. gy7 is gx7's loop 2 alone, with the same failure.
- The loop: `for (i2 = INT_MIN; (i2 & 255) != q; i2 += 2)`, with `r = i2; break` when
  `i2 >= 2147483646 || (unsigned)(i2 - INT_MIN) > 40u || i2 == x`.
- Step 4h (`exitmerge.txt`) takes it in form a: "exits bdcm.7 / .loopexit (exit block X: dispatch on the break test);
  latch widened: add, and, icmp".

## What each stage does
1. **Step 4h's output** (`gy7_after4h.ll`) is correct. Compiled natively with clang at -O0 and -O2, it returns the C's
   value (gcc -O1 -fwrapv) on all 32 vectors of adv.hex (`native_ir_check.txt`).
2. **Dynamatic's `--canonicalize` folds E1 away.** On its only path, i2 is INT_MIN + 42, so LLVM made E1's live-outs
   constants, and E1 (bdcm.7) only branches to E2's successor. canonicalize folds it into the edge. The exit block X
   (`cf_transformed.mlir` line 29) becomes:

       cf.cond_br %5, ^bb3(%c-2147483606_i32, %4, %c-2147483438_i32), ^bb3(%6, %4, %c-5_i32_0)

   This is ONE cond_br whose two successors are the same block, with different block arguments.
3. **lower-cf-to-handshake wires bb3's muxes wrongly** (`handshake_transformed.mlir`).
   - bb3's control_merge2 takes `[bb0, %falseResult_33, %trueResult_32]`: input 1 is the false edge and input 2 is the
     true edge.
   - Values that are the same on both edges (the argument `%4`, and the live-in `p`) are wired correctly:
     `mux4 [%7, %falseResult_27, %trueResult_26]`, `mux6 [%trueResult_4, %falseResult_31, %trueResult_30]`.
   - Arguments that differ are not. Each is wired from the TRUE outputs on both sides, and the false outputs are sunk:
     - `mux3 [%trueResult, %trueResult_24, %trueResult_34]`. trueResult_24 is the true edge's constant. trueResult_34
       is the false edge's `%6`, read from cond_br20's true output. `%falseResult_25` and `%falseResult_35` go to
       sinks.
     - `mux5 [%9, %trueResult_28, %51]`, where `%51` is the extsi of cond_br21's true output (the false edge's -5).
   - **On the true edge (the break, E1)**, the mux reads input 2. That gives the FALSE edge's value, E2's, and leaves
     the true edge's constant behind as a stray token.
   - **On the false edge**, the mux waits for a true-side token, which never comes on that call.
4. **RTL** (`simcheck_arm.txt`, rerun in `rtl_rerun.txt`; bdc simcheck --c-oracle on adv.hex):
   - vector 0: got 0x800003b8, expected 0x36d.
   - vector 1: got 0x7ffffe00, expected 0xfffffed7.
   - vector 2: timeout, with p_end 3 seen against out0 2.
   - A model match puts the exit on the right trip (22), with E2's values.
   - The same failure occurs with BDC_OP_FUSION=0, with BDC_SHIFT_MASK=1, with the flow env, and with auto.py and
     BDC_AUTO=1.
5. **The control** (`ctl_handshake_transformed.mlir`: same tree, FE_UNROLL_N=1, no 4h) passes on all 32 vectors
   (`rtl_rerun.txt`).

## Whose bug it is
- It is Dynamatic's lower-cf-to-handshake. It does not handle a block that is reached twice from one cond_br with
  different block arguments.
- LLVM IR cannot express that: a phi gives one value per predecessor block. MLIR's cf can, and canonicalize creates it.
- Step 4h makes it reachable. Form a's X is a cond_br to E1 and E2, and when E1 (or E2) is a passthrough into the
  other's block, canonicalize folds it into exactly this shape.
- Research's 125 kernels never produce it: base, v1 and v2 all give 0 (`../samecond_125.txt`).

## Reproduce
In a research worktree with the v2 patch and `dynamatic ->` a Dynamatic build:

    mkdir -p kernels/gy7 && cp gy7.c gy7.h kernels/gy7/
    FE_UNROLL_N=1 FE_EXITMERGE=1 bash bdc/frontend.sh gy7
    python3 bdc/simcheck.py build/frontend/gy7/comp/handshake_transformed.mlir --c-oracle --vecfile adv.hex --timeout-us 400

`../../samecond.sh TREE em gy7` prints the folded cond_br.
