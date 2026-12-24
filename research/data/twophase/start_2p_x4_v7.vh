// the x4 ring's sizes, v7 (ring_2p5.v + uloop_x4.v, the stack test; README RESULT 2), intended BD_RLOC=v3 but BUILT WITHOUT it (default RLOC v2), no in-place sizer.
// v6's x4 routes (start_2p_x4_v6.vh: v6's one-step sizes) failed H2 with skew.py's guards on seeds 2 / 4 (-850 / -357 ps
// at min): the x4 placement is wider, S2's close (NCLOSE 3 plus the bank's fanout) reached its latches 2.9-3.2 ns after
// its done at min, and S1's reopen brought new data 3.2-4.4 ns after.  S2's open pulse had +894 ps or more everywhere,
// so: NCLOSE 3 -> 2 (S2 closes about one element sooner) and S1's slow reopen NOPEN B 7 -> 14 (off the cycle: the
// token is a whole matched delay from S1 when S1 reopens, sta2.py W1 > +11 ns).  The rest as v6; the matched delay
// overbuilt at 96 (v6's x4 sized 77-83).
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 96
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 6
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 14
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 3
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NCLOSE 2
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
