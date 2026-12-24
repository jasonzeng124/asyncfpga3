# Dynamatic seed-1 picks at v34.1b (pass 2 + dynfair restart parts) beside the old pre-v34.1b picks (helper dyncol, 2026-12-24)

fig = cycles over the suite call set x sta_so_slow / 1000 (ns; SLOW_MAX setup sign-off, launch at max / capture clock at min, no
CRPR, before U: pick.py's figure); figU = cycles x sta_so_crpr_u (CRPR + U 3 %). factor = fig / the best on-merges seed-1 figure
in the pick's form (both wrappers). Every route npnr_a21 e5015ac1c00ecc25, dynsta set 902edb1d502b. Seed 1 only (held-out seeds
2-5 = the pick wave, drafted). R = one of the 23 rolled-C kernels: rolled MILP placements not routed yet (f20r / f22r), pick open.
open: a seed-1 candidate without a result (rerun drafted); none of them can move a pick (keep/README.md).

| kernel | old pick | old fig | new pick | new fig | figU | change | factor | why / note |
|---|---|---|---|---|---|---|---|---|
| binary_search | x2 fpga20_8 | 9554.1 | x2 fpga20_8 | 9554.1 | 9745.8 | +0.0 % | 0.429 |  |
| bit_count | p8 fpga20_100 | 2484.7 | p8 fpga20_100 | 2484.7 | 2554.1 | -0.0 % | 0.622 | open: front_val_p8__fpga20_8, front_val_p8__fpga20_64 |
| branchloop R | x2 fpga20_16 | 3795.3 | x2 fpga20_16 | 3795.3 | 3875.2 | +0.0 % | 0.472 |  |
| collatz R | p8 fpl22_64 | 10936.6 | p8 fpl22_64 | 10936.6 | 11233.8 | -0.0 % | 0.865 |  |
| collatz64 R | p8 fpga20_64 | 32310.1 | p8 fpga20_64 | 32310.1 | 33211.3 | +0.0 % | 0.888 |  |
| countloop R | u8 fpga20_32 | 2425.4 | u8 fpga20_32 | 2481.3 | 2545.5 | +2.3 % | 0.712 | +2.3 %: same placement; DI arcs, sta_so_slow 35151.0 -> 35961.0 |
| countnegative | x2 fpl22_32 | 75929.4 | x2 fpl22_32 | 75929.4 | 77542.9 | +0.0 % | 0.556 |  |
| crc32buf | x2 fpga20_16 | 16363.5 | x2 fpga20_16 | 16363.5 | 16627.1 | +0.0 % | 0.347 |  |
| crcu8 | x4 fpl22_100 | 608.8 | x4 fpl22_100 | 608.8 | 623.3 | +0.0 % | 0.548 |  |
| digitdiv | x2 fpl22_2 | 66846.8 | x2 fpl22_2 | 66846.8 | 68294.5 | +0.0 % | 0.714 |  |
| digitsum | x2 fpl22_2 | 66846.8 | x2 fpl22_2 | 66846.8 | 68294.5 | +0.0 % | 0.714 |  |
| dot2 | x2 fpga20_6 | 2727.6 | x2 fpl22_8 | 2732.2 | 2780.4 | +0.2 % | 0.202 | +0.2 %: PICK MOVED fpga20_6 (now 2776.3, +1.8 % DI) -> fpl22_8 |
| edn_fir | x2 fpl22_4 | 169295.0 | x2 fpl22_4 | 169295.0 | 170700.3 | +0.0 % | 0.240 |  |
| expint | - | - | - | - | - | - | - | no seed-1 figure: every expint route REBUILD-FAILED (P&R capacity; refusals stay as rows) |
| fibcall | x4 fpga20_16 | 1864.5 | x4 fpga20_16 | 1864.5 | 1913.7 | -0.0 % | 0.856 |  |
| fill R | x2 fpl22_5 | 1431.5 | rolled on-merges+portb | 1425.8 | 1452.4 | -0.4 % | 1.000 | -0.4 %: PICK MOVED x2 fpl22_5 -> rolled on-merges + port B (dynfair item 1, omrpba s1): 0.4 % lower, inside routing scatter; the rolled MILP placements are not routed (f20r / f22r not drafted), so fill's pick is provisional |
| fir R | x2 fpga20_3 | 17963.1 | x2 fpl22_4 | 15637.3 | 15755.8 | -12.9 % | 0.169 | >5 %: PICK MOVED fpga20_3 -> fpl22_4 (x2): f22 row 250 (fpl22_4) was CONTROL-FAILED in the old wave (ctl_neg tool: ERROR_JUDGE, 0 calls run, pre-ctlfix tools), OK at v34.1b; the old pick is unchanged (17963.1) |
| fold64 R | x4 fpga20_32 | 6097.4 | x4 fpga20_32 | 6344.8 | 6521.4 | +4.1 % | 0.760 | +4.1 %: same placement; DI arcs, sta_so_slow 56457.0 -> 58748.0 |
| gather | x2 fpga20_8 | 2856.1 | x2 fpga20_8 | 2856.1 | 2901.0 | -0.0 % | 0.138 |  |
| horner R | x4 fpl22_4 | 19809.1 | x4 fpl22_4 | 19809.1 | 20237.8 | +0.0 % | 0.584 |  |
| if_convert | x2 fpl22_6 | 30266.4 | x2 fpga20_5+portb | 29037.2 | 29473.8 | -4.1 % | 0.708 | -4.1 %: PICK MOVED fpl22_6 -> fpga20_5+portb (dynfair item 2): fpga20_5's port-B twin, sta_so_slow 12052.0 -> 11414.0, fewer cycles than fpl22_6 |
| if_loop_1 | x2 fpl22_16 | 6839.5 | x2 fpl22_16 | 6839.5 | 7006.4 | -0.0 % | 0.491 |  |
| if_loop_2 | x2 fpga20_5 | 7362.3 | x2 fpga20_5 | 7362.3 | 7496.3 | -0.0 % | 0.492 |  |
| if_loop_3 | x2 fpl22_8 | 33764.5 | x2 fpga20_4 | 33941.3 | 34772.2 | +0.5 % | 0.742 | +0.5 %: PICK MOVED fpl22_8 (now 34626.3, +2.6 % DI) -> fpga20_4 |
| iir | x2 fpga20_16 | 38146.5 | x2 fpga20_16 | 38146.5 | 38835.5 | -0.0 % | 0.497 |  |
| image_resize R | x2 fpl22_8 | 20585.1 | x2 fpga20_4 | 20761.1 | 21064.7 | +0.9 % | 0.625 | +0.9 %: PICK MOVED fpl22_8 (now 20767.9, +0.9 %) -> fpga20_4 |
| ipow R | x2 fpl22_2 | 8072.3 | x2 fpl22_2 | 8072.3 | 8137.8 | -0.0 % | 0.478 |  |
| iterative_division R | p8 fpga20_64 | 8448.6 | p8 fpga20_64 | 8528.3 | 8764.4 | +0.9 % | 0.908 |  |
| iterative_sqrt R | x2 fpl22_8 | 13594.6 | x2 fpl22_8 | 13594.6 | 13929.8 | -0.0 % | 0.645 | open: front_u8b__fpga20_4, front_u8b__fpga20_64, front_v20__fpl22_4 |
| lfsrfind R | x4 fpga20_32 | 3390.5 | x4 fpga20_32 | 3390.5 | 3483.0 | +0.0 % | 0.437 | open: front_v20__fpl22_8 |
| loop_path | x2 fpga20_8 | 3652.9 | x2 fpga20_16+portb | 3667.5 | 3750.2 | +0.4 % | 0.517 | +0.4 %: PICK MOVED fpga20_8 (now 3743.9, +2.5 % DI) -> fpga20_16+portb (item 2; fpga20_16 is an 'alt' placement whose default-wrapper row is in the alt wave, which pass 2 does not collect) |
| matrix | x4 fpl22_8 | 353139.3 | x4 fpl22_8+portb | 329003.8 | 334105.0 | -6.8 % | 0.168 | >5 %: SAME placement x4 fpl22_8, its PORT-B twin (dynfair item 2, pballa): sta_so_slow 12627.0 -> 11764.0 (-6.8 %) |
| memsum | x2 fpga20_6 | 1324.3 | x2 fpga20_6 | 1324.3 | 1346.0 | +0.0 % | 0.166 |  |
| mul_example R | x2 fpga20_3 | 3174.5 | x2 fpga20_3 | 3174.5 | 3221.2 | -0.0 % | 0.199 |  |
| nested_loop | x2 fpga20_6 | 21657.9 | x2 fpga20_6 | 21657.9 | 22134.7 | -0.0 % | 0.862 |  |
| ns_search | x2 fpga20_16 | 123242.1 | x2 fpga20_16 | 123242.1 | 126075.5 | -0.0 % | 0.571 |  |
| prime | x2 fpl22_2.5 | 987484.7 | x2 fpl22_2.5 | 987484.7 | 1009359.5 | -0.0 % | 0.679 |  |
| quadrec R | x4 on-merges | 2883.0 | x4 on-merges | 2914.3 | 2991.1 | +1.1 % | 1.000 | open: front_u4__fpl22_3, front_u8__fpl22_3, front_u8__fpl22_32 |
| share_test_1 | x2 fpga20_5 | 24222.4 | x2 fpga20_5 | 24222.4 | 24607.8 | +0.0 % | 0.146 |  |
| share_test_2 | x2 fpl22_16 | 4113.8 | x2 fpl22_16 | 4113.8 | 4181.1 | -0.0 % | 0.100 |  |
| single_loop | x2 fpga20_2 | 24645.4 | x2 fpga20_2+portb | 24666.4 | 24877.5 | +0.1 % | 0.848 | +0.1 %: PICK MOVED fpga20_2 (now 25370.1, +2.9 % DI) -> fpga20_2+portb (item 2); pball 256 (fpga20_8+portb, no result) needs a >= 12.2 % port-B gain to win |
| sqrtsub R | p8 fpl22_64 | 3433.7 | p8 fpl22_64 | 3442.1 | 3542.7 | +0.2 % | 0.920 | open: front_v20__fpl22_100 |
| sumi3_mem R | x2 fpl22_6 | 25939.8 | x2 fpl22_6 | 25939.8 | 26192.2 | +0.0 % | 0.109 |  |
| test_memory_10 | x2 fpl22_100 | 476.9 | x2 fpl22_100 | 476.9 | 485.9 | +0.0 % | 0.780 | open: front_val__fpl22_5 |
| test_memory_12 | x2 fpl22_16 | 163.5 | x2 fpl22_16 | 163.5 | 165.3 | -0.0 % | 0.883 |  |
| test_memory_18 | x2 fpl22_64 | 360.3 | x2 fpl22_64 | 342.5 | 346.5 | -4.9 % | 0.427 | -4.9 %: same placement; READ_FIRST's DIB setup (xray_delay ram_checks_b per write mode) lowers sign-off 10009.0 -> 9513.0 (P8 / W2 miss rows) |
| twoloops R | x4 on-merges | 4349.2 | x4 on-merges | 4349.2 | 4439.8 | +0.0 % | 1.000 | open: front_u8b__fpl22_64 |
| usqrt | x4 fpl22_32 | 5229.1 | x4 fpl22_32 | 6116.9 | 6285.7 | +17.0 % | 0.815 | >5 %: SAME placement; sta_so_slow 46688.0 -> 54615.0 ps (+7927): the CARRY4 DI arcs put 4 DI pins on the sign-off path (0 before): a timing hole closed (PROGRAM 4.2 no holes) |
| varshift R | x4 fpga20_32 | 3169.9 | x4 fpga20_32 | 3169.9 | 3251.7 | +0.0 % | - | factor open: om x4 seed 1 = om row 341 (no result; rerun drafted) open: front_u4 |
| vector_rescale R | x2 fpl22_4 | 19338.4 | x2 fpl22_4 | 19338.4 | 19571.0 | +0.0 % | 0.278 |  |
| video_filter R | x2 fpga20_4 | 14683.7 | x2 fpl22_8 | 13575.7 | 13819.8 | -7.5 % | 0.315 | >5 %: PICK MOVED fpga20_4 (now 14711.8, +0.2 %) -> fpl22_8 (f22 row 672, port B forced by the RTL scan): CONTROL-FAILED in the old wave (flip at P wrong_array), OK with READ_FIRST (dynwave S3) |
| while_loop_3 R | p8 fpl22_2.5 | 1526.1 | p8 fpl22_2.5 | 1526.1 | 1559.5 | +0.0 % | 0.743 |  |
| xbingcd | x2 fpl22_100 | 3561.6 | x2 fpl22_100 | 3561.6 | 3649.8 | +0.0 % | 0.907 |  |
| xorshift R | u8 fpl22_64 | 8008.5 | u8 fpl22_64 | 8008.5 | 8208.8 | +0.0 % | 0.736 | open: front_u8b__fpl22_4, front_u8b__fpl22_5 |
