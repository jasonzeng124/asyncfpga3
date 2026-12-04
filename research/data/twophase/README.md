# Two-phase bundled data on the single-loop testbed (PROGRAM, owner 2026-12-04 16:15 UTC: a TEST, not a rewrite)

Not built yet. This file holds the prediction the owner asked for ("Write yours down before the build"), written
2026-12-04 at 21:38 UTC by the research session. The build is the next helper-slot item after the
GLS harness split (owner 19:00), which this session finished locally and filed as gsplitval_61.

## What the four-phase testbed's 13.78 ns per iteration is made of (research/data/single_loop/README.md)
- The one matched delay: 6.1-7.4 ns, 23-24 elements, covering the header mux, the step and the exit test.
- In series with it, about 7.4 ns of handshake per trip around the ring: wire between instances about 3.8 ns, the
  links' acknowledge lines about 2.5 ns, plus C-element and LUT arcs.
- The event graph with every falling arc set to 0 (its two-phase bound) gives 1.40-1.46x, about 9.5-10 ns.

## PREDICTION
- **ns per iteration, measured-band GLS, col18 + item 64's col_wide, flow-trimmed as the four-phase result:**
  **11.0 (10.0-12.3)**, so 1.25x (1.12-1.38x) faster than 13.78. That is short of the bound's 9.5-10, by three costs
  the graph edit does not model:
  - (a) **The matched delay signals on both edges.** It is sized on the slower edge, with the guard on both. LUT-chain
    rise and fall differ by about 5-10 % here, so the chain comes out 5-10 % longer than four-phase's (+0.3-0.7 ns).
  - (b) **The XNOR enable.** Each stage's latch enable is a LUT (XNOR of the outgoing request and incoming acknowledge)
    plus its route, about 0.5-0.8 ns, on the critical cycle at each of the ring's storage stages. The four-phase
    C-element path loses some of that, so net +0.8-1.5 ns.
  - (c) **Phase tracking.** The entry merge (an XOR of requests, with a phase bit per output) and the exit steer (a
    toggle per output) add one LUT level each to the control path on the cycle: +0.4-1.0 ns.
- **Per call:** about the same ratio on the loop part. The call boundary stays four-phase behind converters (off the
  loop's cycle), so the fixed part per call does not shrink: about 1.2x per call.
- **The two hard parts:**
  - **Enable glitches.** At the measured band I expect no runt under 150 ps on any latch enable. At the fast corner I
    expect at least one enable to show a pulse under 1 ns, where the outgoing request and the incoming acknowledge
    move within about one LUT delay of each other. Any runt on an enable counts as a failure (the owner's rule). This is
    the outcome I am least sure of.
  - **Steer and merge in two-phase:** about 1.5-2x the plan's effort, more than the latch controllers.
- **Area:** ring control +15-30 % LUTs (an XNOR per stage, phase bits and XOR / toggle logic at the merge and steer).
  The datapath is unchanged.
- **The negative control, designed so the latch cannot hide it:** each transition is a request in two-phase, so a delay
  short on ONE edge corrupts every other token. Keep the rising path and cut the falling one (or the reverse) below the
  logic. It must FAIL in the measured-band GLS. A chain cut on both edges alone is not enough, since the four-phase
  short-chain control passed because the latch hid it.
- **If it pays and the unrolled form pays** (the sizer fix put x4 at 6.26 ns per iteration), one build of the x4 ring in
  two-phase says whether they stack. I expect they stack only partly, about 0.85x on top of x4: the handshake is a smaller
  share of a longer trip.
