| task | route | HEAD (bands) | 1-5 (bands) | 1-8 (corners) | 1-9 | all parts (v3) |
|---|---|---|---|---|---|---|
| 49 | mul_example s1 x2 (RAM) | CLEAN | CLEAN | NOT-CLEAN A:5,B:4,I:2 (-2210) | NOT-CLEAN A:5,B:4,I:2 (-2210) | NOT-CLEAN A:5,B:4,I:2 (-2210) |
| 81 | while_loop_3 s1 p8 (RAM) | CLEAN | CLEAN | NOT-CLEAN A:1,B:2,I:1 (-2072) | NOT-CLEAN A:1,B:2,I:1 (-2072) | NOT-CLEAN A:1,B:2,I:1 (-2072) |
| 136 | digitdiv s1 x2 | NOT-CLEAN Ix:6 (-73043) | CLEAN | NOT-CLEAN A:7,I:1,Ix:6 (-118597) | NOT-CLEAN A:7,I:1 (-2109) | NOT-CLEAN A:7,I:1 (-2109) |
| 210 | prime s1 x2 | NOT-CLEAN Ix:6 (-91101) | NOT-CLEAN Ix:4 (-91101) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:6 (-164550) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550) |
| 178 | sqrtsub s1 p8 | NOT-CLEAN Ix:2 (-16041) | CLEAN | NOT-CLEAN A:4,I:3,Ix:2 (-27493) | - | NOT-CLEAN A:4,I:3 (-658) |
| 190 | xorshift s1 x4 | CLEAN | CLEAN | NOT-CLEAN A:21,H:1,I:6 (-840) | - | NOT-CLEAN A:21,H:1,I:6 (-840) |
| 167 | lfsrfind s1 x2 | CLEAN | CLEAN | NOT-CLEAN A:7,I:2 (-311) | - | NOT-CLEAN A:7,I:2 (-311) |

**mul_example s1 x2** (task 49, s11): NOT-CLEAN A:5,B:4,I:2 (-2210)
  - (a) A fast -2210 `A'j bridge_i.udut.umuli1` fix=line, PAD to 55
  - (a) A fast -2046 `A'j bridge_i.udut.umuli3` fix=line, PAD to 50
  - (a) I fast -1008 `I bridge_i.udut.ulink_n16.many.stage[0].u.ctl.u.u` fix=line, PAD to 2
  - (a) I fast -718 `I bridge_i.udut.ulink_n22.many.stage[0].u.ctl.u.u` fix=line, PAD to 2
  - (a) B fast -419 `B bridge_i.udut.umem_controller1_uport.umem0.uram` fix=line
  - (a) B fast -385 `B bridge_i.udut.umem_controller1_uport.umem3.uram` fix=line
  - (a) B fast -372 `B bridge_i.udut.umem_controller1_uport.umem2.uram` fix=line
  - (a) B fast -223 `B bridge_i.udut.umem_controller1_uport.umem1.uram` fix=line
  - (a) A fast -44 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) A slow -228 `A'j bridge_i.udut.ucmpi0` fix=line, PAD to 8
  - (a) A slow -129 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
**while_loop_3 s1 p8** (task 81, s11): NOT-CLEAN A:1,B:2,I:1 (-2072)
  - (a) A fast -2072 `A'j bridge_i.udut.uandi6` fix=line, PAD to 77
  - (a) B fast -131 `B bridge_i.udut.umem_controller1_uport.umem1.uram` fix=line
  - (a) B fast -109 `B bridge_i.udut.umem_controller1_uport.umem0.uram` fix=line
  - (a) I slow -65 `I bridge_i.udut.ulink_n_trueResult_0.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
**digitdiv s1 x2** (task 136, s11): NOT-CLEAN A:7,I:1 (-2109)
  - (a) A fast -1807 `A bridge_i.udut.udivui0` fix=line, PAD to 326
  - (a) A fast -1677 `A'j bridge_i.udut.uaddi0` fix=line, PAD to 42
  - (a) A fast -194 `A'j bridge_i.udut.uselect0` fix=line, PAD to 19
  - (a) I fast -97 `I bridge_i.udut.ulink_n_trueResult_6.many.stage[1].u.ctl.u.u` fix=line, PAD to 4
  - (a) A fast -39 `A bridge_i.udut.ucontrol_merge1` fix=line, PAD to 3
  - (a) A slow -2109 `A bridge_i.udut.udivui0` fix=line, PAD to 322
  - (a) A slow -117 `A bridge_i.udut.ucontrol_merge1` fix=line, PAD to 3
  - (a) A slow -27 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
**prime s1 x2** (task 210, s11): NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550)
  - (b) Ix fast -72463 `Ix bridge_i.udut.ulink_n_index_31.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix fast -2973 `Ix bridge_i.udut.ulink_n_index_29.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix slow -164550 `Ix bridge_i.udut.ulink_n_index_31.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix slow -2574 `Ix bridge_i.udut.ulink_n_index_29.many.stage[0].u.ctl.u.u` fix=unfixable
  - (a) A fast -2406 `A bridge_i.udut.udivui0` fix=line, PAD to 392
  - (a) E fast -223 `E bridge_i.udut.ucond_br10.u$LUT5/A4` fix=line
  - (a) E fast -223 `E bridge_i.udut.ucond_br10.u$LUT6/A4` fix=line
  - (a) A fast -223 `A'j bridge_i.udut.ucmpi3` fix=line, PAD to 44
  - (a) A fast -122 `A'm bridge_i.udut.umux2` fix=line
  - (a) H fast -100 `H bridge_i.udut.ulink_n1__0.ctl.u.u` fix=line, PAD to 2
  - (a) H fast -80 `H bridge_i.udut.ulink_n11__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A fast -47 `A'm bridge_i.udut.umux0` fix=line
  - (a) E fast -17 `E bridge_i.udut.ucond_br11.u$LUT5/A1` fix=line
  - (a) E fast -17 `E bridge_i.udut.ucond_br11.u$LUT6/A1` fix=line
  - (a) A fast -16 `A'j bridge_i.udut.ucmpi5` fix=line, PAD to 12
  - (a) A slow -191 `A'm bridge_i.udut.umux0` fix=line
  - (a) H slow -113 `H bridge_i.udut.ulink_n11__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A slow -54 `A bridge_i.udut.udivui0` fix=line, PAD to 372
  - (a) I slow -34 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -15 `A'm bridge_i.udut.umux2` fix=line
**sqrtsub s1 p8** (task 178, s11): NOT-CLEAN A:4,I:3 (-658)
  - (a) A fast -658 `A'j bridge_i.udut.uori6` fix=line, PAD to 87
  - (a) I fast -73 `I bridge_i.udut.ulink_n9.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -68 `A'm bridge_i.udut.umux1` fix=line
  - (a) A fast -44 `A'm bridge_i.udut.umux2` fix=line
  - (a) I slow -93 `I bridge_i.udut.ulink_n_trueResult_6.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -91 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 3
  - (a) I slow -89 `I bridge_i.udut.ulink_n_falseResult_3.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
**xorshift s1 x4** (task 190, s11): NOT-CLEAN A:21,H:1,I:6 (-840)
  - (a) A fast -331 `A'j bridge_i.udut.uxori11` fix=line, PAD to 13
  - (a) A fast -171 `A'm bridge_i.udut.umux8` fix=line
  - (a) A fast -126 `A'j bridge_i.udut.ucmpi4` fix=line, PAD to 12
  - (a) I fast -102 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A fast -97 `A'm bridge_i.udut.umux4` fix=line
  - (a) I fast -91 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -77 `A'm bridge_i.udut.umux9` fix=line
  - (a) H fast -57 `H bridge_i.udut.ulink_n_falseResult_43.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -50 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A fast -49 `A'm bridge_i.udut.umux0` fix=line
  - (a) I fast -48 `I bridge_i.udut.ulink_n26__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -48 `A'j bridge_i.udut.usubi0` fix=line, PAD to 7
  - (a) A fast -44 `A'm bridge_i.udut.umux6` fix=line
  - (a) A fast -40 `A'm bridge_i.udut.umux2` fix=line
  - (a) A fast -17 `A'm bridge_i.udut.umux7` fix=line
  - (a) A fast -11 `A bridge_i.udut.ucontrol_merge5` fix=line, PAD to 2
  - (a) A slow -840 `A'j bridge_i.udut.uxori11` fix=line, PAD to 12
  - (a) A slow -264 `A'j bridge_i.udut.ucmpi4` fix=line, PAD to 12
  - (a) A slow -200 `A'm bridge_i.udut.umux0` fix=line
  - (a) A slow -190 `A'j bridge_i.udut.usubi0` fix=line, PAD to 6
  - (a) A slow -187 `A'm bridge_i.udut.umux6` fix=line
  - (a) A slow -170 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A slow -116 `A'm bridge_i.udut.umux2` fix=line
  - (a) I slow -99 `I bridge_i.udut.ulink_n26__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -81 `A'm bridge_i.udut.umux9` fix=line
  - (a) I slow -72 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A slow -21 `A'm bridge_i.udut.umux8` fix=line
  - (a) I slow -8 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
**lfsrfind s1 x2** (task 167, s11): NOT-CLEAN A:7,I:2 (-311)
  - (a) A fast -234 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 16
  - (a) A fast -85 `A'm bridge_i.udut.umux1` fix=line
  - (a) A fast -51 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) I fast -25 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -11 `A bridge_i.udut.ucontrol_merge3` fix=line, PAD to 2
  - (a) I slow -311 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -198 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A slow -92 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) A slow -76 `A bridge_i.udut.ucontrol_merge3` fix=line, PAD to 3

Rows by class under s11: (a) 83, (b) 4, (c) 0 routes
