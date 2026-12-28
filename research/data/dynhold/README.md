# dynhold -- the 4.2 picks' held-out routes re-routed with npnr's hold repair (helper dynpack, 2026-12-24)

Weekly review 2026-12-24 16:20 part 1c: "One hold rule for both sides. Ours counts only with fast-corner hold clean; the
4.2 picks keep their setup figure while 104 of their 172 held-out routes FAIL hold ... before publishing, the same rule
on both sides, or Dynamatic's hold-repaired period (npnr's hold3)." npnr marked hold3 READY (origin/claude/npnr
npnr/FOR-RESEARCH.md "12-23 11:33 UTC -- READY hold3"): $SHARED/npnr/tc/hold3 = npnr_a21 + a post-route hold repair,
nextpnr 079adeacdd19dff4, opt-in NEXTPNR_HOLD_FIX=1; on the a21 on-merges menu (np_hold_dyn_a / _b, 244 routes) 163 / 175
FAIL -> PASS, 0 PASS -> FAIL, sign-off columns unchanged, GLS 43 / 43. The 4.2 picks' held-out routes are MILP placements
(front_milp/*), another population: this wave measures them. DRAFT, NOT FILED (requests in
research/data/dynbuf/requests_NOT_FILED/dynbuf_hold3a.sh, dynbuf_hold3b.sh). It is the first PACKED request (mkreq.py
--pack, research/data/dynbuf/README_all.md "PACKED REQUESTS").

## Files
- rows_hold3.tsv, hold3_src.tsv, row_times_hold3.tsv, hold3_notin.txt, fronts_manifest.sha256: written by
  `python3 research/tools/dynbuf/hold_rows.py --results <archive of origin/claude/cluster results> research/data/dynhold`
  (table_all.tsv at e011e0bd201, results at origin/claude/cluster a93775206fe): 180 rows of 45 picks = every held-out
  route (seeds 2-5) of every pick of research/data/dynbuf/table_all.tsv that has a routes row with the pick's wrapper
  (pass2.py's rule: the placement's p1 env, port B added for a '+portb' pick): routes_pick.tsv (dynbuf_picka / pickb,
  160 rows), routes_pick2.tsv (dynbuf_pick2a: fill, horner, ipow, 12 rows; ipow's 4 a21 rows still pending), routes_om.tsv
  (quadrec, twoloops: 8 rows). Exactly one routes row per (kernel, seed) of a pick (else hold_rows.py stops).
  hold3_src.tsv: each row's source routes file / row / request and the a21 result (status, hold, hold_exact_ps,
  sta_so_slow, sta_so_crpr_u, fasm_md5, npsdf_md5). row_times_hold3.tsv: each row's budget = 3 x its a21 task's run time
  (status.txt seconds), at least 10 min; no finished a21 task: its request's #CLUSTER time.
- Not in (hold3_notin.txt): expint (no pick); countloop, countnegative, iterative_sqrt, prime, video_filter (their
  held-out waves are not drafted: n_pick 0); image_resize, mul_example, vector_rescale: dynbuf_pick2a routes their seeds
  2-5 with env '-' while their seed-1 picks were routed with WRAP38_PORTB=1 (rolled/rtl_scan.tsv: the default wrapper
  COLLIDES), so no routes row has the pick's wrapper ($SHARED/helpers/dynpack/keep/pick2a_wrapper_finding.txt).
- routes_hold3.tsv + the requests: `R=$PWD python3 research/tools/dynbuf/mkreq.py rows research/data/dynbuf/scope_all.tsv
  research/data/dynbuf/placements.tsv research/data/dynhold research/data/dynbuf/requests_NOT_FILED
  research/data/dynhold/rows_hold3.tsv --wave-name hold3 --body hold3 --pack 8` (header req/header_hold3.txt +
  req/header_common_hold3.txt, values header_vars.txt + header_vars_hold3.txt). 23 tasks of 8 rows: dynbuf_hold3a =
  task 1 (rows 1-8, the 4 xorshift u8 rows: 32G), dynbuf_hold3b = tasks 2-23 (16G); cores=1; time = the largest task's
  sum of its rows' budgets + 2 (hold3a 82, hold3b 185).
- The routes file is OUTSIDE research/data/dynbuf/ on purpose: pass2.py takes every request whose RT= is under
  research/data/dynbuf/ as a pick candidate (same dynsta set md5), and these hold3 routes must not enter the a21 pick.
- Body: research/tools/dynbuf/req/route_body_hold3.sh = route_body.sh + np_hold_dyn_a.sh's changes only (TC=tc/hold3, its
  sha and both hold fingerprint strings checked, NP_WANT, NEXTPNR_HOLD_FIX=1, NEXTPNR_HOLD_REPORT, hold_fix.txt,
  hold_np_fail.tsv, the hfix_* fields; no fingerprint line in the log -> status=NO-CHECK hfix=absent).

## Collect and the table
    python3 research/tools/dynbuf/collect_hold.py results/dynbuf_hold3a results/dynbuf_hold3b > research/data/dynhold/cols_hold3.tsv
(supersede.py's packed mapping: task T's r<row>/ = routes row <row>, identity checked; each row beside its a21 row
from hold3_src.tsv's source routes file and row: hold_ab FAIL->PASS etc., so_slow_ratio / so_crpr_u_ratio, same_fasm.
Two a21 results of one row with this tree's dynsta set (an original and a rerun) stop it until --a21-from names the
request that counts. test_collect_hold.sh: a fixture whose hold rows are in another order than the source rows, NEGs
for swapped rows, a row in the wrong task, two a21 results, a row missing from the src table, an a21 row of another
route -- each exit 1.) Rerun of a hold row: file it packed or not, then --rerun NAME as for pass2.py.
kernel_table.py reads hold-repaired rows today only for the a21 on-merges menu (--dyn-repaired, keyed kernel / seed /
form / front of dyn_route_info.tsv). For the 4.2 column it needs (proposed patch:
$SHARED/helpers/dynpack/keep/kernel_table_dyn_best_repaired.patch, not applied): an option --dyn-best-repaired FILE
(collect_hold.py's table), per pick the rows of its front and wrapper (portb column) at seeds 2-5, the pick's cycles
(table_all.tsv pick_cycles, which dynbest does not keep today) x the mean repaired sta_so_crpr_u (pick.py's --col) /
1000, and a summary line: ours SLOW_MAX / the hold-repaired 4.2 figure over the 4.2 geomean kernels whose >= 4 repaired
routes are all status OK and hold PASS, beside the same kernels at their a21 figure, the rest listed. Checked: without the
option the table is byte-identical; a synthetic repaired table (the a21 rows with hold PASS) gives the 4.2 geomean exactly
(1.785 over 26 = 1.785); one FAIL drops its kernel.

## Checks (files here; helper dynpack's start-test, 1 CPU per task, at origin/claude/research 6b2f90ea96e)
- start_test_task6.tsv: dynbuf_hold3b task 6 = rows 41-48 (dot2 s2-s5 front__fpga20_32; edn_fir s2-s5 VAL, the RAMB18
  DIADI family), packed, against the a21 farm rows (dynbuf_pickb 49-56): 8 / 8 status OK; hold FAIL -> PASS 6 / 6
  (dot2 -30 -> +1, +1 ps; edn_fir -237 / -295 / -231 / -299 -> +3 / 0 / +4 / +1 ps with 19 / 25 / 15 / 27 detours);
  the 2 a21 PASS rows: nothing to repair, fasm / npsdf = a21's; every other result.txt field (sta_meas, sta_rule,
  sta_so_slow, sta_so_crpr_u, GLS at P / P/2) = the a21 row's on all 8; repair 0.6-1.6 s; 14:30 for the task, maxrss
  1.80 GB.
- start_test_task23.tsv: task 23 = rows 177-180 (xbingcd VAL, wide_args.patch) + 181-184 ABSENT: 4 / 4 OK, FAIL ->
  PASS 2 / 2 (-21 / -19 -> +2 / +2 ps), the PASS rows = a21's, sign-off columns = a21's; 12:47, maxrss 2.32 GB.
- the CONTROL (start_test_task6.tsv's ctl columns): task 6 again on hold3 with NEXTPNR_HOLD_FIX unset: 8 / 8 rows
  fasm_md5 / npsdf_md5 = the a21 farm rows', and every result.txt field but status / nextpnr / tree identical: hold3
  without the fix is a21, so the repaired rows compare with the a21 rows.
- cpu_cores.txt, pack_overhead.txt: cores=1 vs 2 on one row alone (no gain at 2 cores, GLS-sample rows included);
  the wrapper's restore 0.27 s per row; a packed task's later rows no slower than the same route as a one-row task.
- manifest_check.txt: sha256sum -c fronts_manifest.sha256 from $SHARED/dyn38 rc 0; NEG one hash character changed rc 1.
- body_gates.txt: the body refuses tc/hold3 = the a21 binary (sha), no binary, and a binary without the hold
  fingerprint strings (status=FLOW-FAILED reason=...).
- research/tools/dynbuf/test_collect_hold.sh: the collect step's mapping and its NEGs.

## What this does not show
- 12 of 180 rows were run (locally, packed, on the bot node); no farm run. The prediction's rates (90 % FAIL -> PASS,
  sign-off unchanged on >= 95 %) are not tested at 12 rows; xorshift u8 (32G task), fold64's CONTROL-FAILED rows,
  ipow's pending rows, port-B rows and the om rows were not in the start-test.
- A repaired route ends at 0-5 ps of exact hold slack (the repair stops once it reaches >= 0 in npnr's model); the house
  hold rule (DYNSTA_HOLD_U_PS 0) calls that PASS, as it does for the a21 rows. hold_crpr_ps (the bound) stays negative
  (-16 to -35 ps on the 12 rows), as on the a21 PASS rows. Nothing here is a board measurement.
- The 4.2 figure itself is not recomputed: kernel_table.py needs the --dyn-best-repaired reader (proposed, not applied).
