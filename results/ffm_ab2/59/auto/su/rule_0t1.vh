// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_test_memory_18_3_0t1/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 214 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_test_memory_18_3_0t1/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 130 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 214 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_UCO 14   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_USETUP 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_UCO 13   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_USETUP 7   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_USETUP 5   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_UCO 12   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UADDI0 32   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N20_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N20_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__0_FOLINK 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N17__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USLT_MUX_MEM_CONTROLLER3 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__3_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_6_STDONE 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_6_STDONE_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_6_STDONE_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_3_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_5 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_5_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER3_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER3_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER3__1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER3__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER3__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER3__0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER3__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER3__1 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER3__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER3__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8_UACK 0   // rule_0.20
