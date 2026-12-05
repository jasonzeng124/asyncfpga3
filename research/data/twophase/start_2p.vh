// the start sizes of the two-phase collatz (research/data/twophase/collatz_2p.v), built WITHOUT nextpnr's in-place
// sizer (its rules time four-phase arcs; research/data/twophase/README.md).  The one matched delay is OVERBUILT at 36
// elements (BD_SYMTRIM: every element a side-input LUT2) and cut on each route by LUT INIT to the length the hand
// check on that route's SDF asks for (research/tools/twophase/sta.py; GUARD_LO / GUARD_HI of cells/verify/skew.py).
// The Mousetrap stages' slow reopen (bd_mlink NOPEN) starts at 1 (none); ulink_e (the four-phase entry link) as
// collatz_single's start.vh.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 36
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 1
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 1
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 1
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
