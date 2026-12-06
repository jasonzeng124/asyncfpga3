# varshift's critical cycle on flow v21 (2026-12-06): where 2.42x goes, and three leads with bounds

varshift is 2.42x Dynamatic on v20's headline and has no A/B in flight. Its route: flow v21 s1, run locally (storegen's
local request with the fixture swap removed and KS=varshift, a worktree at 51fc0a47e5, nextpnr a18 8eb763d9512916cd).
The analysis below reads iteration 0's timed graph (su_varshift_1_0/eventgraph, P = 32927 ps per x2 trip, i.e. 16.5 ns
per iteration).

## The cycle (cycle_wire.py --hops)

73 arcs, 85.6 % wire. It is NOT just the acc recurrence. It runs through:
1. **the loop-invariant v's ring.** v is carried round the loop: umux2, a 3-way fork (ufork14), a 2-stage link to
   iteration 1's region, and the steer ucond_br16 with its 3-stage back link.
   - The next trip's iteration 1 cannot start until v's new token is out.
   - v's fork is acknowledged only once iteration 2's region (uxori7, which reads v) is acknowledged by acc's steer.
   - So v's four-phase return couples the end of one trip to the start of the next.
2. **acc's two iterations, in 8 handshake units in series:** ushrui1 (`acc >> 27`), ushrsi0, uxori2, uxori3, ushrui3
   (`acc1 >> 27`), uandi2 (`k & 7`, 3 bits), ushli2, uxori7.

## Bounds (inv_whatif.py: arcs deleted from the timed graph, period recomputed; an upper bound, nothing re-routed)

- **Hoisting v** (every arc of v's mux, fork, steer and links deleted): P 32927 -> 28418 ps, **-13.7 %**. The cycle
  that remains is acc's chain alone: umux1, ushrui1, ushrsi0, uxori2, uxori3, ushrui3, uandi2, ushli2, uxori7,
  ucond_br15.
  - On countloop (v10, 2026-11 journal) the same bound was -0.9 %, so it is not general.
  - It would need a "repeat" cell, a new cell under CLAUDE.md's rule.
- **Wiring-only units on the remaining cycle.** Three of the 8 do no logic:
  - `acc >> 27` twice: fusion stops at the fork that splits k three ways;
  - `k & 7` on 3 bits: cut from its shift by the extui.

  From the hops, each costs 1.5-4 ns of join, delay line and links.

## Census over the 37 headline kernels' fixtures (census.py, casts.py)

- **A width cast between two fusable ops.** trunci / extui / extsi are not in FUSABLE_OPS: they pass the handshake
  straight through, but they cut a region. This happens in 6 kernels:
  - varshift: 3 (andi > extui > shli);
  - image_resize: 8, and video_filter: 24 (shli > trunci > addi, on the address);
  - lfsrfind: 2;
  - gather and memsum: 1 each.

  "Casts fusable" is general, but on varshift's cycle it removes one unit, about 5 %.
- **A wiring-only op whose result is forked to two or more fusable readers.** Among the kernels above 1.5x, only
  varshift has it. Below 1.5x: branchloop, ipow, iterative_sqrt, image_resize, video_filter, nested_loop and
  share_test_2. (The census undercounts: it misses constants that reach the op through a fork.)

## Not done

None of the three is built. Together they bound well under varshift's 2.42x -> 1.5x need, which is -38 %:
- the v hoist is -13.7 %, an upper bound;
- the wiring units are perhaps 5-10 ns of the remaining 28.4.

They act on one kernel above 1.5x. Building them is a decision for after um / u4 / p8, which act on many.
