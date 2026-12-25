
#### countloop_s1: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br15.uack | ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | X30Y86 -> X20Y97 | 21 | linkC | 1235+124 | 1235+124 | 0.95 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | uxori7.ujoin.chunk[1].g4.u.u | X20Y97 -> X33Y92 | 18 | joinC | 1724+124 | 1724+124 | 0.95 |
| uxori7.ujoin.chunk[1].g4.u.u | uxori7.ujoin.utop.gt.chunk[0].g4.u.u | X33Y92 -> X31Y84 | 10 | joinC | 772+124 | 772+124 | 0.95 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | uxori7.ujoin.utop.gt.utop.g2.u.u | X31Y84 -> X35Y93 | 13 | joinC | 954+124 | 954+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.udly.chain.g[36].u | X35Y93 -> X39Y93 | 4 | line | - | 1319+124 | 0.95 |
| chain uxori7 | (38 arcs inside the line) |  |  | line | 17503+4588 | 297+124 |  |
| uxori7.udly.chain.g[37].u | ucond_br15_j.u.g2.u.u | X41Y93 -> X37Y72 | 25 | steerjoin | 1522+124 | 1522+124 | 0.95 |
| ucond_br15_j.u.g2.u.u | ucond_br15.u$LUT6 | X37Y72 -> X37Y72 | 0 | steer | 678+124 | 678+124 | 0.95 |
| ucond_br15.u$LUT6 | ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | X37Y72 -> X32Y72 | 5 | linkC | 907+124 | 907+124 | 0.00 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_22.stage[0].u.uack.chain~ | X32Y72 -> X30Y72 | 2 | dack | 546+124 | 546+124 | 0.50 |
| ulink_n_trueResult_22.stage[0].u.uack.chain~ | ucond_br15.uack | X30Y72 -> X30Y86 | 14 | steer_ackOR | 977+124 | 977+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.uor | X35Y93 -> X42Y98 | 12 | uor | 1374+124 | - | 0.95 |
| uxori7.uor | uxori7.udly.chain.g[0].u | X42Y98 -> X42Y98 | 0 | line | 664+124 | - | 0.95 |

#### countloop_s1: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br15.uack | steer_ackOR | X30Y86 | single | X31Y89 (4) | ctl | X30Y72 (14) | loopline | loop 1: 3% / 0% @X20Y97 d21; loopline 1: 3% / 60% @X30Y72 d14; ctl 36: 95% / 40% @X30Y87 d1 |
| ulink_n54__6.stage[1].u.ctl.u.u$LUT6 | linkC | X20Y97 | cl4 C2 lat2 | X27Y96 (8) | enable | X22Y97 (2) | line | enable 30: 83% / 16% @X26Y96 d7; latch 4: 0% / 8% @X20Y98 d1; loop 3: 8% / 1% @X31Y88 d20; line 3: 8% / 47% @X21Y97 d1; data 6: 0% / 11% @X31Y91 d17; ctl 0: 0% / 17% @- d- |
| uxori7.ujoin.chunk[1].g4.u.u | joinC | X33Y92 | single | X31Y94 (4) | ctl | X31Y84 (10) | enable | enable 0: 0% / 68% @- d-; loop 2: 40% / 26% @X26Y90 d9; line 0: 0% / 4% @- d-; ctl 3: 60% / 2% @X34Y94 d3 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | joinC | X31Y84 | single | X33Y89 (7) | ctl | X33Y89 (7) | ctl | loop 2: 40% / 34% @X34Y92 d11; ctl 3: 60% / 66% @X32Y86 d3 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | joinC | X35Y93 | single | X42Y94 (8) | loopline | X31Y84 (13) | loop | enable 0: 0% / 32% @- d-; loop 2: 5% / 35% @X36Y91 d3; loopline 37: 93% / 32% @X42Y94 d8; line 0: 0% / 1% @- d-; ctl 1: 3% / 1% @X18Y81 d29 |
| uxori7.udly.chain.g[36].u | line | X39Y93 | single | X39Y93 (0) | loopline | X39Y93 (0) | loopline | loop 1: 33% / 1% @X35Y93 d4; loopline 2: 67% / 99% @X40Y93 d1 |
| uxori7.udly.chain.g[37].u | line | X41Y93 | single | X37Y93 (4) | loop | X39Y93 (2) | loopline | loop 2: 67% / 9% @X36Y82 d16; loopline 1: 33% / 91% @X39Y93 d2 |
| ucond_br15_j.u.g2.u.u | steerjoin | X37Y72 | single | X37Y72 (0) | data | X39Y73 (3) | line | loop 1: 25% / 20% @X37Y72 d0; loopline 1: 25% / 30% @X41Y93 d25; line 1: 25% / 30% @X39Y73 d3; data 1: 25% / 20% @X37Y72 d0 |
| ucond_br15.u$LUT6 | steer | X37Y72 | cl5 C2 data2 lat1 with ulink_n102__5_folink | X37Y72 (0) | loop | X37Y72 (0) | loop | loop 5: 50% / 39% @X34Y79 d10; line 4: 50% / 24% @X39Y68 d6; data 2: 0% / 3% @X28Y70 d11; ctl 3: 0% / 34% @X29Y71 d9 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.~ | linkC | X32Y72 | cl4 C2 lat2 | X26Y76 (10) | enable | X32Y72 (0) | line | enable 30: 75% / 7% @X26Y77 d11; latch 4: 0% / 15% @X34Y75 d5; loop 2: 0% / 6% @X37Y72 d5; line 2: 14% / 68% @X32Y72 d0; data 4: 0% / 3% @X25Y79 d14; ext 2: 11% / 0% @X13Y18 d73 |
| ulink_n_trueResult_22.stage[0].u.uack.c~ | dack | X30Y72 | single | X30Y86 (14) | loop | X30Y86 (14) | loop | enable 0: 0% / 1% @- d-; loop 2: 100% / 99% @X30Y86 d14 |
| uxori7.uor | uor | X42Y98 | single | X35Y93 (12) | loop | X42Y98 (0) | loopline | loop 1: 50% / 2% @X35Y93 d12; loopline 1: 50% / 98% @X42Y98 d0 |
| uxori7.udly.chain.g[0].u | line | X42Y98 | single | X42Y98 (0) | loopline | X42Y98 (0) | loop | loop 1: 50% / 67% @X42Y98 d0; loopline 1: 50% / 33% @X42Y98 d0 |

#### countloop_s1: every link stage's worst cycle (60 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 47103 | 20 | 20246 | 44 % | 25 % | 9 % | ulink_n54__6,ulink_n_trueResult_22 |
| 199 | 46904 | 20 | 20047 | 43 % | 24 % | 9 % | ulink_n54__2 |
| 313 | 46790 | 20 | 19933 | 41 % | 25 % | 9 % | ulink_n51__3 |
| 331 | 46772 | 20 | 19915 | 42 % | 24 % | 9 % | ulink_n51__1 |
| 368 | 46735 | 20 | 19878 | 42 % | 25 % | 9 % | ulink_n51__2 |
| 461 | 46642 | 20 | 19785 | 45 % | 22 % | 9 % | ulink_n51__7 |
| 495 | 46608 | 20 | 19751 | 42 % | 22 % | 9 % | ulink_n51__6 |
| 508 | 46595 | 20 | 19738 | 44 % | 23 % | 9 % | ulink_n54__8 |
| 531 | 46572 | 20 | 19715 | 40 % | 24 % | 9 % | ulink_n54__5 |
| 728 | 46375 | 20 | 19518 | 39 % | 24 % | 9 % | ulink_n54__4 |
| 737 | 46366 | 20 | 19509 | 41 % | 22 % | 9 % | ulink_n54__3 |
| 797 | 46306 | 20 | 19449 | 39 % | 23 % | 9 % | ulink_n51__4 |
| all 60 | | | 904624 | 38 % | 15 % | 10 % | |

#### countloop_s1: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 20246 | 21381 | 13689.0 | 14789 | 47103 | 48203 |
| EN_C=0.5 | 20246 | 21381 | 13689.0 | 14789 | 47103 | 48203 |
| CNODE | 20246 | 21562 | 13689.0 | 14785 | 47103 | 48199 |
| CNODE+EN_C=0.5 | 20246 | 20128 | 13689.0 | 13728 | 47103 | 47142 |
| CNODE+EN_C=0.5+LOOP_C=1 | 20246 | 20128 | 13689.0 | 13728 | 47103 | 47142 |

#### varshift_s1: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br16.uack | ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | X32Y78 -> X28Y73 | 9 | linkC | 1682+124 | 1682+124 | 0.95 |
| ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | uxori15.ujoin.chunk[3].g3.u.u | X28Y73 -> X26Y85 | 14 | joinC | 1361+124 | 1361+124 | 0.95 |
| uxori15.ujoin.chunk[3].g3.u.u | uxori15.ujoin.utop.g4.u.u | X26Y85 -> X25Y95 | 11 | joinC | 1337+124 | 1337+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.udly.chain.g[49].u | X25Y95 -> X35Y99 | 14 | line | - | 2207+124 | 0.95 |
| uxori15.udly.chain.g[49].u | ucond_br16_j.u.g2.u.u | X35Y99 -> X34Y78 | 22 | steerjoin | 1683+124 | 1683+124 | 0.95 |
| ucond_br16_j.u.g2.u.u | ucond_br16.u$LUT6 | X34Y78 -> X34Y78 | 0 | steer | 293+124 | 293+124 | 0.95 |
| ucond_br16.u$LUT6 | ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | X34Y78 -> X30Y78 | 4 | linkC | 759+124 | 759+124 | 0.00 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_24.stage[0].u.uack.chain~ | X30Y78 -> X32Y78 | 2 | dack | 414+124 | 414+124 | 0.52 |
| ulink_n_trueResult_24.stage[0].u.uack.chain~ | ucond_br16.uack | X32Y78 -> X32Y78 | 0 | steer_ackOR | 669+124 | 669+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.uor | X25Y95 -> X41Y99 | 20 | uor | 1716+124 | - | 0.95 |
| uxori15.uor | uxori15.udly.chain.g[0].u | X41Y99 -> X40Y99 | 1 | line | 491+124 | - | 0.95 |
| chain uxori15 | (49 arcs inside the line) |  |  | line | 22128+6076 | - |  |

#### varshift_s1: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br16.uack | steer_ackOR | X32Y78 | single | X26Y80 (8) | ctl | X32Y78 (0) | loopline | loop 1: 4% / 0% @X28Y73 d9; loopline 1: 4% / 66% @X32Y78 d0; ctl 24: 92% / 34% @X26Y82 d10 |
| ulink_n60__1.stage[1].u.ctl.u.u$LUT6 | linkC | X28Y73 | cl4 C2 lat2 | X28Y69 (4) | enable | X29Y73 (1) | line | enable 30: 83% / 3% @X27Y69 d5; latch 4: 0% / 11% @X28Y68 d5; loop 3: 8% / 1% @X30Y80 d9; line 3: 8% / 66% @X27Y72 d2; data 3: 0% / 12% @X29Y68 d6; ctl 0: 0% / 7% @- d- |
| uxori15.ujoin.chunk[3].g3.u.u | joinC | X26Y85 | single | X25Y85 (1) | loop | X25Y90 (6) | enable | enable 0: 0% / 53% @- d-; loop 2: 50% / 21% @X26Y84 d1; line 0: 0% / 2% @- d-; ctl 2: 50% / 24% @X30Y88 d7 |
| uxori15.ujoin.utop.g4.u.u | joinC | X25Y95 | single | X40Y96 (16) | loopline | X25Y85 (10) | ctl | loop 2: 4% / 20% @X34Y92 d12; loopline 49: 91% / 19% @X39Y97 d16; data 0: 0% / 1% @- d-; ctl 3: 6% / 60% @X25Y85 d10 |
| uxori15.udly.chain.g[49].u | line | X35Y99 | single | X34Y95 (5) | loop | X35Y99 (0) | loopline | loop 2: 67% / 6% @X30Y86 d18; loopline 1: 33% / 94% @X35Y99 d0 |
| ucond_br16_j.u.g2.u.u | steerjoin | X34Y78 | single | X34Y78 (0) | data | X34Y79 (1) | line | loop 1: 25% / 17% @X34Y78 d0; loopline 1: 25% / 26% @X35Y99 d22; line 1: 25% / 39% @X34Y79 d1; data 1: 25% / 17% @X34Y78 d0 |
| ucond_br16.u$LUT6 | steer | X34Y78 | cl5 C2 data2 lat1 with ulink_n143__5_folink | X34Y78 (0) | loop | X34Y78 (0) | loop | loop 5: 50% / 42% @X33Y78 d1; line 4: 50% / 21% @X36Y78 d2; data 2: 0% / 2% @X30Y68 d14; ctl 3: 0% / 35% @X30Y72 d10 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.~ | linkC | X30Y78 | cl4 C2 lat2 | X28Y82 (6) | enable | X30Y78 (0) | line | enable 30: 64% / 5% @X29Y84 d7; latch 4: 0% / 17% @X32Y80 d4; loop 2: 0% / 6% @X34Y78 d4; loopline 2: 1% / 0% @X33Y80 d5; line 2: 17% / 65% @X30Y78 d0; data 4: 6% / 7% @X29Y72 d7; ext 2: 13% / 0% @X11Y46 d51 |
| ulink_n_trueResult_24.stage[0].u.uack.c~ | dack | X32Y78 | single | X32Y78 (0) | loop | X32Y78 (0) | loop | loop 2: 100% / 99% @X32Y78 d0 |
| uxori15.uor | uor | X41Y99 | single | X25Y95 (20) | loop | X40Y99 (1) | loopline | loop 1: 50% / 2% @X25Y95 d20; loopline 1: 50% / 98% @X40Y99 d1 |
| uxori15.udly.chain.g[0].u | line | X40Y99 | single | X40Y99 (0) | loopline | X40Y99 (0) | loop | loop 1: 50% / 60% @X41Y99 d1; loopline 1: 50% / 40% @X40Y99 d0 |

#### varshift_s1: every link stage's worst cycle (45 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 51370 | 17 | 18603 | 45 % | 29 % | 8 % | ulink_n60__1,ulink_n_trueResult_24 |
| 263 | 51107 | 17 | 18340 | 45 % | 28 % | 8 % | ulink_n56__1 |
| 631 | 50739 | 17 | 17972 | 43 % | 28 % | 8 % | ulink_n56__2 |
| 702 | 50668 | 17 | 17901 | 43 % | 27 % | 8 % | ulink_n60__3 |
| 780 | 50590 | 17 | 17823 | 43 % | 29 % | 9 % | ulink_n60__2 |
| 808 | 50562 | 17 | 17795 | 45 % | 15 % | 9 % | ulink_n56__3 |
| 996 | 50374 | 17 | 17607 | 45 % | 15 % | 9 % | ulink_n60__4 |
| 1360 | 50010 | 17 | 17243 | 43 % | 16 % | 9 % | ulink_n56__4 |
| 1852 | 49518 | 17 | 16751 | 43 % | 16 % | 9 % | ulink_n57 |
| 4275 | 47095 | 12 | 9485 | 52 % | 0 % | 8 % | ulink_n65__2 |
| 4611 | 46759 | 13 | 10620 | 58 % | 0 % | 7 % | ulink_n_trueResult_24 |
| 7286 | 44084 | 12 | 11937 | 67 % | 23 % | 6 % | ulink_n60__1 |
| all 45 | | | 628759 | 34 % | 10 % | 12 % | |

#### varshift_s1: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 18603 | 20889 | 13170.0 | 14346 | 51370 | 52546 |
| EN_C=0.5 | 18603 | 19945 | 13170.0 | 13520 | 51370 | 51720 |
| CNODE | 18603 | 21059 | 13170.0 | 14254 | 51370 | 52454 |
| CNODE+EN_C=0.5 | 18603 | 18882 | 13170.0 | 12372 | 51370 | 50572 |
| CNODE+EN_C=0.5+LOOP_C=1 | 18603 | 18882 | 13170.0 | 12372 | 51370 | 50572 |

#### countloop_s2: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br15.uack | ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | X37Y88 -> X24Y75 | 26 | linkC | 1639+124 | 1639+124 | 0.95 |
| ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | uxori7.ujoin.chunk[2].g4.u.u | X24Y75 -> X29Y85 | 15 | joinC | 1492+124 | 1492+124 | 0.95 |
| uxori7.ujoin.chunk[2].g4.u.u | uxori7.ujoin.utop.gt.chunk[0].g4.u.u | X29Y85 -> X31Y95 | 12 | joinC | 905+124 | 905+124 | 0.95 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | uxori7.ujoin.utop.gt.utop.g2.u.u | X31Y95 -> X35Y96 | 5 | joinC | 730+124 | 730+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.udly.chain.g[36].u | X35Y96 -> X38Y95 | 4 | line | - | 2194+124 | 0.95 |
| uxori7.udly.chain.g[36].u | ucond_br15_j.u.g2.u.u | X38Y95 -> X36Y73 | 24 | steerjoin | 2017+124 | 2017+124 | 0.95 |
| ucond_br15_j.u.g2.u.u | ucond_br15.u$LUT6 | X36Y73 -> X36Y73 | 0 | steer | 678+124 | 678+124 | 0.95 |
| ucond_br15.u$LUT6 | ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | X36Y73 -> X38Y85 | 14 | linkC | 1075+124 | 1075+124 | 0.00 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_22.stage[0].u.uack.chain~ | X38Y85 -> X42Y88 | 7 | dack | 774+124 | 774+124 | 0.74 |
| ulink_n_trueResult_22.stage[0].u.uack.chain~ | ucond_br15.uack | X42Y88 -> X37Y88 | 5 | steer_ackOR | 551+124 | 551+124 | 0.95 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | uxori7.uor | X35Y96 -> X43Y97 | 9 | uor | 1017+124 | - | 0.95 |
| uxori7.uor | uxori7.udly.chain.g[0].u | X43Y97 -> X43Y97 | 0 | line | 483+124 | - | 0.95 |
| chain uxori7 | (36 arcs inside the line) |  |  | line | 15722+4464 | - |  |

#### countloop_s2: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br15.uack | steer_ackOR | X37Y88 | single | X28Y88 (9) | ctl | X42Y88 (5) | loopline | loop 1: 3% / 0% @X24Y75 d26; loopline 1: 3% / 60% @X42Y88 d5; ctl 36: 95% / 40% @X29Y87 d9 |
| ulink_n54__4.stage[1].u.ctl.u.u$LUT6 | linkC | X24Y75 | cl4 C2 lat2 | X24Y78 (3) | enable | X24Y75 (0) | line | enable 30: 83% / 2% @X22Y78 d5; latch 4: 0% / 9% @X24Y73 d2; loop 3: 8% / 2% @X34Y87 d22; line 3: 8% / 71% @X24Y75 d0; data 6: 0% / 12% @X23Y80 d6; ctl 0: 0% / 4% @- d- |
| uxori7.ujoin.chunk[2].g4.u.u | joinC | X29Y85 | single | X28Y87 (3) | ctl | X21Y81 (12) | enable | enable 0: 0% / 70% @- d-; loop 2: 40% / 26% @X28Y85 d1; line 0: 0% / 4% @- d-; ctl 3: 60% / 0% @X25Y86 d5 |
| uxori7.ujoin.utop.gt.chunk[0].g4.u.u | joinC | X31Y95 | single | X33Y95 (2) | ctl | X33Y95 (2) | ctl | loop 2: 40% / 34% @X32Y90 d6; ctl 3: 60% / 66% @X32Y92 d4 |
| uxori7.ujoin.utop.gt.utop.g2.u.u | joinC | X35Y96 | single | X42Y96 (7) | loopline | X31Y95 (5) | loop | enable 0: 0% / 32% @- d-; loop 2: 5% / 34% @X37Y96 d2; loopline 36: 92% / 33% @X42Y96 d7; line 0: 0% / 1% @- d-; ctl 1: 3% / 0% @X30Y75 d26 |
| uxori7.udly.chain.g[36].u | line | X38Y95 | single | X36Y94 (3) | loop | X39Y94 (2) | loopline | loop 2: 67% / 13% @X36Y84 d13; loopline 1: 33% / 87% @X39Y94 d2 |
| ucond_br15_j.u.g2.u.u | steerjoin | X36Y73 | single | X36Y73 (0) | loop | X37Y73 (1) | line | loop 1: 25% / 17% @X36Y73 d0; loopline 1: 25% / 26% @X38Y95 d24; line 1: 25% / 39% @X37Y73 d1; data 1: 25% / 17% @X36Y73 d0 |
| ucond_br15.u$LUT6 | steer | X36Y73 | cl5 C2 data2 lat1 with ulink_n102__5_folink | X37Y73 (1) | loop | X36Y73 (0) | loop | loop 5: 42% / 42% @X36Y80 d7; line 4: 42% / 22% @X37Y71 d3; data 2: 16% / 2% @X28Y60 d21; ctl 3: 0% / 34% @X34Y69 d6 |
| ulink_n_trueResult_22.stage[0].u.ctl.u.~ | linkC | X38Y85 | cl4 C2 lat2 | X32Y79 (12) | enable | X38Y85 (0) | line | enable 30: 71% / 1% @X32Y80 d11; latch 4: 0% / 19% @X40Y87 d4; loop 2: 0% / 5% @X36Y73 d14; loopline 2: 1% / 0% @X42Y88 d7; line 2: 16% / 74% @X38Y85 d0; data 4: 0% / 2% @X31Y75 d17; ext 2: 12% / 0% @X21Y47 d55 |
| ulink_n_trueResult_22.stage[0].u.uack.c~ | dack | X42Y88 | single | X37Y88 (5) | loop | X37Y88 (5) | loop | enable 0: 0% / 23% @- d-; loop 2: 100% / 77% @X37Y88 d5 |
| uxori7.uor | uor | X43Y97 | single | X35Y96 (9) | loop | X43Y97 (0) | loopline | loop 1: 50% / 2% @X35Y96 d9; loopline 1: 50% / 98% @X43Y97 d0 |
| uxori7.udly.chain.g[0].u | line | X43Y97 | single | X43Y97 (0) | loop | X43Y97 (0) | loop | loop 1: 50% / 78% @X43Y97 d0; loopline 1: 50% / 22% @X43Y98 d1 |

#### countloop_s2: every link stage's worst cycle (60 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 46206 | 19 | 21916 | 45 % | 22 % | 10 % | ulink_n54__4,ulink_n_trueResult_22 |
| 91 | 46115 | 19 | 21825 | 44 % | 22 % | 10 % | ulink_n54__2 |
| 124 | 46082 | 19 | 21792 | 44 % | 22 % | 10 % | ulink_n54__3 |
| 491 | 45715 | 19 | 21425 | 46 % | 19 % | 10 % | ulink_n54__8 |
| 722 | 45484 | 19 | 21194 | 42 % | 23 % | 10 % | ulink_n51__1 |
| 743 | 45463 | 19 | 21173 | 44 % | 20 % | 10 % | ulink_n54__5 |
| 768 | 45438 | 19 | 21148 | 45 % | 19 % | 10 % | ulink_n54__6 |
| 840 | 45366 | 19 | 21076 | 43 % | 22 % | 10 % | ulink_n51__4 |
| 870 | 45336 | 19 | 21046 | 45 % | 19 % | 10 % | ulink_n51__6 |
| 984 | 45222 | 19 | 20932 | 41 % | 22 % | 10 % | ulink_n51__2 |
| 1132 | 45074 | 19 | 20784 | 42 % | 19 % | 10 % | ulink_n51__3 |
| 1293 | 44913 | 19 | 20623 | 44 % | 19 % | 10 % | ulink_n51__8 |
| all 60 | | | 907559 | 41 % | 14 % | 10 % | |

#### countloop_s2: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 21916 | 23153 | 15019 | 15934 | 46206 | 47121 |
| EN_C=0.5 | 21916 | 22981 | 15019 | 15805 | 46206 | 46992 |
| CNODE | 21916 | 22463 | 15019 | 15158 | 46206 | 46345 |
| CNODE+EN_C=0.5 | 21916 | 21637 | 15019 | 14453 | 46206 | 45640 |
| CNODE+EN_C=0.5+LOOP_C=1 | 21916 | 21637 | 15019 | 14453 | 46206 | 45640 |

#### varshift_s2: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)

| from | to | sites | dist | kind | rise | fall | crit |
|---|---|---|---|---|---|---|---|
| ucond_br16.uack | ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | X37Y86 -> X18Y96 | 29 | linkC | 2403+124 | 2403+124 | 0.95 |
| ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | uxori15.ujoin.chunk[2].g4.u.u | X18Y96 -> X31Y89 | 20 | joinC | 1159+124 | 1159+124 | 0.95 |
| uxori15.ujoin.chunk[2].g4.u.u | uxori15.ujoin.utop.g4.u.u | X31Y89 -> X31Y80 | 9 | joinC | 1120+124 | 1120+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.udly.chain.g[44].u | X31Y80 -> X40Y62 | 27 | line | - | 2839+124 | 0.95 |
| uxori15.udly.chain.g[44].u | ucond_br16_j.u.g2.u.u | X40Y62 -> X40Y63 | 1 | steerjoin | 852+124 | 852+124 | 0.95 |
| ucond_br16_j.u.g2.u.u | ucond_br16.u$LUT6 | X40Y63 -> X36Y63 | 4 | steer | 442+124 | 442+124 | 0.95 |
| ucond_br16.u$LUT6 | ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | X36Y63 -> X36Y65 | 2 | linkC | 576+124 | 576+124 | 0.00 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.u$LU~ | ulink_n_trueResult_24.stage[0].u.uack.chain~ | X36Y65 -> X38Y60 | 7 | dack | 563+124 | 563+124 | 0.12 |
| ulink_n_trueResult_24.stage[0].u.uack.chain~ | ucond_br16.uack | X38Y60 -> X37Y86 | 27 | steer_ackOR | 1688+124 | 1688+124 | 0.95 |
| uxori15.ujoin.utop.g4.u.u | uxori15.uor | X31Y80 -> X39Y64 | 24 | uor | 2470+124 | - | 0.95 |
| uxori15.uor | uxori15.udly.chain.g[0].u | X39Y64 -> X38Y63 | 2 | line | 658+124 | - | 0.95 |
| chain uxori15 | (44 arcs inside the line) |  |  | line | 18264+5456 | - |  |

#### varshift_s2: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP share (B2B), the group's centroid, its distance from the cell

| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |
|---|---|---|---|---|---|---|---|---|
| ucond_br16.uack | steer_ackOR | X37Y86 | single | X32Y88 (7) | ctl | X38Y60 (27) | ctl | loop 1: 4% / 1% @X18Y96 d29; loopline 1: 4% / 40% @X38Y60 d27; ctl 24: 92% / 59% @X30Y85 d8 |
| ulink_n60__3.stage[1].u.ctl.u.u$LUT6 | linkC | X18Y96 | cl4 C2 lat2 | X19Y91 (6) | enable | X18Y96 (0) | line | enable 30: 83% / 3% @X19Y92 d5; latch 4: 0% / 7% @X18Y87 d9; loop 3: 8% / 2% @X35Y87 d26; line 3: 8% / 60% @X18Y93 d3; data 9: 0% / 12% @X12Y84 d18; ctl 0: 0% / 16% @- d- |
| uxori15.ujoin.chunk[2].g4.u.u | joinC | X31Y89 | single | X31Y91 (2) | ctl | X31Y86 (3) | enable | enable 0: 0% / 50% @- d-; loop 2: 40% / 26% @X24Y88 d8; line 0: 0% / 2% @- d-; ctl 3: 60% / 22% @X29Y91 d4 |
| uxori15.ujoin.utop.g4.u.u | joinC | X31Y80 | single | X40Y61 (28) | loopline | X31Y86 (6) | ctl | loop 2: 4% / 18% @X35Y76 d8; loopline 44: 90% / 32% @X40Y61 d28; ctl 3: 6% / 51% @X31Y87 d7 |
| uxori15.udly.chain.g[44].u | line | X40Y62 | single | X38Y63 (3) | loop | X38Y61 (3) | loopline | loop 2: 67% / 36% @X36Y72 d14; loopline 1: 33% / 64% @X38Y61 d3 |
| ucond_br16_j.u.g2.u.u | steerjoin | X40Y63 | single | X36Y63 (4) | data | X40Y63 (0) | loopline | loop 1: 25% / 16% @X36Y63 d4; loopline 1: 25% / 36% @X40Y62 d1; line 1: 25% / 36% @X42Y63 d2; data 1: 25% / 12% @X36Y63 d4 |
| ucond_br16.u$LUT6 | steer | X36Y63 | cl5 C2 data2 lat1 with ulink_n143__5_folink | X37Y63 (1) | loop | X40Y63 (4) | loop | loop 5: 50% / 40% @X38Y75 d14; line 4: 50% / 22% @X36Y65 d2; data 2: 0% / 3% @X36Y58 d5; ctl 3: 0% / 35% @X36Y60 d3 |
| ulink_n_trueResult_24.stage[0].u.ctl.u.~ | linkC | X36Y65 | cl4 C2 lat2 | X35Y81 (17) | enable | X36Y59 (6) | line | enable 30: 71% / 1% @X35Y81 d17; latch 4: 0% / 23% @X36Y66 d1; loop 2: 0% / 7% @X36Y63 d2; line 2: 11% / 57% @X36Y59 d6; data 4: 8% / 12% @X37Y78 d14; ext 2: 9% / 0% @X20Y47 d34 |
| ulink_n_trueResult_24.stage[0].u.uack.c~ | dack | X38Y60 | single | X37Y86 (27) | loop | X37Y81 (22) | enable | enable 0: 0% / 62% @- d-; loop 2: 100% / 38% @X37Y86 d27; loopline 0: 0% / 1% @- d- |
| uxori15.uor | uor | X39Y64 | single | X31Y63 (9) | loop | X38Y63 (2) | loopline | loop 1: 50% / 13% @X31Y80 d24; loopline 1: 50% / 87% @X38Y63 d2 |
| uxori15.udly.chain.g[0].u | line | X38Y63 | single | X39Y63 (1) | loopline | X39Y63 (1) | loop | loop 1: 50% / 64% @X39Y64 d2; loopline 1: 50% / 36% @X41Y63 d3 |

#### varshift_s2: every link stage's worst cycle (45 distinct; the 12 nearest the period, then totals)

| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |
|---|---|---|---|---|---|---|---|
| 0 | 49649 | 17 | 20445 | 46 % | 22 % | 11 % | ulink_n60__3,ulink_n_trueResult_24 |
| 147 | 49502 | 17 | 20298 | 45 % | 22 % | 11 % | ulink_n60__1 |
| 619 | 49030 | 17 | 19826 | 44 % | 23 % | 11 % | ulink_n60__2 |
| 1162 | 48487 | 17 | 19283 | 46 % | 23 % | 12 % | ulink_n60__4 |
| 1221 | 48428 | 17 | 19224 | 45 % | 23 % | 12 % | ulink_n56__3 |
| 1229 | 48420 | 17 | 19216 | 43 % | 23 % | 12 % | ulink_n56__2 |
| 1379 | 48270 | 17 | 19066 | 41 % | 24 % | 12 % | ulink_n56__1 |
| 1485 | 48164 | 17 | 18960 | 45 % | 24 % | 12 % | ulink_n57 |
| 1801 | 47848 | 17 | 18644 | 43 % | 24 % | 12 % | ulink_n56__4 |
| 3648 | 46001 | 16 | 16921 | 59 % | 38 % | 10 % | ulink_n_trueResult_24 |
| 4966 | 44683 | 12 | 10728 | 53 % | 34 % | 11 % | ulink_n65__2 |
| 9359 | 40290 | 12 | 11706 | 65 % | 19 % | 10 % | ulink_n60__3 |
| all 45 | | | 652707 | 38 % | 11 % | 13 % | |

#### varshift_s2: one-cell re-optimisation of the loop's clusters under each weighting (rest held)

| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |
|---|---|---|---|---|---|---|
| now (m13 weights) | 20445 | 26126 | 16296 | 19159 | 49649 | 52512 |
| EN_C=0.5 | 20445 | 25683 | 16296 | 18827 | 49649 | 52180 |
| CNODE | 20445 | 25239 | 16296 | 18494 | 49649 | 51847 |
| CNODE+EN_C=0.5 | 20445 | 21470 | 16296 | 15667 | 49649 | 49020 |
| CNODE+EN_C=0.5+LOOP_C=1 | 20445 | 21470 | 16296 | 15667 | 49649 | 49020 |
