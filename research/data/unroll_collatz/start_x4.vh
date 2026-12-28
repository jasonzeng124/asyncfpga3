// the start sizes of collatz_x4.v: research/data/single_loop/start.vh with the one chain at 84 elements (x1's sized 23-24
// plus ~16 elements per extra step, rounded up so the sizer's first rounds can cut it; nextpnr's in-place sizer
// (research/tools/inplace/size_step.sh) sets the length the rule asks for). Every other line as start.vh.
`define BD_SZ_BRIDGE_I_UDUT_ULOOP 84
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_E_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_A_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_B_UACK 2
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C 0
`define BD_SZ_BRIDGE_I_UDUT_ULINK_C_UACK 2
