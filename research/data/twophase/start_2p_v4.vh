// the start sizes of the two-phase collatz (research/data/twophase/collatz_2p.v), v4, built with BD_RLOC=v3 (each
// Mousetrap stage's whole latch bank in one column with its XNOR and request latch: rloc_stamp.py matches bd_mlink's
// ctl.ux / ctl.slow_reopen.uz) and WITHOUT nextpnr's in-place sizer (its rules time four-phase arcs; README).
// The one matched delay is OVERBUILT at 36 elements (BD_SYMTRIM: side-input LUT2s) and cut on each route by LUT INIT to
// the length research/tools/twophase/sta.py asks for on that route (GUARD_LO / GUARD_HI of cells/verify/skew.py).
// The slow reopen (bd_mlink NOPEN: a FASTFALL line of NOPEN-1 in front of uz; the close stays one LUT) from the hold
// checks of v1-v3 (sta.py H0 / H1 / H2, README): S0 (ulink_a) 6, S1 (ulink_b) 3, S2 (ulink_c) 2.  ulink_e (the
// four-phase entry link) as collatz_single's start.vh.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 36
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 6
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 3
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 2
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
