// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_while_loop_3_1_0t1/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 231 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_while_loop_3_1_0t1/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 231 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 12   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 13   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 6   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__0_FOLINK 34   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UANDI2 44   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N43_FOLINK 40   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N43_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N44_FOLINK 37   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N44_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N45_FOLINK 63   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N45_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__0 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__1 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__3_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9__4_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_SDELAY 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_UACK 0   // rule_0.20
