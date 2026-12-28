# tools-A/race: race bounds formal's other screens do not cover (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic)

- `ramsafe.py MDIR`: the SETUP race of every RAMB18 port of a decoded memory route (an MDIR as tools-B/auto/suite/v10screen.sh
  / margin/bram/memtask.sh leave it: w/m with net.json, bnd.json, routed.json). The launch is each claim on the port's
  request OR (the station's `p_req`, or the host request flop). The clock side is walked from the CLKARDCLK pin, routing
  included, through the clock buffer, the DSETUP line (trimmed elements read as trimmed) and the OR, along pins that force
  0 alone (B's ChainHold premise). The payload side is the longest max-delay path from the claim to every ADDR / WE / DI
  pin, counted only through LUTs whose function depends on the claim for some value of their stable inputs (ternary
  sensitization). Premises, printed: the other claims are 0 (one-hot), every other payload source is stable across the
  capture. kappa_lo = (R - max_p (D_p + su_p)) / (R + same), su_p = prjxray's widest setup for the pin's role.
  Checked against formal's simx on dot2 s2 (flow v13, bd_mem_ff): with every arc fixed at the measured band, the bound
  gives +513 ps on RAMB18_X0Y11's address, and the simulation measures 517 ps. Negative control: +700 ps on that pin's
  last hop gives a bound of -187 ps, and the simulation reports 79 setup violations at 383 ps.
  NOT covered: the hold half, clock-to-out (C's ramslack.py), the host port's own write race (C's hostrace.py).

- `holdsafe.py MDIR [--exit]`: the HOLD race of every Muller link stage (research's rule H, from the bits). When a
  stage's controller node falls (A), its latches close by E = the latest enable arrival + the latch LUT's arc (max
  delays). The released next value reaches a data pin no earlier than T, a lower bound: a sender latch can change only
  after its controller rises, which is held at 0 by our acknowledge along a forcing chain checked on the INITs (the DACK
  line, the ack fork). Storage elements are NOT crossed by that chain, because their value at A cannot be established.
  A source the chain cannot tie to A counts as changing at A (plain), or with `--exit` no earlier than the stage's
  acknowledge leaves its uack line (rule H's own premise for such sources, stated per row).
  Validated against formal's simx on item 47's v13 route (the measured band, every arc fixed). On all 88 stages the
  static data-side bound never exceeds the simulated earliest change. The enable side is 2-3 ps below the simulation,
  because simx clamps every zero-delay hop to 1 ps (simx.cpp:524).
  Coverage on that route: at the measured band, 69 of 88 stages are bounded plain and 87 of 88 with --exit. The rest
  are links fed through a mux / merge acknowledge (a C-element on the release path) or from the boundary. The
  simulation gives them >= 1.3 ns of real slack, but the bound cannot see it.
  Two errors found during development, both caught by the simx comparison: (1) a walk that crossed C-elements under an
  assumed value took a false branch and overestimated T by ~290 ps; it no longer crosses storage. (2) the checker
  compared T with the arc included against a simulated time at the pin; that was fixed in the checker.
- `bandscreen.sh MDIR OUT`: all of the above (and B's steersafe / outsafe) on the whole prjxray band and on the
  measured band (tools-A/band).
- `capsafe.py MDIR`: the CAPTURE race of a Muller link stage fed by another link stage (research's rule I, from the
  bits). The upstream controller U rises at A. This stage's node C falls no earlier than a full handshake later:
  U's rise reaches C, C's rise reaches U's acknowledge, U's fall reaches C. Each step is a forcing walk from one
  controller back to the other, checked on the INITs, through combinational gates only. The four-phase order at the
  two controllers is the premise, with reset fixed at 0. The latch closes one enable arc after that. The data launched
  by U arrives by the longest max-delay path through U's latches and the cone.
  Checked against simx on item 47 v13 at the measured band, 1144 events: the data side is at most 4 ps late (simx's
  1-ps clamp on zero hops), and the close side is always >= 3.5 ns conservative.
  Coverage there: 8 of 75 stages (consecutive stages of one pipe). A stage reached through a join / fork / mux
  C-element is "not tied".
  `--cross` (2026-11-29): the walk may cross a C-element between the two controllers if the value it must hold is the
  source's value before its transition. The premise is that no token is in flight on that path; it is printed per
  row. On item 47 v13 this gives 12 of 75 stages. Checked on 2616 simulated events: data at most 4 ps late (the
  clamp), the bound's close never later than the simulated one (closest 37 ps).
- `lean_ramrace.py MDIR SITE LAUNCH --out FILE --ns NAME [--kappa KN/KD] [--slices N]` (2026-11-29): emits a LEAN
  instance of `Formal.Band.RamSetup.ram_setup` for one RAMB18 port's setup race. It takes the same walks as
  ramsafe.py: the clock side from CLKARDCLK back to the port's OR of claims (LAUNCH picks the claim), and the data side
  for every payload pin whose driving LUT reads the claim and is decided by one pin (the port's address bit) once the
  claim is 1 and the other claims are 0.
  - Lean checks the whole table with `decide +kernel` (`instOK`): forcing, ranks, copy chains, windows and the setup
    margin.
  - The corner range [0, 1] is cut into N slices, with one table each. In slice k every arc is bounded by
    `floor((1 - kappa) lerp(fmin, smin, k / N))` and `ceil((1 + kappa) lerp(fmax, smax, (k + 1) / N))`. The premises
    (claim waveform, other claims, address sources) are the same for all slices.
  - With N = 1 the margin compares tonight's fastest clock with August's slowest data. Revision b of the band needs
    N >= 2 at kappa 1/20.
  - Pins the claim does not switch are listed. A switched pin of another shape is REFUSED and named. A table with a
    negative margin is not emitted.
  - First instances: `Formal/Band/Inst/Dot2X0Y11.lean` (v13 dot2 s2, kappa 1/20, 4 slices, 148 ps) and
    `Dot2X0Y11K8.lean` (kappa 2/25, 8 slices, 5 ps). The controls are in `Dot2X0Y11Controls.lean`.
