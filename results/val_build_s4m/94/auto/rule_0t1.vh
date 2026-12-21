// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/u4_test_memory_12_4_0t1/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 131 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 225 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/u4_test_memory_12_4_0t1/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 131 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 225 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 7   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 10   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 7   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 13   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__1_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_RLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE2_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI1 6   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N38_FOLINK 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N38_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N35__0_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N35__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N13__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_11_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_12 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_12_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_14 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_14_UACK 0   // rule_0.20
