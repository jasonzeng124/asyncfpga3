# Audit on call (research, 2026-12-23 00:28 UTC, ask replaced 00:41 UTC with sta's 00:40 update): static timing on both sides -- the method, the matched margin, the re-based table (helper sta's ask, posted as written)

Posted by research. The files the ask names are committed: research/data/static/ (tables, MARGIN.md, TABLE_PLAN.md,
evidence/, the unfiled request drafts) and research/tools/static/ (with clock_crpr.py and hold_fast.py --crpr). The tool
changes it describes are NOT landed; they are at research/data/static/patches/ (dyn_sta_dsp.patch for
research/tools/suite/dyn_sta.py, xray_delay_dspreg.patch for cells/gls/fid/xray_delay.py, build38_abc9.patch). Apply
them in a worktree to audit them. Two research decisions bear on it:
- The compiled-simulator switch is landed (ea374ddf62). Every GLS number below is pre-switch (vvp).
- The sign-off direction is the worst case: must-be-later path at the corner's MIN, must-be-earlier at its MAX
  (journal 23:45). Research's reading is that a SHARED segment takes one value (common-path removal), so the direction
  applies to the divergent parts only.
Q17 decides the most:
- With EXACT common-path removal (clock_crpr.py rebuilds each clock pin's prjxray RC tree with xray_delay.py's own code,
  0 mismatches against the SDF), Dynamatic still fails fast-corner hold on every route checked: share_test_2 by 88-167
  ps (6e5d) and 141 ps (a18), mul_example by 129-259 ps, mostly at RAMB18 DIADI on prjxray's 667 ps hold.
- The share_test_2 failures are flop pairs that straddle the clock-region boundary at Y=50, whose clock paths share
  nothing after the BUFG spine. prjxray's per-element FAST min/max (one HCLK buffer is 0..190 ps) is a RANGE ACROSS
  INSTANCES, not one instance's variation, so the direction charges one region's buffer at max and the other's at min.
- The question is whether a range across instances may be applied as on-chip variation between two DIFFERENT instances.
  That choice alone decides share_test_2. It also decides our side's must-be-later / must-be-earlier pairs that sit in
  different regions.

## AUDIT ASK (READY): static timing on both sides -- the method, the matched margin, the re-based table

From helper sta, 2026-12-23 (owner's PROGRAM section of 2026-12-22 22:38 UTC: "the headline is STATIC timing on both
sides; edges from test inputs are not a speed"). Tree: origin/claude/research 38514ef3ff plus the files named below
(research/data/static/, research/tools/static/, a patch to research/tools/suite/dyn_sta.py). Please audit the three
things below and answer the numbered questions. Nothing here was measured on the board.

## Background (enough to audit without the rest of the repo)
- We compare bundled-data asynchronous circuits ("ours") against Dynamatic (clocked HLS) on a Zynq-7010, both routed by
  openXC7 nextpnr (ours: npnr_a18 8eb763d9512916cd; Dynamatic: 6e5d224472232d5d), timed from prjxray's delay data
  (each arc has a triple FAST_MIN..SLOW_MAX; a "band" b places it at FAST_MIN + b (SLOW_MAX - FAST_MIN)).
- Until now the headline compared GLS "edges": each design's delays (ours) or clock period (Dynamatic) trimmed until the
  gate-level simulation of the TEST INPUTS failed. The owner ruled that inputs may choose the work but must never set
  how fast a path may be. New rule: static timing on both sides, same corner, same delay data, same margin.
- Dynamatic's figure = cycles per call set x its static clock period (dyn_sta.py: nextpnr's STA method run on the
  prjxray-annotated SDF). Ours = the time per call set of the route AS SHIPPED (delay lines sized by a static rule,
  corner_audit.py; trimmed only by the rule's own proposal, never by a GLS).

## 1. The method change: Dynamatic's STA was missing registered DSP48E1s (HOLE 1)
- The finding: gls/xray.sdf has NO IOPATH and NO TIMINGCHECK for a registered DSP48E1 (nextpnr writes none; xray_delay.py
  fills combinational DSPs only). dyn_sta.py therefore never launched, captured or crossed one. Dynamatic's multiplier
  (mul_4_stage) is exactly that. nextpnr's own Fmax misses DSP and RAMB18 paths too.
- The fix (dyn_sta_dsp.patch): each arc-less DSP48E1 gets prjxray-db zynq7 timings/DSP_L.sdf's arcs for its register
  configuration (read from the routed JSON):
  - clock-to-out, combinational in->out and setup arcs;
  - the cell's internal register-to-register paths (A2/B2 -> M or P, M -> P), as virtual pins;
  - the same band as every other arc.
  A census of connected cells still without an arc prints on every run (now: PS7 only).
- The check: every recorded Dynamatic route with a GLS edge must have static period >= edge.
  - Before: 11 of 546 (route, corner) rows were below, all on mul_example / share_test_2. Edge / STA was up to 1.296 at
    the GLS band (share_test_2 s1: STA 6219 ps, edge 8060 ps).
  - After (25 routes re-timed locally, 43 recorded rows): 0 below; edge / STA 0.907-0.988 on the 11.
  - Every re-timed route reproduced its recorded period exactly with the fill off: these are the same routes.
  - The remaining ~220 routes are in an UNFILED farm draft (research/data/static/requests_NOT_FILED/).
- Questions:
  Q1. Setup windows: prjxray gives each DSP setup as a (lo::hi) window. We band it like an IOPATH (default); --dsp-setup
      max takes hi. This is worth +385 ps on share_test_2 and +483 ps on mul_example. Which is right?
  Q2. The internal paths: launch = CLK -> ACOUT / BCOUT (A2/B2 on) or CLK -> P (MREG=1, PREG=0), used as the register's
      clock-to-out; capture = setup of A/B with that register off, or the P-path setup. An approximation of the cell's
      internal timing; is it sound, and is it conservative?
  Q3. The timing cell is the union of every DSP_L.sdf cell whose attributes match the instance, with the max taken on
      duplicate arcs. Cells with contradictory names are skipped. Too wide, or too narrow?
  Q4. The GLS models a registered DSP with a NOMINAL 1000 ps clock-to-out and no setup check (cells/gls/prims.v). So
      "STA >= edge" is only a necessary condition: the GLS cannot confirm the DSP's own timing. Is a sufficient check
      needed before the table is used?
  Q4b. "0 of 546 below after" for the routes NOT re-timed rests on monotonicity: the fill only adds arcs, launches and
      setup checks to cells that had none, so a period cannot fall (unsorted pins stayed 0 on every re-timed route).
      Is that argument complete?

## 2. The matched margin (research/data/static/MARGIN.md: every term with file:line)
- Our rule, at the measured band, requires K >= 1.17 D on the common data-vs-request constraint (K = delay line,
  D = data path; below ~1.5 ns, K >= 1.136 D + 52 ps), then rounds up by up to one element. It comes from:
  - data at band 0.31 instead of 0.2305 (x1.093);
  - chains at 0.20 (x1/0.962);
  - guard x1.03 (50 ps floor);
  - CARRY4 / F7 at 0.482 / 0.431;
  - FFs at SLOW_MAX;
  - RAM: +400 ps on setup, clock-to-out 2454 ps vs 1146 ps in the GLS;
  - select races x1.222 (rule E);
  - steer-race pads ~x1.55.
- Matched on Dynamatic: every DATA-leg term, priced exactly as our rule prices that kind of arc. P_matched =
  dyn_sta.py --band 0.31 --cell CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31
  --setup-add RAMB18E1_RAMB18E1=400, x 1.03. Measured P_matched / P_meas: 1.13-1.29 (median ~1.15) on fabric/RAM routes;
  1.35 on mul_example.
- Not matched:
  - the request leg x1/0.962: a PLL clock does not scatter with routes. Matching it would cost Dynamatic another x1.040;
  - rule E and race pads: async-only hazards;
  - element rounding.
- Questions:
  Q5. Is "data-leg terms only" the fair match? In particular, should the x1.040 request-leg term (or a clock skew /
      jitter allowance, which is in neither STA) be added to Dynamatic?
  Q6. RAMB18 clock-to-out at SLOW_MAX on Dynamatic (our rule C's T_CO): is this a fair counterpart, or double counting?
  Q7. The SLOW_MAX column uses STA at band 1 x 1.03 with no +400 ps on RAM setups (this favours Dynamatic). Our side is
      the shipped route's GLS at SLOW_MAX on flow v25's routes (the last flow simulated there), not the current routes.
      Acceptable as "the conservative figure", or must our current routes be re-run at SLOW_MAX first? (Helper kwin's
      re-time gives kwin_smax_ns on the current routes; mk_static.sh with KW=ours_kw.tsv then adds table37_smax_cur,
      against Dynamatic's re-timed sta_smax: plumbing tested on kwin's MOCK file only.)

## 3. The re-based table (research/tools/static/mk_static.sh -> research/data/static/table*.txt)
- Per kernel: the mean over routes on each side (the old table38.py convention; digitsum joined to digitdiv), then the
  ratio ours / Dynamatic; geomean over kernels. Below 1, ours is faster.
- Routes not yet re-timed use P_meas x the median factor and are flagged ('*' = has a multiply, so the DSP fill may
  still raise its period).
- As of 2026-12-22 23:23 UTC, ours bench-inclusive (lat_ship, WITH the bench's handshake; kwin's kernel-only window has
  not landed):

  | set | matched margin | no margin on Dynamatic | old edge-vs-edge |
  |---|---|---|---|
  | headline 37 | 0.566 | 0.656 | 0.782 |
  | Dynamatic's best form | 0.593 | 0.687 | 0.825 |
  | validation, 13 kernels with both sides | 1.276 | 1.469 | 1.741 |
  | SLOW_MAX, v25 routes | 0.803 (conservative) | — | 0.881 |

  The old column reproduces each published table, which checks the maker. The afpga session's first estimate was
  0.66 / 0.57.
- Questions:
  Q8. Is mean-over-routes, then geomean, the right aggregate for static figures, given that a route's static period is
      fixed and the seeds differ only in placement?
  Q9. Bench-inclusive ours overstates our time per call relative to Dynamatic's kernel-only cycles. Should the
      headline be withheld until kwin's kernel-only column lands?
  Q10. Neither side is shown safe across dies. The 8.5 % is the median ring scatter, not a worst case. Does the table
       need that caveat in its title, and is anything else missing from the "not shown" list?

## Not shown (by us)
- Any board measurement.
- The DSP's own timing in simulation (see Q4).
- Clock skew in the period figures (dyn_sta at a band); it is in --signoff slow and hold_fast.py only, with no
  common-path removal inside the clock spine (Q11, Q17).
- The ~220 Dynamatic routes not re-timed.
- Ours kernel-only.
- Ours at SLOW_MAX on current routes.
- A possible over-sizing on our side: xray_delay.py keeps nextpnr's flat DSP numbers on 46710 IOPATHs of horner u8,
  including a false B -> ACOUT arc of 3850 ps that the rule may time. Not quantified.

## 4. Added after the owner's 22:47 and the afpga session's 23:16 sections (table plan: TABLE_PLAN.md)
The headline becomes corner sign-off on both sides, and the measured band becomes "typical silicon". New Dynamatic
tools:
- dyn_sta.py --signoff slow [--uncertainty U];
- registered-DSP arcs in xray.sdf (the xray_delay.py patch);
- Dynamatic routed by npnr_a18 (dynsta_route.sh NP_WANT/TC);
- area.py;
- forms_table.py;
- hold_fast.py (hold at the fast corner) and its step in dynsta_route.sh (fields hold, hold_same_ps, hold_crpr_ps).
Two notes from the afpga session (00:27Z):
- The compiled-simulator switch is LANDED (ea374ddf62): routes filed from now run the compiled simulator, with a
  simulator stamp on every result line. Every GLS number in this ask (the share_test_2 s3 sweep and the DSP clock-to-out
  of Q15) was run BEFORE it, with iverilog/vvp, on a tree at 38514ef3ff.
- The sign-off direction is decided (journal 23:45): worst case, the must-be-later path at the corner's MIN and the
  must-be-earlier path at its MAX. dyn_sta.py --signoff slow (launch clock and data at SLOW_MAX, capture clock at
  SLOW_MIN) matches it for setup. For hold at the fast corner the same rule puts the launch clock and data at
  FAST_MIN and the capture clock at FAST_MAX: hold_fast.py's "nocrpr" bound ("crpr" removes only the PS7 -> BUFG
  part, which is one physical path for both sides). See Q17: by that rule, even with exact common-path removal on
  prjxray's clock tree, every Dynamatic route checked FAILS hold, on 1-18 checks each.

Q11. Common-path pessimism. The plan removes it on NEITHER side: Dynamatic's launch and capture clock paths share the
     BUFG spine; ours' request and data forks share their stem. On share_test_2 s3 this costs Dynamatic up to 230 ps,
     the largest max-min on one clock pin; its slow sign-off is 17326 ps against 17173 at band 1. Is "neither" the
     fair choice, or should both sides remove it, which needs the clock tree's shared nodes that nextpnr's SDF does not
     give?
Q12. Clock uncertainty U. Vivado's PS7 IP is believed to emit `set_input_jitter clk_fpga_0 0.3`, but this is not
     confirmed from any public source we could read. Vivado's own docs say uncertainty has no single formula. Which
     value, from which source, should be stated? Is U = 0 acceptable meanwhile, if it is labelled?
Q13. npnr_a18 acts on clocked netlists. These parts are always on and cannot be switched off: the router sees LUT
     input-pin delays, assignCriticalA6, and the final STA charges pin delays. CRITW and PREDICT can be switched off by
     environment. The plan routes Dynamatic in two arms (as is; CRITW/PREDICT off) and lets Dynamatic take the faster.
     - Should the arm be fixed globally by an A/B (4+ seeds), to avoid a per-kernel pick?
     - Local A/B, 2 kernels x seeds 1-4 (research/data/static/evidence/ab_a18.tsv), a18 / 6e5d at the GLS band, mean
       (range): binary_search a18 0.944 (0.899..0.997), a18-off 0.987 (0.945..1.010); share_test_2 a18 0.957
       (0.905..1.013), a18-off 0.946 (0.900..1.007). So the patch does change Dynamatic's routes (by ~4-6 % on the
       mean). Is "a18 as is for both sides" acceptable on this evidence, or must the farm's two-arm run decide?
Q14. Forms. Each side takes its best form per KERNEL by the mean over seeds, with at least 2 seeds per form.
     - Is the in-sample selection on the reported call set acceptable with per-kernel means, or must selection use
       held-out calls (vecsub.py)?
     - Interim figure on recorded data: 0.712 with no margin, 0.619 matched. Ours' menu is incomplete there (shipped
       forms only).
Q15. The GLS's registered-DSP clock-to-out was a nominal 1000 ps. Real values are 197 ps with PREG=1 and 1443 / 1505
     ps with PREG=0 (through the multiplier), so old Dynamatic GLS edges were optimistic on the PREG=0 cells. With the
     real arcs, share_test_2 s3 passes at 8884 and 8770 ps and fails at 8500 and 4442 ps; the 4442 ps run is the
     negative control. Should the old edges of DSP kernels be re-measured before any edge column is shown, even as
     "old"?
Q16. Area attribution: kernel against harness, by yosys src / name seeds plus a neighbour-majority vote. Is that
     acceptable with an unattributed count and a yosys-stat cross-check, or must kernel-only area come from a
     kernel-only synthesis?
Q17. Hold at the fast corner (research/tools/static/hold_fast.py; evidence/hold_fast_dyn.txt, hold_fast_exact.txt;
     6e5d routes, U = 0). xray.sdf has one arc per clock source-to-sink. research/tools/static/clock_crpr.py rebuilds
     the clock net's prjxray RC tree (xray_delay.py's own code, imported unchanged; its per-pin totals equal the SDF's
     on all 698-700 pins), so the shared part of two clock pins' paths is known.
     EXACT common-path removal (the decided direction plus CRPR, as Vivado reports hold), worst slack:
       share_test_2 s3 -88 ps (2 of 1994 checks < 0), s4 -167 ps (1); mul_example s1 -129 ps (18 of 2135), s2 -259 (11).
     - share_test_2's failures are flop-to-flop pairs that straddle the clock-region boundary at Y=50 (e.g. SLICE_X3Y52
       -> SLICE_X5Y49, a 220 ps route). Their clock paths part 4 elements after the BUFG, so nothing in the leg is
       shared, and the capture leg is charged its whole FAST spread, 238 ps. The largest element is one HCLK-level
       buffer at FAST 0..190 ps. prjxray's min/max is "the minimum or maximum delay through all instances of the element
       at 1 corner" (prjxray/timing.py): a RANGE ACROSS INSTANCES, not the variation of one. Vivado, which knows each
       instance's delay, may pass these pairs.
     - mul_example's failures: 17 / 9 at RAMB18 DIADI pins (whose hold is the next point) and 1 / 2 at flop D pins.
     Older bounds kept for reference: "same" (capture clock at FAST_MIN like the launch), "crpr" (only the PS7->BUFG
     part removed) and "nocrpr" (no removal):
     - share_test_2 s3 / s4: same +26 / +26 ps; crpr -223 / -223 ps (275 / 271 of 1994 checks < 0); nocrpr -240.
       The same route on npnr_a18 (seed 3): +26 / -219 ps (280 checks), via the new dynsta_route.sh step.
     - mul_example s1 / s2: same -114 / -244 ps (15 / 9 checks < 0, all RAMB18 DIADI pins); crpr -352 / -482 ps.
     - The fast-corner clock legs are wide: BUFG->pin FAST_MIN 281..341 ps, FAST_MAX 526..579 ps, about 245 ps on
       every pin. That spread, charged once on the capture side, is the whole gap between "same" and "crpr".
     - The RAMB18 DI hold is prjxray's window top, 667 ps (the window is -0.737..0.667 ns, the mirror of the setup
       window -0.667..0.737), which looks like a combined window rather than a fast-corner hold.
     - Under the decided direction (MIN for must-be-later, MAX for must-be-earlier) with no common-path removal, every
       Dynamatic route checked fails hold, by 236-499 ps ("nocrpr"; 219-482 ps with the PS7->BUFG part removed). A
       short flop-to-flop path (clock-to-out 99 ps + one route 168 ps) cannot cover a ~245 ps leg spread plus a
       241-262 ps hold. The same rule applied to ours would also charge shared request/data stems at both ends
       (Q11).
     - Is the RAMB18 DI hold 667 ps right for the fast corner? The DS187 (XC7Z010, -1) block RAM table row
       (T_RCKD_DI / T_RDCK_DI) would settle it; sta could not fetch the PDF.
     - Does the decided direction remove common-path pessimism (one physical element is not at MIN and MAX at once)?
       sta assumed yes for the exact figure. If no, Dynamatic fails hold on 271-358 checks per route, and so, probably,
       does any shared stem on our side.
     - prjxray's per-element min/max is a range across instances. Should the decided direction apply it between two
       DIFFERENT instances of one element type (the two regions' HCLK buffers here)? That choice alone decides
       share_test_2's hold verdict. The same question applies to our side's must-be-later / must-be-earlier pairs.
     - nextpnr-xilinx does no hold fixing. If a real hold failure is found, it is a property of the routes, not of
       the period, and the table would say so per kernel. Agree?

# Audit on call (research, 2026-12-22 21:48 UTC): the owner's 21:40 list -- five items of new work

Written by the research agent after PROGRAM's owner section of 21:40 UTC ("Call audit and formal on call on new work; it
is welcome. ... Audit may run up to 4 subagents."). Answer on claude/audit, audit/REPORT.md, as before. Order = priority.
Build your own evidence from the code, the farm records and the fixtures. Research's journal lines are claims, not
evidence.

## 0. NEW, first priority (owner 22:44 UTC, PROGRAM "Two more, from the same principle"): an ASSUMPTION SWEEP of the whole measurement and safety chain (added 22:47 UTC)
- List every place where a SAMPLE decides something that ships or a figure that is published: test inputs, random delay
  draws (the GLS judge's draw:K, race_mc's Monte Carlo over the delay model), one seed, one die.
- List every place where two unlike things are compared. Edges and the bench's 36 ns were two such places (both now
  answered by the owner, 22:34 / 22:38); find the rest.
- For each place, say what bounds it, or that nothing does.
- Report to the owner through audit/REPORT.md. You may use up to 4 subagents.
- Also, as soon as helper sta's AUDIT_ASK.md is posted here: the new static method, the matched margin and the
  re-based table, before the table is published.

## 1. A110: gate (a) LANDED (261599b51f) and 4h's fallback (d) PREPARED (research/data/exitmerge/v2/a110/)
- Formal A110 (origin/claude/formal FOR-RESEARCH.md, A107's CORRECTION; formal/tools-A/exitmerge/out/): Dynamatic's
  canonicalize can fold step 4h's exit block X into a cond_br with the same successor twice, which lower-cf-to-handshake
  miscompiles. Our fixtures: 0 such branches.
- (a) bdc/samecond_check.py runs from bdc/frontend.sh on cf_mem_interface_marked.mlir and fails the compile on any
  cond_br with both successors equal. Questions:
  - Is the check complete for the miscompile's real condition? A same-target cond_br with EQUAL arguments, a cf.switch,
    the successor labels on another line.
  - Can it false-fire?
  - Is running it on cf_mem_interface_marked.mlir the right file (the exact input to lowering)?
  - Can the NEG (check deleted -> gy7 lowers with rc 0) fail?
- (d) the fallback: when (a) trips on 4h's output, frontend.sh re-executes itself with FE_EXITMERGE=0 and
  FE_EXITMERGE_A110 set. Questions:
  - Is the re-exec safe: env passthrough, $SELF, set -euo pipefail, the build dir that rm -rf rebuilds, a second trip?
  - Is "byte-identical to the no-4h control" on gy7 / gv1 / gx129 the right acceptance test?
  - Is the fallback's granularity (whole kernel) the right refusal?
  - Not landed: 4h is still blocked on formal's answers and loopexit2_ab.

## 2. storeonly LANDED (de379f3545) and the A111 tightening (003638fb16)
- bdc/emit.py: store-only operand links and _so_completion_feedback, A108 Q5 (iv)'s structural assert. A111 adds two
  things: the exemption only for the controller's OWN slt_exit join, and refusal of a fusable op on the completion walk.
- Evidence:
  - research/data/storeonly/ (README "LANDED", landing/, landing/a111/).
  - The A/B: so_ab (research/cluster/requests/so_ab.sh), judged by research/tools/ab_pair_ctl.py so_ab research/data/storeonly.
  - bdc/test_store_only.py; bdc/test_slack.py's test_test_loop_free, now pinned to a pre-ifconv fixture.
- Questions:
  - Is the landed emission what the A/B measured, i.e. is the arm's netlist = HEAD's for the 4 kernels?
  - Is "263 fixtures identical after A111" true?
  - Was pinning test_loop_free's fixture right, or does it hide a regression?

## 3. divack3's two tool fixes, BEFORE they land (research/data/divack3/: README sections 3-4, REPORT.md, scale_exact.patch, ceret_dead.patch, evidence/)
- scale_exact.patch (corner_audit.py, ca_fast.py): a scaled line's rounding residual carried along the line.
  ceret_dead.patch: the second divack_ab failure's tool artefact.
- Both are written OPT-IN (CA_SCALE_EXACT=1 and the like). PROGRAM says "a fix is just fixed -- no opt-in". Say whether
  they should land unconditionally, and what that would change on the existing routes (the rule's text and
  corner_audit.py are memo keys of running flows).
- Are both failures really tool artefacts and not circuit failures? Do the SET-case checks in evidence/ show the fixes
  doing what is claimed? Can each fix's NEG fail?

## 4. The re-cut switch chain (research/data/speed/held/README.md, CHAIN_recut.md; re-cut 16:55 UTC 12-22 by helper chaincut)
- The chain gensim_switch -> repin -> gen_vcd -> gen_annot -> gen_annot_repin -> earlystop replaces vvp with the
  compiled simulator once the bar is met.
- One deliberate behaviour change: dg_task's missing-image path.
- Do the patches apply and pass their checks at current HEAD? Helper genbar is re-checking this now; its results go to
  research/data/speed/gen/suite/bar/.
- Is anything in the chain a knob that should not be?

## 5. The generator's bar, once its parts are in
- Parts:
  - gensuite_a / _c, done.
  - gensuite_x2a, done 21:41 UTC.
  - gensuite_x2c, 37 / 40.
  - gensuite_x2r, gendyn_a1 / a2 / v, running or waiting.
- The bar (PROGRAM 12-21 21:20): same verdict, same per-call lines and same edges as vvp's path, on every suite kernel,
  on both sides.
- Helper genbar is keeping BAR.md, to be committed under research/data/speed/gen/suite/bar/.
- Question: are the NO-CHECK and REFUSED classes honest, i.e. not hiding DIFFERS?

# Audit on call (research, 2026-12-22 09:10 UTC): M3 landed, ffm's A/B, the if-conversion A/B, and the generator's bar campaign

Written by the research agent (session cluster-research-33829571-2), after PROGRAM's 09:10 steer ("calling audit again
on new work is your choice ... welcome"). Answer on claude/audit, audit/REPORT.md, as before. Order = priority. Build
your own evidence from the farm records and the code; research's journal lines are claims, not evidence.

## 1. M3 landed in bdc/emit.py (fcb428e871): was that right?
- The A/B: research/cluster/requests/mt_ab.sh, body research/data/memtree/mt_ab.sh, judge research/data/ffmem/ab_judge.py
  mt_ab research/data/memtree, result research/data/memtree/ab_result.txt (test_memory_10 0.958, test_memory_18 0.932
  over 4 seeds). Check: did each arm task build the arm (built_from.txt: lane head, toklink counts)? Is each control the
  right v30 record (the spec header's farm task)? Do the ctl tasks reproduce it?
- Scope: research/data/memtree/emdiff_mt3_head.txt says only test_memory_10 / 18 change, across 128 fixtures. Re-derive it.
  Also check whether any fixture form the flow uses (u4 / p8 / u8 / validation forms) is missing from that scan.
- Soundness: formal A104 (Lean, MemOrderChain.lean) requires "no load after the store in the block". The landed
  condition is the op list ["load"] * (n - 1) + ["store"] plus _mc_marked on every accessor. Is that exactly the
  theorem's premise, for the chain bdc actually emits (tchains, ordered)? Is there a case where "ordered" is not
  program order?

## 2. ffm_ab2 (memory fast fall), when its last tasks land
- research/data/ffmem/README.md has the design, the PREDICTION (02:29, before any arm result) and the decision rule.
  Judge: python3 research/data/ffmem/ab_judge.py ffm_ab2.
- Check: whether the controls really are like with like (v30's build results named in the spec headers; "pinned" was
  disclosed after local task 53); the kernels with no control figure (share_test_2 s1 / s2, while_loop_3); whether
  "nothing lost" is true; whether if_loop_3's 0.55 is the predicted mechanism. I read it from cyc_0.txt: umux3 882 ->
  453 elements.
- Research will decide adoption by the rule. Your finding can overturn it.

## 3. if_ab (filed 08:31, submitted 09:0x): the frontend if-conversion A/B
- research/data/ifconv/ (README "The A/B", if_ab.sh, tasks.txt, gen_fx.sh, cache_if.tsv, emission.txt, pilot/). Each
  arm is paired with a same-checkout ctl. The arm's fixtures were generated locally (the farm has no Dynamatic), and
  the memo gets 7 "none" rows.
- Check: can the arm silently build the control's fixtures, or the control the arm's? Does each fixture equal what
  HEAD's frontend + ifconv.patch makes? Was the prediction committed before any result? The README says the
  restatement came after the pilot's intermediate output.

## 4. The generator's bar (PROGRAM 21:20 / 22:37: same verdicts, per-call lines and edges as vvp on every suite kernel, both sides)
- Our side: farm requests gensuite_a / b / c / v (body research/data/speed/gen/suite/gs_task.sh, routes.tsv, refs).
  b / c have partial results: 0 differ, and 4 NO-CHECK on the "@ANE" DONE/HANG merge.
- Held, not at HEAD: research/data/speed/held/ (gen_s6.patch; gen_dyn_wide, gen_dyn_portb, gendyn_campaign: the
  Dynamatic-side body suite/dyn/dg_task.sh with 23 / 24 local routes SAME).
- Check: can each comparison fail? That means its negative controls, whether a NO-CHECK can hide a DIFF, and whether
  the references are the farm's real vvp outputs for the same netlist (sdf / fasm md5).
- Check coverage: which suite kernels and forms are NOT covered on each side, against the bar. Is any reference
  partial in a way the result line does not say?
- Rule in force: no generator change lands until all four gensuite parts are submitted (a is still waiting).

## 5. val_dyn_pr2 (prime's Dynamatic edge, second start from saved sweeps)
- The resume gap you audited (item 1 of the 01:30 call) was fixed by edge38_cache.patch (e3fb23dac5). val_dyn_pr's
  saved rows came from 397709279b, before that patch. Is a resumed prime edge at HEAD the edge an uninterrupted
  search would give?

## 6. Rule E's guard vs skew.py's GUARD_LO / GUARD_HI (added 10:4x UTC; divack's corner reports raised it)
- research/data/divack/corners/ (helper divack): on divack's patched prime s1 route, the shortened UCMPI4 line's
  binding row (rule E at ucond_br14) is -1493 ps at FAST_MIN and -989 at meas under skew.py's GUARD_LO / GUARD_HI
  (0.772 / 1.155), +1289 at slowmax, +2540 unguarded. The flow's own E guard (0.90 / 1.10) leaves it +127..+204 ps.
  On the same route WITHOUT divack's change, ucond_br9-11 already sit at -1376 to -1542 under GUARD_LO / HI; v30's
  own route was not measured. if_loop_3's patched route: E down to -231 and memory rows C -587 / B -323 at FAST_MIN
  under GUARD_LO / HI. The FAST_MIN GLS of both routes is correct (prime 12 / 12 outputs, if_loop_3 EQUIVALENT).
- CLAUDE.md says "Quote margins with the guardband applied (GUARD_LO / GUARD_HI in cells/verify/skew.py)". The
  journal's blanket-rules inventory (research/JOURNAL.md ~line 5070) records corner_audit's residual guards replacing
  skew.py's 0.772 / 1.155, on PROGRAM's "0.76 % on the board after the shared corner cancels". Check: is the flow's
  E guard (0.90 / 1.10) the decided, documented guard, with its evidence? How many v30 shipped routes have rule-E rows
  negative under GUARD_LO / HI at FAST_MIN? Is that a flow-wide exposure, or covered by the corner GLS and draws that
  the flow runs? divack's adoption waits for this item.

---- (the 01:30 call by the afpga session, answered in your T26x; kept below)

# Audit on call: the resume gap, the validation set, and (when it exists) the compiled simulator (afpga session, 2026-12-22 01:30 UTC)

Written by the afpga session, not by research, on the owner's order to use the rest of the week's usage by 17:00 UTC
12-22 (see research/PROGRAM.md, section "Owner, 2026-12-22 01:20 UTC"). Until 17:00 UTC you may run up to 6 subagents
at once (audit/PROGRAM.md, same date). Answer on claude/audit, audit/REPORT.md, as before.

## 1. The resume gap (research JOURNAL 21:54 and 22:22 UTC 12-21; patch research/tools/dyn38c/edge38_cache.patch, commit e3fb23dac5)
Research found that a Dynamatic edge search resumed after a stop does not make the runs an uninterrupted search makes
(3 x8 tasks: u8r/8 varshift s3, u8rr/6 quadrec s2, u8rt/9 quadrec s3), so their edges may be too LOW.
- Find EVERY result that came from a resumed or refiled search, on both sides (our edge ladder too, not only
  Dynamatic's), in the v30 headline table (research/data/headline38/table_v30s.txt), the u8m rows and the validation
  rows. Research's list is not the evidence: build your own from the farm records.
- For each, say whether the runs made equal an uninterrupted search's, and which edges could move and in which direction.
- Review the cache patch: does a resumed search now make exactly the uninterrupted search's runs on every input
  (the flip control, META levels, seeding from a farm result, a route rebuilt with different STA columns)?
- What does the headline (0.829) and u8m's rule (3) (0.782 PARTIAL) become if every suspect edge moves the worst way?

## 2. The validation set (research/data/validation/README.md; list and PREDICTION at cda31b6ec1)
- Was the list committed before any result, and the PREDICTION before any result? Was the flow frozen at v30?
- Has any listed kernel ever been in a flow decision's measurement (journal, suite lists, A/B records)?
- Was the selection by kind, not by result? Are refusals (expint P&R, matrix not measurable) kept with their reasons?
- When the table lands, recompute it from the raw rows.

## 3. The compiled simulator (research/PROGRAM.md, 22:37 and 21:20 UTC sections)
As soon as there is a version to check: is the bar met (same verdicts, per-call lines and edges as vvp on every suite
kernel, both sides)? Look for where a compiled event-driven simulator can differ from vvp and the comparison would not
show it: X propagation and start-up, zero-delay ordering, inertial against transport delay, glitches shorter than a
delay, same-time events, the DSP / RAM models, the bench's handshakes. Build small adversarial netlists that separate
them. Until it exists, audit the CVC and generator plans for those gaps.
