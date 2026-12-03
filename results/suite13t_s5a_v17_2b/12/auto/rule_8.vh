// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_if_convert_2_8/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 131 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 236 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_if_convert_2_8/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 131 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 236 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_USETUP 6   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM0_UCO 10   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_USETUP 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UMEM1_UCO 10   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER2_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_USETUP 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM0_UCO 10   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_USETUP 4   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UMEM1_UCO 11   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER3_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__1_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__1_FOLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI1 43   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N21_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N21_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N24_FOLINK 2   // race_pad: latch-fed steer split kappa below 0.13
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N24_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USLT_MUX_MEM_CONTROLLER2 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__1_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__2_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N3_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6__3_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_1_STDONE 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_1_STDONE_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_ADDRESSRESULT_1_STDONE_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER2 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER2_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_BACK_MEM_CONTROLLER2_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER2__1 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER2__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_COND_MEM_CONTROLLER2__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER2__0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER2__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER2__1 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER2__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_SLT_IDX_MEM_CONTROLLER2__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_3 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_3_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__2_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__2_FOLINK_UACK 0   // rule_0.20
