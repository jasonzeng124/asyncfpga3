<!-- MOCK DATA (helper kwin, 2026-12-22T23:15:30Z): /tmp/bot/tmp/kwin/mock = 211 synthetic result.txt files (made-up numbers; share_test_2 NO-CHECK, fold64 s3 NOT-SAME on purpose). Tests table_kw.py only; NOT a measurement. -->
# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src /tmp/bot/tmp/kwin/mock)

Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time is OK; "per call" = the meas-band kernel window / the number of calls. "with the bench's handshake" = today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel window, of the same run.

| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK |
|---|---|---|---|---|---|---|---|---|---|---|
| headline | binary_search | 4 / 4 | 9561.4 | 1365.91 | 15222 | 5660.6 (37 %) | 37289.3 | 60888 | 4 / 4 | - |
| headline | branchloop | 4 / 4 | 3774.4 | 269.60 | 5172 | 1397.6 (27 %) | 14720.1 | 20688 | 4 / 4 | - |
| headline | collatz | 4 / 4 | 4811.3 | 283.02 | 8310 | 3498.7 (42 %) | 18764.2 | 33240 | 4 / 4 | - |
| headline | collatz64 | 4 / 4 | 13394.4 | 744.13 | 23508 | 10113.6 (43 %) | 52238.0 | 94032 | 4 / 4 | - |
| headline | countloop | 4 / 4 | 1337.9 | 133.79 | 2388 | 1050.1 (44 %) | 5217.7 | 9552 | 4 / 4 | - |
| headline | digitdiv | 4 / 4 | 11137.7 | 618.76 | 20253 | 9115.3 (45 %) | 43437.0 | 81012 | 4 / 4 | - |
| headline | dot2 | 4 / 4 | 2450.2 | 306.28 | 3444 | 993.8 (29 %) | 9555.9 | 13776 | 3 / 4 | - |
| headline | fill | 4 / 4 | 462.4 | 92.47 | 1200 | 737.6 (61 %) | 1803.2 | 4800 | 3 / 4 | - |
| headline | fir | 4 / 4 | 16997.3 | 8498.67 | 28368 | 11370.7 (40 %) | 66289.6 | 113472 | 4 / 4 | - |
| headline | fold64 | 3 / 4 | 2323.6 | 232.36 | 4648 | 2324.4 (50 %) | 9062.0 | 18592 | 3 / 3 | s3 NOT-SAME |
| headline | gather | 4 / 4 | 3398.7 | 377.64 | 5946 | 2547.3 (43 %) | 13255.0 | 23784 | 4 / 4 | - |
| headline | horner | 4 / 4 | 2516.6 | 228.78 | 4233 | 1716.4 (41 %) | 9814.6 | 16932 | 3 / 4 | - |
| headline | if_convert | 4 / 4 | 8017.3 | 2672.45 | 15249 | 7231.7 (47 %) | 31267.6 | 60996 | 4 / 4 | - |
| headline | if_loop_1 | 4 / 4 | 4922.4 | 615.30 | 7704 | 2781.6 (36 %) | 19197.3 | 30816 | 4 / 4 | - |
| headline | if_loop_2 | 4 / 4 | 4381.3 | 547.67 | 8262 | 3880.7 (47 %) | 17087.2 | 33048 | 4 / 4 | - |
| headline | iir | 4 / 4 | 21345.9 | 21345.91 | 32610 | 11264.1 (35 %) | 83249.1 | 130440 | 4 / 4 | - |
| headline | image_resize | 4 / 4 | 11225.0 | 5612.51 | 19047 | 7822.0 (41 %) | 43777.6 | 76188 | 4 / 4 | - |
| headline | ipow | 4 / 4 | 1685.8 | 99.16 | 2451 | 765.2 (31 %) | 6574.6 | 9804 | 4 / 4 | - |
| headline | iterative_division | 4 / 4 | 2854.2 | 190.28 | 5139 | 2284.8 (44 %) | 11131.3 | 20556 | 4 / 4 | - |
| headline | iterative_sqrt | 4 / 4 | 1947.8 | 162.32 | 3834 | 1886.2 (49 %) | 7596.6 | 15336 | 4 / 4 | - |
| headline | lfsrfind | 4 / 4 | 2942.4 | 294.24 | 4770 | 1827.6 (38 %) | 11475.5 | 19080 | 4 / 4 | - |
| headline | loop_path | 4 / 4 | 3556.6 | 3556.59 | 5250 | 1693.4 (32 %) | 13870.7 | 21000 | 4 / 4 | - |
| headline | memsum | 4 / 4 | 1499.1 | 299.81 | 1938 | 438.9 (23 %) | 5846.4 | 7752 | 4 / 4 | - |
| headline | mul_example | 4 / 4 | 2280.5 | 760.18 | 3807 | 1526.5 (40 %) | 8894.1 | 15228 | 4 / 4 | - |
| headline | nested_loop | 4 / 4 | 6749.0 | 6748.98 | 11997 | 5248.0 (44 %) | 26321.0 | 47988 | 3 / 4 | - |
| headline | quadrec | 4 / 4 | 1260.2 | 126.02 | 2766 | 1505.8 (54 %) | 4914.9 | 11064 | 3 / 4 | - |
| headline | share_test_1 | 4 / 4 | 18937.1 | 18937.13 | 40080 | 21142.9 (53 %) | 73854.8 | 160320 | 4 / 4 | - |
| headline | share_test_2 | 0 / 4 | - | - | - | - | - | - | 0 / 0 | s1 NO-CHECK, s2 NO-CHECK, s3 NO-CHECK, s4 NO-CHECK |
| headline | single_loop | 4 / 4 | 12144.9 | 12144.94 | 17694 | 5549.1 (31 %) | 47365.3 | 70776 | 4 / 4 | - |
| headline | sqrtsub | 4 / 4 | 2057.8 | 158.29 | 2709 | 651.2 (24 %) | 8025.5 | 10836 | 3 / 4 | - |
| headline | sumi3_mem | 4 / 4 | 23369.4 | 7789.80 | 41823 | 18453.6 (44 %) | 91140.7 | 167292 | 4 / 4 | - |
| headline | twoloops | 4 / 4 | 2583.4 | 234.85 | 3618 | 1034.6 (29 %) | 10075.2 | 14472 | 4 / 4 | - |
| headline | varshift | 4 / 4 | 2423.1 | 242.31 | 3465 | 1041.9 (30 %) | 9450.2 | 13860 | 4 / 4 | - |
| headline | vector_rescale | 4 / 4 | 10621.9 | 5310.93 | 21474 | 10852.1 (51 %) | 41425.2 | 85896 | 4 / 4 | - |
| headline | video_filter | 4 / 4 | 7766.9 | 7766.89 | 12060 | 4293.1 (36 %) | 30290.9 | 48240 | 4 / 4 | - |
| headline | while_loop_3 | 4 / 4 | 547.9 | 78.28 | 768 | 220.1 (29 %) | 2137.0 | 3072 | 4 / 4 | - |
| headline | xorshift | 4 / 4 | 4861.3 | 255.86 | 8025 | 3163.7 (39 %) | 18959.2 | 32100 | 4 / 4 | - |
| validation | bit_count | 4 / 4 | 1888.5 | 134.89 | 2439 | 550.5 (23 %) | 7365.2 | 9756 | 3 / 4 | - |
| validation | countnegative | 4 / 4 | 95682.7 | 9568.27 | 161124 | 65441.3 (41 %) | 373162.4 | 644496 | 4 / 4 | - |
| validation | crc32buf | 4 / 4 | 15649.0 | 1304.09 | 26067 | 10418.0 (40 %) | 61031.2 | 104268 | 4 / 4 | - |
| validation | crcu8 | 4 / 4 | 442.7 | 36.90 | 828 | 385.3 (47 %) | 1726.7 | 3312 | 4 / 4 | - |
| validation | edn_fir | 4 / 4 | 231361.1 | 28920.13 | 397512 | 166150.9 (42 %) | 902308.2 | 1590048 | 4 / 4 | - |
| validation | fibcall | 4 / 4 | 1088.1 | 83.70 | 2139 | 1050.9 (49 %) | 4243.7 | 8556 | 3 / 4 | - |
| validation | if_loop_3 | 4 / 4 | 83610.2 | 8361.02 | 143244 | 59633.8 (42 %) | 326079.9 | 572976 | 4 / 4 | - |
| validation | modul64 | 4 / 4 | 10704.3 | - | 14703 | 3998.7 (27 %) | 41746.9 | 58812 | 4 / 4 | - |
| validation | ns_search | 4 / 4 | 108148.3 | 8319.10 | 173073 | 64924.7 (38 %) | 421778.4 | 692292 | 4 / 4 | - |
| validation | prime | 4 / 4 | 269154.8 | - | 524931 | 255776.2 (49 %) | 1049703.8 | 2099724 | 4 / 4 | - |
| validation | test_memory_10 | 4 / 4 | 488.2 | 69.74 | 996 | 507.8 (51 %) | 1903.9 | 3984 | 4 / 4 | - |
| validation | test_memory_12 | 4 / 4 | 182.0 | 60.67 | 369 | 187.0 (51 %) | 709.8 | 1476 | 4 / 4 | - |
| validation | test_memory_18 | 4 / 4 | 522.2 | 130.54 | 960 | 437.8 (46 %) | 2036.5 | 3840 | 4 / 4 | - |
| validation | usqrt | 4 / 4 | 2437.4 | 174.10 | 4200 | 1762.6 (42 %) | 9505.8 | 16800 | 4 / 4 | - |
| validation | xbingcd | 4 / 4 | 7766.5 | 597.42 | 12291 | 4524.5 (37 %) | 30289.4 | 49164 | 4 / 4 | - |

headline (the 37): 36 kernels with a kernel window; bench share of the bench-inclusive figure: median 40.3 %, range 22.6-61.5 %
validation: 15 kernels with a kernel window; bench share of the bench-inclusive figure: median 41.8 %, range 22.6-51.0 %
statuses: NO-CHECK 4, NOT-SAME 1, NOT-TASKED 1, OK 206

```
headline (the 37): 36 kernels with a kernel window; bench share of the bench-inclusive figure: median 40.3 %, range 22.6-61.5 %
validation: 15 kernels with a kernel window; bench share of the bench-inclusive figure: median 41.8 %, range 22.6-51.0 %
statuses: NO-CHECK 4, NOT-SAME 1, NOT-TASKED 1, OK 206
```
