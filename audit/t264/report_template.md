## ON CALL 2026-12-13 (2): the flow v29 candidate's =3 split, X4_ALWAYS and comp_ab.py's table (T264; answers research/ONCALL/audit.md at 6ab8fa57ad; research HEAD f44e968341)

**Bottom line:**
- =3 and X4_ALWAYS: no correctness problem found (Q1, Q4 CONFIRMED; 0 wrong values or hangs from =3 in 394 fuzz runs and 32
  suite runs).
- Before a board item:
  - regionmon misses 198 of 422 region-output storage stages (OVERSTATED row);
  - research's own regionmon gives late > 0 on lfsrfind s2's routes, so the board_cut "late 0" does not carry over.
- X4_ALWAYS's gain on a near-tie is partly selection: 0.977 on the choice's draws, 0.991 held out.

**OVERSTATED (put first):**
- **"Every result leaves through a bd_fork onto a fork-output link" (research/tools/regionmon/gen_region_mon.py's docstring,
  repeated in research/data/tripfuse/README.md: "so the region's line is the only thing that keeps the result bits settled
  before that request"): OVERSTATED.** regionmon watches only `bd_link ulink_*_folink (.data_in(<r>_zdata[..]))`.
  - Own count (audit/t264/regout_cov2.py, res/regout_cov2_*.txt): storage stages that take a fused region's result with
    no unit in between (directly, a slice, or through a fork's `assign` alias).
  - In the composition's 47 netlists, 422 such stages:
    - 224 match regionmon's pattern;
    - **198 do not**: 186 bd_pipe stage-0s, and 12 bd_link fed by a single-result region's z_data through a fork alias
      (branchloop, fold64 x4, nested_loop, video_filter).
    - These counts are of the emission. The flow's iterations can add links: lfsrfind s2 x2's shipped route has
      ulink_n24__1_folink, fed by bdc_fused_ucmpi0's z_data with no `_zdata[` bus, which its plain emission lacks.
      research's own regionmon run on that route does not list it.
  - By bus, of 290 region result buses: 101 have a pattern link, 109 reach storage only through unwatched stages, and 80
    reach no storage directly (a steer / mux / op comes first).
  - In the cut netlists the split is 228 / 184, so the gap predates =3. =3 adds to it: share_test_2's ulink_n99 is now fed
    straight by the split-off region uaddi3, and ulink_n67__1 / n67__2 (bd_pipe, uaddi6's result slices) are new.
  - So "late 0 on 9 routes" covers only the pattern links of those routes. A regionmon run on =3 routes says nothing about
    the bd_pipe-fed results =3 creates.

**Verdicts:**
1. **Q4, the table's assembly: CONFIRMED.**
   - Own emission of all 47 suite kernel-forms: tripcut_a's env at 66ac848bb (the commit its 135 farm tasks ran at) against
     the composition's env (+ BDC_TRIP_SPLIT=3) at HEAD.
     - Exactly the 8 forms research names change: countloop x2 / x4, horner x2 / x4, image_resize, share_test_2, twoloops x4,
       varshift x4.
     - The other 39 emit byte-identically (header line dropped). auto.mlir is identical on all 47. HEAD without =3 equals
       66ac848bb on all 47.
   - compute_fusion reads only the graph and the env, not the link set. So every emission of a flow run has the same
     partition, and the route follows.
   - Flow code since 66ac848bb: only BDC_FORK_DEDUP (every line under its knob) and oshare.py's `_fd<j>` lookup.
   - **Routes rebuilt from clean at HEAD with research's own request bodies, unmodified, in their own worktrees.** Each equals
     the farm row byte for byte (sdf, P, lat_call_sum_ns; res/routes_done.txt):
     - collatz s1: tripcut_a's stand-in. x4all_a body: sdf 1fbb40b9, P 24114, 10938 ns = tripcut_a t9 at 66ac848bb.
     - image_resize s3: =3. x4all_a body: sdf 62960619, P 317712, 19176 ns = tripsplit3_a t71 at 88301d149.
     - share_test_2 s3: =3. tripsplit3_a body: sdf b78570a8, P 23715, 3888 ns = tripsplit3_a t115 at 88301d149.
     - lfsrfind s2: X4_ALWAYS ships x4. x4 sdf 668a27e0, P 35000, 4542 ns; x2 5b55bbe9, 6078 ns = x4all_a t86.
     - iterative_sqrt s3: x2 sdf 3aabacd4, 3966 ns = x4all_a t83. [SQRT_X4_ROUTE]
   - The farm agrees with itself across requests. x4all_a's x2 routes = tripcut_a's: iterative_sqrt 81 / 83 / 84,
     lfsrfind 85-88, varshift 133 / 134. They also = tripsplit3_a's: horner 50-52, varshift 133 / 134.
   - **Own recomputation of the table** (audit/t264/comp_own.py, raw result lines, task -> kernel / seed asserted on every
     line): 26 kernels 4 / 4, comp / v28 **0.878**, comp / cut **0.985**, cut / v28 **0.891**, = research's. No composition
     row is not PASS-clean.
   - Caveats for the headline:
     - The rows come from 3 commits plus local runs at 06a3b8a508 (tasks 72 / 113). This is shown harmless above.
     - share_test_2 has 3 seeds: tripsplit3_a 114 never ran (FAILED in 8 s on the farm).
     - countloop / fold64 / quadrec / twoloops / xorshift are pending.
     - digitdiv / digitsum / single_loop are outside the table. The lap cut can change their sizing even though the arm does
       not change their netlist, so "v29 over the suite" needs their rows too.
2. **Q1b, storage on every region input: CONFIRMED.**
   - Own check on the EMITTED netlist (storage_check.py, not bdc's link_sites): every data input of every bdc_fused_*
     instance must be a bd_link / bd_pipe data_out or a literal (an assign chain ending in a constant).
   - Results (res/storage_*.txt):
     - 94 suite netlists (cut + comp): 1653 inputs, 1177 storage and 476 literal.
     - 276 netlists of research's 181 fixtures (138 emit, TF and =3; 43 refuse in both arms, lsq): 4337 inputs, 3266
       storage and 1071 literal. None is neither.
   - Negative control: an emit.py mutant without rule 1 on region inputs is flagged (18 inputs on countloop x2, 13 on
     share_test_2).
3. **Q1a / Q1c, same-firing cycles and kinds: no wrong value or hang caused by =3 found (code argument + fuzz + suite).**
   - Code: the split only refuses unions (union_if, the sibling merge "all or none", the ring merge's same-kind targets).
     _fusion_deadlocks then walks the FINAL partition (uf, fork_owners, partial, the Emitter's mem_chain) as before, and
     falls back to base fusion on a self-wait. So the split adds no new kind of hazard; it gives the same check new
     partitions.
   - Q1c (a kind mis-assigned): the class map is read in exactly three places: _UnionFind.union_if (refuse a cross-class
     union), the sibling merge (all or none) and the ring merge (same-class targets). Nothing else (DELAY, storage, joins,
     _fusion_deadlocks) reads it. So any assignment, right or wrong, only changes which unions are refused. The partition
     it yields goes through the same deadlock check and rule 1 (Q1b), and a wrong kind can cost speed, not correctness:
     CONFIRMED as a code property. Whether any kind IS mis-assigned on the suite was not measured: UNVERIFIED.
   - Kind ordering (S < C < O) is monotone along fusable / fork / br / buffer / cast edges under =3 (an O member is a
     singleton read component), so a region cannot reach a lower kind's region through members.
   - Fuzz test, the audit's fixtures (T262's kernels, own gcc oracle):
     - Which fixtures =3 changes was found with part_diff.py: bdc's own Emitter built up to compute_fusion, split off / on.
       It agrees with the full emission on all 47 suite forms and all 138 emitting research fixtures (38 change, none
       falls back).
     - 197 of the 334 that emit change. tf96 x2_fmc: the arm falls back to base fusion, =3 fuses 27 regions.
     - All 197 under full =3 emission + RTL (t262 harness, own verdict), plain and 30 % jitter j1: 394 runs
       (res/fuzz_s3_results.txt):
       - **356 OWN-OK**;
       - 22 EMIT-REFUSED: the same 11 fixture-forms TF refuses ("a store and a result no call bounds");
       - 12 OWN-INCOMPLETE: tf13 / 112 / 255, T262's harness mismatch (arrays optimised out of the signature);
       - 2 OWN-BAD: tf95, the same wrong word as BASE and TF (the kernel's signed overflow, T263);
       - 2 WALLTIMEOUT: tf128 x2_plain at the 2400 s wall limit under load. Rerun with 12000 s: plain OWN-OK, same netlist
         (2389 s; TF beside it 2419 s, identical results and timing). [TF128J1]
   - Suite (own oracle, suite_orc.py: the kernel's C with gcc on research's vectors): the 8 changed forms under =3, plain and
     2 jitter seeds, plus the cut arm plain: 32 / 32 OWN-OK (res/rtl_suite.txt).
4. **Q2, margins: yes, =3's regions need a per-storage bundling monitor before a board item, and regionmon as it stands is not
   it** (see the OVERSTATED row). Measured: on both =3 routes (image_resize s3, share_test_2 s3), =3's new region outputs
   have positive margins with no change in an open latch. The thin region lines found are on lfsrfind s2, which =3 does
   not change.
   - Own monitor, gen_linkmon.py, watches every bd_link and every bd_pipe stage of the decoded netlist at the SINK pins:
     - data at the latch LUT pins;
     - the request at the C-element pin, found from the decoded INIT;
     - the latch enable c at the latch pins. The latch LUT is transparent while c is high (INIT B8 on I2 I1 I0).
     - Each pin's interconnect source is checked against the json driver.
   - Per stage it reports:
     - MIN / LATE: data stable time at the request's rise, and changes while the request is high;
     - ENMIN / OPEN: data stable time when the latch opened, and changes while it was open. A LATE change that is not OPEN
       never passed the latch.
     - XCHG: data bits going to or from x after reset.
     - REGION-OUT: the stage is fed by a bdc_fused_* result (directly, a slice, or through a fork's `assign` alias).
   - **It agrees with research's regionmon on the same route** (collatz s1, SDF 1fbb40b9 = research's board_cut
     collatz_s1.spec; theirs at the driver pins, mine at the sink pins):

     | corner | regionmon n94 / n95 / n98 (ps) | own n94 / n95 / n98 (ps) |
     |---|---|---|
     | max | 11134 / 10243 / 10264 | 11611 / 10827 / 10641 |
     | worst | 3887 / 3674 / 3232 | 4141 / 4006 / 3472 |

   - **Graded control** (that route at max, uori2's 42-element line acting as 21 via t262/q3/sdf_shrink.py):
     - research's gate PASS 17 / 17 and own oracle PASS 17 / 17;
     - the monitor: the region's outputs (n94 / n95 / n98_folink) fall from ENMIN 11.3-12.1 ns to 13 / 60 / 180 ps, with
       100+ OPEN changes up to +1513 ps after the latch opened;
     - at 4 elements the run hangs (own oracle 1 / 17) and the monitor shows 45 x changes on 15 stages.
     - So **a gate pass is not evidence of a region line's margin**. A half-length line passes every results check, and the
       per-storage monitor flags it.
   - Unmodified routes (res/lsum_*.txt):

     | route | own oracle | stage-0 region outputs: least MIN / ENMIN (ps) | stage-0 OPEN | stage-0 LATE (request pin) |
     |---|---|---|---|---|
     | collatz s1 max / worst | 17/17 | 10641 / 11278; 3472 / 3968 | 0 | 0 |
     | lfsrfind s2 x4 (shipped) max / min / worst | 10/10 | 374 / 1100; 113 / 327; 47 / 248 | 0 / 0 / **1 (n85_folink, +22 ps)** | 0 / 1 (n116, +11 ps) / 3 (to +361 ps) |
     | lfsrfind s2 x2 (tripcut_a's) max / min / worst | 10/10 | 1086 / 1665; 92 / 294; 197 / 137 | 0 | 0 / 0 / 1 (n54_folink, +129 ps) |
     | image_resize s3 (=3) max / min / worst | 2/2 (arrays) | 430 / 877; 400 / 595; **47 / 194** (the bd_pipe-fed n68 / n80 / n97 / n109: >= 405 / 595 at max / min; at worst n97 83 / 249, the others >= 213 / 576) | 0 | 0 / 0 / **n96_folink 10+ (+73 ps), bd_pipe n97 100+ (+18 ps)** |
     | share_test_2 s3 (=3) max / min / worst | 3/3 (arrays) | 703 / 1866; 307 / 646; 167 / 821 (n104, bd_pipe). =3's new n99 / n67__1 / n67__2: >= 8630 / 10688, 3472 / 4144, 2873 / 3165 | 0 | 0 |

   - **research's own regionmon (unmodified, regionmon.sh) on the lfsrfind s2 routes** (res/regionmon_research/):
     - shipped x4: at max `ulink_n116_folink late=1 first-late=167`; at worst late on 4 links: n147 late=12 (first +33 ps),
       n116 1 (+500), n54 1 (+251), n85 1 (+515);
     - x2 (tripcut_a's route): at worst `ulink_n54_folink late=3 first-late=197`.
     - The bench PASSes every time. By research's own tool and its own "late 0" standard, both routes fail. The "late 0" measured on the 9
       board_cut routes does not carry over to these.
   - On =3's image_resize, a bd_pipe-fed region output regionmon cannot see (n97) is late at the request pin at worst,
     100+ times. No change lands in an open latch, so this route is clean by ENMIN / OPEN but not by "late 0".
   - Non-region stage-0 links late at the request pin:
     - lfsrfind x2's mux output ulink_n20__0_folink (+281 ps max, +148 worst), n20__1 and n22__0/1, never while the latch was
       open. On n20__0_folink and n20__1, data bits go 0 -> x at 6.83 us (max); the run still passes;
     - image_resize's control-merge index fork ulink_n38__1/3/4 (+77-151 ps, every corner), never while the latch was open
       (ENMIN >= 187 ps); its n_dataResult_5 at worst (+271 ps, 1000+ times, ENMIN 94 ps), never open.
   - Inner stages of a bd_pipe (stage >= 1) show OPEN changes in every route, unmodified ones included (up to +1435 ps).
     That is the design: SDELAY is shorter, and the last stage's DELAY absorbs it. So a "LATE / OPEN = 0" rule belongs to
     stage 0 only.
   - [SHARE_TEST_2]
5. **Q3, X4_ALWAYS: same vectors, oracle, draw points and checks: CONFIRMED. Selection: [HELDOUT].**
   - On all 12 x4all_a pairs, x2 and x4 used the same exp.txt and nvec, and the same 4 draw points (k = 10000 + 100 S + j,
     identical model lines). Both are judged by the same suite_one.sh: rule loop, fasm_equiv, ffmux, 4 draws.
   - lat_call_sum_ns is the median over those 4 draws of each vector's latency, summed. The corner is the m50 draw model at
     those points, not a fixed corner, and it is the same for both forms. Own recomputation from the run.logs at those
     points: iterative_sqrt s3 x2 3966 ns = the farm.
   - X4_ALWAYS (like the old gate) ships x4 on status=PASS alone. PASS does not require rule=clean (suite_one.sh: "the
     static rule is a tool, not a gate"). Not observed: no PASS line in ~1,030 farm lines is not rule-clean. Requiring
     rule=clean for the x4 to replace a clean x2 costs nothing.
   - Selection risk:
     - The choice and the reported latency come from the SAME 4 draws. Where the forms are near-tied, the shipped number
       is the minimum of two: iterative_sqrt s1 / s3 at 0.99 / 0.98, and s4 where x4 was 2 % slower.
     - The check: re-time both shipped routes at draw points the choice never saw (j = 5..8: m50's strata repeat, fresh
       points), judged by the own oracle (heldout.sh, ho_sum.py). [HELDOUT_DETAIL]
     - Margins:
       - The shipped x4 has a lower worst internal C-element margin (ceret FAST_MIN) than its own x2 in 7 / 10 pairs, e.g.
         lfsrfind s2 / s3: 216 / 221 against 313 / 306 ps. That is still inside the shipped population (tripcut_a min 189,
         v27 194).
       - Bundling (table above): lfsrfind s2's x4 has the thinner region-line margins. At worst, one stage-0 region-output
         change lands 22 ps inside the open latch. research's regionmon reports late on 1 link at max and 4 at worst (x2:
         1 link at worst). The x2 has no change in an open latch.
       - X4_ALWAYS ships the x4 on speed alone. On lfsrfind s2 that is the route with the thinner region-line margins. A
         bundling check per shipped route (own monitor, or regionmon with its coverage fixed) belongs in the gate, not only
         in a board item.
6. **Q5, other things holding back flow v29 or a board item:**
   - The table's missing rows (above). v29 over the suite needs countloop / fold64 / quadrec / twoloops / xorshift,
     share_test_2's 4th seed, and digitdiv / digitsum / single_loop.
   - A board item on =3 needs its region lines measured where the bits land, including the bd_pipe-fed results (198 stages
     regionmon does not watch). A results-only gate is not evidence (graded control).
   - Region-line margins on shipped routes outside the 9 board_cut ones are thinner than that set's. On lfsrfind s2,
     research's own regionmon gives late > 0 on both forms, and the shipped x4 has an open-latch change at worst. The
     "late 0" result should not be read as covering the suite.
