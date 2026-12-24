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
- **Sensitivity, not the rule (config C)** [round 2: C IS now the rule, see "Round 2"]: pass 2 never collects the alt wave
  (the README's decision). If it did, 7 picks would move: collatz64 -8.8 %, dot2 -5.8 %, fibcall -5.2 %, if_loop_1 -4.4 %, share_test_1 -1.2 %, test_memory_12 -1.8 %,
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
- **Alt rows are out of the pick by the README's rule.** C is a sensitivity only. [Round 2: superseded, C is the rule.]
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

## Round 2 (2026-12-24, 09:43-10:06Z, date -u): config C made the rule; C pick wave; same-binary check
Main's decisions after round 1: P1's explanation accepted; **the alt wave joins the pick (config C)**, by PROGRAM 4.2 "each side
takes its best per kernel by its own static time" (recorded after seeing the sensitivity; its direction is against us). Code base
c512a2063bf (patch: dyncol_r2.patch in $SHARED/helpers/dyncol/keep/round2/, not inside itself; `git apply --check` clean
on c512a2063bf and on 868099e4e80). Every routed number below: npnr_a21
e5015ac1c00ecc25 (and m11 2dc4edc13efbf58f where named), dynsta set 902edb1d502b. Predictions: PREDICTION.txt "ROUND 2" (stamped
09:48:30Z and 09:55:47Z, before the code and the runs; all four MATCH).

**A. Config C in the tooling (research/tools/dynbuf/pass2.py, pick.py, test_pass2.sh)**
- `pass2.py research/data/dynbuf` replaces the typed glob list. It chooses the results dirs by rule:
  - scope: every dir whose request's RT= names a research/data/dynbuf routes file;
  - stage, by the routes name: pick* -> p2, *pb / pb* -> pb, the rest (alt included) -> p1;
  - tool set: every patches= must be this tree's dynsta md5; old sets are left out, a mixed dir stops;
  - declared reruns (header "# NAME: RERUN") go through supersede.py;
  - collect_cols.py runs with the set's collect_cols.patch applied unless present, as the bodies do.
- pick.py: an unrouted alt is now listed as missing like a rep (it was silently out); the docstring says reps and alts.
- test_pass2.sh: fixture with an alt that must win, an unrouted alt, a launch death + its rerun, an old tool set that would win,
  a port-B wave. `patched` PASSES (8 checks, 4 NEGs: mixed tool set, two _r1 reruns on one row, an undeclared rerun, a tree
  whose set no result has). `old` (c512a2063bf's README globs + pick.py) FAILS 3 checks (round2/tests/). The 5 other dynbuf tests
  and req/test_body_guards.sh still pass. Real-tree NEG: a collect_cols.patch that does not apply stops pass2.py (rc 1).
- Docs: dynwave README sec. 6, README_all "Pass 2", req/header_common.txt's COLLECT line (one sentence each citing 4.2).
- On the real results (cluster cceff74f6da): 43 dirs kept (p1 36 incl. 5 pending reruns, pb 7 incl. pball_r1), 20 pre-v34.1b
  dynbuf_* dirs left out by patches= (research/data/dynbuf/pass2.txt). cols_p1 / refused_p1 / cols_pb / refused_pb are
  cmp-equal to round 1's restart/cols_p1rc / refused_p1rc / cols_pbb / refused_pbb (written to research/data/dynbuf/).

**B. Config C picks** (research/data/dynbuf/picks.txt, cmp-equal to round 1's pick/picks_C.txt; picks_decision.txt;
routes_pick.tsv). PLACEMENTS / ARMS are, as for B, research/data/dynbuf/placements.tsv / arms_all.tsv joined with the rolled
scope's (restart/rolled_stage2/, my scratch stage2 run; main runs stage2 for real before f20r / f22r):

    cat research/data/dynbuf/placements.tsv <(grep -v '^#' research/data/dynbuf/dyncol/restart/rolled_stage2/placements.tsv) > PLC
    cat research/data/dynbuf/arms_all.tsv <(grep -v '^#' research/data/dynbuf/dyncol/restart/rolled_stage2/arms_all.tsv) > ARMS
    python3 research/tools/dynbuf/pick.py pick PLC research/data/dynbuf/cols_p1.tsv --refused research/data/dynbuf/refused_p1.tsv \
        --arms ARMS --portb-cols research/data/dynbuf/cols_pb.tsv --portb-refused research/data/dynbuf/refused_pb.tsv \
        > research/data/dynbuf/picks.txt 2> research/data/dynbuf/picks_decision.txt      # PLC md5 4297ae77766a, ARMS eb4ee866fdc2

  Without the join, fill would be picked as x2 fpl22_5 and get 4 more rows (its rolled on-merges + port B wins by 0.4 %).
  The decision lines list 45 more missing candidates than round 1's: all rolled-form alts of the unrouted rolled stage2.
- **The 7 picks that moved B -> C** (each an alt placement; pick/TABLE.md has the C column with B beside it):

  | kernel | B (old rule) | C (rule) | change |
  |---|---|---|---|
  | collatz | p8 fpl22_64 10936.6 | p8 fpga20_100 10878.3 | -0.5 % |
  | collatz64 | p8 fpga20_64 32310.1 | p8 fpga20_100 29475.3 | -8.8 % |
  | dot2 | x2 fpl22_8 2732.2 | x2 fpga20_32 2574.8 | -5.8 % |
  | fibcall | x4 fpga20_16 1864.5 | x4 fpga20_32 1767.0 | -5.2 % |
  | if_loop_1 | x2 fpl22_16 6839.5 | x2 fpga20_64 6537.0 | -4.4 % |
  | share_test_1 | x2 fpga20_5 24222.4 | x2 fpl22_100 23941.7 | -1.2 % |
  | test_memory_12 | x2 fpl22_16 163.5 | x2 fpl22_32 160.6 | -1.8 % |

- Port B under C: `pick.py --portb-next` lists only single_loop fpga20_8 (pball 256, in the filed dynbuf_pball_r1), as under B,
  so no alt pick needs a new port-B row.

**C. The C pick wave: round2/drafts/dynbuf_picka.sh (8 x8 rows, 32G, 30 min) / dynbuf_pickb.sh (192 rows, 16G, 330 min). NOT FILED.**
- These are B's 200 rows with the 7 moved picks' 28 rows changed. Times use the same rule as before: 3 x the slowest v34.1b row of
  the picks' kernel / form (x8 xorshift u8 333 s; the rest matrix x4 port B 6557 s), which is unchanged by C. Projected ~7.8 task-h
  (B 7.9 by the same method).
- Bodies from NAME= down are byte-identical to the start-tested file and to round 1's B drafts. Only the header changed
  (header_vars.txt: the C start-test).
- The 50 kernel/fronts pass the manifest check: 2322 lines, rc 0; NEG rc 1.
- **Start-test, row 49** = dot2 x2 front_milp/front__fpga20_32 seed 2, an ALT pick and the GLS sample. Fresh full worktree at
  868099e4e80, CPUs 28,29:
  - status=OK, sta_so_slow 13363.0 (its seed 1: 13272.0, +0.7 %), sta_meas 7484.6;
  - gls_at_p PASS (7490), gls_at_neg FAIL (3740), ANNOTATE_DONE with 0 SDF warnings;
  - ctl_neg ok, ctl_flip ok, hold PASS, patches=902edb1d502b;
  - **wall 1:35**, maxrss 1.8 GB (round2/starttests/pickC49).

**D. Same binary: m11 2dc4edc13efbf58f = npnr_a21 e5015ac1c00ecc25 on this Dynamatic row, byte for byte** (round2/same_binary/SAME_BINARY.txt).
- Same row and seed through the body. The m11 arm was a local copy that changed only NT, its sha check and NP_WANT. Both arms
  used the same chipdb (md5 2a05b2f64b70) and the same yosys, and toolchain.sh with BD_NPNR_REQUIRE=a21 gave rc 0 on both.
- What matched:
  - result.txt is identical except nextpnr=;
  - the fasm is cmp-equal (f28a4e7848a4);
  - npsdf_md5 33bf39a6c1fc is equal;
  - the sdf, routed json and synth json are equal once the task's OUT path is replaced;
  - the bitstream payload after the sync word is equal.
- pnr.log's two Checksum lines differ. The cause is yosys's src= attributes, which carry the OUT path. Fed the same json, both
  binaries print the same checksums and give the same fasm / sdf / routed json.
- NEG: seed 3 gives a different fasm (41836 lines).
- **The bodies may keep naming a21.** This was shown on one row, and it says nothing about a netlist with bd cells.

**What round 2 does NOT show**
- The held-out seeds (2-5) of C. Only one row of the wave ran, and that run was local.
- That m11 = a21 on other kernels or seeds. One route was compared, not a sample. By construction a Dynamatic netlist never
  calls the sizing round, and both binaries behave the same on the one netlist they shared here.
- The rolled MILP placements are still unrouted, so the R kernels' picks stay open. The join uses my scratch stage2.
- No rerun had a result.txt when this ran (dynbuf_pball_r1 and the 5 dynrj341b_*_r1 were "submitted"). After they land,
  run pass2.py and pick.py again. single_loop can still move (pball 256).

**Files (round 2).**
- Under dyncol/:
  - round2/drafts/: the C pick wave, NOT FILED. The round-1 drafts/dynbuf_pick{a,b}.sh are config B and superseded.
  - round2/starttests/: pickC49, m11_49 and the C manifest check with its NEG.
  - round2/same_binary/SAME_BINARY.txt.
  - round2/tests/: test_pass2 in patched and old mode, the other dynbuf tests, and pass2.py's collect-patch NEG.
  - round2/table_C.tsv and pick/TABLE.md (C column, B beside it); tools/table_c.py.
  - PREDICTION.txt, "ROUND 2".
- Outside dyncol/ (all in the patch):
  - research/tools/dynbuf/{pass2.py, test_pass2.sh, pick.py, req/header_common.txt};
  - research/data/dynbuf/{pass2.txt, cols_p1.tsv, cols_pb.tsv, refused_p1.tsv, refused_pb.tsv, supersede_p1.log,
    supersede_pb.log, picks.txt, picks_decision.txt, routes_pick.tsv, header_vars.txt};
  - research/data/dynbuf/dynwave/README.md (sec. 6) and research/data/dynbuf/README_all.md ("Pass 2").
- The cols / refused tables are byte copies of restart/cols_p1rc / refused_p1rc / cols_pbb / refused_pbb under the names the
  README commands use. Main may drop either copy.
