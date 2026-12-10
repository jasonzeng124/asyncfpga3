// the start sizes of the two-phase collatz (research/data/twophase/collatz_2p.v), built WITHOUT nextpnr's in-place
// sizer (its rules time four-phase arcs; research/data/twophase/README.md).  The one matched delay is OVERBUILT at 36
// elements (BD_SYMTRIM: every element a side-input LUT2) and cut on each route by LUT INIT to the length the hand
// check on that route's SDF asks for (research/tools/twophase/sta.py; GUARD_LO / GUARD_HI of cells/verify/skew.py).
// v3 (BD_RLOC=v3 build): as v2 but S2 (ulink_c) NOPEN 1 again (v2: its reopen made the next request WAIT at S2); v2: the Mousetrap stages' slow reopen (bd_mlink NOPEN, the cell's own hold fix: a FASTFALL line of NOPEN-1 in front of
// uz, so the close stays one LUT and only the reopen waits) from v1's hold check (sta.py H1 -861, H0 -256, H2 +58 ps
// with guards on s1): S0 (ulink_a) 6, S1 (ulink_b) 2, S2 (ulink_c) 2; ulink_e (the four-phase entry link) as
// collatz_single's start.vh.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 36
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_NOPEN 6
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_NOPEN 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_NOPEN 1
`define BD_SZ_BRIDGE_I_UDUT_ULOOP_CUTFALL 0
