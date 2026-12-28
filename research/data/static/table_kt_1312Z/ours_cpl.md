# ours at the SHIPPED route, kernel only (research/data/kwin/table_kw.py; src kwin_ship_cpl)

Each figure is the sum over the call set (the vector file both sides run), ns, the mean over the seeds whose re-time is OK (the window and tail are run 1's per vector); "per call" = the meas-band figure / the number of calls. "with the bench's handshake" = today's bench-inclusive figure (latmin x 12 ns), shown for this table only; bench share = it minus the kernel window, of the same run.

| set | kernel | seeds OK / tasked | kernel window, meas band | per call | with the bench's handshake | bench share | kernel window, SLOW_MAX | with the bench's handshake, SLOW_MAX | lat reproduced | not OK | tail per call (rtz per call), meas |
|---|---|---|---|---|---|---|---|---|---|---|---|
| headline | branchloop | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | fold64 | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | horner | 0 / 2 | - | - | - | - | - | - | 0 / 0 | s3 MISSING, s1 MISSING | - |
| headline | ipow | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | iterative_sqrt | 1 / 1 | 3438.2 | 286.51 | 3972 | 533.8 (13 %) | 6704.3 | 7236 | 1 / 1 | - | 41.59 (9.10) |
| headline | lfsrfind | 1 / 1 | 5718.5 | 571.85 | 6144 | 425.5 (7 %) | 11089.1 | 11532 | 1 / 1 | - | 37.42 (5.64) |
| headline | quadrec | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | twoloops | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| headline | xorshift | 0 / 0 | - | - | - | - | - | - | 0 / 0 | - | - |
| validation | edn_fir | 1 / 1 | 522255.7 | 65281.97 | 522624 | 368.3 (0 %) | 1009584.2 | 1009920 | 1 / 1 | - | 51.82 (17.79) |

headline (the 37): 2 kernels with a kernel window; bench share of the bench-inclusive figure: median 10.2 %, range 6.9-13.4 %
validation: 1 kernels with a kernel window; bench share of the bench-inclusive figure: median 0.1 %, range 0.1-0.1 %
statuses: MISSING 2, NOT-TASKED 15, OK 3
gs checks (SAME: against the recorded vvp run; ROWS-VVP: rows-only reference, against this task's own vvp of the same bits, kw_task.sh 1''): NA 17, SAME 3
NEG task 6 (lfsrfind s1, not a table row): NO-CHECK - -- as required
NEG task 7 (lfsrfind s1, not a table row): NO-CHECK shipref-REBUILD-FAILED -- as required
simulator stamps (not the generator, and shadow checks): none
