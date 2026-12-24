// the x4 ring's sizes (ring_2p5.v + uloop_x4.v, the stack test; README RESULT 2 (d)), no in-place sizer.  v8 = v7 with
// NOPEN A 6 -> 9 (v7 seed 1: H1 -279 ps at s031, S1 closing against S0's reopen) and NOPEN C 3 -> 4 (v7 seed 2: H0
// only +67 at min).  x6 / x7 / x8 were built WITHOUT BD_RLOC=v3, i.e. with the default RLOC v2 (x4s, the v5 x4 routes, used v3).  v7 was:
// v6's x4 routes (start_2p_x4_v6.vh: v6's one-step sizes) failed H2 with skew.py's guards on seeds 2 / 4 (-850 / -357 ps
// at min): the x4 placement is wider, S2's close (NCLOSE 3 plus the bank's fanout) reached its latches 2.9-3.2 ns after
// its done at min, and S1's reopen brought new data 3.2-4.4 ns after.  S2's open pulse had +894 ps or more everywhere,
// so: NCLOSE 3 -> 2 (S2 closes about one element sooner) and S1's slow reopen NOPEN B 7 -> 14 (off the cycle: the
// token is a whole matched delay from S1 when S1 reopens, sta2.py W1 > +11 ns).  The rest as v6; the matched delay
// overbuilt at 96 (v6's x4 sized 77-83).
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 96
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 9
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 14
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 4
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NCLOSE 2
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
