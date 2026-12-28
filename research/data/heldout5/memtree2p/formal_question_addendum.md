## 2026-12-23 (memtree2p, addendum to heldout5's question "the tree chain L L S with its store alone on RAM port B"; for main to post with it)

- **Measured on the routed start-test** (test_memory_18 s1 x2, BDC_MEM_TREE2P, npnr_a21 e5015ac1c00ecc25, sdf 08ca8b85, 8cca605118d;
  research/data/heldout5/starttest/): v34 verdict PASS, so_slow / so_fast CLEAN. A GLS with every arc at FAST_MIN, tracing every RAM
  clock edge: the latest same-word port-A access before each of the 36 port-B writes is 26536 ps earlier at the least (27160 on the
  second RAM of the gang); any port-A clock -> the next port-B clock 16366 ps at the least. UG473's window is 3000 ps. This is one route
  and one corner in the GLS model, offered as data for Q2, not as a bound.
- **Q4 (new): port B's ack line DCO_B (bd_mem2p uco_b) is audited by no rule.** tighten.py rule A skips it ("not an outgoing request --
  see rule B or C"); rule C and its hold form Ch read only lines whose name ends ".uco"; the sign-off's gap triage does not list it.
  The corner sizer therefore floors it at 1 element (12 -> 1 on both RAMs of this route). bd_mem2p.v's header gives its job: port B's
  address / data / we hold after the write edge (the station drops its request, and the masked payload changes, one path after ack_b
  rises), and with it the width of port B's clock-high pulse. On this route the GLS shows no port-B hold violation at the SLOW vertices
  nor at FAST_MIN, and port B's clock is high >= 2048 ps at FAST_MIN; no RAMB18 minimum-pulse-width check exists in any model. The same
  holds for every landed BDC_MEM_2PORT route (the LS pair, pstore, bank). Asked: is Ch's bound (best + delta >= max T_HOLD, A115 Q3 /
  A116), read from port B's clock CLKBWRCLK through uco_b to port B's payload pins, the right static condition for port B's hold, and
  must the clock-high width be bounded too (against which datasheet value)?
