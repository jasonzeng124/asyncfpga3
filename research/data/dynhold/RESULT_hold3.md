# dynbuf_hold3 (hold3a + hold3b): the 4.2 picks' held-out routes re-routed with npnr's hold repair

Collected by main (cluster-research-34200543-1), 2026-12-24T22:05Z. The PREDICTION was written before any farm row:
helper dynpack's, in the request headers and research/data/dynhold/helper/PREDICTION.txt (2026-12-24T19:17:57Z).
Every number below is static sign-off or GLS with prjxray delays. Nothing here was measured on silicon.

## Inputs and command

- **Requests:** dynbuf_hold3a (1 task, rows 1-8) and dynbuf_hold3b (22 tasks, rows 9-180), PACKED 8 rows per task at
  cores=1. Both done (hold3a in 22:06, the first packed farm task). Results are from origin/claude/cluster as fetched
  at 22:03Z; 361fe08b7f holds the same hold3 results.
- **nextpnr:** hold3 079adeacdd19dff4 with NEXTPNR_HOLD_FIX=1 on 179 rows. The one row without a nextpnr is row 47
  (timeout, below).
- **Command** (run from the top of the checkout; R = an extraction of results/dynbuf*/ and results/dynrj341b*/
  result.txt / status.txt):

      python3 research/tools/dynbuf/collect_hold.py --results R --src-requests RQ R/dynbuf_hold3a R/dynbuf_hold3b > cols_hold3.tsv

- **RQ** = research/cluster/requests/*.sh plus research/data/dynbuf/withdrawn/*.sh. pick2a's request file was
  withdrawn. Without its as-run copy, fill and horner's a21 rows read 'pending'. The quadrec / twoloops a21 rows are
  in results/dynrj341b_1om*, not results/dynbuf*.
- **Output:** cols_hold3.tsv (md5 cac5eb5cbd20). stderr:

      supersede.py: 180 routes rows, 0 replaced, 0 filled, 0 reruns pending (declared reruns: none)
      collect_hold.py: 180 rows; FAIL->FAIL 2, FAIL->PASS 95, PASS->PASS 75, status CONTROL-FAILED 3, status FLOW-FAILED 1, status OK 176; sta_so_slow hold3/a21 min 1.0000 max 1.0000, 172 of 172 exactly 1.0000

## Against the PREDICTION

| predicted | measured | verdict |
|---|---|---|
| hold FAIL -> PASS on 90 % (80-97 %) of the a21 FAIL rows that come back OK | 95 / 97 = 97.9 % | MISSED (high, just outside) |
| PASS -> FAIL 0 | 0 | HOLDS |
| sta_so_slow and sta_so_crpr_u = a21's exactly on >= 95 % of rows, within +1 % on every row | 172 / 172 exactly 1.0000 on both | HOLDS |
| on the a21 hold-PASS rows, fasm / npsdf = a21's | 74 / 75 | MISSED by one |
| status OK on all 173 a21-OK rows and the 4 pending | 172 / 173, plus the 4 pending (ipow) OK | MISSED by one |
| fold64's 3 CONTROL-FAILED rows stay so | 3 / 3 CONTROL-FAILED (the P/2 control passes, as on a21) | HOLDS |
| GLS rows PASS at P and FAIL at P/2, as on a21 | 42 PASS / FAIL; fold64 s2 PASS / PASS (its CONTROL-FAILED row, as a21) | HOLDS |
| the repair takes <= 30 s per route | max 2.8 s (102 repaired routes) | HOLDS |

- **The fasm miss:** single_loop x2 s4. a21 passed hold at +2 ps (dynsta's fast-corner check), but nextpnr's own hold
  analysis saw 4 failing endpoints and added 4 detours. Hold is +2 ps after; sign-off is identical.
- **The status miss:** row 47, edn_fir x2 s4, read FLOW-FAILED row-timeout-10min. The route was fine: its partial
  result has status OK, hold PASS (+4 ps) and sta_so_crpr_u 8880.4. The 10-min budget (3 × a21's 106 s) did not cover
  a hash-chosen vvp shadow of the P run. That shadow runs only where gensim takes under 10 s; the farm took 6.9 s.
  Start test: research/data/dynhold/start_test_hold3c.txt. It is rerun as dynbuf_hold3c (filed 99c53e1ce59); collect
  then with `--rerun dynbuf_hold3c`.
- **Still FAILING after repair:** two rows.
  - if_loop_3 x2 s4 (VAL): -33 → -26 ps, 6 endpoints before, 1 after, that 1 given up (no detourable arc left).
  - varshift x4 s5: -3 → -3 ps, 1 endpoint, 1 failed try.
- **ipow:** its 4 a21 rows read 'pending'. pick2a's ipow rows were withdrawn and refiled in dynbuf_pick2b (rows 5-8 of
  routes_pick2b.tsv, still queued). hold3_src.tsv names routes_pick2.tsv rows 13-16, so the a21 column needs that
  remap once pick2b lands.

## The decision rule's figure (kernel table)

kernel_table.py gets `--dyn-best-repaired`: helper dynpack's proposed patch, ported to the current file
(kernel_table_dyn_best_repaired_landed.patch, md5 65599c690fa4). The two hunks that no longer applied (beside the
benchfall columns) were re-placed by hand; their text is unchanged. mk_kernel_table.sh passes
research/data/dynhold/cols_hold3.tsv when it exists. The md gains one line and the TSV gains five dynbest_rep_*
columns. The headline is unchanged.

**Checks:**
- **A/B without cols_hold3.tsv,** mk_kernel_table.sh at 8673f7e3af against the same tree + the port: every output file
  byte-identical once the output directory's name is normalized; same file list.
- **Tests:** test_kernel_table_{benchfall,dup,label,rejudge,v34,v34cols}.sh and test_collect_hold.sh pass on the
  ported tree.
- **NEG:** binary_search s3's hold set to FAIL in a copy of cols_hold3.tsv. binary_search is then left out ("4 OK of
  4, 1 FAIL hold") and the line reads 1.733 over 30 kernels.

The line at origin/claude/cluster 361fe08b7f (v34c not complete; headline there 1.803 over 34 kernels):

> Hold-repaired 4.2 ...: ours SLOW_MAX / Dynamatic's hold-repaired held-out figure (the same picks and seeds, pick
> cycles x the repaired routes' sta_so_crpr_u) over the 4.2 geomean kernels whose >= 4 repaired held-out routes are all
> status OK and hold PASS: **1.757 over 31 kernels; the same kernels at their a21 setup figure: 1.757 over 31 kernels.**
> Left out: varshift (4 OK of 4, 1 FAIL hold); edn_fir (3 OK of 4, 0 FAIL hold); if_loop_3 (4 OK of 4, 1 FAIL hold).

**So Dynamatic gets hold-clean at no setup cost on these routes.** The repair stops at >= 0 ps of hold slack, and its
detours left setup sign-off bit-identical: sta_so_slow and sta_so_crpr_u on 172 / 172 routes. Whether a detour lies on
a setup-critical path was not checked; only the sign-off figures were compared. Under the same hold
rule as ours ("counts only with fast-corner hold clean"), Dynamatic's 4.2 figure is its a21 setup figure. The hold rule
does not move the ours / Dynamatic ratio. The open question from weekly review 1c is answered for 31 of the 34 4.2
geomean kernels; three are pending (edn_fir's rerun; varshift and if_loop_3 still FAIL after the repair).

## What this does not show

- **Hold is checked as sign-off checks it:** dynsta's fast-corner check, plus nextpnr's own model during the repair.
  GLS at the fast corner was not run on the repaired routes. The 43 GLS rows are the bench GLS at P and P/2.
- **Ours' side was not re-routed with this repair.** Our routes meet hold through the sizer's rules.
- **The repair is npnr's detour router (hold3);** a vendor tool's hold fixing could differ.
- **The kernel-table line is interim:** v34c, the pick2b / pick3a held-out waves and fibu8 were not complete at 361fe08b7f.

## Update ~23:20Z: ipow's a21 rows (dynbuf_pick2b done)

hold3_src.tsv's ipow rows now name routes_pick2b.tsv rows 5-8 (dynbuf_pick2b, the refiled rows). Seed, form, front
and env equal the old routes_pick2.tsv rows 13-16. Re-collected from a checkout with `--results results`, so the dir
columns are repo-relative.
- **collect_hold.py:** FAIL->PASS 99, PASS->PASS 75, FAIL->FAIL 2, CONTROL-FAILED 3, FLOW-FAILED 1;
  **sta_so_slow / sta_so_crpr_u = a21's exactly on 176 / 176.**
- **ipow:** a21 FAIL (-33 / -33 / -33 / -21 ps) -> PASS on all 4, sign-off ratio 1.0000.
- **PREDICTION's first item** now reads 99 / 101 = 98.0 % (still just above 80-97 %).
- **Only ipow's 4 rows changed** (every column but dir / a21_dir compared).
- **The kernel-table line** at origin/claude/cluster 8a73f0da0b, with the completed held-out waves (headline 1.706
  over 40 kernels): **1.692 over 32 kernels, equal to the same kernels at the a21 figure.**
- **Left out:**
  - not re-routed, because they were held out after hold3 was drafted: countloop, image_resize, iterative_sqrt,
    mul_example, test_memory_10;
  - varshift and if_loop_3 still FAIL after the repair;
  - edn_fir's rerun is pending.

## Update ~23:42Z: edn_fir s4's rerun (dynbuf_hold3c done)

dynbuf_hold3c (row 47 alone, PACK=1, 125-min task limit) COMPLETED in 10:59 on the farm. Re-collected in the same
checkout:

    python3 research/tools/dynbuf/collect_hold.py --results results --src-requests RQ --rerun dynbuf_hold3c \
        results/dynbuf_hold3a results/dynbuf_hold3b results/dynbuf_hold3c > cols_hold3.tsv

- **stderr:** `supersede.py: 180 routes rows, 1 replaced, 0 filled, 0 reruns pending (declared reruns: dynbuf_hold3c)`;
  `collect_hold.py: 180 rows; FAIL->FAIL 2, FAIL->PASS 100, PASS->PASS 75, status CONTROL-FAILED 3, status OK 177;
  sta_so_slow hold3/a21 min 1.0000 max 1.0000, 177 of 177 exactly 1.0000`.
- **cols_hold3.tsv** md5 2fa0d29fff53. Only row 47's line changed: FLOW-FAILED -> OK, hold PASS +4.0 ps, 15 detours,
  sign-off = a21's. fasm adfc84ad493a / npsdf b33ba5bb3222 are the local start test's and the timed-out row's partial
  result's.
- **Against the PREDICTION, final:**
  - FAIL -> PASS: 100 / 102 = 98.0 % (MISSED, just above 80-97 %).
  - Status OK: 177 / 177 after the rerun. The first run missed it by one row: a budget that did not cover the vvp shadow,
    not the route.
  - Sign-off: exactly a21's on 177 / 177.
  - The other items stand as above.
- **edn_fir** joins the hold-repaired line at the next mk_kernel_table.sh. That leaves varshift and if_loop_3 (still
  FAIL) and the picks dynbuf_hold3d re-routes.
