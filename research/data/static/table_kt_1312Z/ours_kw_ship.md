# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src kwin_ship)

Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time is OK (the window and tail are run 1's per vector); "per call" = the meas-band figure / the number of calls. "with the bench's handshake" = today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel window, of the same run.

| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK | tail per call (rtz per call), meas |
|---|---|---|---|---|---|---|---|---|---|---|---|
| headline | binary_search | 4 / 4 | 14913.6 | 2130.51 | 15222 | 308.4 (2 %) | 29175.2 | 29499 | 4 / 4 | - | 35.09 (3.01) |
| headline | branchloop | 3 / 4 | 4486.4 | 320.46 | 5128 | 641.6 (13 %) | 8759.8 | 9416 | 3 / 3 | s1 NO-CHECK | 38.66 (3.97) |
| headline | collatz | 4 / 4 | 7580.5 | 445.91 | 8310 | 729.5 (9 %) | 14864.5 | 15648 | 4 / 4 | - | 34.53 (3.43) |
| headline | collatz64 | 2 / 4 | 22967.1 | 1275.95 | 23772 | 804.9 (3 %) | 44786.8 | 45672 | 2 / 2 | s1 NO-CHECK, s2 NO-CHECK | 37.57 (4.85) |
| headline | countloop | 4 / 4 | 1920.6 | 192.06 | 2388 | 467.4 (20 %) | 3705.3 | 4191 | 4 / 4 | - | 39.52 (4.77) |
| headline | digitdiv | 4 / 4 | 19448.1 | 1080.45 | 20253 | 804.9 (4 %) | 38251.8 | 39078 | 4 / 4 | - | 36.78 (4.05) |
| headline | dot2 | 4 / 4 | 3051.1 | 381.39 | 3444 | 392.9 (11 %) | 5893.8 | 6303 | 4 / 4 | - | 40.80 (3.69) |
| headline | fill | 4 / 4 | 950.2 | 190.05 | 1200 | 249.8 (21 %) | 1821.5 | 2082 | 4 / 4 | - | 59.94 (21.98) |
| headline | fir | 4 / 4 | 28280.4 | 14140.19 | 28368 | 87.6 (0 %) | 54985.1 | 55080 | 4 / 4 | - | 36.51 (4.69) |
| headline | fold64 | 2 / 4 | 4236.3 | 423.63 | 4704 | 467.7 (10 %) | 8201.7 | 8670 | 2 / 2 | s2 SHIP-FAILED, s4 NO-CHECK | 36.62 (1.82) |
| headline | gather | 4 / 4 | 5495.5 | 610.61 | 5946 | 450.5 (8 %) | 10673.6 | 11124 | 4 / 4 | - | 42.19 (4.14) |
| headline | horner | 3 / 4 | 3776.1 | 343.29 | 4280 | 503.9 (12 %) | 7262.1 | 7788 | 3 / 3 | s1 NO-CHECK | 38.34 (4.51) |
| headline | if_convert | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| headline | if_loop_1 | 4 / 4 | 7321.0 | 915.12 | 7704 | 383.0 (5 %) | 14292.7 | 14685 | 4 / 4 | - | 39.30 (3.42) |
| headline | if_loop_2 | 4 / 4 | 7883.5 | 985.44 | 8262 | 378.5 (5 %) | 15285.9 | 15687 | 4 / 4 | - | 39.43 (3.37) |
| headline | iir | 4 / 4 | 32563.3 | 32563.26 | 32610 | 46.7 (0 %) | 63089.6 | 63138 | 4 / 4 | - | 44.09 (9.35) |
| headline | image_resize | 4 / 4 | 18962.0 | 9480.99 | 19047 | 85.0 (0 %) | 36474.2 | 33489 | 4 / 4 | - | 42.34 (11.83) |
| headline | ipow | 4 / 4 | 1678.7 | 98.75 | 2451 | 772.3 (32 %) | 3293.2 | 4092 | 4 / 4 | - | 37.78 (4.00) |
| headline | iterative_division | 2 / 4 | 4460.2 | 297.35 | 5166 | 705.8 (14 %) | 8580.4 | 9276 | 2 / 2 | s2 NO-CHECK, s3 NO-CHECK | 38.68 (3.63) |
| headline | iterative_sqrt | 4 / 4 | 3293.1 | 274.43 | 3834 | 540.9 (14 %) | 6420.3 | 6972 | 4 / 4 | - | 41.62 (8.30) |
| headline | lfsrfind | 4 / 4 | 4329.4 | 432.94 | 4770 | 440.6 (9 %) | 8496.5 | 8961 | 4 / 4 | - | 36.64 (4.58) |
| headline | loop_path | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| headline | memsum | 4 / 4 | 1701.8 | 340.36 | 1938 | 236.2 (12 %) | 3273.7 | 3525 | 4 / 4 | - | 39.02 (3.78) |
| headline | mul_example | 4 / 4 | 3667.2 | 1222.41 | 3807 | 139.8 (4 %) | 7076.2 | 7218 | 4 / 4 | - | 42.53 (7.93) |
| headline | nested_loop | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| headline | quadrec | 4 / 4 | 2319.2 | 231.92 | 2766 | 446.8 (16 %) | 4429.1 | 4701 | 4 / 4 | - | 36.81 (4.12) |
| headline | share_test_1 | 4 / 4 | 40033.6 | 40033.64 | 40080 | 46.4 (0 %) | 78036.6 | 78084 | 4 / 4 | - | 38.42 (4.06) |
| headline | share_test_2 | 1 / 4 | 3667.5 | 1222.49 | 3816 | 148.5 (4 %) | 7106.4 | 7236 | 1 / 1 | s1 NO-CHECK, s2 NO-CHECK, s4 NO-CHECK | 46.08 (8.57) |
| headline | single_loop | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| headline | sqrtsub | 3 / 4 | 2152.4 | 165.57 | 2756 | 603.6 (22 %) | 4211.3 | 4824 | 3 / 3 | s4 NO-CHECK | 38.70 (3.33) |
| headline | sumi3_mem | 4 / 4 | 41686.9 | 13895.64 | 41823 | 136.1 (0 %) | 81455.9 | 81603 | 4 / 4 | - | 37.64 (4.27) |
| headline | twoloops | 4 / 4 | 3122.4 | 283.85 | 3618 | 495.6 (14 %) | 6059.6 | 6579 | 4 / 4 | - | 38.16 (5.12) |
| headline | varshift | 4 / 4 | 2985.8 | 298.58 | 3465 | 479.2 (14 %) | 5666.1 | 6153 | 4 / 4 | - | 40.36 (4.44) |
| headline | vector_rescale | 4 / 4 | 21390.6 | 10695.32 | 21474 | 83.4 (0 %) | 41397.8 | 41490 | 4 / 4 | - | 38.19 (8.53) |
| headline | video_filter | 4 / 4 | 12013.4 | 12013.44 | 12060 | 46.6 (0 %) | 22945.4 | 22989 | 4 / 4 | - | 50.21 (15.64) |
| headline | while_loop_3 | 3 / 4 | 457.3 | 65.33 | 772 | 314.7 (41 %) | 890.3 | 1200 | 3 / 3 | s2 NO-CHECK | 41.27 (8.29) |
| headline | xorshift | 3 / 4 | 7095.0 | 373.42 | 7984 | 889.0 (11 %) | 13786.7 | 14704 | 3 / 3 | s2 SHIP-FAILED | 39.18 (4.38) |
| validation | bit_count | 4 / 4 | 1808.9 | 129.20 | 2439 | 630.1 (26 %) | 3545.8 | 4203 | 4 / 4 | - | 37.01 (4.01) |
| validation | countnegative | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| validation | crc32buf | 4 / 4 | 25540.5 | 2128.38 | 26067 | 526.5 (2 %) | 49324.6 | 49884 | 4 / 4 | - | 34.13 (2.26) |
| validation | crcu8 | 4 / 4 | 280.2 | 23.35 | 828 | 547.8 (66 %) | 537.8 | 1080 | 4 / 4 | - | 37.30 (3.66) |
| validation | edn_fir | 4 / 4 | 397152.3 | 49644.04 | 397512 | 359.7 (0 %) | 772426.3 | 772800 | 4 / 4 | - | 46.77 (13.81) |
| validation | fibcall | 4 / 4 | 1537.5 | 118.27 | 2139 | 601.5 (28 %) | 2983.4 | 3603 | 4 / 4 | - | 38.50 (4.24) |
| validation | if_loop_3 | 4 / 4 | 142801.0 | 14280.10 | 143244 | 443.0 (0 %) | 284043.8 | 284502 | 4 / 4 | - | 126.07 (93.77) |
| validation | modul64 | 4 / 4 | 14089.2 | - | 14703 | 613.8 (4 %) | 27235.3 | 27807 | 4 / 4 | - | - |
| validation | ns_search | 4 / 4 | 172496.8 | 13268.98 | 173073 | 576.2 (0 %) | 336625.8 | 337221 | 4 / 4 | - | 36.39 (3.83) |
| validation | prime | 4 / 4 | 524355.4 | - | 524931 | 575.6 (0 %) | 1042177.8 | 1042776 | 4 / 4 | - | - |
| validation | test_memory_10 | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| validation | test_memory_12 | 4 / 4 | 237.9 | 79.30 | 369 | 131.1 (36 %) | 463.6 | 606 | 4 / 4 | - | 38.35 (6.64) |
| validation | test_memory_18 | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |
| validation | usqrt | 4 / 4 | 3599.1 | 257.08 | 4200 | 600.9 (14 %) | 6987.9 | 7644 | 4 / 4 | - | 32.90 (1.97) |
| validation | xbingcd | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK | - |

headline (the 37): 33 kernels with a kernel window; bench share of the bench-inclusive figure: median 9.2 %, range 0.1-40.8 %
validation: 11 kernels with a kernel window; bench share of the bench-inclusive figure: median 4.2 %, range 0.1-66.2 %
statuses: NO-CHECK 44, NOT-TASKED 1, OK 165, SHIP-FAILED 2
gs checks (SAME: against the recorded vvp run; ROWS-VVP: rows-only reference, against this task's own vvp of the same bits, kw_task.sh 1''): NA 1, NO-CHECK 44, ROWS-VVP 19, SAME 148
simulator stamps (not the generator, and shadow checks): shadow=SAME 19, shadow_smax=SAME 3, shadow_smax=skipped 3
