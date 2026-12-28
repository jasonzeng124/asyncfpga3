# varshift's critical cycle on flow v21 (2026-12-06): where 2.42x goes, and three leads with bounds

varshift is 2.42x Dynamatic on v20's headline and has no A/B in flight. Its route: flow v21 s1, run locally (storegen's
local request with the fixture swap removed and KS=varshift, a worktree at 51fc0a47e5, nextpnr a18 8eb763d9512916cd).
The analysis below reads iteration 0's timed graph (su_varshift_1_0/eventgraph, P = 32927 ps per x2 trip, i.e. 16.5 ns
per iteration).

## The cycle at iteration 0 (cycle_wire.py --hops; NOT the shipped route, see the CORRECTION)

73 arcs, 85.6 % wire. It is NOT just the acc recurrence. It runs through:
1. **the loop-invariant v's ring.** v is carried round the loop: umux2, a 3-way fork (ufork14), a 2-stage link to
   iteration 1's region, and the steer ucond_br16 with its 3-stage back link.
   - The next trip's iteration 1 cannot start until v's new token is out.
   - v's fork is acknowledged only once iteration 2's region (uxori7, which reads v) is acknowledged by acc's steer.
   - So v's four-phase return couples the end of one trip to the start of the next.
2. **acc's two iterations, in 8 handshake units in series:** ushrui1 (`acc >> 27`), ushrsi0, uxori2, uxori3, ushrui3
   (`acc1 >> 27`), uandi2 (`k & 7`, 3 bits), ushli2, uxori7.

## CORRECTION: the shipped route (iteration 1) has a different cycle

The flow's search went on to iteration 1, which is the route it ships: P 24991 ps (-24 % on iteration 0), PASS 4/4
rule-CLEAN, EQUIVALENT, call latency 5760 ns. Its storage took v's ring off the cycle.
- On the shipped graph, inv_whatif.py gives **0.0 %** for hoisting v. The -13.7 % holds only for iteration 0's graph,
  which the flow does not ship. **Hoisting v is not a lever on varshift.**
- The shipped cycle is acc's chain alone, 10 units, and every arc on it is rising (forward latency, no return to zero).
  ps per unit (whatif.describe; each unit's own join, delay line and wire, then the link in front of the next):

| unit | ps | | unit | ps |
|---|---|---|---|---|
| umux1 | 2255 | | ushrui3 (`acc1 >> 27`) | 983 |
| ulink_n58__2 | 788 | | ulink_n95 | 601 |
| ushrui1 (`acc >> 27`) | 1612 | | uandi2 (`k & 7`, 3 bits) | 1132 |
| ulink_n79__1 | 456 | | ulink_n98 | 377 |
| ushrsi0 | 3349 | | ushli2 | 2508 |
| ulink_n88 | 379 | | ulink_n99 | 565 |
| uxori2 | 2847 | | uxori7 | 2522 |
| ulink_n89 | 463 | | ucond_br15_j + ucond_br15 | 907 |
| uxori3 (`^ i`, one XOR) | 1895 | | ulink_n_trueResult_24 | 832 |
| ulink_n91__2 | 520 | | **P** | **24991** |

- The three wiring-only units and the links after them are 5161 ps, **21 % of P**.
- uxori3 is a single XOR level kept apart by the 4-node fusion cap: 2415 ps with its link.
- One region per iteration would need all of these together:
  - fusion through k's fork, by cloning a wiring-only op per reader;
  - casts made fusable;
  - a larger cap.

  Each alone moves one or two units. The cap alone measured -7.5 % on varshift s1 at v14, and no gain on the
  11-kernel farm A/B (v14fc8).

## Iteration 0's bounds (superseded above; kept for the record)

### (inv_whatif.py: arcs deleted from the timed graph, period recomputed; an upper bound, nothing re-routed)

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

Nothing is built. On the shipped route, the wiring-only units bound about -21 %. One region per iteration (also uxori3,
and the shift / xor regions merged) might reach -35 .. -45 %. That is a guess from the unit table, not a bound. 1.5x
needs -38 %. It would act on one kernel above 1.5x, so it is a decision for after um / u4 / p8, which act on many.
