// the fix round's sizes, v6 (ring_2p5.v + uloop_x4.v, the stack test; README RESULT 2), intended BD_RLOC=v3 but BUILT WITHOUT it (default RLOC v2: the x6 routes were relaunched without it), no in-place sizer.
// v5 (start_2p_v5.vh: NOPEN 6 / 4 / 2, NCLOSE 2) left, with skew.py's guards (sta2.py / pulse2.py): S2's open pulse
// -21 / -34 ps on seed 4 (s031 / max), H0 -6 ps on seed 2 (min), and the x4 ring's H2 -109 ps on seed 4 (min).  So:
// S2's close delay NCLOSE 2 -> 3 (the pulse); S2's slow reopen NOPEN C 2 -> 3 (H0: S0 closes before S2's reopen
// reaches it); S1's slow reopen NOPEN B 4 -> 7 (H2: one more close element on S2 costs H2 about 1.155 x 230 ps at min,
// three reopen elements on S1 buy back about 0.772 x 690).  S0 NOPEN 6 as before.  The matched delay overbuilt at 96 (x4: v5 sized 63-80; 100 missed the bench clock on seed 1 in v5)
// and cut per route by LUT INIT (sta2.py's L_size).
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 96
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 6
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 7
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 3
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NCLOSE 3
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
