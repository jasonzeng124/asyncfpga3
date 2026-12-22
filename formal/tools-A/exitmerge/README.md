# formal/tools-A/exitmerge: differential and RTL checks of research's step 4h (bdc/fe_exitmerge.py), formal A107

Untrusted tools (the Lean is formal/lean/Formal/Rewrite/ExitMerge.lean). Each script's header says what it does.
- gen.py SEED [MODE]: a random UB-free C kernel with early-exit counted loops (mode a: arrays, for the IR differential;
  mode c: the same kernel with each overflow guard counted; mode s: a scalar kernel for bdc + RTL).
- one.sh / run.sh: one kernel / a seed range through frontend.sh's steps 1-4, 4d, 4e, then 4h ($EXITMERGE); five
  native builds (C -O0, 4h input -O0 / -O2, 4h output -O0 / -O2) on harness.c's inputs; COUNT=1 adds the number of
  calls that break where the moved add overflows. DYN selects the Dynamatic build (a local mirror was used: /home was
  NFS and stalled). TMO: per-run timeout (s).
- mutants.sh: the same with fe_exitmerge.py made wrong (exit, nexti: research's; pol: exit constant inverted; andp: the
  select as LLVM's and / or, an observation, not a must-fail control).
- rtl1.sh: one scalar kernel through a research worktree's frontend.sh (FE_EXITMERGE=1) and bdc/simcheck.py --c-oracle
  on adv.hex (A106's 32 extreme-word vectors).
Commands of the A107 runs (research worktree /tmp/rs at bdd026d7a3 + fe_exitmerge.patch, dynamatic -> the mirror):
  COUNT=1 DYN=/tmp/dynlocal EXITMERGE=/tmp/rs/bdc/fe_exitmerge.py ./run.sh 1 12000 1000 out/main_s1-12000_T1000.out 12
  DYN=/tmp/dynlocal ./mutants.sh 1 3000 300 out 12      (pol: MUTS=pol TMO=10 ... 1 1000)
  FE_UNROLL_N=1 ./rtl1.sh /tmp/rs SEED adv.hex   (seeds 1-400; control: FE_EXITMERGE_NEG=exit on the first 40 merged)
