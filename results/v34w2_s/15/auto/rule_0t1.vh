// merge_rules.py: per line the largest proposal of rule_slow, rule_fast
// corner_audit.py /tmp/task/runs/ca/p8_bit_count_4_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 273 ps. ONE route: re-route and run the full stack before using it.  [rule_slow]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 446 ps, floor file none  [rule_slow]
// corner_audit.py /tmp/task/runs/ca/p8_bit_count_4_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 114 ps. ONE route: re-route and run the full stack before using it.  [rule_fast]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 191 ps, floor file none  [rule_fast]
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 14   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 4   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 12   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UORI6 104   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N116_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N116_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N117_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N117_FOLINK_UACK 4   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N120_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N120_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX2 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1__1 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1__1_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11_UACK 4   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N7_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8_UACK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8_SDELAY 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_3 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_3_UACK 3   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_3_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_5 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_5_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_5_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_7 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_7_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_9 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_9_UACK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_9_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11_SDELAY 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 5   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_SDELAY 2   // rule_slow
