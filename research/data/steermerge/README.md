# Steer / merge instead of select: collatz with if-conversion off (owner, PROGRAM 2026-12-01)

**Result: in bdc as it lowers a kept branch today, collatz's call sum is +31.6 % (geomean over seeds 1-4, range
+13.5 .. +42.1 %), every route PASS 4 / 4.** The skipped arm is not what the cycle waits on: an even step, which no
longer computes 3n+1, costs 6-9 ns more than a step of the select version that computes both arms.

## What was run (2026-12-01, local, job 31144284)

- Frontend: `bdc/frontend.sh` with `simplifycfg<no-speculate-blocks>` in place of the three `simplifycfg` of step 4
  (`frontend_nospec.patch`; SpeculateBlocks guards FoldTwoEntryPHINode, the diamond -> select fold). Run in a scratch
  worktree; nothing under `bdc/` changed (frozen while flow v16's parts wait). The unmodified script reproduced the
  committed fixture byte for byte; the variant's output is `fixture/` (handshake_transformed.mlir md5 e3c512d2): 9
  cond_br, 5 control_merge, 4 merge, 5 mux, no select (the default: 6 / 2 / 0 / 3, one select).
- Flow: flow v15's request (`research/cluster/requests/suite13t_s5a_v15_{1,2,3,4}a.sh`) to the letter, with
  `AUTO_PROVED_RW=0` in BOTH arms (the proof cache is keyed by the MLIR, so a new fixture cannot get the eq2 rewrite),
  seeds 1-4, `research/tools/suite/local_part.sh` from two worktrees (control: default fixture; test: the variant).
- Toolchain: installed, patches.sha 0d42657914fc25d3, nextpnr sha256 6e5d224472232d5d (toolchain.sh all ok).
- Every route: draws 4 / 4 PASS (m50, 17 vectors against the C), rule clean, bits EQUIVALENT, ffmux clean
  (`results.txt`).

## Measured

| seed | control: P (untrimmed) | control call sum (ns) | test call sum (ns) | test / control | LUTs ctl / test |
|---|---|---|---|---|---|
| 1 | 21847 (23561) | 36912 | 49728 | +34.7 % | 1269 / 1300 |
| 2 | 23194 (26133) | 39144 | 44424 | +13.5 % | 1276 / 1321 |
| 3 | 20515 (22939) | 33972 | 48276 | +42.1 % | 1273 / 1314 |
| 4 | 21193 (21868) | 35970 | 49596 | +37.9 % | 1267 / 1327 |

Per-step cost, fitted from the draws' per-call latencies (`fit.py`: call latency = a + b_odd * odd steps +
b_even * even steps, step counts from collatz.c; 17 vectors, 566 odd and 1048 even steps; rms residual 3-4 ns against
12 ns host-cycle quantization; `fit.txt`):

| arm | even step (ns), s1-s4 | odd step (ns), s1-s4 |
|---|---|---|
| select (control) | 22.09 / 23.41 / 19.81 / 21.38 | 22.43 / 23.91 / 21.41 / 22.08 |
| steer / merge (test) | 29.68 / 26.58 / 28.98 / 29.20 | 31.08 / 27.38 / 29.71 / 31.63 |

The test arm's odd steps cost only 0.7-2.4 ns more than its even steps: the arm's data path is not on the cycle.

## Why (from the structure; the timed graph cannot decompose this design, see below)

Dynamatic's lowering steers every live value and the control token through both arms (maximized SSA): `steps`, which
neither arm uses, gets a cond_br, two single-input merges and a mux; the control token goes cond_br -> a single-input
control_merge per arm -> br -> a two-input control_merge at the join (bdc gives every 2+-input control_merge a
bd_arbiter), whose index selects the join muxes. Each handshake stage costs 1-2 ns in this backend, mostly wire between
cells (collatz v15 s1's cycle: steer 1.44 ns, header mux 2.18, select 1.38, 3n+1 add 2.99).

## What it does NOT show

- A lighter lowering (steer only the values an arm uses; the join mux selected by the branch condition; the control
  token around the diamond) was not built. From the control's own stage costs it is about break-even on collatz:
  steer + join mux - select = +2.2 ns per step, against the add skipped on 2 / 3 of the steps = -2.0 ns. It would pay
  where a long arm (several ns: a DSP multiply, a divide, a chain) is skipped on most iterations.
- The flow's timed-graph steps did not run on the test arm: its event graph finds no steady state (iterations differ
  with the data), so P = NA, no cycle-scoped trim, no storage search. Granting it the control's trim (-3 .. -11 %), it
  is still slower. 65 of flow v15's 198 routes have P = NA for the same reason or for having no loop (journal,
  2026-12-01).
- Not on the board: a slower design; the GLS already shows the mechanism.
- Without the proved eq2 rewrite (both arms here), collatz s1 is 1.58x the shipped v15 route (call sum 36912 against
  23334 ns): the rewrite, not this test, is what collatz ships with.
