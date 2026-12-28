# Frontend fixtures with BDC_FE_UNROLL=2 (2026-11-30)

`bdc/frontend.sh` step 4d (bdc/fe_unroll.py) with `BDC_FE_UNROLL=2`, run with the owner's Dynamatic on the cluster
($HOME/dynamatic) on every suite kernel. Only the 21 kernels whose output changes are here:
xorshift collatz collatz64 ipow gcd isprime countloop sqrtsub nest3 twoloops brhash lfsrfind quadrec horner fold64
varshift nested branchloop iterative_division iterative_sqrt while_loop_3.
The other 41 come out byte-identical to cloud/fixtures/frontend/ (no loop, no loop the unroller takes, a divider the
runtime trip count would need, or a memory loop: unrolled copies + remainder give a port more than bdc's 2 accessors).
Unset, frontend.sh reproduces cloud/fixtures/frontend/ byte for byte.

Checked: RTL (research/tools/suite/rtl_bench.sh, the cells' simulation models, zero wire delay) of each against its C
oracle -- see research/JOURNAL.md 2026-11-30. Used by: the unroll A/B (countloop s1 local; a farm A/B if it pays). A farm
task uses them by copying a kernel's comp/*.mlir over build/frontend/K/comp/ (as research/cluster/requests/exit1.sh did
with frontend_exitcond). These fixtures have no proved-rewrite memo: run them with AUTO_PROVED_RW=0.
