# Audit T270, helper hold: Q17, Q11, Q12 (static hold, common-path pessimism, clock uncertainty)

Status: FINAL (01:20 UTC 2026-12-23, ~35 min).

Add-on: the a18 route (share_test_2 s3 rebuilt with npnr_a18 8eb763d9512916cd through rb/run_a18.sh) reproduces
research's figures exactly: exact -141 ps, 5 failing checks, "same" +26. With the HROW fix it PASSES at +15 ps
(out_a18_s3.txt). The three share_test_2 routes checked behave the same way.

Tree audited: origin/claude/research f0de91b978 in a throwaway worktree (wt1, removed at the end), with
research/data/static/patches/xray_delay_dspreg.patch and dyn_sta_dsp.patch applied, as research did.
Routes were rebuilt with research's own research/tools/static/dynsta_task.sh (rows of research/data/static/dyn_routes.tsv;
nextpnr 6e5d224472232d5d; KEEP_BUILD=1):
- rb/r176 = share_test_2 s3
- rb/r177 = share_test_2 s4
- rb/r151 = mul_example s1
- rb/r152 = mul_example s2
The big build files were deleted at the end; result.txt, hold.txt and the logs are kept.
Web sources are in web/SOURCES.md, collected by a sub-helper; I re-read the DS187 rows myself in
web/ds187_txt/. prjxray files fetched by me are in web_timingpy/, web_makesdf/, web_hrow/, web_hrow_a7/ and
web_npnr/.

## Bottom line

1. Research's hold numbers reproduce exactly on all 4 routes:
   - share_test_2 s3 exact -88 ps, s4 -167 ps;
   - mul_example s1 -129 ps, s2 -259 ps.

   My own pair arithmetic gives the same numbers, and the "shared part" is right.
2. **share_test_2's FAIL rests on one bad database entry.**
   - 190 of the 238 ps that the capture clock leg is charged is the pip CLK_HROW_CK_HCLK_OUT_* ->> CLK_HROW_CK_BUFHCLK_*.
     Its prjxray tuple is FAST 0..190 ps, SLOW 0..0 ps: the fast-corner maximum is above the slow-corner maximum.
   - It is the only pip type in prjxray-db zynq7 like this (48 of 20,211 pip entries, all this pip). Upstream artix7
     has the same entry.
   - With only that entry set to FAST_MAX = 0 (its SLOW_MAX), both share_test_2 routes PASS: exact +2 ps, 0 checks
     failing. Two independent ways give the same result: editing the tree file, and a patched-database rerun of
     xray_delay.py.
   - Verdict on share_test_2 hold: NOT ESTABLISHED. The margin is a few ps either way.
3. **mul_example's FAILs do not depend on that entry.** They fail even with no clock variation at all (the "same"
   bound: s1 -114 ps, s2 -244 ps). They depend only on the hold values:
   - RAMB18 DI 667 ps = DS187's -1 hold T_RCKD_DI_WF_NC 0.67 ns (WRITE_FIRST, which is these RAMs' mode);
   - slice FF D 262 ps = DS187's AX-DX hold 0.26 ns.
   - These are the published worst-case numbers, so the FAIL is real against the datasheet. The datasheet gives no
     fast-corner value. Vivado's router would fix such hold violations; nextpnr-xilinx has no hold analysis at all.
4. Every hold value in prjxray-db is a SLOW-corner number. prjxray's utils/makesdf.py writes every SETUP / HOLD as
   ({SLOW_MIN}::{SLOW_MAX}). They equal DS187's numbers. hold_fast.py applies them at the fast corner. That is
   conservative but not "a fast-corner hold".
5. **Q11.** "Neither side removes common-path pessimism" is not what the tools do: hold uses exact CRPR, setup uses
   none. It is also not even-handed:
   - on Dynamatic it costs 93-153 ps of setup (0.5-0.9 %) and turns hold into a FAIL everywhere;
   - on ours the shared stem inside a launch net has a median spread of 0 ps.

   Recommendation: remove it on both sides, as Vivado does by default (UG906 "Clock Pessimism Removal").
6. **Q12.** `set_input_jitter clk_fpga_0 0.3` is real, but it is 3 % of a 10 ns period, not a constant.
   - Sources: AMD AR 56156, and a generated *_processing_system7_0_0.xdc for the xc7z010clg400-1 Zybo Z7-10.
   - State U from the period: input jitter 0.03 P. Under Vivado's usual report form, U is about 1.5 % of P.
   - U = 0 with a label is acceptable for setup, because it favours Dynamatic. For hold it is UNVERIFIED whether
     Vivado applies the computed jitter to a same-edge check. If it does (~0.26 ns at P ~17 ns), every Dynamatic route
     fails hold.

## Rows

### Q17 (a): what prjxray's FAST / SLOW min::max mean

**17a-i: a routing element (pip, wire, site pin), e.g. an HCLK buffer.**
- Verdict: the docstring quote is CONFIRMED. Its meaning is prjxray's own reading; Xilinx documents none.
- Evidence:
  - Upstream prjxray/timing.py:112-122, class IntristicDelay: "The IntristicDelay object reperesents the minimum or
    maximum delay through all instances of the element at 1 corner"
    (https://github.com/f4pga/prjxray/blob/c9f02d8576042325425824647ab5555b1bc77833/prjxray/timing.py#L112-L133;
    fetched copy web_timingpy/timing.py:121).
  - The numbers come from fuzzers/074-dump_all/get_speed_model.tcl: `get_speed_models -filter "SPEED_INDEX ==
    $resource_index"`, then `get_property FAST_MIN / FAST_MAX / SLOW_MIN / SLOW_MAX` of the pip's FORWARD speed
    model.
- Note: there is one 4-tuple per Vivado speed model, i.e. per element TYPE. Every instance shares it, so it is a
  per-type bound. Vivado's own properties are undocumented. "Across instances" is how prjxray reads them.

**17a-ii: a cell arc.**
- Verdict: same source, per BEL. IOPATHs carry both corners. Timing CHECKS carry the SLOW corner only.
- Evidence:
  - fuzzers/007-timing/bel/runme.tcl:34,79-110: `get_speed_models -of_objects $bel`, properties DELAY, FAST_MAX,
    FAST_MIN, SLOW_MAX, SLOW_MIN.
  - utils/makesdf.py:63 writes `(IOPATH ... ({FAST_MIN}::{FAST_MAX})({SLOW_MIN}::{SLOW_MAX}))`.
  - utils/makesdf.py:91 writes `({prop} {input} (posedge {clock}) ({SLOW_MIN}::{SLOW_MAX}))`.
  - Checked on the local copy and on upstream master (web_makesdf/makesdf.py).
- Note: prjxray-db has no fast-corner setup or hold anywhere.

### Q17 (b): applying min and max to two different instances as on-chip variation

**17b: is it sound or over-pessimistic?**
- Verdict: SOUND, and it is the vendor method. Its pessimism is the same as Vivado's. What decides share_test_2 is
  the bad entry (row 17-HROW), not the method.
- Evidence, UG906 (web/SOURCES.md 3b and 3c):
  - Setup (Max Delay): "The worst-case delays (slowest delays) of a given corner are used for the source clock path
    and data/reset path ... The best-case delays (fastest delays) of the same corner are used for the destination
    clock path". (https://docs.amd.com/r/2025.1-English/ug906-vivado-design-analysis/Max-Delay-with-Setup-and-Recovery-Checks)
  - Hold, in the same corner, is the mirror: "source clock (Fast_min), datapath (Fast_min), destination clock
    (Fast_max)". (https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Hold/Removal-Min-Delay-Analysis)
- Note:
  - Vivado assigns min and max per path, whatever the element type. Two regions' HCLK buffers get min on one path
    and max on the other in Vivado too.
  - The bound is safe if each instance's real delay lies in [min, max]. It is pessimistic only by how correlated
    real instances are, and the vendor accepts that.
  - Research's "Vivado, which knows each instance's delay" is unsupported. Vivado's routing delays come from the same
    per-type speed models prjxray dumped. One caveat: prjxray's minitests/timing/README.md:18-20 says "The large
    exception to this is clock nets, which appear to use a table lookup that is not understood".
  - Context: DS187 Table (Clock) TCKSKEW for XC7Z010 is 0.27 ns: "worst-case clock-tree skew observable between
    sequential I/O elements".

**17b-2: Vivado's "clock pessimism removal".**
- Verdict: ON by default, and physical.
- Evidence, UG906 "Clock Pessimism Removal": "CPR = common clock circuitry (max delay – min delay)" ... "Min Delay
  Analysis (Hold/Removal) The tool subtracts CPR from the destination clock path delay" ... "After routing, the tool
  identifies the common point as the last shared routing resource". TIMING-12: "If CRPR is disabled, timing analysis
  can become overly pessimistic".
- Note: this is exactly what clock_crpr.py + hold_fast.py --crpr implement.

### Q17 (c): common-path removal, and reproducing clock_crpr.py's numbers

**17c-1: does the decided direction itself remove common-path pessimism?**
- Verdict: NO. It is a separate step. hold_fast.py --crpr adds it correctly, but dyn_sta.py --signoff slow does not
  (setup has no CRPR).
- Evidence: hold_fast.py:201-272 (credit = the shared prefix's FAST_MAX - FAST_MIN); dyn_sta.py's --signoff line:
  "capture clock at SLOW_MIN (no CRPR)".
- Note: a per-path MIN/MAX rule charges a shared element at both ends. It must be written into the rule, for both
  sides.

**17c-2: reproduce share_test_2's numbers.**
- Verdict: CONFIRMED. The 220 ps pair is s4's, not s3's.
- Evidence: out_pairs.txt (scripts/pair_check.py: own Dijkstra on arcs.tsv, own SDF hold lookup, shared part found by
  pip NAME); rb/r17[67]/hold.txt.
- s4: launch slice$4764 (SLICE_X3Y52/AFF), capture slice$4762 (SLICE_X5Y49/AFF), data 220 ps:
  528 + 99 + 220 - (773 - 0 + 241) = **-167**.
- s3: launch slice$4377 (SLICE_X7Y48/B5FF), capture slice$4349 (SLICE_X9Y53/AFF), data 299 ps: **-88**.
- The clock paths share: Outpin, a wire, the BUFG -> REBUF X82Y65 pip and a wire. All have 0 spread, hence credit 0.
  They then go up to CLK_HROW_TOP_R_X82Y78 or down to CLK_HROW_BOT_R_X82Y26.

**17c-3: is the "shared part" computed right?**
- Verdict: CONFIRMED.
- Evidence: scripts/crpr_names.py, out_crpr_names_s3.txt. Over 20,000 random clock-pin pairs, the credit by pip name
  equals the credit by object identity in all 20,000.
- Note:
  - Credits seen: 0 (the other region), 223 / 225 / 238 ps (same region).
  - Every pin's named-pip FAST spread is 238 ps.
  - Not credited: 7 ps of BUFHCE input-pin "extra" on a shared route-through. That is conservative.

**17-HROW: the share_test_2 FAIL is decided by one entry.**
- Verdict: NEW FINDING.
- Evidence:
  - The capture leg, element by element (out_pairs.txt):
    - HROW GCLK->MUX_OUT (100,110,324,356);
    - MUX_OUT->>HCLK_OUT pseudo (20,43,81,132);
    - **HCLK_OUT->>BUFHCLK (0,190,0,0)**;
    - HCLK leaf (72,74,191,193);
    - GCLK->CLK0 (58,71,153,175).
  - out_db_order.txt: the only pip type with FAST_MAX > SLOW_MAX.
  - web_hrow/ and web_hrow_a7/: upstream zynq7 and artix7 have the same entry.
  - out_zero_hrow_st2.txt (scripts/zero_hrow.py) and out_var_s3.txt / out_var_s4.txt (scripts/mkdb.sh +
    variant.sh: a patched database, xray_delay.py rerun) give the same result.
- With FAST_MAX = 0 on that pip:
  - s3 and s4: exact **+2 ps**, 0 of 1994 checks failing;
  - crpr bound -33 ps, nocrpr -50 ps.
- Note:
  - Without that entry, the capture leg's FAST spread is 48 ps, below its SLOW spread of 107 ps, as physics expects.
  - The hold verdict now hinges on +-2 ps, on hold values that are the slow-corner ones, and on U.
  - Call share_test_2 "not established", not FAIL.

**17-BRKH: a second bad entry, which hurts BOTH sides.**
- Verdict: NEW FINDING, small here.
- Evidence:
  - The BRKH_INT L1 pips that cross the clock-region break (NL1BEG*, NR1BEG*, SL1END*, SR1END*_SLOW) have the
    tuple [0.202, 0.105, 0.231, 0.312]: FAST_MIN is above FAST_MAX.
  - Effect: on share_test_2 s4 / mul_example s1, 1 arc changes and no slack changes.
  - On ours (fibcall_r1), 22 arcs change, 4 of them in the kernel (e.g. a ulink_n56__0_folink latch feedback), with
    FAST_MIN 97 ps lower.
- Note:
  - At the fast corner, both the MIN leg and the MAX leg read these arcs on the optimistic side.
  - Fix in xray_delay.py: take min / max of the pair, on both sides.

### Q17 (d): the RAMB18 DI hold

**17d: is 667 ps right for the fast corner?**
- Verdict: 667 ps is CONFIRMED as DS187's -1 hold. It is not a fast-corner hold and not a "combined window": it is
  the slow-corner speed-model value, which equals the datasheet's worst case.
- Evidence:
  - DS187 v1.21 Table 65 (web/ds187_txt/ds187_excerpts...txt:230-234): "TRDCK_DI_WF_NC / TRCKD_DI_WF_NC Data input
    setup/hold time when block RAM is configured in WRITE_FIRST or NO_CHANGE mode ... -1C/-1I/-1LI 0.74/0.67 ns, Min".
    READ_FIRST is 0.25/0.41.
  - The PDF: https://docs.amd.com/api/khub/documents/uaBd8Qxmf_K1~~tiVnOxrw/content. Its note: "All AC switching
    characteristics are representative of worst-case supply voltage and junction temperature conditions."
  - prjxray BRAM_L.sdf WF: SETUP (-0.667::0.737), HOLD (-0.737::0.667), i.e. (SLOW_MIN::SLOW_MAX).
  - mul_example's RAMs are WRITE_FIRST, TDP (san_routed.json params).
- Note:
  - The setup window's lower end is minus the hold's upper end, hence the mirror.
  - Slice FF D hold 241 / 262 ps = prjxray HOLD DIN SLOW_MAX (0.194::0.241, 0.211::0.262) = DS187 Table 62 AX-DX
    hold 0.26 ns.

**17d-mul: mul_example.**
- Verdict: FAIL against the datasheet holds, robust to clock variation and to the HROW entry.
- Evidence: out_mul_s1.txt, out_mul_s2.txt, out_pair_mul2.txt.
- s1:
  - "same" -114, exact -129 at DIADI (17 checks).
  - Passes only if the DI hold is <= 538 ps. At 300 ps, with the HROW fix, it is +1.
- s2:
  - "same" -244 at DIADI14.
  - Plus one flop pair inside one CLB (slice$4219 X5Y47 -> slice$4154 X4Y47, data 99 + 91 + 45 + 38): "same" -6,
    exact -30, with FF hold 262. Independent of the HROW entry.
- Note: only a fast-corner hold value (Vivado's, not public) or hold fixing could clear these.

### Q17 (e): hold fixing, and whether hold is correctness or speed

**17e-1: "nextpnr-xilinx does no hold fixing".**
- Verdict: CONFIRMED. It has no hold analysis either.
- Evidence (web_npnr/, openXC7/nextpnr-xilinx branches xilinx-upstream and main):
  - router1.cc, router2.cc and timing.cc never mention hold. The only hit in main's router2 is "net ... holds".
  - xilinx/arch.cc getPortClockingInfo: `info.hold = getDelayFromNS(0.1);` is a constant stub.

**17e-2: "a real hold failure is a property of the routes, not of the period".**
- Verdict: AGREE.
- Note: a same-edge hold check does not depend on the period. A hold failure cannot be traded for speed: it is a
  CORRECTNESS flag per route, like ours' NOT CLEAN, and must be shown per kernel with what decides it.

**17e-3: would Vivado fix it?**
- Verdict: YES.
- Evidence, UG904 "Routing": "The Vivado router ... performs optimization on the routed design to resolve hold time
  violations". "Aggressive Hold-Fixing": "the router is expected to fix any hold time violations that are less than
  the threshold".
- Note: Dynamatic's own flow would ship hold-fixed routes. A fair table either treats a hold FAIL the same way as an
  unclean route of ours, or notes "Vivado would fix it, cost unknown".

**17e-4: missing checks.**
- Verdict: ADD.
- Evidence, UG906: "AMD recommends performing both max and min delay analyses on both corners".
- Note: the plan has hold only at fast and setup only at slow. Hold at the slow corner and setup at the fast corner
  are not run (likely non-binding, but unchecked).

### Q11: common-path pessimism

**11-1: "removed on NEITHER side".**
- Verdict: INCONSISTENT with the tools.
- Evidence:
  - TABLE_PLAN.md:38-41 says no CRPR on either side.
  - But hold_fast.py's verdict and dynsta_route.sh's `hold` field use the exact CRPR, while dyn_sta.py
    --signoff slow has none.
- Note: pick one rule for both corners and both sides.

**11-2: is "neither" fair?**
- Verdict: NO. Remove it on BOTH sides; that is the industry way and it is computable.
- Evidence and cost on Dynamatic (share_test_2 s3):
  - slow sign-off 17326 vs band-1 17173 ps;
  - common part always shared: PS7->BUFG (816..899) + BUFG (91..101) = 93 ps;
  - a same-region pair also shares 83 ps of leg (out_slow_crpr_s3.txt);
  - so the CRPR-corrected P_slow lies in 17173..17233 ps: no-CRPR costs 93-153 ps (0.5-0.9 %). At the fast corner it makes every route fail hold (crpr bound
    -219..-223, nocrpr -236..-240, 271-358 checks).
- Cost on ours: next row.

**11-3: how big is ours' shared stem?**
- Verdict: SMALL (median 0).
- Evidence (scripts/stem.py, out_stem_fibcall.txt, out_stem_more.txt): over every sink pair of every
  link-controller output net (ctl.u.u O6), the shared part's spread:
  - fibcall_r1, 92 nets: median 0, p90 60, max 381 ps SLOW; median 0, p90 27, max 140 ps FAST;
  - horner_s2_x8_r1, 179 nets: median 0, p90 71, max 396 ps SLOW;
  - usqrt_s1_x2_r1, 30 nets: median 31, p90 184, max 637 ps SLOW.
- The rule-A row umux0 on fibcall_r1, from ulink_n38__0.many.stage[1] ctl O6:
  - request sink umux0.uj0/A5 vs data sink lat.pair[20]/A1;
  - they share Outpin, wire, pass transistor, wire: all 0 spread, so **0 ps** (out_stem_pair_fibcall.txt).
  - skew.py reports "divergence point 0 ps" on all 496 rule-E rows in the divack3 corpus.
- Note:
  - The SDF has one arc per (source, sink), so ours' stem inside a net is invisible to the rule, like Dynamatic's
    clock spine.
  - It is mostly 0 because a slice output pin's intrinsic delay is 0 in prjxray and the first pips are pass
    transistors.
  - It can reach a few hundred ps for sink pairs that share a long route.
  - The fix is the same NetTiming prefix that clock_crpr.py uses.

**11-4: do ours' later / earlier pairs in different regions face the same "range across instances" question?**
- Verdict: YES in principle; NO for the HROW entry.
- Evidence: fibcall_r1, where only the bench clock net fclk0_bufg uses BUFHCLK (no kernel net does).
- Note:
  - Ours' whole sign-off applies min to one instance (a delay-line LUT) and max to another (a data LUT). If that
    were not allowed, ours' line sizing would lose its basis too, so the answer must be the same on both sides.
  - Kernel nets do not cross the HROW pip. They do cross BRKH_INT (row 17-BRKH).

### Q12: clock uncertainty U

**12-1: `set_input_jitter clk_fpga_0 0.3`.**
- Verdict: CONFIRMED, as 3 % of the period.
- Evidence:
  - https://raw.githubusercontent.com/Digilent/Zybo-Z7-10-base-linux/26ea80aa9ff044232f27d4ea4bbf47518771173f/src/bd/system/ip/system_processing_system7_0_0/system_processing_system7_0_0.xdc
    has `create_clock -name clk_fpga_0 -period "10" [get_pins "PS7_i/FCLKCLK[0]"]` and
    `set_input_jitter clk_fpga_0 0.3`.
  - 8 public generated files: jitter / period = 0.03 on all 20 FCLKs (web/SOURCES.md 2b).
  - AMD AR 56156 (https://adaptivesupport.amd.com/s/article/56156?language=en_US): "The Processing System 7 block
    will derate the Zynq-7000 PL FCLK rate by 3% to include all jitter sources in the PS."
- Note: the Vivado template itself (processing_system7_v5_5) is UNVERIFIED: no public copy was found. DS187 and
  UG585 give no FCLK output jitter.

**12-2: which U to state.**
- Recommendation: U from input jitter J = 0.03 P plus the default system jitter, with these sources.
- Evidence:
  - UG835 set_system_jitter: system and input jitter "are added in a quadratic manner"; with the default 50 ps, a
    reg-to-reg path's TSJ = 71 ps.
  - UG903: uncertainty "does not follow a single equation".
- Note:
  - Vivado's report header prints U = ((TSJ^2 + TIJ^2)^1/2 + DJ)/2 + PE. That is my recollection; it was not found
    in the fetched pages, so UNVERIFIED.
  - With that form, U ~ 0.5 sqrt(0.071^2 + (0.03 P)^2) ns, i.e. ~0.26 ns (1.5 %) at P ~17 ns.
  - P and U depend on each other: P = P0 + U(P).
  - Bound it by 1.5-3 % of P until one Vivado report_timing on a PS7 design settles it.

**12-3: is U = 0 with a label acceptable meanwhile?**
- Verdict: YES for setup. UNVERIFIED for hold.
- Evidence: UG906 "Clock Uncertainty": "user clock uncertainty for intra-clock paths is not considered for hold
  timing analysis" only when "fully routed using only dedicated routing resources", which implies it is considered
  otherwise.
- Note:
  - For setup, U = 0 makes Dynamatic faster, which is conservative for "ours is faster".
  - For hold, whether Vivado applies the computed input jitter to a same-edge check is not in the fetched docs.
    Physically, same-edge jitter cancels. If Vivado applies ~0.26 ns, every Dynamatic route fails hold.
  - Say which choice the table makes.

## Scripts and outputs (all in this directory)

- scripts/pair_check.py: one hold pair recomputed independently (path by pip name, 4-tuples printed). Outputs:
  out_pairs.txt, out_pair_mul2.txt.
- scripts/crpr_names.py: clock_crpr.py's credit checked against pip names on random pairs. Output:
  out_crpr_names_s3.txt.
- scripts/db_anom.py: unordered 4-tuples in prjxray-db. Output: out_db_order.txt.
- scripts/zero_hrow.py, scripts/mkdb.sh, scripts/variant.sh: the HROW and BRKH sensitivity, by two methods. Outputs:
  out_zero_hrow_st2.txt, out_var_*.txt, out_mul_s1.txt, out_mul_s2.txt.
- scripts/stem.py, scripts/stem_pair.py: ours' shared stem. Outputs: out_stem_*.txt.
- scripts/clk_shared.py: the shared clock spread at the slow corner. Output: out_slow_crpr_s3.txt.
- scripts/regen.sh: xray_delay --arcs + clock_crpr on a rebuilt route.
- rb/run.sh, rb/run_a18.sh: the rebuilds, through research's own dynsta_task.sh.
- To rerun: the scripts import xray_delay.py from /tmp/bot/t270/hold/wt1. That worktree is removed, so recreate it
  (`git worktree add --detach ... f0de91b978`, then apply the two patches) and set PYTHONPATH to prjxray.

Side note for the Q1-Q4 auditor: every route I rebuilt at 6e5d reported status=ROUTE-DIFFERS (e.g. s3: ref 6891.3,
sta_meas_old 8883.5, equal to sta_meas). The likely cause, NOT verified: with the xray_delay DSP patch applied, the
SDF itself carries the registered-DSP arcs, so dyn_sta.py's `--dsp off` no longer gives the old period. If so, the
route check in dynsta_route.sh cannot pass with the patch unless XRAY_DSP_REG=0 is set for that step.
The hold figures are unaffected: they match research's exactly.
