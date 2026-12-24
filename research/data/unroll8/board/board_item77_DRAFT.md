<!-- helper u8board, 2026-12-22: text for research/BOARD-QUEUE.md. {COMMIT} = the commit that adds this item.
     Suggested line for the top of the idle-time list:
**2026-12-22: item 77 (the adopted x8 form's 7 routes, ~5-9 h) prepared: runnable once its three pre-board checks
(sc_u8s1 / bp_u8s1 / sm_u8s1, 7 tasks each) have passed on all 7 routes. The headline (0.782) rests on x8 routes that
have never been on silicon.**
-->
<!-- STATUS (research, 2026-12-23 12:31Z; still a DRAFT, not filed):
- UPDATE 17:37Z: sm_u8s1_hr is done (farm at a6d007785a, npnr_a18 8eb763d9512916cd), and all three meet this item's
  criterion: bench PASS with no hold_fallback at max / min / worst, and REGION open 0 at max and min.
  - task 1, twoloops s1: see 13:58Z below.
  - task 2, xorshift s1: 19/19; REGION open 57 ps at worst.
  - task 3, iterative_sqrt s2: 12/12, rebuilt to the spec (sdf 17bf97cb, fasm 380d8151, BUILD 5582a3614d); late 0 and
    open 0 on all 40 REGION stages at every corner; least clmin 6525 ps, least holdmin 870 ps.
  STILL NOT FILED, for another reason: the v34 rule set landed at 5b6a08845e (rule code 8775aff33888), and under it no
  shipped route is CLEAN until v34's refresh re-signs it off. The refresh re-routes the x8 seed-1 routes, so these 7
  routes would not be the ones that ship. Item 79 part 1 has already put 14 x8 routes (seeds 2-4) on silicon, all
  PASS. Re-cut this item on the refresh's seed-1 routes, and re-run the stage monitor on them first.
- twoloops s1 STAYS. Its SLOW_MAX failures (kwin_ship_x8/12 FAIL_1/11, sm_u8s1/3 bench max FAIL 7/11 hold_fallback) were a
  GLS-harness artifact: gsplit's half-period read (research/data/gls_halfread/, fix landed ed1103290f). The whole netlist
  PASSes 11/11 at 12 ns. kwin_hr's local start-test at the fix: smax PASS 11/11, kwin_smax 5237111 ps over 22 calls
  (tail 538977 / rtz 124737); replace any 308703 ps (4 calls, the broken run) with it.
- CORRECTED 13:58Z: the stage-monitor rows for twoloops s1 are NOT void. sm_u8s1_hr task 1 (gsplit fix, farm at a6d007785a)
  reproduces them: PLAIN ulink_n46 open <= 766 ps at max, 360 at min; late>0 on the same 6 stages. REGION stages open 0 at
  max and min (the item 75 criterion); at worst ulink_n_trueResult_84 (REGION) open <= 326 ps (precedent: <= 380-397 ps
  accepted), ulink_n256__1 late but never open. Latch conditions hold at every corner (least clmin 3580 ps, least holdmin
  708 ps). Bench PASS 11/11 at max / min / worst, no hold_fallback, sdf 74c3cb5c. twoloops s1 meets this item's filing
  criterion. My 12:29Z prediction ("late on 6 stages goes", 60 %) was wrong.
- Earlier text (wrong): the stage-monitor rows for twoloops s1 at max (late on 6 stages, ulink_n46 open 766 ps) came from the broken run, so they
  are void. xorshift s1 and iterative_sqrt s2 had none (sm_u8s1/5 and /7 REBUILD-FAILED, specs unpinned; both specs now
  carry the unroll8 specs' BUILD 5582a3614d / PIN). All three are re-measured by sm_u8s1_hr. File this item only after
  it reads PASS with no hold_fallback on all three.
-->
## 2026-12-22: item 77 -- the x8 unroll form (u8m) on silicon: countloop / quadrec / twoloops / varshift / xorshift s1, horner s2, iterative_sqrt s2 (7 routes), one unattended run

**Why:** the x8 form was adopted on 2026-12-22 (research/data/unroll8/README.md, "u8m RESULT"). suite_x4.sh tries
cloud/fixtures/frontend_u8 (step 4d at FE_UNROLL_N=8) after x4 and ships it only where it measures faster. It ships on
23 (kernel, seed) (research/data/headline38/u8m_rule.txt), and the headline row (form-matched, both at the GLS edge,
**0.782**, table_u8ms.txt) rests on them. No x8 route has run on silicon; the most unrolled routes on silicon are x4
(item 73's countloop / twoloops / xorshift s1, PASS).
- An x8 trip is ONE fused region with one matched delay (BDC_TRIP_FUSE) over 8 copies of the loop body (countloop
  11 -> 58 instructions, quadrec 25 -> 81, varshift 18 -> 121; the fusion cap is 128), and the loop leaves through an
  exit mux with one input per exit (iterative_sqrt: 17 inputs).
- **The set:** seed 1 of each kernel where x8 ships at seed 1 (countloop, quadrec, twoloops, varshift, xorshift) and the
  lowest shipping seed of the two where it does not (horner s2, of s2 / s4; iterative_sqrt s2, the only one): one
  route per x8-shipping kernel. Specs: research/data/suite/board/u8s1/ (list research/data/unroll8/u8s1_list.txt). None
  of these trimmed fasms is in an earlier item.
- **iterative_sqrt s2 is the one route here with runts** (below). It stays in: u8m ships it, and whether silicon
  tolerates its exit-mux select race is a question the board can answer and the GLS cannot.

**Checks they have passed:**
- 4 / 4 m50 draws PASS, rule-CLEAN, bits EQUIVALENT, ffmux-clean: u8_v30 tasks 1 / 3 / 4 and u8b_v30 tasks 4 / 5 / 6 / 7,
  run locally by the research job (flow v30 on the x8 fixture, sized in place, nextpnr a18 8eb763d9512916cd;
  research/data/unroll8/local/).
- The runt monitor in every draw: 0 / 0 / 0 pulses under 150 / 500 / 1000 ps on 6 of 7 routes (narrowest pulse on any
  watched net 1.76-2.77 ns). **iterative_sqrt s2: 17 pulses under 1 ns per draw on 12-13 of its 70 mux-class nets,
  narrowest 1-39 ps, 5-7 of them x.** They are the select decode of the 17-input exit mux umux3, whose index request
  arrives before its index data. iterative_sqrt s4 x8 has the same race (JOURNAL 2026-12-22 03:03 / 03:08): its draw
  10403 FAILED on an x from the never-written index latch at start-up, and PASSES 12 / 12 with +META_INIT=0 and =1 (a
  defined power-up value); the race is then left as 0/1 runts that only delay (formal C17's class: a stale select at a
  mux join does not fire its j). On silicon the latch takes its configuration INIT value: it is never x.
- The measured-band GLS (margin_gate.sh at `meas`, the bits decoded from each route's own rebuild, every answer against
  the C; the x8 edge tasks, research/data/unroll8/{edge_local,farm}/): ship PASS on all 7, EQUIVALENT, 83 / 83 calls.
  Our GLS edge lies below ship on 6 of 7 (lat_edge / lat_ship 0.899-0.981); on iterative_sqrt s2 the edge is ship (its
  knife-edge rung failed on an x).
- **Every spec has the trimmed fasm md5 of a rebuild that hit its sdf:** the edge task's own rebuild (board_rebuild.sh OK
  at the spec's sdf; its ship GLS run judged that md5). A second, independent rebuild at tree 07b3c32572 (helper u8board, npnr_a18): countloop s1 OK at the same sdf and trimmed fasm
  (board_rebuild.sh CHECKING the md5 this spec names, 2819 s); iterative_sqrt s2's was still in its sizer (round 6,
  after one re-place) when this was written. The other routes' second rebuilds are the farm checks' own (each task
  rebuilds with the FASM checked), so board_rebuild.sh refuses any route that is not
  the one judged.
- **Item 75's pre-board checks:** the corner check (splitcorner.sh at sc_v29s1's points, the slow point on the whole
  netlist), the back-pressure check (bpcheck.sh at fast / mid, output held 4 us), the storage-stage bundling monitor
  (gen_stage_mon.py at max / min / worst, with its negative control), and runts at every point.
  - **countloop s1, here, by the three farm requests' own bodies** (research/data/unroll8/board/README.md, local/):
    - corner: slow (x 1.0, lines 0.854) PASS 10/10 on the whole netlist at 24 ns (432 cycles; gsplit PASS 10/10), fast
      (x 0.046, lines 0.0) PASS 10/10, EQUIVALENT, runts 0 / 0 / 0 (narrowest 4171 / 1562 ps);
    - back-pressure: PASS 10/10 at fast and mid, EQUIVALENT, runts 0; held 20, released 19, late 0, lost 0;
    - storage stages (12 REGION, 77 PLAIN): the bench PASS 10/10 at max / min / worst; the latch's own conditions hold on
      every stage (least clmin 5261 ps, least holdmin 877 ps); REGION-fed stages open 0 at max and min (at worst one,
      <= 397 ps; v29's routes: 8 stages <= 380 ps); the PLAIN loop-entry stage ulink_n47 open <= 501 ps at max and 55 ps
      at min (152 / 20 ps on v29's x4 route, which item 75 accepted); the negative control LATE on 12 / 12 REGION stages.
  - iterative_sqrt s2: the same checks (one point per run) queued here behind its rebuild; rows land in
    research/data/unroll8/board/local/ (jobs.txt) after this text was written. Not yet a result.
  - **The other routes: the farm requests sc_u8s1 / bp_u8s1 / sm_u8s1** (7 tasks each, the bodies checked above; rows to
    research/data/unroll8/board/). **This item is runnable once all three have passed on all 7** (drafts as this item is
    written: not filed; times 720 / 630 / 630 min, quadrec's corner task may reach its limit on the whole-netlist
    rejudge, and then its two gsplit verdicts still come back).

**Toolchain: as items 66-75, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`.** If x34 refuses a route for an sdf mismatch, stop
after the first two and send their rebuild.txt: a binary difference, not a board result.

**Tree: exactly {COMMIT}** (the commit that adds this item; any later tree with the same bdc/, cells/ and research/tools/
rebuilds the same), with `build/frontend` copied from THAT checkout's `cloud/fixtures/frontend`, dynamatic linked, as
item 67. Each spec's MLIR= names the kernel's x8 fixture (research/data/unroll8/fixtures/K.mlir, in the tree, with the
md5 each route was built from), and its ENV carries the knobs of the u8 task that built it, so board_rebuild.sh's
in-nextpnr sizer runs the same rules. **Memory:** an x8 in-place rebuild runs up to 4 corner_audit.py at once (~5 GB
each on iterative_sqrt); give it >= 32 GB. A sizer killed by the OOM killer gives another sdf, which board_rebuild.sh
refuses: NOT RUN, never wrong bits (an x8 varshift sizer died at 16 GB on 12-20).

77. **The x8 routes on the board** -- one unattended run, about 5-9 h (7 in-place x8 rebuilds: 15-135 min each here on a
    loaded node, against ~17 min for item 73's x2 / x4 routes on the board machine; the calls take seconds). `XRAY_DB`
    set. From the repo root:

        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 cells/verify/toolchain.sh    # must pass
        TC=$HOME/dev2/proj/afpga-npnr/tc/x34 BQ_OUT=$HOME/runs/bq_u8s1 research/tools/suite/board_suite.sh research/data/suite/board/u8s1 2>&1 | tee ~/board_suite_u8s1.log; echo "exit ${PIPESTATUS[0]}"
        python3 research/data/unroll8/board/board_vs_pred.py research/data/unroll8/board/predicted.tsv $HOME/runs/bq_u8s1 | tee ~/board_vs_pred_u8s1.txt

    plus **the August ring route in the same session, before and after the suite (RO_FORCE=1)**: from cells/, with
    research/board/ro_many_aug/'s ro_many_top.{bit,sdf,fasm}, ro_many_top_routed.json and toolchain.txt in
    build/hw/ro_many_top/, `RO_FORCE=1 hw/board.sh python3 hw/ro_many_measure.py` as on 2026-11-29, its median ratio to
    August (research/board/ro_many_aug/measured.tsv) pasted beside the result. It is the only thermometer this board
    has, and the latency prediction below is for a ratio of ~0.925.
    **Pass: the suite's last line is `board_suite: 7 of 7 kernels PASS`, and its exit code is 0** (83 of 83 calls right
    against the C). board_vs_pred.py is the latency readout, not the pass criterion. Please send ~/board_suite_u8s1.log,
    ~/board_vs_pred_u8s1.txt, the two ring ratios and $HOME/runs/bq_u8s1/*/{rebuild.txt,board.log,judge.txt} back.
    **PREDICTION, written 2026-12-22 before any run:**
    - 7 of 7 PASS, 83 of 83 calls; every rebuild OK at its spec's sdf and trimmed fasm.
    - Latency: the measured-band GLS of the same bits x 0.983 (0.956-1.000), summed over each route's calls. The factor is
      board / measured-band GLS on item 73's 34 routes at ring 0.9248 / 0.9250, the same bits on both sides
      (research/data/unroll8/board/cal_item73_measband.txt; item 63's 207 routes at ring 0.924: median 0.990,
      0.930-1.015). **The condition: a session whose August-ring ratio is ~0.925** (the 2026-11-29 night's band, which
      margin_gate.sh's `meas` is; item 73's session). At another ring ratio these numbers are not a prediction.

      | route | calls | measured-band GLS: sum (per call) | **board, predicted: sum (per call)** | range of the sum |
      |---|---|---|---|---|
      | countloop s1 | 10 | 2160 ns (216.0) | **2123 ns (212.3)** | 2065-2160 |
      | quadrec s1 | 10 | 2580 (258.0) | **2536 (253.6)** | 2466-2580 |
      | twoloops s1 | 11 | 3216 (292.4) | **3161 (287.4)** | 3074-3216 |
      | varshift s1 | 10 | 3132 (313.2) | **3079 (307.9)** | 2994-3132 |
      | xorshift s1 | 19 | 5160 (271.6) | **5072 (267.0)** | 4933-5160 |
      | horner s2 | 11 | 4044 (367.6) | **3975 (361.4)** | 3866-4044 |
      | iterative_sqrt s2 | 12 | 3732 (311.0) | **3669 (305.7)** | 3568-3732 |

      (research/data/unroll8/board/predicted.tsv. The u8m ship column, the m50 draws' median: 2208 / 2634 / 3294 / 3240 /
      5310 / 4176 / 3828 ns; these predictions are 0.950-0.963 of it, where item 67 found board / draws, 0.950 / 0.955.)
    - Context, not an A/B (another flow, other routes): the same kernels' flow-v28 seed-1 routes on silicon (item 73)
      took countloop 2352, quadrec 3984, twoloops 3708, varshift 5472, xorshift 8172 ns; x8 is then 0.90 / 0.64 / 0.85 /
      0.56 / 0.62 of them.
    **A FAIL** ("odata X, the C says Y", or a HANG) is the first silicon counterexample to the x8 form. Send that route's
    $HOME/runs/bq_u8s1/K_sS directory and its cells/build/hw/K_bench_gen/; research runs its measured-band GLS on the
    decoded bits with the runt and stage monitors. What it would mean:
    - **iterative_sqrt s2 failing alone** points first at its exit-mux select race: formal C17's "a stale select only
      delays" failing on silicon at a 17-input mux, or the index latch's power-up value. The lead parked on 12-22 03:08 (a
      reset polarity on the select-index links' data latches, a flow-version A/B) becomes the fix to build; until it
      holds, x8 does not ship on iterative_sqrt and the headline loses that x8 row.
    - **Any other route failing**: an x8 fused trip (one region, one matched delay, the largest the flow builds) is wrong
      on silicon where every GLS check passed. u8m's adoption is on hold (the headline goes back to v30's 0.830) until the
      failure is understood.
    - **All PASS, a latency outside its range**: no correctness question. The measured-band GLS misprices an x8 route
      (u8m's speed claims carry that error); read it against the ring ratio first.

**Dry run here (BQ_MOCK=1 BQ_SKIP_REBUILD=1, the 7 specs, at 07b3c32572 + the u8s1 dir):** 7 / 7 PASS, 83 calls, exit 0
(research/data/unroll8/board/dry_run.txt). Negative: MOCK_CORRUPT=1 on countloop_s1 + horner_s2: 0 of 2 ("odata
12345679, the C says 12345678"; "odata 0000005b, the C says 0000005a"), exit 1. board_vs_pred.py, fed each route's own
GLS BENCHRES as its board.log, reads back exactly the GLS sum (board / GLS 1.0000 on twoloops s1 and iterative_sqrt s2).

**Order:** runnable once sc_u8s1 / bp_u8s1 / sm_u8s1 have passed on all 7. Suggested: before item 75 (the headline now
rests on these routes; at seed 1, item 75's x4 routes of countloop / quadrec / twoloops / varshift / xorshift are not
what u8m ships), after item 76 (15 min, any time). The owner's call.

**Does not show:** one route per kernel (16 of the 23 x8-shipping routes stay off silicon; their seeds would be a
73b-style follow-up); one die and one operating point per run; Dynamatic's side of the headline (its x8 edges are GLS
only); x8's compile cost (1-10 h per route; fold64 never fits). No audit has read the x8 circuits (T267 read their edges).
