# helper dynpack -- packed dynbuf route requests + the hold3 wave draft (2026-12-24)

Worktree /tmp/bot/tmp/dp/wt, detached at e011e0bd201; the patch (dynpack.patch) is `git diff --binary` of it and applies
(`git apply --check`) at origin/claude/research c00a12b89ab (patch written 2026-12-24T19:50:37Z by scripts/mkpatch.sh;
md5 670835f8cf85, 31 files). Nothing committed, nothing filed, nothing pushed. kernel_table_dyn_best_repaired.patch is a
separate proposal (kernel_table.py not edited).

## Task 1: packing (mkreq.py --pack N)
What was built (all in the patch):
- research/tools/dynbuf/mkreq.py: opt-in `--pack N` (2..16) for any wave; `--body NAME` (req/route_body_NAME.sh +
  req/header_common_NAME.txt); a new WAVE `rows` (a routes-format file taken verbatim: the hold wave's rows).
  Packed: tasks of N consecutive routes rows; #CLUSTER cores=1, mem = the rows' class (a task with an x8 row 32G, else
  16G), time = the largest task's sum of its rows' budgets + 2 (row_times_<wave>.tsv = 3 x history, else
  REQ_TIME / REQ_TIME_X8; > 720 -> exit 1, nothing written); parts = consecutive same-class tasks, <= 240 each; a PACK=N
  line in the request.
- research/tools/dynbuf/req/pack_wrap.sh: the wrapper. The unchanged single-row body sits byte for byte in a quoted
  heredoc; per row: the checkout restored to the task's starting state (tracked diff, untracked files, build/frontend;
  verified with `git status --porcelain` cmp -- a VAL row's wide_args.patch / fixture copies never reach the next row;
  failed restore -> FLOW-FAILED reason=pack-restore-failed), then TASK=<row> OUT=$OUT/r<row> under `timeout -k 60
  <budget>m` (process group); timeout -> FLOW-FAILED reason=row-timeout-<m>min with the row's identity (partial result
  kept as result_partial.txt, big files deleted); no result.txt -> FLOW-FAILED reason=row-left-no-result.txt(rc=..);
  no row stops the next; files 3 levels down copied up as r<row>/<a>/<b>__<file> (the farm publishes 2 levels);
  $OUT/pack.txt = row rc wall_s status reason.
- supersede.py / pass2.py: a request with PACK=N maps REQDIR/T/r<row>/ to routes row <row> (identity checked as for
  unpacked tasks; r<row> outside task T's rows, or a result.txt in a packed task's own dir -> exit 1). Unpacked path
  untouched.
- research/data/dynbuf/README_all.md: "PACKED REQUESTS" paragraph.

Byte identity (unpacked output unchanged):
- mkreq.py: dynbuf_pick2a.sh and routes_pick2.tsv regenerated with HEAD's and the patched mkreq.py (placements.tsv as
  of 93f37c7c66b): SAME (dc3cfdfd1483, 3e07083c1614), routes_pick2.tsv = the committed one; the request differs from the
  filed one only in the hand-added FILED lines / date (bytecheck_mkreq.txt).
- pass2.py on today's 81 Dynamatic result dirs (origin/claude/cluster a93775206fe), HEAD's vs patched pass2.py +
  supersede.py: all 12 outputs SAME (cols_p1/p2/p2_pb/pb, pass2.txt, refused_*, supersede_*.log); stderr differs only
  in the output paths (bytecheck_pass2.txt).

Tests (research/tools/dynbuf/):
- test_pack.sh (patched: PASS all): M1 parts / cores / mem / time (172 / 82), PACK=4, ROWMIN; M2 the packed body = the
  filled route_body.sh = the unpacked request's body, byte for byte; M3 row_times -> time 28 / 44; N1 --pack 1 / 17
  exit 1; N2 a task over 720 min exit 1; N3 row_times missing a row exit 1; wrapper in a scratch checkout with a stub
  body that dirties tracked / untracked / build/frontend like a VAL row: E1 statuses (OK, NO-CHECK and the next row
  still runs, row-timeout-0.05min with identity, row-left-no-result), E2 every row saw the starting checkout, E3
  checkout restored after the task, E4 pack.txt, E5 copy-up; N4 NEG restore switched off -> E2 fails (rows see 4
  different checkouts); collect C1 row dirs 2/r5 .. 3/r11 with collect_cols values 1000 x row, 3 refusals; C2 a packed
  rerun replaces r6; N5 NEG r9 / r10 swapped exit 1; N6 NEG r9 in task 2's dir exit 1; N7 NEG a result.txt in a packed
  task's own dir exit 1. `test_pack.sh head` (HEAD's supersede.py) FAILS C1, C2, N5, N6, N7: the swap goes undetected
  without the patch.
- test_pass2.sh (patched: PASS): + a packed p2 wave (dynbuf_pickpk, PACK=4, 4 rows) -> its rows in cols_p2 and the
  table row; NEG r2 / r3 swapped -> pass2.py exit 1. `head` mode FAILS only that packed NEG; before / old FAIL as
  before.
- test_collect_hold.sh (PASS): collect_hold.py on a packed fixture whose rows are in another order than the a21 source
  rows: each row beside its own a21 row (H1), counts (H2); NEGs swapped rows / row in the wrong task / two a21 results /
  row missing from the src table / a21 row naming another route -> exit 1; --a21-from picks between two a21 results.
- All other dynbuf tests rc 0 (cbc_resolve, fixture_guard, mkreq_new, pick_edge, pick_portb, pick_refused,
  rolled_scope, stage2_names, supersede, req/test_body_guards). research/data/v34 untouched; v34_check on the patched
  worktree rc 0 (flow_code c8694ee0c33b, flow_dirty 0).

CPU at cores=1 vs 2 (cpu_cores.txt; the filed dynbuf_pick2a request unchanged, full fresh worktree, taskset, one row
alone): non-sample row (fill s3) 1:37.5 at 1 core, 99 % CPU, vs 1:35.2 at 2 cores, 101 %; GLS-sample row (fill s2,
DYN38_J=2) 1:38.1 / 99 % vs 1:34.5 / 101 %; three at once: 64-66 % at both. maxrss 1.80 GB. All local fasm / npsdf md5 =
the farm's. A GLS-sample row with a bigger GLS (dot2 s2, the filed dynbuf_pickb task 49 unchanged): 1:32.3 at 1 core (98 %) vs
1:31.8 at 2 (100 %), md5s = the farm's. Packing overhead (pack_overhead.txt): the wrapper's restore 0.27 s per row; dot2 s3
as packed row 2 of 8: 74 s, as a one-row task alone at 1 core 1:30.6 (same fasm / npsdf). Decision: cores=1, GLS-sample rows packed with the rest.

## Task 2: the hold3 wave -- PREDICTION, start-test, control
PREDICTION.txt was written 2026-12-24T19:17:57Z, before any local run.
Start-test (scripts/st.sh: a full fresh worktree at origin/claude/research 6b2f90ea96e + the draft request + routes_hold3.tsv
+ fronts_manifest.sha256, build/frontend from cloud/fixtures/frontend, TASK / OUT / RUNS, TMPDIR /tmp/bot/tmp/dp/t_<tag>,
LC_ALL=C, JOBS=1, taskset 1 CPU; started 2026-12-24T19:29:54Z). nextpnr 079adeacdd19dff4 ($SHARED/npnr/tc/hold3, patch set
= npnr_a21 + hold3) on every row (toolchain.sh with BD_NPNR_REQUIRE=a21 passed); a21 rows = nextpnr e5015ac1c00ecc25.
st/<tag>/ holds every row's result.txt, hold_fix.txt, hold_np_fail.tsv, pack.txt, time.txt; st_task6.tsv / st_task23.tsv
the tables (scripts/st_table.py).

dynbuf_hold3b task 6 (rows 41-48) and task 23 (rows 177-180; 181-184 ABSENT, past the last row). hold = hold_exact_ps
(the verdict), a21 -> hold3; so_slow / so_crpr_u hold3 / a21; wall = pack.txt's (restore included) hold3 / control;
farm = the a21 task's seconds:

    row kernel   s env gls a21->hold3 hold ps     hfix before/after/detours (pass2) s  so_slow  so_crpr_u fasm=a21 wall(h3/ctl) farm
    41  dot2     2 -   1   PASS->PASS  19 -> 19   0/0/0                     -     1.0000   1.0000    yes      153/152      69
    42  dot2     3 -   0   PASS->PASS   2 -> 2    0/0/0                     -     1.0000   1.0000    yes       74/73       75
    43  dot2     4 -   0   FAIL->PASS -30 -> 1    1/0/1 (0)                 0.6   1.0000   1.0000    no        91/92       88
    44  dot2     5 -   0   FAIL->PASS -30 -> 1    1/0/1 (0)                 0.6   1.0000   1.0000    no        73/72       87
    45  edn_fir  2 VAL 1   FAIL->PASS -237 -> 3   19/0/19 (16)              1.3   1.0000   1.0000    no       123/121     116
    46  edn_fir  3 VAL 0   FAIL->PASS -295 -> 0   25/0/25 (21)              1.6   1.0000   1.0000    no       118/120     106
    47  edn_fir  4 VAL 0   FAIL->PASS -231 -> 4   15/0/15 (13)              1.2   1.0000   1.0000    no       133/133     106
    48  edn_fir  5 VAL 0   FAIL->PASS -299 -> 1   27/0/27 (21)              1.6   1.0000   1.0000    no       105/103     105
    177 xbingcd  2 VAL 1   FAIL->PASS -21 -> 2    1/0/1 (0)                 1.3   1.0000   1.0000    no       181/-       124
    178 xbingcd  3 VAL 0   PASS->PASS   2 -> 2    0/0/0                     -     1.0000   1.0000    yes      156/-       124
    179 xbingcd  4 VAL 0   FAIL->PASS -19 -> 2    1/0/1 (0)                 1.3   1.0000   1.0000    no       288/-       124
    180 xbingcd  5 VAL 0   PASS->PASS   5 -> 5    0/0/0                     -     1.0000   1.0000    yes      142/-       111

- 12 / 12 status OK; FAIL -> PASS 8 / 8 (incl. the 4 edn_fir RAMB18-DIADI rows at -231..-299 ps); PASS -> PASS 4 / 4 with
  the a21 route itself (fasm / npsdf = a21's). On every row, every result.txt field except the hold fields, the md5s,
  status / nextpnr / tree is the a21 farm row's: sta_meas, sta_rule, sta_smax, sta_so_slow, sta_so_crpr, sta_so_crpr_u,
  u_frac, gls_*, ctl_*. GLS rows (41, 45, 177; 45 and 177 on the repaired route): PASS at P, FAIL at P/2, as a21. npnr's
  own count before the repair = the a21 row's hold_nfail_exact on all 8 repaired rows (e.g. edn_fir s2 19 / 19).
- Task 6: 14:30 for 8 rows, 87 % CPU, maxrss 1.80 GB. Task 23: 12:47 (4 rows), 99 % CPU, maxrss 2.32 GB. Task 6, its
  control and task 23 ran side by side on 3 CPUs throughout, rows 41 / 41 / 177 starting in the same second (row 41
  153 s; alone, dot2 s2 took 1:32); row 179's extra 140 s is dyn_ctl's shadow re-simulation (ctl_stamps.tsv
  shadow=SAME), not the repair (1.3 s).
- Every row applied the 9 dynsta patches itself (patches.txt) and xbingcd rows wide_args.patch (notes.txt) on the
  restored checkout.
- Prediction against these 12 rows: items 2-5 hold (PASS -> FAIL 0; ratios exactly 1.0000 on 12 / 12; PASS rows' md5 =
  a21's; status OK 12 / 12, GLS as a21; repair 0.6-1.6 s, not <= 30 s merely); item 1 (90 %) reads 8 / 8 here, too few
  rows to test the rate, and the DIADI rows I expected to resist did not.

CONTROL (st/c6: task 6 again on hold3 with NEXTPNR_HOLD_FIX unset, one line of a copy changed; CPU 27, same start):
8 / 8 rows fasm_md5 and npsdf_md5 = the a21 farm rows' (dynbuf_pickb 49-56), and every result.txt field but status /
nextpnr / tree identical to theirs (status NO-CHECK hfix=absent, which the body writes when the fix did not run); walls
within 2 s of the hold3 arm. hold3 without the fix reproduces a21, so the repaired figures are comparable: task 2 went on.

collect_hold.py on the start-test output (task 6 as results/dynbuf_hold3b/6, rows 41-44 at the time): 4 rows, FAIL->PASS 2,
PASS->PASS 2, each beside its a21 row (dynbuf_pickb 49-52); NEG r42 / r43 swapped -> exit 1 (identity); NEG r44 moved
into task 7 -> exit 1; put back -> the same table byte for byte.

## Draft requests (DRAFT, NOT FILED)
research/data/dynbuf/requests_NOT_FILED/dynbuf_hold3a.sh: array=1-1 cores=1 mem=32G time=82 (rows 1-8: xorshift u8 s2-s5 +
binary_search s2-s5). dynbuf_hold3b.sh: array=2-23 cores=1 mem=16G time=185 (rows 9-180). 180 rows of 45 picks in 23 tasks of
8 (against 180 one-row tasks). Routes research/data/dynhold/routes_hold3.tsv (outside research/data/dynbuf/ on purpose:
pass2.py would take it as a pick candidate). Regenerate: see research/data/dynhold/README.md. Filing needs at the head:
research/data/dynhold/{routes_hold3.tsv, fronts_manifest.sha256} and the patched pass2.py / supersede.py (collect).
Manifest: sha256sum -c research/data/dynhold/fronts_manifest.sha256 (2082 lines) from $SHARED/dyn38 rc 0 at
2026-12-24T19:29:33Z; NEG one hash character changed: 1 FAILED, rc 1 (manifest_check.txt). Body gates (body_gates.txt):
the real tc/hold3 passes; tc/hold3 = the a21 binary -> FLOW-FAILED reason=tc/hold3-is-e5015ac1c00ecc25-not-079adeacdd19dff4;
no binary -> FLOW-FAILED no-nextpnr-at-$SHARED/npnr/tc/hold3; a21 binary with the sha check edited -> FLOW-FAILED
hold-fingerprint-missing.
Collect: `python3 research/tools/dynbuf/collect_hold.py --results results results/dynbuf_hold3a results/dynbuf_hold3b >
research/data/dynhold/cols_hold3.tsv` -> one row per route keyed kernel / seed / form / front: hold, hold_exact_ps,
the sign-off columns (sta_meas, sta_so_slow, sta_so_crpr_u), fasm/npsdf md5, GLS, hfix_*, pick / portb, the a21 row's
status / hold / hold_exact_ps / sta_so_slow / sta_so_crpr_u / md5s, hold_ab, so_slow_ratio, so_crpr_u_ratio, same_fasm.
kernel_table.py (--dyn-best, 4.2 column): needs a reader of that table -- proposed, not applied:
kernel_table_dyn_best_repaired.patch (`--dyn-best-repaired FILE`: per pick the rows of its front and wrapper at seeds
2-5, pick cycles x mean repaired sta_so_crpr_u / 1000, a summary line over the 4.2 geomean kernels whose >= 4 repaired
routes are all OK + hold PASS, beside the same kernels at their a21 figure). Checked (kernel_table_proposal_check.txt):
without the option md / tsv byte-identical; a synthetic repaired table (= the a21 rows with hold PASS) reproduces the
4.2 geomean (1.785 over 26); NEG one FAIL drops its kernel (1.756 over 25). It needs table_all.tsv's pick_cycles
(dynbest does not keep cycles today).

## FINDING: dynbuf_pick2a routes 3 picks' held-out seeds with the wrong wrapper
pick2a_wrapper_finding.txt: image_resize, vector_rescale (front__fpl22_8) and mul_example (front__fpga20_16) were picked
on seed-1 routes with WRAP38_PORTB=1 (research/data/dynbuf/rolled/rtl_scan.tsv: default wrapper COLLIDES); the filed
dynbuf_pick2a routes their seeds 2-5 (rows 9-12, 17-24) with env '-' (mkreq.py pick ran with OUTDIR=research/data/dynbuf
and reads only that dir's rtl_scan.tsv). Those 12 routes are another circuit than the pick, and pass2.py exits 1 as soon
as one of them has a result dir (simulated). Suggest: withdraw pick2a's pending tasks 9-12 / 17-24 and re-route the 12
rows with WRAP38_PORTB=1. They are not in the hold wave.

## What this does not show
- Nothing ran on the farm: neither the packed wrapper (its 2-level publishing, SKIPPED.txt, the 4 MB / task limit are
  read from research/cluster/README.md and the a21 tasks' sizes, not observed) nor any hold3 route. 12 of 180 hold rows
  ran, locally; the control ran on task 6's 8 rows only.
- Not in the start-test: xorshift u8 (the 32G task), fold64's 3 a21 CONTROL-FAILED rows, ipow's 4 pending rows, port-B
  rows, the om rows (quadrec, twoloops). The prediction's rates (90 % FAIL -> PASS; sign-off exactly a21's on >= 95 %)
  need the wave.
- Repaired routes end at 0-5 ps of exact hold slack (npnr stops at >= 0 in its model; the house rule, DYNSTA_HOLD_U_PS 0,
  calls it PASS as for the a21 rows). The CRPR bound (hold_crpr_ps) stays negative, -16 to -35 ps, as on a21 PASS rows.
  Nothing here is board evidence; the GLS is the routed-delay GLS of the sample rows only.
- No 4.2 figure is recomputed: kernel_table.py's reader is a proposal (not applied); the synthetic check only shows the
  arithmetic and the drop rule.
- The CPU / overhead numbers are bot-node numbers (load ~40 from other jobs); one row per measurement, not 4 seeds.
- image_resize, mul_example, vector_rescale, the countloop / countnegative / iterative_sqrt / prime / video_filter picks
  and expint are not in the hold wave (hold3_notin.txt).
