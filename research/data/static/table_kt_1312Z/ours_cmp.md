# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src kwin_ship_cmp)

Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time is OK (the window and tail are run 1's per vector); "per call" = the meas-band figure / the number of calls. "with the bench's handshake" = today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel window, of the same run.

| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK | tail per call (rtz per call), meas |
|---|---|---|---|---|---|---|---|---|---|---|---|
| headline | branchloop | 3 / 3 | 4628.6 | 330.62 | 5292 | 663.4 (13 %) | 9058.6 | 9732 | 3 / 3 | - | 38.96 (3.57) |
| headline | horner | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | ipow | 1 / 1 | 1718.6 | 101.09 | 2448 | 729.4 (30 %) | 3352.0 | 4152 | 1 / 1 | - | 34.99 (4.05) |
| headline | iterative_sqrt | 2 / 2 | 3338.9 | 278.24 | 3876 | 537.1 (14 %) | 6532.1 | 7092 | 2 / 2 | - | 40.19 (6.41) |
| headline | lfsrfind | 3 / 3 | 5426.7 | 542.67 | 5864 | 437.3 (7 %) | 10570.1 | 11044 | 3 / 3 | - | 36.33 (4.60) |
| validation | edn_fir | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |

headline (the 37): 4 kernels with a kernel window; bench share of the bench-inclusive figure: median 13.2 %, range 7.5-29.8 %
statuses: NOT-TASKED 20, OK 9
gs checks (SAME: against the recorded vvp run; ROWS-VVP: rows-only reference, against this task's own vvp of the same bits, kw_task.sh 1''): NA 20, SAME 9
NEG task 10 (lfsrfind s2, not a table row): NO-CHECK - -- as required
simulator stamps (not the generator, and shadow checks): none
