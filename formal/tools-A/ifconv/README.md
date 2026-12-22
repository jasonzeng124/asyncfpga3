# formal/tools-A/ifconv -- A106: is research's frontend if-conversion (step 4f, fe_ifconv.py) sound?

Untrusted tools (the Lean is formal/lean/Formal/Rewrite/IfConv.lean). Dynamatic's build: DYN (default
/home/afpga/dynamatic, the binaries bdc/frontend.sh runs). IFCONV: the fe_ifconv.py under test.

- `gen.py SEED [STORE_P [MODE]]`: a random UB-free C kernel (nested if / else, triangles, else-if ladders, shared joins,
  4-5 values per arm, guarded nsw add / sub / mul and shifts by 32-63 on the side not taken, reloads, stores; c[]
  aliases a[] in a third of the calls). MODE r / p alternate by seed parity; MODE s = a scalar suite kernel for rtl1.sh.
- `one.sh SEED T WORK`: steps 1-4 of bdc/frontend.sh verbatim, then step 4f, then five native builds of harness.c (the
  C -O0, step 4's IR -O0 / -O2, 4f's IR -O0 / -O2), T inputs each; OK iff all five agree on every input.
- `run.sh FIRST LAST T OUT [JOBS]`: one.sh over seeds, with a summary line (patterns by kind, mismatches).
  `IFCONV=.../fe_ifconv.py ./run.sh 1 4000 1000 OUT 16`: about 3 minutes on 16 cores.
- `mutants.sh SRC.py OUTDIR`: the negative controls (swap, swapshj, tripol, ldstore, negstore); each must mismatch.
- `rtl1.sh TREE SEED VEC`: a scalar kernel through TREE's frontend.sh (a research worktree with ifconv.patch applied and
  dynamatic -> the build), then bdc/simcheck.py --c-oracle on VEC (out/adv.hex: extreme words) with a 400 us bound.
- out/: main_s1-4000_T1000.out (lines cut at 160 characters), mut_*_s1-1000_T300.out, rtl_*.lines.
