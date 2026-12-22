# gx129 (gen_w.py 129 s): the second kernel with gy7's shape (A110)

Found by scgen.sh's frequency scan, not by the RTL batch. The flow is the same as gy7's: research e16fce0a4e with the
v2 patch, FE_UNROLL_N=1, FE_EXITMERGE=1 (`exitmerge.txt`: form a, "latch widened: add, mul, icmp").

- `cf_transformed.mlir` line 31: `cf.cond_br %6, ^bb3(%c-46297_i32, %4, %c-231485_i32 ...), ^bb3(%7, %4, %c-5_i32_0 ...)`.
  This is one successor twice, with different arguments.
- RTL (`simcheck_arm.txt`, bdc simcheck --c-oracle on adv.hex): FAIL at vector 12 (p = 0x7fffffff, q = 0). It got
  0xfff0a833; the C gives 0xfff330e9.
- 4h's output (`gx129_after4h.ll`, the frontend's clang.opt.ll), compiled natively with clang at -O0 and -O2, equals the
  C oracle's expected values on all 32 vectors.
- Fair control (same tree, FE_UNROLL_N=1, no 4h; `simcheck_ctl.txt`): PASS.
- Why only one vector fails: the loop runs only when p >= 46339^2 = 2147302921. Of the 32 vectors, only vector 12 has
  such a p. On that vector the loop leaves by the break (E1, at i1 = -46297), and the merge reads E2's values, as in
  gy7. The stray token it leaves is never needed again, because the later vectors skip the loop.
