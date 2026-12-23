// merge_rules.py: per line the largest proposal of rule_slow, rule_fast
// corner_audit.py /tmp/task/runs/ca/u4_test_memory_12_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 273 ps. ONE route: re-route and run the full stack before using it.  [rule_slow]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 344 ps, floor file none  [rule_slow]
// corner_audit.py /tmp/task/runs/ca/u4_test_memory_12_1_0t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 114 ps. ONE route: re-route and run the full stack before using it.  [rule_fast]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 146 ps, floor file none  [rule_fast]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 10   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 11   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 9   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 9   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_OLINK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_OLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_RLINK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_RLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCMPI1 7   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N38_FOLINK 4   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N38_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N35__0_FOLINK 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N35__0_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10_UACK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_12 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_12_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_14 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_14_UACK 0   // rule_slow
