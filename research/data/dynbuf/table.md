# dynbuf sample table, 2026-12-23T04:08Z (research/tools/dynbuf/table.py on the local runs; helper dynbuf)
# Every route: nextpnr-xilinx 8eb763d9512916cd (npnr_a18), build38.sh flags (--ignore-loops --freq 250 --timing-allow-fail --seed S).
# Figure = cycles (sum over the suite call set, checked against the C) x P_meas (dyn_sta.py at the GLS band). Pick = best
# seed-1 figure over every distinct placement; reported = mean over held-out seeds 2-5. table37 = research/data/static/table37.txt
# (its Dynamatic column: nextpnr 6e5d224472232d5d; ours ship as there).

## A. helper sta's FINAL static method (2026-12-23 02:22Z: xray_delay 97f8914d XRAY_DB_ORDER=1 + DSP arcs, dyn_sta 01edd4e9) -- THE FIGURE

kernel | arm | buffers | cycles (call set) | seed-1 P_meas ps | seed-1 figure ns | held-out seeds | P_meas mean (range) ps | figure mean ns | P_smax mean ps | LUTs | vs on-merges
---|---|---|---|---|---|---|---|---|---|---|---
collatz | fpga20_100 | 5 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 226 | 25810.2 | 5833 | 2,3,4,5 | 25978.1 (25021.9-26492.4) | 5871 | 47791.5 | 1599 | 0.832
collatz | fpga20_12 | 24 [FIFO_BREAK_NONE:8 ONE_SLOT_BREAK_DV:14 ONE_SLOT_BREAK_R:2] | 1062 | 15251.5 | 16197 | - | - | - | - | 1652 | -
collatz | fpga20_24 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:2] | 435 | 22407.2 | 9747 | - | - | - | - | 1945 | -
collatz | fpga20_4 | 73 [FIFO_BREAK_NONE:14 ONE_SLOT_BREAK_DV:57 ONE_SLOT_BREAK_R:2] | 3112 | 14011.5 | 43604 | - | - | - | - | 2060 | -
collatz | fpga20_48 | 5 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 226 | 27371.1 | 6186 | - | - | - | - | 1598 | -
collatz | fpga20_6 | 31 [FIFO_BREAK_NONE:8 ONE_SLOT_BREAK_DV:21 ONE_SLOT_BREAK_R:2] | 1898 | 13242.9 | 25135 | - | - | - | - | 1673 | -
collatz | fpga20_8 | 35 [FIFO_BREAK_NONE:12 ONE_SLOT_BREAK_DV:21 ONE_SLOT_BREAK_R:2] | 1898 | - | - | - | - | - | - | - | -
collatz | fpl22_100 | 6 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:3] | 210 | 30888.2 | 6487 | - | - | - | - | 1689 | -
collatz | fpl22_48 | 11 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:8] | 210 | 31449.4 | 6604 | - | - | - | - | 2536 | -
collatz | on-merges | 10 [ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:5] | 243 | 27677.9 | 6726 | 2,3,4,5 | 29044.7 (28136.5-31306.4) | 7058 | 53927.0 | 1689 | 1.000
collatz | BEST by seed 1: fpga20_100 (seed-1 figure 5833 ns); held-out figure 5871 ns vs on-merges 7058 ns: 0.832; headline static (table37, cycles x P_meas) 7958 ns
fir | fpga20_6,fpga20_16 | 7 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 2010 | 7209.6 | 14491 | - | - | - | - | 715 | -
fir | fpga20_2.5 | 14 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:9 ONE_SLOT_BREAK_R:2] | 3014 | 4775.6 | 14394 | - | - | - | - | 760 | -
fir | fpga20_3 | 12 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:2] | 2012 | 5036.3 | 10133 | 2,3,4,5 | 5676.2 (5186.2-5870.6) | 11421 | 9690.8 | 762 | 0.234
fir | fpga20_4 | 10 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:2] | 2312 | 5031.6 | 11633 | - | - | - | - | 686 | -
fir | fpga20_5 | 7 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 2010 | 6348.4 | 12760 | - | - | - | - | 685 | -
fir | fpga20_8 | 8 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:2] | 2010 | 8366.8 | 16817 | - | - | - | - | 704 | -
fir | fpl22_3 | 26 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:12 ONE_SLOT_BREAK_R:12] | 3014 | 4566.4 | 13763 | - | - | - | - | 1068 | -
fir | fpl22_5 | 16 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:7] | 2012 | 5352.5 | 10769 | - | - | - | - | 760 | -
fir | on-merges | 10 [ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:5] | 7004 | 7489.3 | 52455 | 2,3,4,5 | 6967.5 (6699.9-7210.0) | 48800 | 12091.8 | 697 | 1.000
fir | BEST by seed 1: fpga20_3 (seed-1 figure 10133 ns); held-out figure 11421 ns vs on-merges 48800 ns: 0.234; headline static (table37, cycles x P_meas) 50317 ns
fold64 | fpga20_10 | 46 [FIFO_BREAK_NONE:6 ONE_SLOT_BREAK_DV:31 ONE_SLOT_BREAK_R:9] | 475 | 17908.3 | 8506 | - | - | - | - | 3164 | -
fold64 | fpga20_16 | 37 [FIFO_BREAK_NONE:9 ONE_SLOT_BREAK_DV:19 ONE_SLOT_BREAK_R:9] | 207 | 21224.3 | 4393 | - | - | - | - | 3273 | -
fold64 | fpga20_32 | 20 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:9] | 108 | 30793.3 | 3326 | 2,3,4,5 | 32882.7 (31340.4-35693.1) | 3551 | 59904.8 | 2904 | 0.785
fold64 | fpga20_4 | 76 [FIFO_BREAK_NONE:12 ONE_SLOT_BREAK_DV:55 ONE_SLOT_BREAK_R:9] | 959 | 15409.3 | 14778 | - | - | - | - | 3942 | -
fold64 | fpga20_6 | 69 [FIFO_BREAK_NONE:16 ONE_SLOT_BREAK_DV:44 ONE_SLOT_BREAK_R:9] | 678 | 15343.6 | 10403 | - | - | - | - | 3622 | -
fold64 | fpga20_64 | 20 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:9] | 108 | 33304.1 | 3597 | - | - | - | - | 2896 | -
fold64 | fpl22_32 | 23 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:12] | 108 | 31441.6 | 3396 | - | - | - | - | 2966 | -
fold64 | on-merges | 50 [ONE_SLOT_BREAK_DV:25 ONE_SLOT_BREAK_R:25] | 139 | 31905.5 | 4435 | 2,3,4,5 | 32553.5 (29934.8-35565.8) | 4525 | 59391.0 | 3286 | 1.000
fold64 | BEST by seed 1: fpga20_32 (seed-1 figure 3326 ns); held-out figure 3551 ns vs on-merges 4525 ns: 0.785; headline static (table37, cycles x P_meas) 4654 ns
ipow | fpga20_10 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 689 | 12101.8 | 8338 | - | - | - | - | 957 | -
ipow | fpga20_16 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 689 | 11109.3 | 7654 | - | - | - | - | 937 | -
ipow | fpga20_2 | 40 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:32 ONE_SLOT_BREAK_R:3] | 923 | 7616.8 | 7030 | - | - | - | - | 1316 | -
ipow | fpga20_2.5 | 27 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:19 ONE_SLOT_BREAK_R:3] | 793 | 8221.4 | 6520 | 2,3,4,5 | 8700.1 (8287.9-9107.6) | 6899 | 15312.0 | 1040 | 0.806
ipow | fpga20_3 | 26 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:18 ONE_SLOT_BREAK_R:3] | 778 | 10074.5 | 7838 | - | - | - | - | 1148 | -
ipow | fpga20_32 | 10 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 689 | 12528.4 | 8632 | - | - | - | - | 937 | -
ipow | fpga20_4 | 19 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:14 ONE_SLOT_BREAK_R:3] | 734 | 9871.4 | 7246 | - | - | - | - | 948 | -
ipow | fpga20_5 | 17 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:12 ONE_SLOT_BREAK_R:3] | 734 | 10482.3 | 7694 | - | - | - | - | 1051 | -
ipow | fpga20_6 | 18 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:10 ONE_SLOT_BREAK_R:3] | 689 | 11087.0 | 7639 | - | - | - | - | 951 | -
ipow | fpga20_8 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 689 | 12160.6 | 8379 | - | - | - | - | 931 | -
ipow | fpl22_2 | 101 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:46 ONE_SLOT_BREAK_R:52] | 1015 | 4576.1 | 4645 | 2,3,4,5 | 4591.7 (4300.5-4911.8) | 4661 | 7853.8 | 1950 | 0.544
ipow | fpl22_2.5 | 73 [FIFO_BREAK_NONE:1 ONE_SLOT_BREAK_DV:35 ONE_SLOT_BREAK_R:37] | 921 | 5212.8 | 4801 | 2,3,4,5 | 5813.6 (4992.3-6252.8) | 5354 | 9931.0 | 1671 | 0.625
ipow | fpl22_3 | 72 [FIFO_BREAK_NONE:4 ONE_SLOT_BREAK_DV:32 ONE_SLOT_BREAK_R:36] | 883 | 5405.4 | 4773 | - | - | - | - | 1664 | -
ipow | fpl22_4 | 55 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:26 ONE_SLOT_BREAK_R:24] | 872 | 5783.7 | 5043 | - | - | - | - | 1432 | -
ipow | on-merges | 12 [ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:6] | 751 | 12184.3 | 9150 | 2,3,4,5 | 11402.3 (11149.3-11634.6) | 8563 | 20601.8 | 933 | 1.000
ipow | fpl22_1.5 | MILP FAILED (Command exited with non-zero status 1 milp_wall_s 0.11 maxrss_kb 35412 )
ipow | BEST by seed 1: fpl22_2 (seed-1 figure 4645 ns); held-out figure 4661 ns vs on-merges 8563 ns: 0.544; headline static (table37, cycles x P_meas) 10803 ns
memsum | fpga20_10 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 7162.4 | 766 | - | - | - | - | 601 | -
memsum | fpga20_100 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 6881.4 | 736 | - | - | - | - | 602 | -
memsum | fpga20_8,fpga20_12,fpga20_48 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 8319.0 | 890 | - | - | - | - | 601 | -
memsum | fpga20_16,fpga20_32 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 12679.6 | 1357 | - | - | - | - | 629 | -
memsum | fpga20_2.5 | 17 [FIFO_BREAK_NONE:4 ONE_SLOT_BREAK_DV:10 ONE_SLOT_BREAK_R:3] | 278 | 4695.3 | 1305 | - | - | - | - | 588 | -
memsum | fpga20_24,fpga20_64 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 6755.7 | 723 | - | - | - | - | 608 | -
memsum | fpga20_3 | 15 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:9 ONE_SLOT_BREAK_R:3] | 193 | 5516.3 | 1065 | - | - | - | - | 618 | -
memsum | fpga20_4 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 192 | 7728.9 | 1484 | - | - | - | - | 604 | -
memsum | fpga20_5 | 11 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:3] | 188 | 7238.1 | 1361 | - | - | - | - | 587 | -
memsum | fpga20_6 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 107 | 6753.9 | 723 | 2,3,4,5 | 7303.4 (6806.2-7715.2) | 781 | 13078.0 | 626 | 0.197
memsum | fpl22_2.5 | 30 [FIFO_BREAK_NONE:1 ONE_SLOT_BREAK_DV:17 ONE_SLOT_BREAK_R:12] | 363 | 4300.5 | 1561 | - | - | - | - | 646 | -
memsum | fpl22_4 | 24 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:13 ONE_SLOT_BREAK_R:9] | 192 | 6094.5 | 1170 | - | - | - | - | 628 | -
memsum | fpl22_6 | 17 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:8] | 197 | 7168.7 | 1412 | - | - | - | - | 576 | -
memsum | fpl22_8 | 12 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:4] | 111 | 8099.1 | 899 | - | - | - | - | 632 | -
memsum | on-merges | 12 [ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:6] | 521 | 8163.8 | 4253 | 2,3,4,5 | 7595.3 (7353.1-7905.9) | 3957 | 13802.2 | 608 | 1.000
memsum | BEST by seed 1: fpga20_6 (seed-1 figure 723 ns); held-out figure 781 ns vs on-merges 3957 ns: 0.197; headline static (table37, cycles x P_meas) 4652 ns

SUMMARY (held-out seeds 2-5; figure = cycles x P_meas; matched = cycles x sta_rule x 1.03, helper sta's MARGIN.md rule; factor = pick / on-merges, same nextpnr, same STA; 'ours / Dyn' = table37's ours ship over the figure)
kernel | on-merges cycles | on-merges figure ns (seeds) | pick | pick cycles | pick figure ns (seeds) | factor | matched: on-merges / pick ns | factor matched | table37 Dyn static ns (6e5d) | table37 ours / Dyn static, no margin -> with the pick | table37 ours / Dyn matched -> with the pick (matched)
---|---|---|---|---|---|---|---|---|---|---|---
collatz | 243 | 7058 (4) | fpga20_100 | 226 | 5871 (4) | 0.832 | 7999 / 6656 | 0.832 | 7958 | 1.044 -> 1.415 | 0.908 -> 1.249
fir | 7004 | 48800 (4) | fpga20_3 | 2012 | 11421 (4) | 0.234 | 55174 / 12855 | 0.233 | 50317 | 0.564 -> 2.484 | 0.490 -> 2.207
fold64 | 139 | 4525 (4) | fpga20_32 | 108 | 3551 (4) | 0.785 | 5130 / 4027 | 0.785 | 4654 | 1.004 -> 1.315 | 0.872 -> 1.160
ipow | 751 | 8563 (4) | fpl22_2 | 1015 | 4661 (4) | 0.544 | 9669 / 5266 | 0.545 | 10803 | 0.227 -> 0.526 | 0.197 -> 0.465
memsum | 521 | 3957 (4) | fpga20_6 | 107 | 781 (4) | 0.197 | 4513 / 887 | 0.197 | 4652 | 0.417 -> 2.480 | 0.362 -> 2.184

## B. the same routes timed with helper sta's dyn_sta.py of 00:41Z (a065b8cb, DSP fill) on the repo's xray_delay.py

kernel | arm | buffers | cycles (call set) | seed-1 P_meas ps | seed-1 figure ns | held-out seeds | P_meas mean (range) ps | figure mean ns | P_smax mean ps | LUTs | vs on-merges
---|---|---|---|---|---|---|---|---|---|---|---
collatz | fpga20_100 | 5 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 226 | 25810.2 | 5833 | 2,3,4,5 | 25978.1 (25021.9-26492.4) | 5871 | 47791.5 | 1599 | 0.832
collatz | fpga20_12 | 24 [FIFO_BREAK_NONE:8 ONE_SLOT_BREAK_DV:14 ONE_SLOT_BREAK_R:2] | 1062 | 15251.5 | 16197 | - | - | - | - | 1652 | -
collatz | fpga20_24 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:2] | 435 | 22407.2 | 9747 | - | - | - | - | 1945 | -
collatz | fpga20_4 | 73 [FIFO_BREAK_NONE:14 ONE_SLOT_BREAK_DV:57 ONE_SLOT_BREAK_R:2] | 3112 | 14011.5 | 43604 | - | - | - | - | 2060 | -
collatz | fpga20_48 | 5 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 226 | 27371.1 | 6186 | - | - | - | - | 1598 | -
collatz | fpga20_6 | 31 [FIFO_BREAK_NONE:8 ONE_SLOT_BREAK_DV:21 ONE_SLOT_BREAK_R:2] | 1898 | 13242.9 | 25135 | - | - | - | - | 1673 | -
collatz | fpga20_8 | 35 [FIFO_BREAK_NONE:12 ONE_SLOT_BREAK_DV:21 ONE_SLOT_BREAK_R:2] | 1898 | - | - | - | - | - | - | - | -
collatz | fpl22_100 | 6 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:3] | 210 | 30888.2 | 6487 | - | - | - | - | 1689 | -
collatz | fpl22_48 | 11 [ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:8] | 210 | 31449.4 | 6604 | - | - | - | - | 2536 | -
collatz | on-merges | 10 [ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:5] | 243 | 27677.9 | 6726 | 2,3,4,5 | 29044.7 (28136.5-31306.4) | 7058 | 53927.0 | 1689 | 1.000
collatz | BEST by seed 1: fpga20_100 (seed-1 figure 5833 ns); held-out figure 5871 ns vs on-merges 7058 ns: 0.832; headline static (table37, cycles x P_meas) 7958 ns
fir | fpga20_6,fpga20_16 | 7 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 2010 | 7209.6 | 14491 | - | - | - | - | 715 | -
fir | fpga20_2.5 | 14 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:9 ONE_SLOT_BREAK_R:2] | 3014 | 4766.8 | 14367 | - | - | - | - | 760 | -
fir | fpga20_3 | 12 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:2] | 2012 | 5036.3 | 10133 | 2,3,4,5 | 5640.6 (5186.2-5870.6) | 11349 | 9690.8 | 762 | 0.244
fir | fpga20_4 | 10 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:2] | 2312 | 5031.6 | 11633 | - | - | - | - | 686 | -
fir | fpga20_5 | 7 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:3 ONE_SLOT_BREAK_R:2] | 2010 | 6348.4 | 12760 | - | - | - | - | 685 | -
fir | fpga20_8 | 8 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:2] | 2010 | 8366.8 | 16817 | - | - | - | - | 704 | -
fir | fpl22_3 | 26 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:12 ONE_SLOT_BREAK_R:12] | 3014 | 4566.4 | 13763 | - | - | - | - | 1068 | -
fir | fpl22_5 | 16 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:7] | 2012 | 5352.5 | 10769 | - | - | - | - | 760 | -
fir | on-merges | 10 [ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:5] | 7004 | 7079.9 | 49588 | 2,3,4,5 | 6629.1 (6312.9-6961.6) | 46430 | 12091.8 | 697 | 1.000
fir | BEST by seed 1: fpga20_3 (seed-1 figure 10133 ns); held-out figure 11349 ns vs on-merges 46430 ns: 0.244; headline static (table37, cycles x P_meas) 50317 ns
fold64 | fpga20_10 | 46 [FIFO_BREAK_NONE:6 ONE_SLOT_BREAK_DV:31 ONE_SLOT_BREAK_R:9] | 475 | 17908.3 | 8506 | - | - | - | - | 3164 | -
fold64 | fpga20_16 | 37 [FIFO_BREAK_NONE:9 ONE_SLOT_BREAK_DV:19 ONE_SLOT_BREAK_R:9] | 207 | 21224.3 | 4393 | - | - | - | - | 3273 | -
fold64 | fpga20_32 | 20 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:9] | 108 | 30793.3 | 3326 | 2,3,4,5 | 32882.7 (31340.4-35693.1) | 3551 | 59904.8 | 2904 | 0.785
fold64 | fpga20_4 | 76 [FIFO_BREAK_NONE:12 ONE_SLOT_BREAK_DV:55 ONE_SLOT_BREAK_R:9] | 959 | 15409.3 | 14778 | - | - | - | - | 3942 | -
fold64 | fpga20_6 | 69 [FIFO_BREAK_NONE:16 ONE_SLOT_BREAK_DV:44 ONE_SLOT_BREAK_R:9] | 678 | 15343.6 | 10403 | - | - | - | - | 3622 | -
fold64 | fpga20_64 | 20 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:9] | 108 | 33304.1 | 3597 | - | - | - | - | 2896 | -
fold64 | fpl22_32 | 23 [ONE_SLOT_BREAK_DV:11 ONE_SLOT_BREAK_R:12] | 108 | 31441.6 | 3396 | - | - | - | - | 2966 | -
fold64 | on-merges | 50 [ONE_SLOT_BREAK_DV:25 ONE_SLOT_BREAK_R:25] | 139 | 31905.5 | 4435 | 2,3,4,5 | 32553.5 (29934.8-35565.8) | 4525 | 59391.0 | 3286 | 1.000
fold64 | BEST by seed 1: fpga20_32 (seed-1 figure 3326 ns); held-out figure 3551 ns vs on-merges 4525 ns: 0.785; headline static (table37, cycles x P_meas) 4654 ns
ipow | fpga20_10 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 689 | 12101.8 | 8338 | - | - | - | - | 957 | -
ipow | fpga20_16 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 689 | 11109.3 | 7654 | - | - | - | - | 937 | -
ipow | fpga20_2 | 40 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:32 ONE_SLOT_BREAK_R:3] | 923 | 7360.1 | 6793 | - | - | - | - | 1316 | -
ipow | fpga20_2.5 | 27 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:19 ONE_SLOT_BREAK_R:3] | 793 | 8221.4 | 6520 | 2,3,4,5 | 8540.5 (7813.9-9107.6) | 6773 | 15312.0 | 1040 | 0.800
ipow | fpga20_3 | 26 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:18 ONE_SLOT_BREAK_R:3] | 778 | 9600.5 | 7469 | - | - | - | - | 1148 | -
ipow | fpga20_32 | 10 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 689 | 12528.4 | 8632 | - | - | - | - | 937 | -
ipow | fpga20_4 | 19 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:14 ONE_SLOT_BREAK_R:3] | 734 | 9871.4 | 7246 | - | - | - | - | 948 | -
ipow | fpga20_5 | 17 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:12 ONE_SLOT_BREAK_R:3] | 734 | 10239.1 | 7515 | - | - | - | - | 1051 | -
ipow | fpga20_6 | 18 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:10 ONE_SLOT_BREAK_R:3] | 689 | 11087.0 | 7639 | - | - | - | - | 951 | -
ipow | fpga20_8 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 689 | 11910.7 | 8206 | - | - | - | - | 931 | -
ipow | fpl22_2 | 101 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:46 ONE_SLOT_BREAK_R:52] | 1015 | 4576.1 | 4645 | 2,3,4,5 | 4588.1 (4285.9-4911.8) | 4657 | 7853.8 | 1950 | 0.550
ipow | fpl22_2.5 | 73 [FIFO_BREAK_NONE:1 ONE_SLOT_BREAK_DV:35 ONE_SLOT_BREAK_R:37] | 921 | 5212.8 | 4801 | 2,3,4,5 | 5813.6 (4992.3-6252.8) | 5354 | 9931.0 | 1671 | 0.632
ipow | fpl22_3 | 72 [FIFO_BREAK_NONE:4 ONE_SLOT_BREAK_DV:32 ONE_SLOT_BREAK_R:36] | 883 | 5405.3 | 4773 | - | - | - | - | 1664 | -
ipow | fpl22_4 | 55 [FIFO_BREAK_NONE:5 ONE_SLOT_BREAK_DV:26 ONE_SLOT_BREAK_R:24] | 872 | 5698.6 | 4969 | - | - | - | - | 1432 | -
ipow | on-merges | 12 [ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:6] | 751 | 11710.3 | 8794 | 2,3,4,5 | 11277.4 (10854.6-11634.6) | 8469 | 20601.8 | 933 | 1.000
ipow | fpl22_1.5 | MILP FAILED (Command exited with non-zero status 1 milp_wall_s 0.11 maxrss_kb 35412 )
ipow | BEST by seed 1: fpl22_2 (seed-1 figure 4645 ns); held-out figure 4657 ns vs on-merges 8469 ns: 0.550; headline static (table37, cycles x P_meas) 10803 ns
memsum | fpga20_10 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 7113.6 | 761 | - | - | - | - | 601 | -
memsum | fpga20_100 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 6881.4 | 736 | - | - | - | - | 602 | -
memsum | fpga20_8,fpga20_12,fpga20_48 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 7836.0 | 838 | - | - | - | - | 601 | -
memsum | fpga20_16,fpga20_32 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 12679.6 | 1357 | - | - | - | - | 629 | -
memsum | fpga20_2.5 | 17 [FIFO_BREAK_NONE:4 ONE_SLOT_BREAK_DV:10 ONE_SLOT_BREAK_R:3] | 278 | 4680.6 | 1301 | - | - | - | - | 588 | -
memsum | fpga20_24,fpga20_64 | 10 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:4 ONE_SLOT_BREAK_R:3] | 107 | 6755.7 | 723 | - | - | - | - | 608 | -
memsum | fpga20_3 | 15 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:9 ONE_SLOT_BREAK_R:3] | 193 | 5516.3 | 1065 | - | - | - | - | 618 | -
memsum | fpga20_4 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 192 | 7728.9 | 1484 | - | - | - | - | 604 | -
memsum | fpga20_5 | 11 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:3] | 188 | 7274.3 | 1368 | - | - | - | - | 587 | -
memsum | fpga20_6 | 11 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:3] | 107 | 6753.9 | 723 | 2,3,4,5 | 7179.2 (6600.8-7715.2) | 768 | 13078.0 | 626 | 0.194
memsum | fpl22_2.5 | 30 [FIFO_BREAK_NONE:1 ONE_SLOT_BREAK_DV:17 ONE_SLOT_BREAK_R:12] | 363 | 4130.8 | 1499 | - | - | - | - | 646 | -
memsum | fpl22_4 | 24 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:13 ONE_SLOT_BREAK_R:9] | 192 | 6094.5 | 1170 | - | - | - | - | 628 | -
memsum | fpl22_6 | 17 [FIFO_BREAK_NONE:2 ONE_SLOT_BREAK_DV:7 ONE_SLOT_BREAK_R:8] | 197 | 7168.7 | 1412 | - | - | - | - | 576 | -
memsum | fpl22_8 | 12 [FIFO_BREAK_NONE:3 ONE_SLOT_BREAK_DV:5 ONE_SLOT_BREAK_R:4] | 111 | 8099.1 | 899 | - | - | - | - | 632 | -
memsum | on-merges | 12 [ONE_SLOT_BREAK_DV:6 ONE_SLOT_BREAK_R:6] | 521 | 8163.8 | 4253 | 2,3,4,5 | 7595.3 (7353.1-7905.9) | 3957 | 13802.2 | 608 | 1.000
memsum | BEST by seed 1: fpga20_6 (seed-1 figure 723 ns); held-out figure 768 ns vs on-merges 3957 ns: 0.194; headline static (table37, cycles x P_meas) 4652 ns

SUMMARY (held-out seeds 2-5; figure = cycles x P_meas; matched = cycles x sta_rule x 1.03, helper sta's MARGIN.md rule; factor = pick / on-merges, same nextpnr, same STA; 'ours / Dyn' = table37's ours ship over the figure)
kernel | on-merges cycles | on-merges figure ns (seeds) | pick | pick cycles | pick figure ns (seeds) | factor | matched: on-merges / pick ns | factor matched | table37 Dyn static ns (6e5d) | table37 ours / Dyn static, no margin -> with the pick | table37 ours / Dyn matched -> with the pick (matched)
---|---|---|---|---|---|---|---|---|---|---|---
collatz | 243 | 7058 (4) | fpga20_100 | 226 | 5871 (4) | 0.832 | 7999 / 6656 | 0.832 | 7958 | 1.044 -> 1.415 | 0.908 -> 1.249
fir | 7004 | 46430 (4) | fpga20_3 | 2012 | 11349 (4) | 0.244 | 52878 / 12800 | 0.242 | 50317 | 0.564 -> 2.500 | 0.490 -> 2.216
fold64 | 139 | 4525 (4) | fpga20_32 | 108 | 3551 (4) | 0.785 | 5130 / 4027 | 0.785 | 4654 | 1.004 -> 1.315 | 0.872 -> 1.160
ipow | 751 | 8469 (4) | fpl22_2 | 1015 | 4657 (4) | 0.550 | 9587 / 5266 | 0.549 | 10803 | 0.227 -> 0.526 | 0.197 -> 0.465
memsum | 521 | 3957 (4) | fpga20_6 | 107 | 768 (4) | 0.194 | 4513 / 870 | 0.193 | 4652 | 0.417 -> 2.523 | 0.362 -> 2.227
