// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py $RUNS/ca/su_test_memory_2_3_7/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 194 ps, floor file none  [rule_0.20]
// corner_audit.py $RUNS/ca/su_test_memory_2_3_7/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 194 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 6   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 13   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 7   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 12   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 9   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6_FOLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5__0_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__0_FOLINK 36   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UADDI1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UADDI2 7   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCMPI1 11   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29_FOLINK 5   // race_pad: latch-fed steer split kappa below 0.13
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28__0_FOLINK 6   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N28__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11__2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11__2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__1 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ARG1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_10 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_10_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8_SDELAY 1   // rule_0.20
