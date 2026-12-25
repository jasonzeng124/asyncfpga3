| trial | route | knobs | P ps (vs base) | binding loop hs wire (% of P) | rest of P: matched line + cells (vs base) | base loop's arcs here, like for like | 10 worst cycles: mean hs wire (vs base) | binding stages now | sdf |
|---|---|---|---|---|---|---|---|---|---|
| cl1_ctrl | countloop_s1 | none (control) | 47103 (+0.0 %) | 20246 (43.0 %) | 26857 (+0.0 %) | 20246 (+0.0 %) | 19852 (+0.0 %) | ulink_n54__6, ulink_n_trueResult_22 | a4ab2155 |
| cl1_cnode | countloop_s1 | CNODE=1 | 49418 (+4.9 %) | 22400 (45.3 %) | 27018 (+0.6 %) | 21948 (+10.0 %) | 21958 (+10.6 %) | ulink_n54__6, ulink_n_trueResult_22 | 545c9008 |
| cl1_enc | countloop_s1 | EN_C=0.5 | 46045 (-2.2 %) | 19388 (42.1 %) | 26657 (-0.7 %) | 19584 (-1.8 %) | 19040 (-4.1 %) | ulink_n54__6, ulink_n_trueResult_22 | 46449ddb |
| cl1_cnen | countloop_s1 | CNODE=1 EN_C=0.5 | 44661 (-5.2 %) | 18108 (40.5 %) | 26553 (-1.1 %) | 16174 (-18.9 %) | 17769 (-10.5 %) | ulink_n51__3, ulink_n_trueResult_22 | 0af7447b |
| cl1_cn25 | countloop_s1 | CNODE=1 EN_C=0.25 | 47218 (+0.2 %) | 20866 (44.2 %) | 26352 (-1.9 %) | 17072 (-15.7 %) | 20046 (+1.0 %) | ulink_n51__1, ulink_n_trueResult_22 | e5e8f6d2 |
| cl1_cn0 | countloop_s1 | CNODE=1 EN_C=0 | 45484 (-3.4 %) | 19658 (43.2 %) | 25826 (-3.8 %) | 18512 (-7.2 %) | 19300 (-2.8 %) | ulink_n54__4, ulink_n_trueResult_22 | 2d85977e |
| cl1_cstar | countloop_s1 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 46388 (-1.5 %) | 19487 (42.0 %) | 26901 (+0.2 %) | 17305 (-13.3 %) | 18099 (-8.8 %) | ulink_n51__4, ulink_n_trueResult_22 | 988691fc |
| cl1_graph | countloop_s1 | GRAPH=<route's flow graph> | build failed after 128 s, as vs1_graph's (its pnr log was overwritten before trial.sh kept it) | | | | | | |
| cl1_gpo | countloop_s1 | GRAPH=<route's flow graph> GRAPH_PLACE_ONLY=1 | 42289 (-10.2 %) | 18337 (43.4 %) | 23952 (-10.8 %) | 17934 (-10.1 %) | 17967 (-9.5 %) | ulink_n51__3, ulink_n_trueResult_22 | 793b2c62 |
| cl1_gx2 | countloop_s1 | GRAPH=<the seed-2 route's flow graph> GRAPH_PLACE_ONLY=1 | 42114 (-10.6 %) | 17967 (42.7 %) | 24147 (-10.1 %) | 17670 (-11.4 %) | 17706 (-10.8 %) | ulink_n51__8, ulink_n_trueResult_22 | d6974b07 |
| cl2_cnen | countloop_s2 | CNODE=1 EN_C=0.5 | 44462 (-3.8 %) | 20291 (45.6 %) | 24171 (-0.5 %) | 18431 (-15.9 %) | 19966 (-6.5 %) | ulink_n51__5, ulink_n_trueResult_22 | 1cf6f44c |
| cl2_cstar | countloop_s2 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 43333 (-6.2 %) | 19822 (45.7 %) | 23511 (-3.2 %) | 17344 (-20.9 %) | 19107 (-10.5 %) | ulink_n54__6, ulink_n_trueResult_22 | f01b3bfe |
| vs1_cnen | varshift_s1 | CNODE=1 EN_C=0.5 | 46470 (-9.5 %) | 8752 (18.8 %) | 37718 (+15.1 %) | 11402 (-30.5 %) | 12632 (-25.5 %) | ulink_n57, ulink_n65__2, ulink_n_trueResult_24 | 2396aa10 |
| vs1_cstar | varshift_s1 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 51146 (-0.4 %) | 16554 (32.4 %) | 34592 (+5.6 %) | 15039 (-19.2 %) | 14478 (-14.6 %) | ulink_n56__2, ulink_n_trueResult_24 | f8fa45c9 |
| vs1_graph | varshift_s1 | GRAPH=<route's flow graph> | nextpnr dumped core in router2's second route (after the in-place sizer) | | | | | | |
| vs1_gpo | varshift_s1 | GRAPH=<route's flow graph> GRAPH_PLACE_ONLY=1 | 49877 (-2.9 %) | 15785 (31.6 %) | 34092 (+4.0 %) | 15655 (-15.8 %) | 13908 (-18.0 %) | ulink_n60__1, ulink_n_trueResult_24 | 9ef42780 |
| vs1_gx2 | varshift_s1 | GRAPH=<the seed-2 route's flow graph> GRAPH_PLACE_ONLY=1 | 48509 (-5.6 %) | 15866 (32.7 %) | 32643 (-0.4 %) | 15720 (-15.5 %) | 14570 (-14.0 %) | ulink_n60__2, ulink_n_trueResult_24 | 9be83e60 |
| vs2_cnen | varshift_s2 | CNODE=1 EN_C=0.5 | 50087 (+0.9 %) | 18091 (36.1 %) | 31996 (+9.6 %) | 16143 (-21.0 %) | 16340 (-14.8 %) | ulink_n60__1, ulink_n_trueResult_24 | a6aa5774 |
| vs2_cstar | varshift_s2 | CNODE=1 EN_C=0.5 HEAP_CSTAR=1 | 51766 (+4.3 %) | 18008 (34.8 %) | 33758 (+15.6 %) | 15736 (-23.0 %) | 16635 (-13.3 %) | ulink_n_trueResult_24 | f302a794 |
