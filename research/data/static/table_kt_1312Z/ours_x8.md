# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src kwin_ship_x8)

Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time is OK (the window and tail are run 1's per vector); "per call" = the meas-band figure / the number of calls. "with the bench's handshake" = today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel window, of the same run.

| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK | tail per call (rtz per call), meas |
|---|---|---|---|---|---|---|---|---|---|---|---|
| headline | countloop | 4 / 4 | 1645.4 | 164.54 | 2118 | 472.6 (22 %) | 3123.5 | 3606 | 4 / 4 | - | 40.10 (4.82) |
| headline | horner | 2 / 2 | 3594.9 | 326.81 | 4110 | 515.1 (13 %) | 6989.2 | 7512 | 2 / 2 | - | 39.68 (4.85) |
| headline | iterative_sqrt | 0 / 1 | - | - | - | - | - | - | 0 / 0 | s2 NO-CHECK | - |
| headline | quadrec | 2 / 4 | 2170.7 | 217.07 | 2628 | 457.3 (17 %) | 4193.6 | 4638 | 2 / 2 | s2 NO-CHECK, s3 NO-CHECK | 37.72 (3.97) |
| headline | twoloops | 2 / 4 | 2767.1 | 251.56 | 3300 | 532.9 (16 %) | 5363.9 | 5904 | 2 / 2 | s1 SHIP-FAILED, s4 NO-CHECK | 41.94 (5.52) |
| headline | varshift | 4 / 4 | 2629.3 | 262.93 | 3102 | 472.7 (15 %) | 5017.8 | 5499 | 4 / 4 | - | 40.96 (5.68) |
| headline | xorshift | 3 / 4 | 4274.0 | 224.95 | 5152 | 878.0 (17 %) | 8226.1 | 9136 | 3 / 3 | s1 NO-CHECK | 39.43 (4.80) |

headline (the 37): 6 kernels with a kernel window; bench share of the bench-inclusive figure: median 16.6 %, range 12.5-22.3 %
statuses: NO-CHECK 5, OK 17, SHIP-FAILED 1
gs checks (SAME: against the recorded vvp run; ROWS-VVP: rows-only reference, against this task's own vvp of the same bits, kw_task.sh 1''): NO-CHECK 5, ROWS-VVP 12, SAME 6
NEG task 24 (xorshift s2, not a table row): NO-CHECK - -- as required
simulator stamps (not the generator, and shadow checks): shadow=SAME 12
