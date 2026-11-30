// merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
// corner_audit.py /tmp/task/runs/ca/su_if_loop_1_2_0/seed1: per-line proposal at corner b0.2_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 179 ps. ONE route: re-route and run the full stack before using it.  [rule_0.20]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 223 ps, floor file none  [rule_0.20]
// corner_audit.py /tmp/task/runs/ca/su_if_loop_1_2_0/seed1: per-line proposal at corner b0.31_c1_i0.20, guards lo 0.900 hi 1.100, rule-A guard max(0.030*t, 50), slack 0, floor 1; c_lo 179 ps. ONE route: re-route and run the full stack before using it.  [rule_0.31]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 223 ps, floor file none  [rule_0.31]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 12   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 12   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 10   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 3   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX2 5   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__0_FOLINK 4   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_USELECT0 7   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_UCMPI2 15   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N30_FOLINK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N30_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29__0_FOLINK 6   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N29__0_FOLINK_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UMUX3 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE1 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N1__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N15__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__0 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__1 4   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__2 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N16__2_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N6_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__1 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__1_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__1_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_7 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_7_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_FALSERESULT_7_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_13 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_13_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_INDEX_13_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_0_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_10 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_10_UACK 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_UACK 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_6_SDELAY 1   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8 0   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8_UACK 2   // rule_0.20
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_8_SDELAY 2   // rule_0.31
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__0_FOLINK 1   // new line (BDC_FORK_OUT_LINK=n10__0,n15__0,n29__0,n30,n31__2, estimate x 0.3)
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N10__0_FOLINK_UACK 2   // new line (BDC_FORK_OUT_LINK=n10__0,n15__0,n29__0,n30,n31__2, estimate x 0.3)
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N31__2_FOLINK 1   // new line (BDC_FORK_OUT_LINK=n10__0,n15__0,n29__0,n30,n31__2, estimate x 0.3)
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N31__2_FOLINK_UACK 2   // new line (BDC_FORK_OUT_LINK=n10__0,n15__0,n29__0,n30,n31__2, estimate x 0.3)
