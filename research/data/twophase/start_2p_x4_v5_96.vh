// the fix round's start sizes (ring_2p5.v + uloop_x4.v: the stack test; README RESULT 2), built with BD_RLOC=v3 and without nextpnr's
// in-place sizer, as start_2p_v4.vh.  The one matched delay OVERBUILT at 96 (seed 1: the 100-element build missed the bench clock, 81.12 < 83 MHz) (x4: about 3x the one-step data path, times the guards) (BD_SYMTRIM) and cut per route by LUT INIT
// to the length research/tools/twophase/sta2.py asks for (skew.py's GUARD_LO / GUARD_HI).  Slow reopen NOPEN: S0 6
// (v4), S1 4 (v4's 3 + 1: S2's close delay costs H2 that much), S2 2 (v4).  S2's close delay NCLOSE 2 (bd_tp_mlinkc):
// v4's worst S2 open pulse was 245 ps short of the guards at the slow corner (seed 4); two elements are about 0.8-1.2 ns
// there.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 96
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 6
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 4
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NCLOSE 2
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
