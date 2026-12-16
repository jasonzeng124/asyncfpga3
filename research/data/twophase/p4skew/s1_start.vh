// four-phase single-loop collatz, seed 1, for the like-for-like (README RESULT 2 (c)): research/data/single_loop/routes/s1_sizes.vh (the shipped route's sizes) with the matched delay OVERBUILT to 40 and ulink_a's request pad (it feeds the steer's select, rule E) +2, so that the flow's trim, run with skew.py's guards (research/tools/twophase/flowtrim4p.sh), has room to size them DOWN to what those guards need.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 40
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 1
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A 5
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_UACK 1
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B 1
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_UACK 3
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_UACK 1
