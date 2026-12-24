# dyncol: the Dynamatic seed-1 columns at v34.1b (dynwave pass 2 + dynfair's restart parts), checked; drafts for what is missing

Helper dyncol, cluster-research-34200543-1, 2026-12-24 (09:13-09:4xZ, date -u). Data: origin/claude/cluster 999f37163393
(results/dynrj341b_* and results/dynbuf_*, git archive). Code: origin/claude/research 6e93fec03d4. **Every routed row
(1945 dynrj341b + 473 restart route rows + 7 local start-tests) used npnr_a21 e5015ac1c00ecc25** (result.txt nextpnr=;
cells/verify/toolchain.sh with TC=npnr_a21 BD_NPNR_REQUIRE=a21 rc 0, toolchain_a21.txt), dynsta set 902edb1d502b. The
Dynamatic side does not depend on our C++ sizing round (m11): no row used it. Predictions: PREDICTION.txt (mine, each entry
stamped before what it predicts) and research/data/dynbuf/dynwave/PREDICTION.txt (the wave's, judged as written).

## 1. wave_check (step 1): PASS
P_CHECK.md has the numbers. One patches= value (902edb1d502b, 1945 rows); three tree= values with an empty diff on every
tool path; 1961 rows each in exactly one of the 30 parts; fasm_md5: 1670 same, 209 port-B changed, **0 non-port-B changed**.
16 rows have no result.txt: 14 Slurm-level launch failures (empty log.txt, 1-3 s) and 2 TIMEOUTs (f20 30 iterative_sqrt u8,
f22 51 twoloops u8). Start-tests below show both TIMEOUT rows finish in 6:29 / 3:32 locally, so the farm runs stalled.

## 2. Pass 2 and P1-P8 / W1-W3 (step 2): P_CHECK.md
- **The pass-2 command in dynwave README section 6 drops 350 of the 385 om rows.** Its glob `results/dynrj341b_1om?` matches
  only 1oma, because the parts were split at filing. I ran it with `1om*`. The patch fixes the README and mkreq's
  header_common.txt; filed request headers are records and are left as they are.
- Results: cols_p1 has 1600 OK rows and 133 refused; cols_pb has 84 OK rows.
- These hold: P2, P3 (16 of 19, exactly at its bound), P4, P6, W1, W3, and W2's count.
- **P1 misses on parts 3f20c (4 of 208) and 3f22d (2 of 153)**; overall it is 0.65 %.
  - All 9 missed rows passed the GLS at P/2. On each, P rose by 50-810 ps from DI, so P/2 now sits above the GLS edge.
  - None fails at a lower P.
  - None touches a pick: every one of them, counted as OK, would still sit 29-386 % above its kernel's pick.
  - Main decides whether to accept this explanation. Steps 3-4 use the two parts.
- **P8 misses on 16 port-B rows, and W2's "sign-off never lowers" on 15.** The cause is READ_FIRST's shorter DIB setup
  (xray_delay ram_checks_b, per write mode). No non-port-B row lowered.
- **P5 misses on the low side:** 3 on-merges rows came back CF where 10-45 were predicted.
- DI rises are far above the drafts' "40-300 ps": 438 rows rose, median +447 ps, and usqrt rose +5-8 ns (+12-17 %).

## 3. Restart parts (step 3), as dynfair/restart/README.md section 5 says
| item | parts | farm outcome | what it moves vs pass 2 alone (config A -> B, pick_all.tsv) |
|---|---|---|---|
| 1 rolled C | omra1/2 115, omrpba 30, milp_r 46 | 115 / 30 OK; milp_r 46 OK (496 ok + 10 infeasible arms; stage2 into SCRATCH: 391 MILP placements, 346 reps = f20r 145 + f22r 201, not drafted) | pick: **fill** only (rolled on-merges + port B, -0.4 %, inside scatter). Best on-merges over all forms moves to the rolled form on branchloop, fill, fold64, horner, ipow and iterative_sqrt; the factor in the pick's form changes only on fill |
| 2 pball (port-B twins) | pballa1-3 240, pballb 94 | 319 OK, 9 CF (7 while_loop_3, iir, tm12), 4 Slurm FAILED (33, 34, 209, 210), 2 FLOW-FAILED (255 / 256: farm disk full on node-c1, cp ENOSPC) | picks: **if_convert -4.1 %, loop_path -2.0 %, matrix -6.8 %, single_loop -2.8 %** (4 of the 18 store kernels; predicted <= 4) |
| 5 CBC 3600 s | l3600a 8, l3600b 95 | 92 ok arms, 11 expint arms failed; 57 found another placement (33 with fewer cycles) | nothing: on the picked kernel/fronts no re-solved placement can beat its pick, by cycles x the 300 s placement's routed P (best +31 %); the 3 unrouted ones would need P < 2.41 ns (the smallest routed Dynamatic sign-off is 6472 ps). No pick wave follows |
| 7 guards | all route bodies | 473 / 473 route rows patches=902edb1d502b; no guard refusal | none (as stated) |

- The pick over the joined scope_all + rolled placements / arms had not been tested before. It has 0 key collisions and
  runs clean.
- **The rolled MILP placements are still unrouted (f20r / f22r).** Five of the 23 rolled kernels (fill, fold64, ipow,
  iterative_sqrt, horner) have a rolled on-merges within 1.5x of the pick. A typical MILP factor (0.67-0.83) would beat the
  pick there, so those picks stay open until f20r / f22r route.
- **Sensitivity, not the rule (config C):** pass 2 never collects the alt wave (the README's decision). If it did, 7 picks
  would move: collatz64 -8.8 %, dot2 -5.8 %, fibcall -5.2 %, if_loop_1 -4.4 %, share_test_1 -1.2 %, test_memory_12 -1.8 %,
  collatz -0.5 %.
- **The asymmetry is already in B:** loop_path's pick is the port-B twin of an alt placement, and its own default-wrapper
  row is not a candidate. Main decides whether alt joins.

## 4. Pick table (step 4): pick/TABLE.md (pick/table_v341b.tsv; all configs in pick/pick_all.tsv)
- **Coverage:** 54 kernels with a Dynamatic route. 53 have a seed-1 figure; expint has none, because every route
  REBUILD-FAILED and the refusals stay as rows. digitsum is digitdiv's twin.
- **Changes vs the old pre-v34.1b column** (old = README_all's pass 2 at v34.1a, supersede.py over dynbuf_* + reruns):
  - 36 kernels unchanged; 9 moved by < 2 %; 4 by 2-5 % (test_memory_18 -4.9 READ_FIRST, fold64 +4.1 DI, if_convert -4.1
    port B, countloop +2.3 DI).
  - 4 moved by > 5 %, each explained in reasons.tsv:
    - **fir -12.9 %:** the f22 250 fpl22_4 row was a pre-ctlfix tool CF and is OK now;
    - **usqrt +17.0 %:** same route; DI pins are now on the sign-off path;
    - **video_filter -7.5 %:** f22 672 is OK with READ_FIRST;
    - **matrix -6.8 %:** its port-B twin.
  - 10 picks moved in all: dot2, fill, fir, if_convert, if_loop_3, image_resize, loop_path, matrix, single_loop,
    video_filter.
- **Factor** (pick / on-merges in the pick's form, seed 1): median 0.62, geomean 0.49, range 0.10-1.00, below 0.40 on 13
  kernels, 3 on-merges picks (quadrec, twoloops, fill). varshift's factor waits on om row 341: the start-test gives 0.85,
  a local run, not the farm's.
- **No pick depends on a row without a result.** The 14 launch-failure rows and 2 TIMEOUT rows were each checked against
  their kernel's pick:
  - every non-port-B row's sign-off can only rise (0 of 1672 fell). The closest, f22 36 quadrec u8 fpl22_32, sits at
    +1.3 %; its start-test reproduced so_slow 42193.0, so it does not win;
  - the 6 pball rows need port-B gains of 39-90 % (countnegative, matrix 210), or >= 12.2 % (single_loop 256). The largest
    gain seen is 13.7 %, so **single_loop's pick can still move after dynbuf_pball_r1**.

## 5. Drafts (step 5): drafts/, NOT FILED; start-tests in starttests/ (fresh full worktree at 6e93fec03d4, JOBS=2, CPUs 28-31)
| draft | rows (array) | mem / time | basis | start-test row: result, wall |
|---|---|---|---|---|
| dynrj341b_1om_r1 | om 341, 364 | 16G / 30 | 3 x max(old row, slowest same k/form new row 442 s) | om 341 varshift x4 s1: OK, fasm 03dbb124126a = old, so_slow 24659.0 = old, 3:42 |
| dynrj341b_2f20_r1 | f20 27, 96, 97 | 32G / 45 | 3 x 689 s (iterative_sqrt u8) | f20 96 bit_count p8: OK, fasm = old, so_slow 52915.0 = old, 3:08 |
| dynrj341b_2f22_r1 | f22 35, 36, 67, 68, 409, 434, 518, 561, 586 | 32G / 30 | 3 x 557 s | f22 36 quadrec u8: OK, fasm = old, so_slow 42193.0 = old, 5:43 |
| dynrj341b_2f20t_r1 (TIMEOUT, split) | f20 30 | 32G / 150 | 3 x the TIMEOUT 2721 s | CONTROL-FAILED (ctl_neg passes at P/2, as before), fasm = old, so_slow 95986.0 (+1124 DI), 6:29: it does not hang |
| dynrj341b_2f22t_r1 (TIMEOUT, split) | f22 51 | 32G / 240 | 3 x the TIMEOUT 4515 s | OK, fasm = old, so_slow 57525.0 = old, 3:32: it does not hang |
| dynbuf_pball_r1 | pball 33, 34, 209, 210, 255, 256 | 16G / 330 | 3 x 6557 s (matrix x4 port B, pballa3 215) | pball 255 single_loop port B: OK, so_slow 11832.0 (no pick change), 1:47 |
| dynbuf_picka / dynbuf_pickb (mkreq.py WAVE pick, the template with LC_ALL and 4 guards) | seeds 2-5 of the 50 MILP picks: 200 rows (8 x8 at 32G, 192 at 16G; 16 port-B rows of 4 picks + 24 rtl-scan port-B) | 32G / 30, 16G / 330 | 3 x the slowest row of each pick's kernel / form | row 153 single_loop s2 port B, GLS sample: OK, PASS at 5210 / FAIL at 2600, ctl ok, so_slow 9525.0, 1:49 |

- Every reran draft has the same body as its source part (from NAME= down, byte for byte). The pick drafts' bodies are
  byte-identical to the start-tested file; only the header lines changed.
- The pick wave's 50 fronts pass the manifest check: 2322 lines OK, rc 0. NEG: one hash character changed gives 1 FAILED,
  rc 1. test_body_guards.sh rc 0.
- **Start-test predictions:** D3a-e match.
  - D4 MISSES slightly on so_slow: 9525.0 against a predicted 7400-9300, which is seed 2 sitting 16 % above the pick's
    seed 1 (8203.0).
  - That is the seed-1 selection bias the held-out seeds exist to remove. The status rule holds, so the draft is ready.
- **Cost:** reruns 22 rows, ~3 task-h (~6 core-h); pick wave 200 rows, ~8.6 task-h (~17 core-h).
- **Order and names are main's call.** dynbuf_pick* sorts before dynrj341b_* and v34*.
- **Collect:**
  - `1om*` matches dynrj341b_1om_r1; name dynrj341b_2f20_r1, _2f22_r1, _2f20t_r1 and _2f22t_r1 beside the wave;
  - none of those reruns has a result.txt in its original part, so no replace step is needed;
  - pball 255 / 256 DO have a result.txt (FLOW-FAILED), so declare `--rerun dynbuf_pball_r1` to supersede.py.

## 6. What this does NOT show
- **Seed 1 only.** The held-out figure is the pick wave's mean over seeds 2-5. One start-tested seed 2 sat 16 % above its
  seed 1.
- **Rolled MILP placements are not routed** (f20r / f22r not drafted), so picks on up to 5 of the 23 rolled kernels are
  open. The stage2 run I used wrote to scratch (/tmp), NOT to $SHARED/dyn38/front_milp. Main must run stage2 for real
  before f20r / f22r.
- **Local results are not farm results.** The start-test numbers are local and are not substituted for farm rows.
- **Alt rows are out of the pick by the README's rule.** C is a sensitivity only.
- **P1's explanation** rests on the 0.5x control's mechanism; no extra GLS was run to locate the edge.
- **The "old" column** is README_all's pass 2 at v34.1a, with on-merges rows that never ran controls. It is not the static
  table's Dynamatic column (dynsta_a21).

## Files (MANIFEST.txt has md5s)
- P_CHECK.md: steps 1-2.
- PREDICTION.txt.
- pass2/: wave_check, cols / refused, p_check (+ NEG), per-row tables.
- pick/: TABLE.md, table_v341b.tsv, pick_all.tsv (configs O / A / A1 / A2 / B / C), decisions, cbc_l3600_compare.tsv,
  reasons.tsv, old_pre_v341b/.
- restart/: cols of the restart configs, rolled_stage2/.
- drafts/; starttests/; tools/.
- dyncol.patch.
