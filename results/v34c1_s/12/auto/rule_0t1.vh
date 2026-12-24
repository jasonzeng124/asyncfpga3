// merge_rules.py: per line the largest proposal of rule_slow, rule_fast
// corner_audit.py /tmp/task/runs/ca/su_test_memory_12_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 275 ps. ONE route: re-route and run the full stack before using it.  [rule_slow]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 521 ps, floor file none  [rule_slow]
// corner_audit.py /tmp/task/runs/ca/su_test_memory_12_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 115 ps. ONE route: re-route and run the full stack before using it.  [rule_fast]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 224 ps, floor file none  [rule_fast]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 9   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 8   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 11   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 9   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N25_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N25_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N22__0_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N22__0_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10_UACK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_UACK 0   // rule_slow
