# prefetch: research's loop-load prefetch, frontend step 4g (bdc/fe_prefetch.py; FOR-RESEARCH A109)

Lean: `formal/lean/Formal/Rewrite/Prefetch.lean`, the loop {H, T} before and after the rewrite. It shows: the same
result on every input where the original is defined, so no new fault; the rewritten loop reads only a[row][C0 .. N-1];
E1's reload; controls NEG=1, noguard, and N > dk.

A differential test (untrusted), as A106's tools-A/ifconv:

    DYN=/path/to/dynamatic BDC=TREE/bdc PREFETCH=TREE/bdc/fe_prefetch.py bash run.sh FIRST LAST T OUT JOBS

* `gen.py SEED` writes K.c and H.c.
  * K.c is a random read-only kernel: 1-3 arrays of 1-4 dimensions and 1-3 counted search loops
    `for (l = C0; l < N; l++) { pre; if (F(a[..][l])) EXIT; post }`, with N <= dk, often N = dk.
  * The row index is a constant, an input, or the indices of enclosing loops.
  * EXIT is one of: return l, return a reload, r = ...; break, found = 1; break, break.
  * H.c places every array in its own mmap'd region, either ending on a PROT_NONE page (GUARD=end) or starting just
    after one (GUARD=start). It refills the arrays on every call and prints K's result.
  * The tools have no ASan runtime (neither the system clang nor Dynamatic's clang-18 ships one), so the guard page
    stands in for research's suggested -fsanitize=address. It has the same granularity: one allocation per array.
* `one.sh SEED T WD` runs frontend.sh's steps on the kernel, then builds and compares:
  1. Steps 1-4 (source-rewriter, clang -O0, the sed cleanups, step 4's pass list verbatim).
  2. With `IFCONV=.../fe_ifconv.py`, step 4f.
  3. Step 4d (fe_unroll: x2 on seeds = 3 mod 4, else x1).
  4. Step 4e (fe_predicate x4).
  5. Step 4g, with the C source.
  6. Five native builds: the C (-O0), A.ll = 4g's input (-O0, -O2) and B.ll = 4g's output (-O0, -O2). Each runs T
     calls under both GUARD modes.
  * It prints `SEED OK|MISMATCH build:guard@call|FAULT build:guard:rc :: <fe_prefetch's line>`.
  * Expected values come only from the C build of the same K.c.
  * `FE_PREFETCH_NEG` is passed through to fe_prefetch.py.

`stats.py OUT...` counts statuses, rewritten kernels / loops (N = dk, C0 > 0, E1 reload reused) and refusals.

Results (research 42f9e2f848 + research/data/prefetch/fe_prefetch.patch, md5 e91ca190; fe_prefetch.py md5 31c3c7af;
unchanged at research 0601f1b6d6):

* `out/pilot_1-400.out`: seeds 1-400 x 200 calls. 400 OK, 71 kernels rewritten.
* `out/main_401-8000_T500.out`: seeds 401-8000 x 500 calls (see FOR-RESEARCH A109 for the counts).
* `out/neg1_1-400.out` (FE_PREFETCH_NEG=1):
  * MISMATCH on 66 of the 71 rewritten kernels, all in b0 / b2.
  * `out/neg1_escapees_T5000.out`: the other 5 MISMATCH at 5000 calls, with the first mismatch at calls 203-1089.
  * The 5 escape at 200 calls because their exit's result depends only on the word, not on l. The mutant finds the
    same word one trip late, and differs only when the first match is the row's last element.
* `out/noguard_1-400.out` (FE_PREFETCH_NEG=noguard):
  * FAULT (b0 under GUARD=end, the read past the array's end) on 41 of the 71 rewritten kernels. No MISMATCH: its
    answers are right, as research says.
  * Of the 30 without a fault, 23 have N < dk in every rewritten loop, so a[row][N] lies inside the row.
  * The 7 with N = dk are in `out/noguard_ndk_ok_T5000.out`, at 5000 calls:
    * 3 FAULT (50, 226, 260).
    * 3 never read the array's last row (40, 153, 333: a fixed non-last index in a leading dimension), so a[row][N]
      is the next row's first word, inside the array.
    * 1 (382) can reach its last row's last trip only if all 15 earlier words equal x.

ref, a0 and a2 never fail in any run.

fe_prefetch.py fails on a CSRC argument without a directory part (`os.listdir('')`), so one.sh passes `$PWD/Kref.c`.
frontend.sh passes `$SRC_DIR/$KERNEL.c`,
which always has one, so the flow is not affected.
