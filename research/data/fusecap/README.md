# The fusion cap: BDC_MAX_FUSE_NODES = 4 is a fixed bound nobody measured (2026-11-29, lead)

**Why.** bdc/emit.py fuses connected combinational ops into one cell with one matched delay (BDC_OP_FUSION, default on),
capped at `BDC_MAX_FUSE_NODES` ops per cell, default 4. Its own comment (commit 66c22795, 2026-08-23): "A FIXED bound,
not a measured one ... picks a small conservative bound instead and leaves closing it on measurement for later. 4
covers every region actually seen in xorshift and collatz (2 ops each)". PROGRAM's "No blanket rules" asks for exactly
these. It is a speed heuristic, not a correctness rule: a cell of any size gets one matched delay, sized by the same rule
and judged by the same draws.

**Where it costs: varshift.** `acc = (acc << (k & 7)) ^ (v >> k) ^ ((int)acc >> (31 - k)) ^ i`, k = acc >> 27. At cap 4
the union (fusable edges in SSA-name order) cuts the expression into [xori1 + shrsi0] then [shli0 + shrui1 + xori0 +
xori2]: the second cell holds two barrel shifters whose inputs (acc, k, v) were ready long before, but a cell starts
when ALL its inputs have arrived, so they wait for the first cell's result. On flow v10's varshift s1 route at the board's
measured band (rebuilt byte for byte, timed event graph, P 27372 ps, critical cycle all rising) the two cells are 9.5 and
8.4 ns of it. At cap 6 the whole expression is one cell (max path ~ one shifter + 2-3 XORs).

**When a bigger cap hurts.** Two cells in SERIES (one feeds the other) never lose by merging: the second already waited
for the first. Two cells in PARALLEL merged into one lose when one side's inputs arrive much later than the other's: the
early side's logic then waits for the late inputs. The cap at 4 did exactly that to varshift (a heavy early subtree
merged with a late input); a cap of 8 removes this cut but can make others.

**Reach.** With BDC_MAX_FUSE_NODES=8 the flow's emission (BDC_AUTO=1, BDC_SHIFT_MASK=1) changes on 15 suite kernels:
xorshift 4 -> 3 cells, collatz 4 -> 3, collatz64 4 -> 3, nest3 9 -> 8, brhash 9 -> 5, quadrec 6 -> 4, fold64 6 -> 5,
varshift 7 -> 5, factorial 7 -> 6, if_loop_1 4 -> 3, share_test_2 12 -> 7, sobel 18 -> 17, stencil_2d 10 -> 8, loop_path
3 -> 2, nested_loop 6 -> 5.

**Tests.** Local previews (local_part.sh on flow v14's request, +- the knob): varshift s1 (control v14loc, knob v14cap8),
collatz s1 (knob; control = v14's own collatz s1, 13808 ps). Prediction written before any route (research/JOURNAL.md
2026-11-29 14:46): varshift cap 8 P 15-30 % below its control; collatz within +-10 %. The farm A/B over the 15 kernels x
4 seeds is staged here (`suite13t_s5a_v14fc8.sh`: flow v14's body and environment + BDC_MAX_FUSE_NODES=8; control =
flow v14's same (kernel, seed)), to be filed if the previews show a gain.

**The general form, if the previews say the cut matters:** cut fused regions by arrival, not by a node count -- a cell
should not mix a heavy subtree whose inputs arrive early with an input that arrives late. Which inputs arrive late is
what the flow's timed event graph knows; a static proxy is "an input that is another delay-bearing cell's output".

**Previews done (2026-11-29, one seed each, flow v14 locally, same seed):**

| kernel s1 | cap 4 (control) | cap 8 | change | P at the measured band | latency summed over the calls |
|---|---|---|---|---|---|
| varshift | 19360 (v14loc, PASS 4 / 4) | 17902 (PASS 4 / 4, 2291 LUTs vs 2294) | **-7.5 %** | 18973 -> 17343 (-8.6 %) | 8298 -> 7656 ns (-7.7 %) |
| collatz | 13808 (flow v14's) | 14573 (PASS 4 / 4) | +5.5 % | -> 14401 | -> 24516 ns |

The prediction for varshift (15-30 % below) MISSED: the gain is real but about half the smallest predicted. The
prediction came from the two fused cells' series delay on the v10 graph (9.5 + 8.4 ns); one cell still carries the
combined path's matched delay, so the saving is the handshake and the line rounding between the two cells, not a
cell's worth. collatz moved within its predicted +-10 % (a different route; a single seed says nothing about the sign).
The farm A/B (suite13t_s5a_v14fc8, 15 kernels x 4 seeds) stays filed: it decides.


**Caveat (2026-11-30 audit):** the varshift s1 preview's two arms (v14cap8 / v14loc) ran at the same time in one repo
tree, where the search phase reads research/data/eventgraph/graphs/su_varshift_1_I back; each may have read the
other's graph. The -7.5 % is a preview with that caveat. The farm A/B suite13t_s5a_v14fc8 decides.

**THE FARM A/B (suite13t_s5a_v14fc8, 2026-11-30, 53 of 60 tasks in): no gain.** 40 same-seed pairs against flow v14
over 11 kernels: median +0.6 %, geomean -0.1 %, 19 faster / 21 slower. quadrec -4.8 % (4 / 4 seeds) and varshift
-3.9 % gain; collatz +9.4 % and nested_loop +5.9 % lose. BDC_MAX_FUSE_NODES=8 stays out of flow v15.
