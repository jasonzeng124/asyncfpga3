| kernel | arm | weighted nets | sdf | P ps | dP % | latency ns | dlat % | bits | main line: elements, binding data @0.31 ps | lines on cycle ps (% of P) | cycle lines: elements |
|---|---|---|---|---|---|---|---|---|---|---|---|
| countloop | base_ip | - (tc/x34) | 254909f6 | 16166 | +0.0 | 2460 | +0.0 | EQUIVALENT | uxori3 15, data 7779 | 6493 (40.2 %) | ulink_n_trueresult_22_uack 1, uxori3 15, ulink_n81_folink 5 |
| countloop | cw8_ip | cycle 14 (cyc lever) | 48dfc394 | 15359 | -5.0 | 2400 | -2.4 | EQUIVALENT | uxori3 18, data 8032 | 6772 (44.1 %) | ucontrol_merge2_olink 2, ulink_n59__1 5, umux0 2, ucmpi2 13, ulink_n81_folink 3 |
| countloop | cl_dp8 | dp 19 | 933538b6 | 16482 | +2.0 | 2508 | +2.0 | EQUIVALENT | uxori3 16, data 7888 | 6046 (36.7 %) | uxori3 16, ulink_n_trueresult_22_uack 1 |
| collatz | col_base | - (tc/x34) | 1fbb40b9 | 24114 | +0.0 | 10860 | +0.0 | EQUIVALENT | uori2 42, data 13775 | 15771 (65.4 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 3, umux1 3, uori2 42, ulink_n98_folink 3 |
| collatz | col_dp8 | dp 23 | 71c7a4ab | 24008 | -0.4 | 10872 | +0.1 | EQUIVALENT | uori2 36, data 12720 | 14755 (61.5 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 3, umux1 4, uori2 36, ulink_n98_folink 4 |
| collatz | col_cw8 | cycle 21 | d6e17d36 | 24969 | +3.5 | 11208 | +3.2 | EQUIVALENT | uori2 42, data 13541 | 17179 (68.8 %) | uori2 42, ulink_n98_folink 2, ucontrol_merge0 1, ucontrol_merge0_olink 2, ulink_n15__0 5, umux0 4 |
| collatz | col_un8 | dp+cycle 44 | 6bb9b738 | 22984 | -4.7 | 10332 | -4.9 | EQUIVALENT | uori2 36, data 13123 | 15542 (67.6 %) | ucontrol_merge0_olink 2, ulink_n15__0 3, umux0 5, uori2 36, ulink_n98_folink 3, ucontrol_merge0 1 |
| collatz | col_co8 | cone5 49 | 79c3f915 | 24757 | +2.7 | 11112 | +2.3 | EQUIVALENT | uori2 38, data 12463 | 14720 (59.5 %) | ucontrol_merge0_olink 2, ulink_n15__1_sdelay 1, ulink_n15__1 4, umux1 4, uori2 38, ulink_n98_folink 3 |
| collatz | col_cu8 | cone5+cycle 70 | 0da3b07a | 23313 | -3.3 | 10524 | -3.1 | EQUIVALENT | uori2 37, data 13745 | 15202 (65.2 %) | ulink_n98_folink 2, ucontrol_merge0 1, ucontrol_merge0_olink 2, ulink_n15__0 3, umux0 5, uori2 37 |
