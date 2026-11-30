// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_vector_rescale_3_6t2/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 179 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 284 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_vector_rescale_3_6t2/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 179 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 284 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 10   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD0_TOKLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD0_TOKLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMULI0 21   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 8   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N22_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N22_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N19__0_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N19__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USLT_MUX_MEM_CONTROLLER1 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11__1_SDELAY 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER1_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER1__1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER1__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_SDELAY 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7__0_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER1__1_SDELAY 1   // rule_0.20
