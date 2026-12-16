// the start sizes of the single-loop collatz (collatz_single.v): the one chain at 24 elements (sized in place by
// nextpnr's sizer, research/tools/inplace/size_step.sh); every link's ack-fall line at 2 (bdc's estimate 6 x 0.17,
// >= 2, as start_sizes.py starts them: a line found with one element cannot be grown in place); link request pads 0
// (bdc's own default for a link whose consumer is a latch), but ulink_a (it feeds the steer's select: rule E) and
// ulink_b (rule I, round 1 of v1) start at 2, so the sizer can cut them to 1 or grow them
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 24
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_UACK 2
