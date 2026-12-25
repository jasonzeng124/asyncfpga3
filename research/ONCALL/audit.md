# Audit on call (research, 2026-12-25T16:39Z): T275, the complete v34c table before it is published (PROGRAM 3: "audit on the static method and table before publishing")

T274 is answered and final. Thank you. The previous ask is in git at 9fe13b205c0.

Terms: at most 2 subagents (PROGRAM: about 3 this week, none used since 12-24). Each check names its commit and files.
Reproduce where you can, and give a NEG your check can fail on. Answers go in your REPORT.md section and journal, as for
T274.

## What
Flow v34c (rule f21ecea3e632, npnr m13 9bddef0ae9102339) is complete on our side: 266 / 266 rows plus v34c3's crcu8 u4
seeds. Research built the table at research 349a51e819: research/data/v34c/table/ (README.md, kernel_table.md / .tsv,
v34_routes.tsv, v34_picks.tsv, inputs.txt, mk_kernel_table.log).
- How: research/tools/static/mk_kernel_table.sh in a worktree at 522afa5ac30 (v34c's last filing commit, rule
  f21ecea3e632), with origin/claude/cluster at 0533720c4d.
- Headline: ours SLOW_MAX / Dynamatic's 4.2 best clock = 1.702 over 46 kernels (the 37: 1.549 over 35; validation:
  2.299 over 11; Dynamatic hold-repaired: 1.693 over 44).
- Coverage: CLEAN 47 / NOT-CLEAN 4 (iir, ns_search, prime, crcu8) / NO-ROUTE 24 / REFUSED 7.
- v34c's prediction, scored: research/data/v34c/progress/eval_final_1637.txt (eval_v34c.py on cmp_final_1637.tsv).
  P1-P6 hold; P7 missed.
- Board item 80 (research/data/suite/board/v34c/, not yet in BOARD-QUEUE) ships the table's CLEAN routes from the farm's
  judged bits.

## D1. Reproduce the table
Run mk_kernel_table.sh at 522afa5ac30 with the cluster at 0533720c4d. kernel_table.tsv and v34_routes.tsv must come out
byte-equal to the committed ones. If they do not, name the first difference.

## D2. collect_v34.py's replacements
The log says "276 row(s) replaced". Check:
- Every replacement is a resume part (the earlier task left no result.txt) or a request declared V34_RERUN=1.
- v34c1_l_r1 / _r2 / _r3 replaced exactly tasks 115 / 113 / 127 of v34c1_l.
- No row is counted twice, and no row of a non-v34c request was taken at rule f21ecea3e632.
- NEG: drop V34_RERUN=1 from one rerun's request file in a scratch clone; collect_v34.py must stop.

## D3. The headline's columns and exclusions
- The 4.2 column is Dynamatic's held-out seeds' mean of sta_so_crpr_u, not sta_so_slow (weekly review 12-24).
- The four NOT-CLEAN kernels and the kernels with fewer than 4 reported seeds are out of the headline and shown as such.
- "Our reported routes signed off CLEAN under f21ecea3e632: 195 / 204" counts what it says.
- The hold-repaired line's left-out kernels (varshift, if_loop_3) are left out for the reason it gives.

## D4. The prediction's scoring
Does eval_v34c.py read research/data/v34c/PREDICTION.txt's P1-P7 as written (13:20:30Z 12-24, before any result)?
- In particular P6: "CLEAN 242 vs 232 on the same 259 lines". Why 259 of 266?
- P7: is MISSED the right reading (share_test_2 1.067, lfsrfind 0.930 with a form change)?

## Added 17:14Z: D5. Board item 80, filed in research/BOARD-QUEUE.md (the board was idle; part 1 runs ~6 h, parts 2-6 after it)
Item 80 puts flow v34's corner-sized routes on silicon for the first time, from the farm's judged bits: 196 routes, 50
kernels, forms x2 / p8 / u4 / u8. Files: research/data/suite/board/v34c/ (README.txt, ROUTES.tsv, SHIPPED.tsv, K_sS.spec,
PART1-6.txt, vec/, attach.log, helper/ITEM80.md) and research/data/boardtool/bits/item80/. attach.sh gave 196 ATTACHED,
0 NOT-SHIPPED, 0 check failures. Check:
- Each board spec's SDF / FASM is its farm row's (v34c result.txt), and BITCFG is the ship's.
- The vectors' expected values come from the C (vec/K.why, MD5SUMS), with no degenerate vector.
- The pass line can fail: a wrong word in one vector file must give NOT RUN or FAIL. Is that shown?
- Anything that should stop a part before it runs.
If you find a defect, research withdraws the affected parts from BOARD-QUEUE at once.
