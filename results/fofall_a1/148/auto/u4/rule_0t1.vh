// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/u4_crcu8_2_0t1/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 205 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 215 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/u4_crcu8_2_0t1/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 205 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 215 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 4   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMUX2 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USELECT7 6   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N88_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N88_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N97_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N97_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI4 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N102_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N102_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N99__0_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N99__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__1 4   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__2 4   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N14__2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 0   // rule_0.20
