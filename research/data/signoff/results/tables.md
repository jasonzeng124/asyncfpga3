| route | corner | gating rows | today 0.20 < 0 | today 0.31 < 0 | (a) < 0, worst | (b) < 0, worst | (c) < 0, worst | (c) worst vertex | CRPR > 0 rows (max) |
|---|---|---|---|---|---|---|---|---|---|
| brl_s4 | slow | 175 | 0 | 0 | 11, -815 | 5, -815 | 0, 277 | cmin_wmax | 33 (558) |
| brl_s4 | fast | 175 | 0 | 0 | 14, -261 | 9, -261 | 0, 78 | min | 32 (218) |
| lfsr_s1 | slow | 119 | 0 | 0 | 5, -337 | 4, -241 | 0, 248 | cmin_wmax | 17 (436) |
| lfsr_s1 | fast | 119 | 0 | 0 | 4, -223 | 4, -223 | 0, 101 | min | 17 (164) |
| lfsr_s2 | slow | 175 | 0 | 0 | 12, -309 | 9, -309 | 0, 226 | min/cmin_wmax | 23 (873) |
| lfsr_s2 | fast | 175 | 0 | 0 | 12, -240 | 10, -240 | 0, 38 | min | 23 (340) |
| mul_s1 | slow | 112 | 0 | 0 | 3, -414 | 2, -204 | 0, 154 | cmin_wmax | 9 (777) |
| mul_s1 | fast | 112 | 0 | 0 | 10, -2198 | 8, -2198 | 2, -1215 | cmax_wmin | 10 (354) |
| gather_s4 | slow | 108 | 0 | 0 | 6, -587 | 4, -409 | 0, 296 | min | 21 (533) |
| gather_s4 | fast | 108 | 0 | 0 | 7, -1818 | 6, -1818 | 1, -1017 | cmax_wmin | 21 (242) |
| horner_s2 | slow | 426 | 0 | 0 | 23, -4382 | 14, -4382 | 0, 165 | min | 66 (620) |
| horner_s2 | fast | 426 | 0 | 0 | 30, -5179 | 24, -5179 | 2, -1089 | cmax_wmin | 66 (236) |

rows below 0 under (a) or (c): route corner | key | rule | (a) | (b) | (c) | today 0.20 | today 0.31 | knob
  brl_s4 fast | A'j uandi16 | A | -261 | -261 | 375 | 316 | 35 | bridge_i.udut.uandi16
  brl_s4 fast | A'm umux5 | A | -122 | -122 | 78 | 111 | 0 | bridge_i.udut.umux5
  brl_s4 fast | A'm umux0 | A | -97 | -97 | 146 | 204 | 93 | bridge_i.udut.umux0
  brl_s4 fast | A'm umux4 | A | -96 | -96 | 151 | 240 | 120 | bridge_i.udut.umux4
  brl_s4 fast | E umux5.uj0/A5 | E | -74 | 84 | 210 | 93 | 11 | ulink_n149__1
  brl_s4 fast | E umux6.uj0/A5 | E | -66 | 128 | 265 | 151 | 38 | ulink_n167__0
  brl_s4 fast | E umux7.uj0/A5 | E | -60 | 122 | 248 | 129 | 25 | ulink_n167__1
  brl_s4 fast | A'j uaddi9 | A | -52 | -52 | 319 | 384 | 197 | bridge_i.udut.uaddi9
  brl_s4 fast | A'm umux1 | A | -39 | -39 | 198 | 330 | 226 | bridge_i.udut.umux1
  brl_s4 fast | A'j uaddi8 | A | -34 | -34 | 383 | 320 | 109 | bridge_i.udut.uaddi8
  brl_s4 fast | A ucontrol_merge5 | A | -31 | -31 | 126 | 141 | 117 | bridge_i.udut.ucontrol_merge5
  brl_s4 fast | A'm umux7 | A | -24 | -24 | 183 | 286 | 175 | bridge_i.udut.umux7
  brl_s4 fast | E umux0.uj0/A5 | E | -4 | 214 | 340 | 248 | 155 | ulink_n14__0
  brl_s4 fast | E umux1.uj1/A1 | E | -4 | 92 | 196 | 94 | 35 | ulink_n14__1
  brl_s4 slow | A'j uandi16 | A | -815 | -815 | 716 | 316 | 35 | bridge_i.udut.uandi16
  brl_s4 slow | A'm umux5 | A | -269 | -269 | 277 | 111 | 0 | bridge_i.udut.umux5
  brl_s4 slow | E umux5.uj0/A5 | E | -207 | 211 | 515 | 93 | 11 | ulink_n149__1
  brl_s4 slow | A'j uaddi8 | A | -202 | -202 | 808 | 320 | 109 | bridge_i.udut.uaddi8
  brl_s4 slow | E umux7.uj0/A5 | E | -169 | 293 | 597 | 129 | 25 | ulink_n167__1
  brl_s4 slow | E umux6.uj0/A5 | E | -126 | 361 | 691 | 151 | 38 | ulink_n167__0
  brl_s4 slow | A ucontrol_merge5 | A | -55 | -55 | 368 | 141 | 117 | bridge_i.udut.ucontrol_merge5
  brl_s4 slow | E umux1.uj1/A1 | E | -52 | 210 | 465 | 94 | 35 | ulink_n14__1
  brl_s4 slow | E umux2.uj1/A1 | E | -47 | 277 | 562 | 140 | 67 | ulink_n35__0
  brl_s4 slow | E umux0.uj0/A5 | E | -44 | 514 | 818 | 248 | 155 | ulink_n14__0
  brl_s4 slow | A'm umux0 | A | -24 | -24 | 553 | 204 | 93 | bridge_i.udut.umux0
  gather_s4 fast | A'j uaddi1 | A | -1818 | -1818 | -1017 | 596 | 95 | bridge_i.udut.uaddi1
  gather_s4 fast | B umem_controller3_uport.umem0.uram | B | -972 | -730 | 92 | 430 | 43 | None
  gather_s4 fast | B umem_controller3_uport.umem1.uram | B | -786 | -544 | 210 | 516 | 171 | None
  gather_s4 fast | A'j uandi0 | A | -55 | -55 | 646 | 655 | 198 | bridge_i.udut.uandi0
  gather_s4 fast | B umem_controller2_uport.umem0.uram | B | -48 | -48 | 246 | 197 | 208 | None
  gather_s4 fast | E umux2.uj0/A5 | E | -36 | 170 | 296 | 201 | 97 | ulink_n19__2
  gather_s4 fast | A ucontrol_merge0 | A | -8 | -8 | 97 | 101 | 97 | bridge_i.udut.ucontrol_merge0
  gather_s4 slow | B umem_controller3_uport.umem1.uram | B | -587 | -409 | 1367 | 516 | 171 | None
  gather_s4 slow | B umem_controller3_uport.umem0.uram | B | -573 | -395 | 1539 | 430 | 43 | None
  gather_s4 slow | E umux2.uj0/A5 | E | -97 | 436 | 740 | 201 | 97 | ulink_n19__2
  gather_s4 slow | A'j uandi0 | A | -58 | -58 | 1676 | 655 | 198 | bridge_i.udut.uandi0
  gather_s4 slow | A'm umux0 | A | -9 | -9 | 397 | 177 | 136 | bridge_i.udut.umux0
  gather_s4 slow | A ucontrol_merge1 | A | -8 | 46 | 416 | 219 | 179 | bridge_i.udut.ucontrol_merge1
  horner_s2 fast | A'j uaddi16 | A | -5179 | -5179 | -1089 | 5751 | 173 | bridge_i.udut.uaddi16
  horner_s2 fast | A'j uaddi20 | A | -1736 | -1736 | -1080 | 689 | 12 | bridge_i.udut.uaddi20
  horner_s2 fast | I ulink_n_trueResult_38.many.stage[1].u.ctl.u.u | I | -158 | -158 | 135 | 188 | 48 | bridge_i.udut.ulink_n_trueResult_38.sdelay
  horner_s2 fast | I ulink_n_falseResult_51.many.stage[1].u.ctl.u.u | I | -147 | -147 | 164 | 172 | 72 | bridge_i.udut.ulink_n_falseResult_51.sdelay
  horner_s2 fast | I ulink_n122__0.many.stage[1].u.ctl.u.u | I | -133 | -133 | 124 | 291 | 174 | bridge_i.udut.ulink_n122__0.sdelay
  horner_s2 fast | E umux9.uj1/A2 | E | -127 | 95 | 220 | 80 | 10 | ulink_n133__4
  horner_s2 fast | A'm umux6 | A | -114 | -114 | 105 | 186 | 24 | bridge_i.udut.umux6
  horner_s2 fast | A'm umux5 | A | -111 | -111 | 148 | 187 | 41 | bridge_i.udut.umux5
  horner_s2 fast | I ulink_n_trueResult_60.many.stage[2].u.ctl.u.u | I | -102 | -102 | 161 | 260 | 165 | bridge_i.udut.ulink_n_trueResult_60.sdelay
  horner_s2 fast | I ulink_n48.many.stage[1].u.ctl.u.u | I | -99 | -99 | 170 | 223 | 147 | bridge_i.udut.ulink_n48.sdelay
  horner_s2 fast | I ulink_n48.many.stage[0].u.ctl.u.u | I | -95 | -95 | 84 | 120 | 2 | bridge_i.udut.ulink_n40_folink
  horner_s2 fast | A ucontrol_merge6 | A | -89 | -19 | 55 | 41 | 25 | bridge_i.udut.ucontrol_merge6
  horner_s2 fast | A'm umux13 | A | -77 | -77 | 102 | 124 | 20 | bridge_i.udut.umux13
  horner_s2 fast | A ucontrol_merge2 | A | -74 | -74 | 148 | 145 | 117 | bridge_i.udut.ucontrol_merge2
  horner_s2 fast | E umux7.uj0/A5 | E | -71 | 147 | 270 | 141 | 51 | ulink_n133__2
  horner_s2 fast | A'm umux14 | A | -43 | -43 | 176 | 300 | 187 | bridge_i.udut.umux14
  horner_s2 fast | E umux9.uj0/A3 | E | -42 | 180 | 260 | 204 | 162 | ulink_n133__4
  horner_s2 fast | H ulink_n_trueResult_30.many.stage[1].u.ctl.u.u | H | -38 | -38 | 110 | 174 | 195 | bridge_i.udut.ulink_n_trueResult_30.uack
  horner_s2 fast | A ucontrol_merge5 | A | -36 | -36 | 121 | 116 | 95 | bridge_i.udut.ucontrol_merge5
  horner_s2 fast | I ulink_n44__0.many.stage[1].u.ctl.u.u | I | -36 | -36 | 206 | 274 | 222 | bridge_i.udut.ulink_n44__0.sdelay
  horner_s2 fast | E umux8.uj0/A3 | E | -34 | 202 | 328 | 252 | 155 | ulink_n133__3
  horner_s2 fast | A'm umux4 | A | -31 | -31 | 208 | 287 | 150 | bridge_i.udut.umux4
  horner_s2 fast | A'm umux15 | A | -28 | -28 | 125 | 112 | 62 | bridge_i.udut.umux15
  horner_s2 fast | A'j uaddi18 | A | -26 | -26 | 464 | 407 | 113 | bridge_i.udut.uaddi18
  horner_s2 fast | E umux7.uj1/A3 | E | -18 | 200 | 313 | 221 | 146 | ulink_n133__2
  horner_s2 fast | H ulink_n6.many.stage[1].u.ctl.u.u | H | -11 | -11 | 124 | 191 | 203 | bridge_i.udut.ulink_n6.uack
  horner_s2 fast | H ulink_n_trueResult_60.many.stage[1].u.ctl.u.u | H | -8 | -8 | 126 | 247 | 301 | bridge_i.udut.ulink_n_trueResult_60.uack
  horner_s2 fast | E umux5.uj0/A5 | E | -7 | 211 | 334 | 238 | 156 | ulink_n59__5
  horner_s2 fast | I ulink_n24__1.many.stage[1].u.ctl.u.u | I | -3 | -3 | 226 | 323 | 282 | bridge_i.udut.ulink_n24__1.sdelay
  horner_s2 fast | A'm umux7 | A | -2 | -2 | 199 | 214 | 133 | bridge_i.udut.umux7
  horner_s2 slow | A'j uaddi16 | A | -4382 | -4382 | 5038 | 5751 | 173 | bridge_i.udut.uaddi16
  horner_s2 slow | E umux9.uj1/A2 | E | -433 | 99 | 411 | 80 | 10 | ulink_n133__4
  horner_s2 slow | I ulink_n_falseResult_51.many.stage[1].u.ctl.u.u | I | -312 | -312 | 450 | 172 | 72 | bridge_i.udut.ulink_n_falseResult_51.sdelay
  horner_s2 slow | E umux7.uj0/A5 | E | -277 | 252 | 553 | 141 | 51 | ulink_n133__2
  horner_s2 slow | I ulink_n48.many.stage[0].u.ctl.u.u | I | -266 | -266 | 214 | 120 | 2 | bridge_i.udut.ulink_n40_folink
  horner_s2 slow | A ucontrol_merge6 | A | -229 | 77 | 165 | 41 | 25 | bridge_i.udut.ucontrol_merge6
  horner_s2 slow | A ucontrol_merge2 | A | -212 | -212 | 314 | 145 | 117 | bridge_i.udut.ucontrol_merge2
  horner_s2 slow | A'm umux13 | A | -194 | -194 | 259 | 124 | 20 | bridge_i.udut.umux13
  horner_s2 slow | A'j uaddi18 | A | -174 | -174 | 975 | 407 | 113 | bridge_i.udut.uaddi18
  horner_s2 slow | A'm umux15 | A | -154 | -154 | 240 | 112 | 62 | bridge_i.udut.umux15
  horner_s2 slow | E umux9.uj0/A3 | E | -127 | 405 | 600 | 204 | 162 | ulink_n133__4
  horner_s2 slow | I ulink_n51__4.many.stage[1].u.ctl.u.u | I | -125 | -125 | 430 | 293 | 207 | bridge_i.udut.ulink_n51__4.sdelay
  horner_s2 slow | A'm umux5 | A | -122 | -122 | 500 | 187 | 41 | bridge_i.udut.umux5
  horner_s2 slow | I ulink_n_trueResult_38.many.stage[1].u.ctl.u.u | I | -117 | -117 | 598 | 188 | 48 | bridge_i.udut.ulink_n_trueResult_38.sdelay
  horner_s2 slow | I ulink_n48.many.stage[1].u.ctl.u.u | I | -105 | -105 | 554 | 223 | 147 | bridge_i.udut.ulink_n48.sdelay
  horner_s2 slow | A ucontrol_merge5 | A | -103 | -103 | 288 | 116 | 95 | bridge_i.udut.ucontrol_merge5
  horner_s2 slow | E umux7.uj1/A3 | E | -101 | 428 | 700 | 221 | 146 | ulink_n133__2
  horner_s2 slow | E umux15.uj0/A5 | E | -76 | 440 | 741 | 226 | 123 | ulink_n149__0
  horner_s2 slow | A'm umux6 | A | -65 | -65 | 516 | 186 | 24 | bridge_i.udut.umux6
  horner_s2 slow | E umux5.uj0/A5 | E | -56 | 460 | 761 | 238 | 156 | ulink_n59__5
  horner_s2 slow | E umux8.uj0/A3 | E | -52 | 568 | 872 | 252 | 155 | ulink_n133__3
  horner_s2 slow | A'm umux7 | A | -44 | -44 | 433 | 214 | 133 | bridge_i.udut.umux7
  horner_s2 slow | E umux3.uj1/A5 | E | -16 | 532 | 808 | 266 | 189 | ulink_n59__0
  lfsr_s1 fast | A'j ucmpi2 | A | -223 | -223 | 259 | 324 | 101 | bridge_i.udut.ucmpi2
  lfsr_s1 fast | A ucontrol_merge3 | A | -116 | -11 | 138 | 125 | 84 | bridge_i.udut.ucontrol_merge3
  lfsr_s1 fast | A'm umux1 | A | -85 | -85 | 135 | 285 | 190 | bridge_i.udut.umux1
  lfsr_s1 fast | A ucontrol_merge0 | A | -64 | -51 | 101 | 89 | 54 | bridge_i.udut.ucontrol_merge0
  lfsr_s1 slow | A ucontrol_merge3 | A | -337 | -76 | 293 | 125 | 84 | bridge_i.udut.ucontrol_merge3
  lfsr_s1 slow | I ulink_n_trueResult_24.many.stage[1].u.ctl.u.u | I | -241 | -241 | 248 | 252 | 137 | bridge_i.udut.ulink_n_trueResult_24.sdelay
  lfsr_s1 slow | A'j ucmpi2 | A | -174 | -174 | 1044 | 324 | 101 | bridge_i.udut.ucmpi2
  lfsr_s1 slow | A ucontrol_merge0 | A | -121 | -92 | 249 | 89 | 54 | bridge_i.udut.ucontrol_merge0
  lfsr_s1 slow | E umux1.uj0/A5 | E | -62 | 256 | 557 | 192 | 88 | ulink_n22__2
  lfsr_s2 fast | A'j ucmpi4 | A | -240 | -240 | 145 | 185 | 50 | bridge_i.udut.ucmpi4
  lfsr_s2 fast | A'm umux1 | A | -140 | -140 | 48 | 87 | 1 | bridge_i.udut.umux1
  lfsr_s2 fast | A'm umux0 | A | -132 | -132 | 38 | 75 | 43 | bridge_i.udut.umux0
  lfsr_s2 fast | I ulink_n_trueResult_46.many.stage[1].u.ctl.u.u | I | -122 | -122 | 107 | 171 | 101 | bridge_i.udut.ulink_n_trueResult_46.sdelay
  lfsr_s2 fast | A'j uaddi0 | A | -105 | -105 | 176 | 139 | 116 | bridge_i.udut.uaddi0
  lfsr_s2 fast | A'j ucmpi6 | A | -98 | -98 | 327 | 417 | 291 | bridge_i.udut.ucmpi6
  lfsr_s2 fast | A ucontrol_merge5 | A | -85 | 255 | 233 | 287 | 190 | bridge_i.udut.ucontrol_merge5
  lfsr_s2 fast | A'm umux2 | A | -72 | -72 | 92 | 87 | 42 | bridge_i.udut.umux2
  lfsr_s2 fast | A'j ucmpi2 | A | -56 | -56 | 354 | 367 | 243 | bridge_i.udut.ucmpi2
  lfsr_s2 fast | A ucontrol_merge0 | A | -35 | -35 | 92 | 80 | 62 | bridge_i.udut.ucontrol_merge0
  lfsr_s2 fast | E umux1.uj1/A5 | E | -17 | 156 | 273 | 178 | 106 | ulink_n22__2
  lfsr_s2 fast | A'j uaddi2 | A | -14 | -14 | 249 | 273 | 274 | bridge_i.udut.uaddi2
  lfsr_s2 slow | A'j ucmpi4 | A | -309 | -309 | 647 | 185 | 50 | bridge_i.udut.ucmpi4
  lfsr_s2 slow | A ucontrol_merge5 | A | -293 | 580 | 601 | 287 | 190 | bridge_i.udut.ucontrol_merge5
  lfsr_s2 slow | A'j uaddi0 | A | -224 | -224 | 445 | 139 | 116 | bridge_i.udut.uaddi0
  lfsr_s2 slow | A'j ucmpi6 | A | -206 | -206 | 829 | 417 | 291 | bridge_i.udut.ucmpi6
  lfsr_s2 slow | A'j ucmpi2 | A | -201 | -201 | 883 | 367 | 243 | bridge_i.udut.ucmpi2
  lfsr_s2 slow | A'm umux2 | A | -185 | -185 | 226 | 87 | 42 | bridge_i.udut.umux2
  lfsr_s2 slow | A'm umux0 | A | -170 | -170 | 241 | 75 | 43 | bridge_i.udut.umux0
  lfsr_s2 slow | A ucontrol_merge0 | A | -105 | -105 | 226 | 80 | 62 | bridge_i.udut.ucontrol_merge0
  lfsr_s2 slow | A'm umux1 | A | -96 | -96 | 365 | 87 | 1 | bridge_i.udut.umux1
  lfsr_s2 slow | E umux1.uj1/A5 | E | -70 | 390 | 666 | 178 | 106 | ulink_n22__2
  lfsr_s2 slow | I ulink_n_trueResult_46.many.stage[1].u.ctl.u.u | I | -42 | -42 | 556 | 171 | 101 | bridge_i.udut.ulink_n_trueResult_46.sdelay
  lfsr_s2 slow | E umux0.uj0/A5 | E | -31 | 345 | 663 | 177 | 78 | ulink_n22__1
  mul_s1 fast | A'j umuli1 | A | -2198 | -2198 | -1215 | 1313 | 30 | bridge_i.udut.umuli1
  mul_s1 fast | A'j umuli3 | A | -2036 | -2036 | -1048 | 1528 | 313 | bridge_i.udut.umuli3
  mul_s1 fast | I ulink_n16.many.stage[0].u.ctl.u.u | I | -966 | -966 | 117 | 2959 | 1739 | bridge_i.udut.ulink_n_dataResult
  mul_s1 fast | I ulink_n22.many.stage[0].u.ctl.u.u | I | -689 | -689 | 393 | 3297 | 2139 | bridge_i.udut.ulink_n_dataResult_3
  mul_s1 fast | B umem_controller1_uport.umem0.uram | B | -436 | -134 | 75 | 59 | 26 | None
  mul_s1 fast | B umem_controller1_uport.umem3.uram | B | -402 | -48 | 154 | 96 | 97 | None
  mul_s1 fast | B umem_controller1_uport.umem2.uram | B | -389 | -35 | 162 | 29 | 47 | None
  mul_s1 fast | B umem_controller1_uport.umem1.uram | B | -240 | 62 | 306 | 326 | 263 | None
  mul_s1 fast | E uslt_mux_mem_controller1.uj0/A5 | E | -152 | 174 | 314 | 193 | 86 | ulink_n_slt_idx_mem_controller1__1
  mul_s1 fast | A ucontrol_merge0 | A | -44 | -44 | 70 | 62 | 35 | bridge_i.udut.ucontrol_merge0
  mul_s1 slow | E uslt_mux_mem_controller1.uj0/A5 | E | -414 | 363 | 705 | 193 | 86 | ulink_n_slt_idx_mem_controller1__1
  mul_s1 slow | A'j ucmpi0 | A | -204 | -204 | 698 | 392 | 176 | bridge_i.udut.ucmpi0
  mul_s1 slow | A ucontrol_merge0 | A | -129 | -129 | 154 | 62 | 35 | bridge_i.udut.ucontrol_merge0

CRPR coverage of gating rows (rule, how): A check() 102, A none 152, B check() 24, C none 16, Ch none 16, E E 538, F none 212, H none 778, I none 308, J arb_fork estimate c 84
