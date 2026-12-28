# gv1: gy7's failure under v1 (A107's fe_exitmerge.py, md5 acdbc645) with a v1-shaped latch (A110)

gv1 is gy7 (`../gy7/`) with the loop test `(i2 & 255) != q` replaced by `i2 < q`. The latch is then v1's shape, add
and icmp only.
- v1, FE_UNROLL_N=1, FE_EXITMERGE=1, in a research worktree at e16fce0a4e with research/data/exitmerge/fe_exitmerge.patch
  (md5 62320410). `exitmerge.txt`: form a, not widened.
- `cf_transformed.mlir` line 26: `cf.cond_br %5, ^bb3(%c-2147483606_i32, %4, %c-2147483438_i32 ...), ^bb3(%6, %4,
  %c-5_i32_0 ...)`. This is gy7's shape.
- RTL (`simcheck_v1.txt`): gy7's wrong values on vectors 0 and 1, then a timeout at vector 2.
- 4h's output (`gv1_after4h_v1.ll`), compiled natively with clang at -O0 and -O2, equals the C oracle on all 32 vectors.
- Fair control (same tree, FE_UNROLL_N=1, no 4h; `simcheck_ctl.txt`): PASS.

So the defect is in the flow, not in v2's widening. A107's answer ("sound: no counterexample") holds for the IR, but
not for the flow.
