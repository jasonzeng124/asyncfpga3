// merge_rules.py: per line the largest proposal of rule_slow, rule_fast
// corner_audit.py /tmp/task/runs/ca/su_sumi3_mem_3_2t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 273 ps. ONE route: re-route and run the full stack before using it.  [rule_slow]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 403 ps, floor file none  [rule_slow]
// corner_audit.py /tmp/task/runs/ca/su_sumi3_mem_3_2t1/seed1: per-line proposal at corner b1_c0_i0, guards lo 1.000 hi 1.000, rule-A guard max(0.000*t, 0), slack 0, floor 1; c_lo 114 ps. ONE route: re-route and run the full stack before using it.  [rule_fast]
// CA_SIZERULE=1 (sizerule1, research/data/sizerule/README.md): c_mlo 169 ps, floor file none  [rule_fast]
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_USETUP 10   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM0_UCO 11   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_USETUP 9   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UMEM1_UCO 10   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMEM_CONTROLLER1_UHOLD 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX0 3   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UMUX1 5   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK 5   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_OLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK 5   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UCONTROL_MERGE0_RLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD0_TOKLINK 6   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD0_TOKLINK_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD0_TOKLINK_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UADDI1 7   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_UADDI2 51   // rule_fast
`define BD_SZ_BRIDGE_I_UDUT_UCMPI0 7   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N30_FOLINK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N30_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27__0_FOLINK 6   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N27__0_FOLINK_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N11_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0 4   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__0_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1 5   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N12__1_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N4_UACK 5   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N5_UACK 5   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__0_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__2 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N8__2_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_1 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_1_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_DATARESULT_1_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_SDELAY 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_UACK 1   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_2_SDELAY 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_4_UACK 0   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N31__1_FOLINK 2   // rule_slow
`define BD_SZ_BRIDGE_I_UDUT_ULINK_N31__1_FOLINK_UACK 1   // rule_slow
