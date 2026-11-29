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
