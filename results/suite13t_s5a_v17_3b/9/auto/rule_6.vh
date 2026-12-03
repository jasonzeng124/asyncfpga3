// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_fir_3_6/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 179 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_fir_3_6/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 179 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_USETUP 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_UCO 10   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_USETUP 7   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_USETUP 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 5   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USUBI0 5   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UADDI0 32   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 7   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N24_FOLINK 6   // race_pad: latch-fed steer split kappa below 0.13
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N24_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N21__0_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N21__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1 3   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_UACK 0   // rule_0.20
