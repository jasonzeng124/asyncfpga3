# TABLE_PLAN: the ONE re-based, static, kernel-only table (owner: helper sta)

Helper sta, 2026-12-22 23:50 UTC. Sources:
- research/PROGRAM.md on origin/claude/research: 23:16 UTC items 3-4; 22:47 UTC (corner sign-off, metrics, pipelining);
  22:38 UTC (static on both sides).
- The coordinator's two messages to sta.

Inventories behind this plan: research/data/static/README.md, MARGIN.md, and two read-only sweeps (forms/kernels;
Dynamatic flow knobs), quoted below where used. Nothing here is a measurement unless it says so.

## 0. What the table is
One row per kernel of the suite (62 in research/tools/suite/kernels.txt) and the 21 validation kernels, or a stated
reason for the absence.

Both sides are signed off at corners (22:47). Inputs choose only the WORK, i.e. the cycles. Delays and periods are
static.

### Headline column: the SLOW corner, signed off

Dynamatic:
- Its time = cycles per call set x P_slow.
- P_slow = the setup sign-off period at the slow corner:
  - launch clock path, clock-to-out and data at SLOW_MAX;
  - capture clock path at SLOW_MIN;
  - plus setup at SLOW_MAX;
  - plus clock uncertainty U from the PS7 FCLK constraint (section 3g).
- Hold is checked at the FAST corner (launch at FAST_MIN, capture clock at FAST_MAX, plus hold). It is a pass/fail
  column, not a speed.

Ours:
- Its time = the kernel-only time per call set of the route AS SHIPPED, simulated with every arc at SLOW_MAX. That is
  the slowest the shipped circuit runs at that corner. kwin_smax_ns.
- The route must be SIGNED OFF: every bundling and race constraint holds at both corners, the later path at MAX against
  the earlier at MIN. That check belongs to the signoff helper.
- A route whose sign-off or any audit exited nonzero is NOT CLEAN (23:16 item 4). Its figure is shown flagged and is
  left out of the geomean.

What replaced the 1.155 / 8.5 % / matched-margin guard: the min/max sign-off itself, plus U on Dynamatic. Common-path
pessimism is treated the same on both sides: NOT removed (no CRPR) on either. The table says so.
- Dynamatic: launch and capture clock paths share the BUFG spine.
- Ours: request and data forks share their stem.

### Typical-silicon column: the measured band
- One board's calibration, ~0.23-0.29.
- Ours: kwin_meas_ns.
- Dynamatic: cycles x dyn_sta at the GLS band. U is shown separately.
- The 22:38 matched-margin factor (MARGIN.md) is kept only as a sensitivity line, not a column.

### Per row, both sides
- Chosen form and its seeds n/4.
- Time per call set at slow sign-off, and the ratio.
- Time at typical silicon, and the ratio.
- Hold / fast-corner pass.
- CLEAN flag.
- Area: LUT, FF, CARRY4, DSP48E1, RAMB18E1, slices. Ours also has delay-line LUTs counted separately. Kernel-only and
  whole-design.
- Throughput in calls/s, back to back. Until the bench change exists the column reads "not measured: bench resets per
  call".
- Energy proxy: toggles per call, labelled PROXY. Until a counter exists the column reads "not measured".
- The old edge-vs-edge ratio, shown once for continuity.

### Summary rows
- Geomean over CLEAN kernels with both sides, per set (headline 37, validation, rest of suite).
- The number of kernels in each and the list left out.

## 1. Forms and the selection rule (23:16 item 3a)
- Menu, the same on both sides: rolled (the original C), default (frontend x2 / p4 / memory-x2), x4, p8, x8. Include
  every form that has a fixture for either side, and the Dynamatic buffered variants from dynbuf.
- The sweep found:
  - Rolled is Dynamatic's fastest static form on branchloop, fill, ipow, horner, iterative_sqrt and fold64. Examples:
    ipow 6.39 us rolled against 10.80 in u8ms; fill 0.85 against 1.12. These figures are cycles x sta_ps,
    research/data/headline38/dyn.tsv vs dyn_u8ms.tsv.
  - No existing table offers rolled: the *best.tsv assemblers never include it.
  - Ours has no current-flow rolled routes. The only rolled data is ours.tsv, which is v16.
- Selection, the same rule on both sides:
  - Per KERNEL, not per (kernel, seed). Each side takes the form with the smallest MEAN over the 4 seeds of its own
    slow-sign-off time.
  - Sensitivity row: select on held-out calls.
    - research/tools/suite/vecsub.py splits each call set into odd calls (select) and even calls (report).
    - Dynamatic cycles per call come from dynamatic_est.py (cheap).
    - Ours needs per-call windows; kwin's KWIN lines are per call.
    - Kernels whose call set has a single call get no held-out row (stated).
- Today's selection is per (kernel, seed), on the reported call set, by GLS latency over m50 draws
  (suite_x4.sh / suite_one.sh:296-310). It is replaced for the table, not for the flow.
- Missing cells of the menu, to fill with farm work (section 4):
  - Dynamatic x4 / x8 exist only where ours shipped that form. No x8 for fold64 and lfsrfind; partial for horner and
    iterative_sqrt.
  - Dynamatic rolled is missing for share_test_2's current form mismatch.
  - Ours rolled is missing everywhere. Ours' non-shipped forms have no current-flow rows.
  - Cycles depend on (kernel, form, call set) only, not on the seed. One cycle count per (kernel, form) serves all 4
    Dynamatic seeds.

## 2. Rows for every kernel (23:16 item 3b)
- Headline 37 (digitsum is joined to digitdiv) and validation 21: as today, with the forms of section 1.
- The 24 suite kernels never in a per-call table: gcd, divmodu, straight, nest3, brhash, cmpchain, nested, test_divui,
  factorial, test_loop_free, test_int16, test_bitint, unused_arg, simple_example_1, test_memory_1, test_memory_2,
  test_bool_array, spmv, test_flatten_array, sobel, divmods, test_stdint, isprime, stencil_2d.
  - The per-iteration loop matching that excluded isprime and stencil_2d is not needed per call: they get rows.
  - Dynamatic has nextpnr routes for all 24 in research/data/suite/dynamatic/routed/, but on the old front. They need
    rebuilding as in section 4.
  - Ours needs a shipped route and a kwin re-time.
- Stated reasons, with the files to fix:
  - divmods, test_stdint: Dynamatic's Verilog check fails (research/data/suite/dynamatic/routed/README.md). Re-check
    with the current front; keep as a refusal if it still fails.
  - test_constant_array: bdc has no handshake.ram.
  - matvec: 16384 words of address space against 1024 per bd_mem.
  - complexdiv, external_integration: Dynamatic's frontend refuses them.
  - expint: no shipped route on either side.
  - modul64: Dynamatic refuses an i128 constant. It is NOT in research/data/validation/table/refusals.txt; add it
    (research agent).
  - matrix: dropped for the GLS batch bound. Static timing needs no edge search; re-admit it with one kwin run per
    route (its call is ~1.35 ms of simulated time).
  - sobel: never finished in v16. Retry.
  - kernels/ also holds au_dw, au_it, rawdep, rawdep2, sl_raw, sl_tree, sl_xb and sum3, which are in no list. They are
    test kernels; state that in the table's footer.

## 3. The Dynamatic column: what changes and who builds it
(c) Same nextpnr as ours (npnr_a18 8eb763d9512916cd). OWNER: sta (tools + local A/B); the farm re-route is section 4.
- What a18 changes (patches/README.md; the a18 patch file) acts on a clocked netlist. The coordinator's "check that it
  does nothing" will therefore NOT come out clean. What the check can establish instead:
  - The kernel-only parts do nothing. They are gated on cell names under `bridge_i.udut.`; Dynamatic's kernel is
    `dut`. Check by grepping the routed names.
  - The parts that do act are generic timing-model changes:
    - the router sees LUT input-pin delays;
    - assignCriticalA6;
    - the final STA charges pin delays;
    - router2 crit weight and the async predictDelay. These two can be switched off with NEXTPNR_ROUTER_CRITW=0 and
      NEXTPNR_ASYNC_PREDICT=0.
  - The bitstream stays correct: gls38's fasm_equiv is EQUIVALENT, a full GLS judge run passes, and the RTL judge
    passes.
  - A/B: the same netlist routed by both binaries, 4 seeds each, dyn_sta at the GLS band and at slow sign-off. Report
    the mean and range of the period change; the reviewer estimated 5-10 %.
  - Two arms for the table: a18 as is, and a18 with CRITW / PREDICT off. Decision rule: Dynamatic takes the faster arm
    per kernel, since it is Dynamatic's router setting.
- Tooling:
  - build38.sh already takes NEXTPNR= / TC=. The only difference between npnr_a18 and the image is nextpnr; yosys,
    abc and xc7frames2bit have the same sha256.
  - dynsta_route.sh needs an NP_WANT knob: today it refuses anything but 6e5d.
  - toolchain.sh cannot tell a18 from 6e5d: it has 10 fingerprints and no a18 one. dynsta_route checks the sha256
    prefix itself.
(d) Registered DSP48E1. OWNER: sta.
- dyn_sta: done (dyn_sta_dsp.patch; HOLE 1 closed, 0 of 546 recorded rows below their edge).
- For the GLS and for every consumer of xray.sdf: xray_delay.py emits the prjxray DSP_L.sdf arcs of the registered
  configuration (clock-to-out, remaining combinational arcs, SETUPHOLD), as triples that gen.py bands like every other
  arc. prims.v already has `CLK *> P/PCOUT/ACOUT/BCOUT = TCLK_*` specify paths, which today default to a NOMINAL
  1000 ps. A setup check on DSP inputs in the GLS needs a prims.v change.
- cells/gls is a memo key of running flows: delivered as a patch, never applied in a shared tree.
(g) Clock uncertainty U. OWNER: sta.
- Add `--uncertainty PS` to dyn_sta's sign-off mode.
- The value: Vivado's processing_system7 IP constrains clk_fpga_N with set_input_jitter, believed to be 0.3 ns. U then
  follows UG906's formula with the default system jitter. Being verified from public sources; not in the repo (DS187
  could not be fetched, research/data/fid/f3_model.md:403). Stated in the table, with its source.
Slow / fast sign-off in dyn_sta. OWNER: sta.
- `--signoff slow|fast` reads the clock network's INTERCONNECT arcs (BUFG -> every CLK pin) for launch-max and
  capture-min clock arrival.
- Without CRPR (section 0). If the SDF carries no clock-net arcs, the mode refuses rather than assume an ideal clock.
(e) Memory banking and port B. OWNER: research agent (front end), sta (wiring the rows).
- WRAP38_PORTB=1 exists: loads on A, stores on B.
- `#pragma DYN array_partition` / ArrayPartition.so were NOT found on this node: ~/dynamatic/build/lib has only
  DynPragmasPlugin.so and MemDepAnalysis.so. Its location is needed.
- front.sh's hw.mlir md5 check refuses a banked front end by design. A new front `front_bank` needs its own manifest.
- Ours banks image_resize, mul_example, share_test_2, test_stdint and vector_rescale (research/data/unrollmem/
  census_C.txt). Those get a banked + port-B Dynamatic form on the menu.
(f) Throughput. OWNER: whoever takes the bench change (not sta). kwin is told.
- Dynamatic resets around every call: wrap38.py's FSM S_IDLE holds krst, then S_RST, then S_RUN; host38.py fills
  memory under reset.
- Back to back needs changes in four places: the wrap38 FSM, the host38 preload, judge38 per-call cycles, and the
  exp38 hang bounds. dyn_memcosim.py already drives back-to-back token gaps.
- Ours charges the return-to-zero tail: cells/hw/rtz_cost.sh, research/data/bench/README.md:24-33, 5-6 cycles in GLS.
  The 12.9 quoted in PROGRAM has no source in the repo.
- The column waits with a stated status.
(h) yosys -abc9, one sample. OWNER: sta (knob), farm (sample).
- build38.sh L63 has no knob. Add DYN38_ABC9=1, byte-identical when unset, as a patch.
- Sample: 4 kernels (one memory, one multiply, one control-heavy, one straight-line) x 4 seeds, against the same
  kernels without abc9.
- Report the period and LUT deltas. Adopt abc9 for Dynamatic only if it is faster.
(i) x8: the table reports each version's progress on OURS ALONE (ours vN / ours vN-1 per kernel). Correcting unroll8/
  README's RESULT is the research agent's job.
(j) SLOW_MAX from v25 is retired. The slow-sign-off column on the CURRENT routes replaces it. Ours there is kwin_smax;
  Dynamatic's is the re-route of section 4.
dynbuf: the MILP-buffered Dynamatic at its best CP enters as one more Dynamatic variant per (kernel, form), with the
  same sign-off.

## 4. Area and energy tools
- area.py, OWNER sta: input a routed JSON (nextpnr --write; both sides), output one TSV row per route:
  - counts by cell type: SLICE_LUTX split into LUT6 and LUT5 by BEL, SLICE_FFX, CARRY4, DSP48E1, RAMB18E1, SELMUX2_1;
  - slices = distinct SLICE sites from NEXTPNR_BEL;
  - for the kernel only (ours: cells under `bridge_i.udut.`; Dynamatic: under `dut`) and for the whole design;
  - ours' delay-line LUTs counted separately, by bd_delay / `.chain.g[` names. Check the naming against bdc/emit.py.
  - Cross-check against yosys `stat` and against fasm (site count).
- Energy proxy, OWNER kwin or a new helper: toggles per call from the simulation. The generator, or a VCD $dumpvars
  count over the kernel scope, inside the kernel window, the same scope rule on both sides. Labelled PROXY (no power
  model).

## 5. Farm work: drafts NOT filed (each tested locally first; times at 2-3x measured)
- D1 dynsta_a18 (sta): every Dynamatic (kernel, form, seed) of the menu rebuilt with NEXTPNR=npnr_a18.
  - Arms: a18 as is, plus a18 with CRITW / PREDICT off.
  - Per route: gls38 up to its gates, dyn_sta at GLS band / slow sign-off / fast hold, the area row, and the route
    check of the old 6e5d route where one exists.
  - About (38 + 24 + 21) kernels x 5 forms x 4 seeds x 2 arms, at most ~3300 tasks. Split by form, with x8 in its
    own 32G request.
  - Base: research/data/static/dyn_routes.tsv, extended with the missing forms. Builds took 3.5-5 min locally for x2;
    digitdiv took 15 min with the full GLS, less sdf-only.
- D2 dynfront_menu (research agent): Dynamatic exports for the missing forms: x4 / x8 for all seeds and kernels with a
  fixture, rolled where absent, front_bank. front.sh, plus a manifest per front.
- D3 dyn_abc9 (sta): the 4 x 4 sample above.
- O1 ours_menu (research agent / suite flow): ours on every form of the menu, current flow: a rolled fixture for ours,
  shipped by the signoff rule, then kwin's re-time (meas + SLOW_MAX, per call).
- O2: kwin's kwin_ship request, already drafted by kwin, extended to O1's routes.
- O3: the 24 suite kernels on ours (suite flow) and on Dynamatic (D1 covers them once D2 exports them).

## 6. The maker
research/tools/static/static_table.py grows a forms mode. Inputs, one TSV per side, one row per (kernel, form, seed):
- Dynamatic: cycles, P_slow, P_fast_hold_ok, P_meas, U, area.
- Ours: kwin_smax_ns, kwin_meas_ns, CLEAN, area.
- Rule: per-kernel selection, then ratios, then geomeans over CLEAN rows.
- Every left-out kernel is listed with its reason.
- Today's tables (table37*.txt) stay as the interim figure: bench-inclusive, form-matched, matched margin. They are
  labelled superseded once D1 / O1 / kwin land.

## 7. Order of work for sta (job ends 05:31Z; long jobs stop 04:30Z)
1. This plan.
2. (d) the xray_delay patch, tested on a kept Dynamatic DSP build: ANNOTATE_DONE clean, and dyn_sta on the new SDF equal
   to the fill.
3. (c) the NP_WANT knob and a local a18 vs 6e5d A/B on 2-3 kernels x 2 seeds, within 2 cores.
4. dyn_sta's sign-off mode with U.
5. area.py.
6. The D1 / D3 drafts. Report.

## 8. Status (sta, updated as work lands; times UTC 12-22/23; last 00:24Z)
- (d) DONE in the worktree, delivered as keep/xray_delay_dspreg.patch (cells/gls/fid/xray_delay.py).
  - Registered DSP48E1s get prjxray's clock-to-out, combinational arcs and SETUPHOLD.
  - Opt-out: XRAY_DSP_REG=0. With it, the output is byte-identical to the unpatched script (cmp on share_test_2 s3).
  - dyn_sta on the new SDF equals the dyn_sta fill exactly: 8883.5 / 9269.0 / 17173.
  - gls38 full: ANNOTATE_DONE, 0 SDF warnings.
  - Baked DSP clock-to-out: TCLK_P is 197 ps on PREG=1 cells and 1443 / 1505 ps on PREG=0 cells (P / PCOUT). It was a
    nominal 1000 ps. The old GLS was therefore OPTIMISTIC by ~450 ps on the PREG=0 multiplier outputs of mul_4_stage.
  - GLS sweep on that image (META_SEED 0): 8884 PASS, 8770 PASS, 8500 FAIL (wrong_array 2), 4442 FAIL (negative
    control). STA 8883.5 >= the GLS edge (between 8500 and 8770).
  - dyn_sta adds the cell's internal register paths even when the SDF has the pin arcs.
  - Not done: a DSP setup check inside the GLS (prims.v has none). That is a prims.v + gen.py change.
- (c) Tooling DONE:
  - dynsta_route.sh / dynsta_task.sh take NP_WANT and TC. The arm is recorded in result.txt.
  - gls38 runs only up to its gates (sdf-only).
  - area.py runs per route.
  - Local A/B DONE (research/data/static/evidence/ab_a18.tsv, ab_a18_routes.txt): binary_search and share_test_2,
    seeds 1-4, each in arm a18 (as is) and a18off (CRITW=0, PREDICT=0), re-timed by dyn_sta (DSP fill) on xray_delay's
    SDF, against the 6e5d route of the same seed. a18 / 6e5d at the GLS band, mean (range) over 4 seeds:
      binary_search a18 0.944 (0.899..0.997), a18off 0.987 (0.945..1.010);
      share_test_2  a18 0.957 (0.905..1.013), a18off 0.946 (0.900..1.007).
    At SLOW_MAX: binary_search 0.937 / 0.994, share_test_2 0.948 / 0.949.
    So "the async patches do nothing to a clocked netlist" is FALSE: npnr_a18 routes Dynamatic ~4-6 % faster on the
    mean, with a range that crosses 1.0. The arms' periods differ on all 8 rows (the switches act); a rebuild of row 176
    gave the same STA to 0.1 ps (seed honoured; .bit hashes differ between rebuilds, so they prove nothing).
    The 6e5d references for binary_search s2-4 are recorded values (no DSP, so the fill cannot change them).
    Recommendation: route the Dynamatic column with npnr_a18 as is (same binary and environment as ours); the a18off
    arm is not better on average (2 kernels: NOT enough to fix the arm by itself, hence both arms in the draft).
    Tool failures on the way (3 routes REBUILD-FAILED, rerun OK): sta edited build38.sh in place while builds ran.
  - Drafts: requests_NOT_FILED/dynsta_a21.sh (448 tasks) and dynsta_a18_u8.sh (46 tasks), each in two arms.
- (h) abc9: build38.sh DYN38_ABC9=1 (only the value 1 turns it on; unset or 0 = the old command byte for byte).
  Tested on one route (binary_search s1, a18): synth.log has -abc9, RTL judge and gls38 gates pass; 1040 LUTs vs 1184,
  GLS-band STA 6760.0 vs 7167.7 ps, SLOW_MAX 13097 vs 13348 (one seed: NOT a result). Draft dyn_abc9.sh (16 tasks).
- HOLD at the fast corner (Dynamatic's sign-off, hold half): research/tools/static/hold_fast.py on xray_delay's SDF
  plus its --arcs TSV (FAST_MAX). Three capture-clock bounds: same (no on-chip variation, optimistic), crpr (common
  PS7->BUFG part removed, BUFG->pin legs at FAST_MAX: pessimistic, since the legs share the spine and prjxray's
  per-sink arcs cannot separate it), nocrpr. 6e5d routes, U = 0 (research/data/static/evidence/hold_fast_dyn.txt):
      share_test_2 s3 / s4: same +26 / +26 ps, crpr -223 / -223 ps (275 / 271 of 1994 checks < 0): UNDECIDED;
      mul_example s1 / s2: same -114 / -244 ps (15 / 9 checks < 0, all RAMB18 DIADI pins): FAIL by the data.
  The RAMB18 DI hold is prjxray's window top, 667 ps (window -0.737..0.667 ns; the setup window is its mirror,
  -0.667..0.737), which looks like a combined window, not a fast-corner hold. The DS187 table value is needed before
  calling mul_example's route a hold failure (AUDIT_ASK Q17). The fast clock legs are wide: BUFG->pin FAST_MIN
  281..341 ps, FAST_MAX 526..579 ps (about 245 ps on every pin), which is what makes crpr fail.
  Under the sign-off direction decided at 23:45 (must-be-later at the corner's MIN, must-be-earlier at its MAX) the
  hold verdict without common-path removal is the nocrpr bound: all 4 routes FAIL (by 236-499 ps).
  EXACT CRPR DONE (00:35Z): research/tools/static/clock_crpr.py rebuilds the clock net's prjxray RC tree per clock pin
  with xray_delay.py's own code; its per-pin totals equal the SDF's on every pin (0 mismatches, the check can fail).
  hold_fast.py --crpr removes each (launch, capture) pair's shared elements, exactly over all launches that can matter.
  Worst slack: share_test_2 s3 -88 ps (2 checks, flop D), s4 -167 (1, D); mul_example s1 -129 (18: 17 RAMB18 DIADI,
  1 D), s2 -259 (11: 9 DIADI, 2 D): FAIL on all 4
  (evidence/hold_fast_exact.txt). share_test_2's failing pairs straddle the clock-region boundary (Y=50); their clock
  paths share nothing after the BUFG spine, and prjxray's per-element FAST min/max (an HCLK buffer at 0..190 ps) is a
  range ACROSS INSTANCES, so charging one region's buffer at max and the other's at min may be pessimistic against
  Vivado (AUDIT_ASK Q17). dynsta_route.sh now runs this check on every
  route (fields hold / hold_exact_ps / hold_same_ps / hold_crpr_ps / hold_nfail_exact / hold_nfail_crpr; first
  tested without the exact step on share_test_2 s3 a18: +26 / -219 ps,
  the same sta_meas 8035.3 as the A/B route of that seed). DYNSTA_HOLD_U_PS (default 0) is the hold's U.
  Bit hashes in route.txt differ between two builds of one route (the .bit header carries a time), so routes are
  compared by their STA values / fasm, not by .bit.
- Sign-off slow DONE: dyn_sta.py --signoff slow --uncertainty U.
  - On share_test_2 s3: 17326 ps against 17173 at band 1. The clock tree reaches 698 pins at 1700..2014 ps; the
    largest max-min on one pin is 230 ps (the no-CRPR pessimism).
  - U is NOT sourced. Ask whoever has Vivado (the board desktop has xsdb, hence likely Vivado) for the
    processing_system7 IP's generated xdc line `set_input_jitter clk_fpga_N ...` and one report_timing uncertainty
    breakdown.
  - The hold check at the fast corner is NOT implemented. xray.sdf drops FAST_MAX (xray_delay writes
    FAST_MIN:SLOW_MIN:SLOW_MAX), so it needs xray_delay's --arcs TSV or a 4th field.
- area.py DONE (research/tools/static/area.py), with kernel attribution by src / name seeds plus neighbour majority.
  - share_test_2 s3 (Dynamatic): 1379 LUT, of which 1216 kernel; 687 FF (570 kernel); 9 DSP; 2 RAMB18; 394 slices
    (346 hold a kernel cell).
  - horner s2 u8 (ours): 11102 LUT, of which 7329 kernel and 692 delay-line; 1956 FF (1 kernel: our state is in LUT
    latches); 27 DSP.
  - Whole-design cross-check DONE: lut includes the nextpnr packer's pass-through / constant LUTs (new column
    lut_thru, names '<net>$LUT$<n>'); lut - lut_thru = yosys's LUT1..6 + INV. share_test_2 s3: 1379 - 363 = 1016 =
    978 LUT + 38 INV; FF 687, CARRY4 58, DSP 9, RAMB18 2, F7/F8 128 all equal synth.log's stat.
  - To do: the cross-check of the KERNEL attribution against a kernel-only yosys stat.
- Forms DONE as an interim maker: research/tools/static/forms_table.py, run by mk_static.sh into table_forms.txt.
  - On recorded data, with each side's best form per kernel: ours / Dynamatic = 0.712 with no margin on Dynamatic and
    0.619 with the matched margin. Form-matched on the same rows: 0.686 / 0.596.
  - The rolled C is Dynamatic's strict best on 7 kernels.
  - Caveats: ours' menu is only the forms its seeds shipped (no rolled, no non-shipped forms: O1); ours is
    bench-inclusive; Dynamatic is still 6e5d-routed.

### 8b. After audit T270 (sta, 2026-12-23 01:20Z on; tree 0d5d53cb3f; details in README.md's AUDIT T270 section)
Corrections to section 8 above:
- "dyn_sta on the new SDF equals the dyn_sta fill exactly: 8883.5 / 9269.0" is superseded. The patched SDF read the DSP
  setup window's low end (8883.5); with DSP setup at SLOW_MAX only (ST21) both give 9269.0, and they agree on all 4
  local DSP routes.
- "gls38 full: ANNOTATE_DONE, 0 SDF warnings" held under iverilog's gate (38514ef3ff). The patch wrote each DSP
  CLK -> P IOPATH twice, with identical values. annot_gate.py, gls38's gate since the switch chain, refuses that. Fixed
  in patches/dynsta/xray_delay.patch.
- The hold verdicts are now under the ORDER rule (evidence/hold_order.txt): share_test_2 PASS, mul_example FAIL.
  This supersedes "FAIL on all 4".
- Drafts: dynsta_a18.sh is now ONE arm (a18 as is) over all 247 routes (x2, x4, p8 and u8 in one request, mem 32G).
  dynsta_a18_u8.sh is folded into it. The a18off arm is dropped (ST9: one arm, fixed in advance).
Status of (a)-(j) after T270:
- (c) ready to file: requests_NOT_FILED/dynsta_a21.sh (see its LOCAL CHECK).
- (d) DONE: ST21 and ST25.
- (g) U = 0.03 P, a separate factor (u_frac, sta_so_crpr_u).
- Setup CRPR is DONE on Dynamatic (sta_so_crpr).
- Hold uses exact CRPR and the ORDER rule.
- The table maker is wired:
  - static_table.py --a18 takes Dynamatic only from the a18 routes;
  - mk_static.sh writes table37_a21 / table37_a21_signoff / table_val_a21 when dyn_cols_a21.tsv and ours_kw.tsv exist;
  - KW defaults to research/data/kwin/ours_kw.tsv;
  - KW_FROM=kwin_ship rebuilds it with table_kw.py, where NO-CHECK rows are NA, never 0, and are left out and counted.
- Flags: 'H' marks a route whose hold FAILs; 'e' marks a DSP kernel's old edge (ST24 / ST26: marked, not re-measured).
Still NOT done:
- CRPR on ours.
- A DSP setup check inside the GLS.
- (e) banking / port B beyond the recorded forms.
- (i) x8 progress on ours.
- An abc9 arm with 4 seeds.
