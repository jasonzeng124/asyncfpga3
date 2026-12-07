# BDC_MEM_XBLOCK: one program-order token per controller across blocks (opt-in prototype, 2026-12-07)

Knob in `bdc/emit.py` (`mem_xblock_rewrite`, `xblock_ring_check`; see the comment at `MEM_XBLOCK`). Unset, nothing
in it runs. Built by a helper agent and reviewed by the research agent, who re-ran the byte-identity check.

## What it is for
bdc used to refuse a memory controller whose Dynamatic `deps` name two of its accessors in different basic blocks
(`_check_deps_on_chain`: "a token across blocks pairs executions that need not alternate"; binary_search deadlocked).
With the knob, the controller gets one token that follows the control flow:
- it enters with a copy of start;
- at each block's entry, a mux on the block's control_merge index picks the predecessor it came from;
- inside the block it passes through that controller's stations in program order (each station's `c`);
- at the block's exit, a steer on the block's branch condition sends it on;
- in the exit block it joins ctrlEnd.

The token's channels are ordinary graph edges, so link_sites, ring_depths and token_floor place storage on them.
`xblock_ring_check` refuses an emission whose token cycle has fewer than RING_MIN_STAGES stages.

None of the suite's kernels, as Dynamatic emits them, has such a controller. The cases come from the 39 force-mc LSQ
tests (`research/tools/suite/dyn_forcemc.sh`): HEAD emits 12 of them and refuses 27. With the knob, those 12 come out
byte-identical, 24 newly emit, and 3 are still refused:
- gaussian: a store plus a result that no call bounds;
- test_memory_4: a store chained before a load on an arbitrated port;
- trisolv: a 2^20-word memref, which bd_mem cannot hold.

## Byte-identity with the knob unset
Inputs: 111 `cloud/fixtures/frontend` kernels plus the 39 force-mc tests. Each input was emitted in two modes:
- plain;
- flow v22: `bdc/auto.py`, then the flow's ten `BDC_` switches.

Each emit was compared against `git archive HEAD bdc` (bdc as of 93885e7c9b). Over 300 comparisons: 160 identical emits,
140 refused by both, 0 differ. See `ident_review.txt` (the review's run) and `ident_helper.txt` (the helper's own
run, which agrees).

## memtb runs on the 24 newly emitted tests
memtb checks against values computed by compiling each test's C. The vectors (`vec/`, made by `tools/vecs.sh`) fill
written arrays with values the kernel does not write, so a missed store shows. Each run is one `results.txt` line.
Arms are set in `tools/run1.sh` and `tools/flow1.sh`. Modes:
- plain;
- slow: `--ram-slow 40`;
- vslow: `--ram-slow 200`;
- sl: `--ram-slow 40 --store-late`;
- jN: `--jitter N:30`.

| arm | what | runs | PASS | FAIL | no verdict |
|---|---|---|---|---|---|
| X | knob | 143 | 143 | 0 | 0 |
| XD | knob, no per-block store join, 8 link stages decoupling control from the token | 133 | 133 | 0 | 0 |
| XD32 | as XD with 32 stages | 84 | 84 | 0 | 0 |
| F | knob under the v22 flow's auto.py and switches | 77 | 77 | 0 | 0 |
| NEGJ | **the negative control as briefed**: each block's first access takes no token; joins kept | 58 | 58 | 0 | 0 |
| NEG | NEGJ without the per-block store join | 62 | 60 | 2 (polyn_mult) | 0 |
| NEGD | NEG + 8 decoupling stages | 129 | 116 | 11 (insertion_sort, polyn_mult, test_memory_8) | 2 (killed: kmp, threshold vslow) |
| NEGD32 | NEG + 32 stages | 84 | 74 | 10 (test_memory_8, test_memory_11) | 0 |

The per-kernel breakdown is in `table.md` (`python3 research/data/memorder/xblock/tools/table.py`).

## What this shows
- With the knob, all 24 tests compute what their C computes under every arm and mode tried: 437 runs, slow RAM,
  late stores and jitter included.
- The knob changes nothing when unset.
- In the arms that remove bdc's other ordering (XD vs NEGD / NEGD32), the token alone carries the order on 4 kernels
  (insertion_sort, polyn_mult, test_memory_8, test_memory_11): there, removing the token fails and keeping it passes.

## What this does not show
- **The briefed negative control cannot fail in this harness.** With the per-block store join and the station `hold`
  in place, a block's first access is already ordered behind the previous block's accesses: a station acks its
  operands only when its access has landed, so the control and the value rings wait on it. On these tests the token
  is redundant with that existing ordering. The control fails only once that ordering is also taken away. Even then,
  the NEG arms pass on every other kernel, so those kernels' runs cannot tell token from no token.
- No route, no GLS, no timing. These are zero-wire-delay RTL runs. Not one of the 24 tests has been routed with the knob.
- No speed claim. The suite kernels never reach this code. The 24 tests are forced-LSQ variants, used for coverage.
- Without NOJOIN (the X arm), the token is added on top of the joins. Whether it costs cycle time is not measured.
