# tree: a memory port for any number of accessors (PROGRAM, owner 2026-12-06 03:50 UTC)

"Surely you can just chain arbiters." N-way mutual exclusion is a tree of two-input bd_arbiters (N - 1 cells). This
directory holds the step that builds it and checks it at RTL. The routed GLS is the farm request tree_cov, below.

## What changed (bdc/mem.py `_emit_port_arb_tree`, bdc/emit.py `_resolve_mem_accessors`; no knob)

- **The port.** A controller with N >= 3 accessors gets `bdc_memport_arb[_host]_AW_DW_N`: a balanced binary tree of
  N - 1 bd_arbiters over one RAM gang.
  - A child arbiter's R0 / A0 are its parent's r / A, so a subtree is a four-phase channel like a slot.
  - A granted access holds every arbiter on its path until its claim has returned to zero. The station's `done` drops
    the claim on the RAM's answer, as on the two-slot port.
  - Every request takes its arbiters leaf to root, in one order, so the tree cannot deadlock. Each arbiter's q freezes
    while its A0 is high (bd_arb.v).
  - A slot's payload select (`tsel`) is the AND of the grants on its path. The selects are exclusive because each
    arbiter's grants are; a simulation check reports two selects high at once.
  - The host slot stands outside the tree, through _host_split, as on the two-slot host port.
- **Order.** The tree gives exclusivity, not order. Each BLOCK's accessors on the controller are chained in program
  order with the two links the two-station port already uses:
  - a load's z forked to its consumer and the next token;
  - a store's completion forked to the next token and its block's join, which is ss_fork's fork; a store before a
    load (pivot) is the same fork.

  A station acknowledges its operands, the token included, only at its own `hold`, which waits for its z_ack. So
  the first station of a chain takes its next operands only after the whole chain has landed: the order is program
  order at every distance.
  - Accessors of different blocks are not chained, because a token across blocks pairs executions that need not
    alternate (binary_search's deadlock).
  - `_check_deps_on_chain` refuses a deps list between accessors of two blocks of a tree controller.
- **Checking the order.** Each chain gets an order monitor in the emitted kernel (simulation only): at every RAM edge,
  a chain slot must be the chain's next one, cyclically. A violation prints `FAIL bdc tree chain`.
- **The negative control.** `BDC_TREE_NEG=nochain` builds the tree with no tokens. The monitor stays.
- **Byte-identity.** On all 112 fixtures, against HEAD's bdc, plain and as the flow emits (emitident_plain.txt), all
  65 that emitted before are identical. Four that were refused now emit:
  - test_memory_10, test_memory_12, test_memory_18: suite fixtures, MC with no deps; their only blocker was a
    controller with 3 or 4 accessors;
  - image_resize_x2.

  Under BDC_MEM_BANK=1, a four-accessor controller it cannot bank now takes the tree instead of being refused.

## Coverage of the 14 LSQ-only tests refused for `mc:>2` (force-mc fixtures, research/tools/suite/dyn_forcemc.sh)

**5 emit:**

| kernel | the tree controller (program order, block, deps) |
|---|---|
| matrix_power | L L S, one block; store5 -> load2 / load4 |
| test_memory_5 | L L S, one block; store2 -> load0 / load1 |
| test_memory_6 | L L S S, one block |
| triangular | L L S, one block; store3 -> load2 |
| pivot | S L L, one block; store0 -> load1 |

**9 still refuse, each for a named reason:**
- **deps across blocks (7):** cnn, gemver, insertion_sort, polyn_mult, test_memory_7, test_memory_8, test_memory_11.
  The chain is per block, and bdc lowers no LSQ.
- **jacobi_1d_imper:** its other controller, a two-accessor store-then-load pair, is refused as before (not
  the tree's).
- **gaussian:** not memory order: "a function with a store and a result no call bounds"
  (research/data/suite/stores.md).

## RTL (rtl.sh, rtl_results.txt; 2026-12-06)

Harness: research/tools/suite/rtl_bench.sh against the ORIGINAL C (oracle_mem.sh), every array read back after every
call. Vectors are vecs.sh's: domains read off each C, UB check clean at 1 and 2 runs per call; matrix_power's first
draft overflowed and was fixed before any run.

Kernels: the 5 above, the 3 suite kernels, and image_resize_x2 as a plain tree (bank off; flow mode at 3 runs per call).

Modes:
- plain (no knob, 1 run per call, 0 ps);
- flow (BDC_AUTO=1 plus flow v21's BDC_ knobs, 2 runs per call; 3 for image_resize, 0 ps);
- flow500 (the same at 500 ps per arc, 1 run).

Results:
- **9 / 9 kernels PASS in all three modes.** No chain-order line, no exclusivity line, no RAM collision.
- **Negative control** (BDC_TREE_NEG=nochain; plain at 0 and 500 ps, and under the flow's knobs):
  - the order monitor fires on 8 of 9 kernels in every mode (5 lines, capped). The exception is test_memory_10,
    whose unchained order happened to be program order;
  - **the arrays are wrong on pivot and test_memory_6 in every mode** (FAIL 2/5 and 3/7).

  The other kernels' values come out right out of order. There, each block's store-completion join already holds a
  trip's control until its stores land, so the chain carries only the order within a trip. pivot (x[k] written, then
  read, in one trip) and test_memory_6 (two stores, then the next trip's loads) are where that order changes values.

## The routed GLS: tree_cov, 32 / 32 PASS (farm at e814324f68, flow v21; recorded 2026-12-07)

All 8 kernels x placer seeds 1-4: status=PASS, 4 / 4 m50 draws with every array right after every call, rule CLEAN,
bits EQUIVALENT, ffmux-clean (origin/claude/cluster results/tree_cov). As predicted (32 / 32); no wrong array on any
draw. lat_max_cyc: matrix_power 2146-2459, pivot 509-537, triangular 226-239, test_memory_5 / 6 / 10 / 12 / 18 14-20.
A tree level's cost (3.1 ns per access, levelcost.py) is in the progress notes of 12-06 04:53 / 05:44.

Silicon: board item 68b (research/data/suite/board/tree: these 32 routes as board_rebuild.sh specs; MLIR= names the
FORCE-MC fixture where tree_cov used one, and test_memory_12_rolled.mlir = cloud/fixtures at e814324f68, which HEAD
still has). The FASM md5s come from bqfill_v22.

## Not shown yet

- Silicon (item 68b, filed 2026-12-07).
- (Done since: a tree level's cost on routes, levelcost.py, 3.1 ns per access over 4 seeds; fe_unroll's refusal lifted and
  A/B'd as research/data/unrollmem (um_a / um_b): the tree kernels lost +7 .. +55 %, so criterion C unrolls only where
  every controller is banked or has at most 2 accessors.)
- A Dynamatic ratio for the five LSQ tests: their default Dynamatic build has an LSQ, which the vendored tree cannot
  export (research/data/memorder/README.md).
