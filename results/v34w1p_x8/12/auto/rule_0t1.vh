// merge_rules.py: per line the largest proposal of rule_slow, rule_fast
// corner_audit.py /tmp/task/runs/ca/u8_crcu8_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 557 ps. ONE route: re-route and run the full stack before using it.  [rule_slow]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 557 ps, floor file none  [rule_slow]
// corner_audit.py /tmp/task/runs/ca/u8_crcu8_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 221 ps. ONE route: re-route and run the full stack before using it.  [rule_fast]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 221 ps, floor file none  [rule_fast]
`define BD_SZ_BRIDGE_I_UDUT_USELECT15 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG0 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG0_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG1 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG1_UACK 1   // rule_slow
