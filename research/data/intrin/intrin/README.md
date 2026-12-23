# intrin: integer intrinsics in the frontend (bdc/frontend.sh step 4i; helper intrin, 2026-12-22): prepared, NOT applied

intrin.patch (adds bdc/fe_intrin.py, bdc/test_fe_intrin.py and bdc/frontend.sh step 4i, before 4f / 4d / 4e; no knob;
FE_INTRIN_NEG=<intrinsic> is the negative control) applies at HEAD d8b4c087c4. The owner's 2026-12-22 02:05 UTC note: the
refusals "are now a gap in the flow to close where the fix is general".

## What refuses, exactly (probe_translate.txt; survey.sh over every kernel)
translate-llvm-to-std's "Not implemented llvm intrinsic function handling!" is its message for ANY call it cannot import,
two different gaps:
- **integer intrinsics** step 4's instcombine / loop-idiom make out of C idioms. Imported: smin / smax / umin / umax (as
  arith.minsi / ...), fshl / fshr (as 2N-bit shifts, the amount NOT reduced modulo N: wrong for a variable amount >= N).
  Aborts: abs, ctpop, ctlz, cttz, bswap, bitreverse, u/s add / sub .sat.
- **calls of functions without a body**: external_integration's port_A / port_B (Dynamatic's external-module test), libm's
  sqrt / cos (correlation_float, dct). NOT an intrinsic; step 4i does not touch them (see the end).

Survey (survey.sh: every `K/K.c` under kernels/ and dynamatic/integration-test/, 165 kernels, each in the four forms the
flow builds, x2 / u4 (FE_UNROLL_N=4) / p8 (FE_PRED_K=8) / u8 (FE_UNROLL_N=8), at HEAD; identity.txt section 1):
- llvm.* calls in a kernel's own function at step 4: **complexdiv** (llvm.abs.i32 x2, from `abs()`), **modul64**
  (llvm.fshl.i64 x1, from `(x << 1) | (y >> 63)`), lu (llvm.fabs.f32 x2: a float kernel, not in the flow). Nothing else:
  no min / max, no ctpop / ctlz (LLVM forms those only with a target that has them; step 3 strips the triple).
- llvm.memcpy only in main (admm, jacobi_1d_imper, lu): dropped with main, translate-llvm-to-std reads only the kernel.
- Fails translate-llvm-to-std at HEAD: complexdiv (abs), external_integration, correlation_float, dct (calls without a
  body). modul64 builds, but with 6 i128 channels and rolled: step 4d refuses "a new intrinsic call" (the copy of fshl).
- So the flow kernels step 4i changes are **complexdiv and modul64, in every form; nothing else** (identity below).

## Refused -> compiling, and what stays refused (owner 23:16 item 3; survey, 165 kernels x 4 forms)
| kernel | HEAD | with step 4i |
|---|---|---|
| complexdiv | REFUSED in every form: translate-llvm-to-std aborts on llvm.abs.i32 (x2) | **compiles** in x2 / u4 / p8 / u8 (all four give one handshake: 4d keeps it rolled, "a new divider"; 4e has no data-dependent loop); no lsq; bdc emits |
| modul64 | compiles, but **4d refuses to unroll it** ("a new intrinsic call": the copy of llvm.fshl.i64) and translate-llvm-to-std makes the fshl 6 i128 channels | **unrolled** x2 (x4 in u4, x8 in u8); no i128 (i64 shl / lshr / or); p8 = x2 |
| external_integration | REFUSED (port_A / port_B: functions without a body) | still REFUSED: not an intrinsic (below) |
| correlation_float, dct (not flow kernels) | REFUSED (libm sqrt / sqrtf, cos: no body) | still REFUSED: float library calls, no body |
| lu (not a flow kernel) | compiles; 4d refuses to unroll ("a new intrinsic call": llvm.fabs.f32) | unchanged: a float intrinsic, not rewritten |
| every other kernel | as HEAD | byte-identical to HEAD in every form (identity.txt) |
The u8 form fails at HEAD and with 4i alike for float_basic and threshold (900 s timeout in dynamatic-opt) and get_tanh
(handshake transformations): unrelated to intrinsics, identical on both sides.

## The fix (bdc/fe_intrin.py's docstring states every form exactly)
Step 4i rewrites each scalar call of abs, fshl, fshr, ctpop, ctlz, cttz, bswap, bitreverse, uadd / usub / sadd / ssub.sat
in the KERNEL function into plain integer add / sub / and / or / xor / shift (amounts below N) / icmp / select, no
poison flags; the last instruction keeps the call's name. Poison: abs's is_int_min_poison and ctlz / cttz's
is_zero_poison are ignored (abs(INT_MIN) = INT_MIN, ctlz(0) = N: refinements). fshl / fshr take the amount modulo N
(variable amounts: `& (N-1)` and a split shift `(b >> 1) >> (t ^ (N-1))`, so no shift reaches N). Left as they are:
min / max (imported), vectors, other widths, memory / float intrinsics, calls without a body (named on the printed line).
A listed intrinsic on a line of another shape stops the step. Nothing to rewrite: the file comes out byte for byte.
Preventing the forms instead is not available: LLVM 18's instcombine has no switch for abs / fshl, and they are its
canonical forms. Expanding after step 4 is general (any kernel, any of the listed intrinsics).

## Evidence
- **Byte identity** (identity.txt; analyze.py on survey/base vs survey/new, 165 kernels x 4 forms): every comp/ file of
  every (form, kernel) step 4i did not rewrite is byte-identical to HEAD's: **652 / 660 runs identical, BYTE-IDENTITY
  PASS**; the 8 that differ are complexdiv and modul64 in the 4 forms. Masked: 173 runs whose clang.opt.ll differs only in
  its first line, `; ModuleID = '<TMPDIR>/fe_unroll_<random>/marked.ll'` (step 4d's tempfile name, which differs between
  two runs of HEAD itself; clang.opt.dep.ll and every MLIR are byte-identical). Committed fixtures vs the patched
  frontend: cloud/fixtures/frontend 654 / 666 files (the 12: sum3, test_memory_12, which HEAD's own frontend no longer
  reproduces either: fixture drift), _u4 12 / 12, _p8 9 / 9; validation fixtures x2 197 / 206 (the 9: modul64, step 4i's
  change), _u4 6 / 6, _p8 2 / 2, _u8 6 / 6.
- **Native differential per intrinsic** (diff_intrin.py, diff_intrin.txt): 131 cases (12 intrinsics x widths 8 / 16 / 32 /
  64 x both poison flags or 9 constant amounts incl. 0, N, 2N+3, -1), LLVM's own lowering of the call vs step 4i's
  output, both clang -O0: exhaustive for 1-operand i8 / i16 and 2-operand i8, else ~110 edge values (crossed for 2
  operands; shift amounts 0..3N-1) and 200000 random: **DIFF PASS 131 / 131**. Negative controls (diff_intrin_neg.txt):
  FE_INTRIN_NEG=F fails F's cases for all 12 F; the cases still passing are the ones where the wrong form equals the
  right one (amount = 0 mod N, i8 ctpop's absent mask, ctlz / cttz(0) excluded as poison).
- **Native differential per kernel** (diff_kernel.py, diff_kernel.txt; REF = HEAD's step-4 IR): modul64 0 / 382140
  inputs differ, complexdiv 0 / 400000 elements, both for step 4i alone and for the whole patched IR pipeline (4i, 4f,
  4d (modul64 unrolled x2), 4e, 4c). Controls: FE_INTRIN_NEG=fshl 378406 / 382140 differ; FE_INTRIN_NEG=abs 213702 /
  400000 differ. (A first abs control, ones' complement, moved only 5 / 1000 elements of the bench vectors: replaced.)
- **RTL, zero delay, expected values from the C** (rtl/):
  - modul64 x2: `bdc/simcheck.py --c-oracle` on kernels/modul64/vec.hex (13 calls, the port's): **PASS 13 / 13**; built
    with FE_INTRIN_NEG=fshl: **FAIL 8 / 13**. u4 (unrolled x4): **PASS 13 / 13**. p8 = x2's handshake; u8 (x8) not
    simchecked.
  - complexdiv x2: frontend rc 0 (no lsq), bdc emits; rtl_bench.sh (GATE_NRUNS=1) on vec/complexdiv.hex (2 calls of 1000
    elements; ties and near-ties of |b_r|, |b_i| in every sign; oracle_mem.sh with ORACLE_UBCHECK=1 clean; 4 of the 4000
    c_i / c_r words are 0): **call 0 PASS** by the gate's criteria (completed, mism_st bits 0 / 2 clear, all 6 arrays = the
    C's, 1000 elements, kernel 14039 FCLK cycles); **call 1 NOT RUN**: the bench was stopped at the wrap-up after 2 h
    (rtl/complexdiv_rtl_bench.txt). No RTL negative control for complexdiv (its native one is above).
  - rotv (kern/rotv: a rotate by a variable amount, a test kernel only): HEAD's frontend gives fshl.i32 imported with the
    amount unreduced: **simcheck FAIL 14 / 14**; with step 4i **PASS 14 / 14**. No committed kernel has a variable fshl,
    so this miscompile was latent.
- **bdc tests**: `python3 -m pytest bdc/` 126 passed, 1 skipped (frontend.sh with step 4i, before test_fe_intrin.py was
  added); bdc/test_fe_intrin.py (byte identity, left forms, the abs / fshl text, the loud refusal, step order, the
  native differential and its negative control on abs / fshl / ctpop / usub.sat): 8 passed on the final code.

## external_integration (not fixed: it is not an intrinsic)
Its kernel calls port_A(c) and port_B(d), functions with no body that stand for external hardware (Dynamatic's test of
its external-module interface); their results are unused but the calls are its outputs, so dropping them would change
what it computes. Handling it needs a kernel interface bdc does not have: per external function, an output channel for
the arguments and an input channel for the result (the bench and gen_bench.py too), and translate-llvm-to-std would still
have to be kept from seeing the call (a frontend rewrite into extra arguments / results, or a cf-level import).
Dynamatic's own flow refuses it the same way here. Step 4i only names such calls ("@port_A (no body)").

## Dynamatic's side (plan, not done)
Dynamatic's columns are built from OUR frontend's handshake (research/tools/dynsame/front_same.sh through
research/data/validation/vstage.sh: "Dynamatic built from the SAME input as ours"), so with step 4i both sides see the
same rewritten IR. Needed: (1) regenerate the validation fixtures of complexdiv (new) and modul64 (changed: unrolled,
no i128) in each form with genfx.sh on a HEAD that has the patch; (2) vstage.sh x2 (and the forms that differ) for those
two, which re-runs front_same.sh (buffering, hw lowering, export, dyn_vsim against the C estimator) and rewrites the
manifests; complexdiv needs a vector file in Dynamatic's layout (vec/complexdiv.hex; its 6 x 1000-word memories must
be checked against dyn_vsim / dynamatic_est's limits first); (3) rebuild Dynamatic's modul64 rows (val_dyn tasks) from the
new fixture: its current rows are on the old (rolled, i128) input, so keeping them would compare different inputs.
Dynamatic's own frontend (its C -> handshake) still refuses complexdiv; no column uses it.

## What is NOT shown
No route, no GLS, no timing, no speed number: modul64's new form (unrolled, i64) is expected to change its row, not
measured. complexdiv: one RTL call of two, no RTL negative control. modul64 u8: frontend-built only. The intrinsics
other than abs and fshl are checked natively only (no kernel has them). The differentials take clang's x86 lowering
of each intrinsic as LLVM's semantics.
