# Static timing on both sides (owner 2026-12-22 22:38 UTC): the holes, the matched margin, the re-based table

Helper sta, 2026-12-22 22:43 - 2026-12-23. Tree: origin/claude/research 38514ef3ff. Dynamatic routes: the image's
nextpnr 6e5d224472232d5d (build38.sh's toolchain.sh passed on every rebuild); our routes: as recorded (npnr_a18
8eb763d9512916cd). Nothing here is a board result.

## AUDIT T270 (ST0-ST26), 2026-12-23 01:20-02:30Z, tree 0d5d53cb3f (worktree; nothing committed by sta)
- ST20 ROUTE-DIFFERS: the patches changed the comparison, not the route (evidence/route_differs.txt: nextpnr's own
  period = the record on all 7 local 6e5d rebuilds). Fixed by checking in an order where the check still means "same
  route": the route check reads an SDF written with XRAY_DSP_REG=0 XRAY_DB_ORDER=0 (the recorded flow's), the patches
  apply after it; every route now records fasm_md5 / npsdf_md5 for later checks by md5.
- ST12 / ST15 bad prjxray-db entries: ONE rule, ORDER (evidence/hold_order.txt; 208 entries, evidence/db_order.tsv),
  XRAY_DB_ORDER=1. Hold on the 5 routes: share_test_2 s3 / s4 / s3-a18 PASS (+2 / +2 / +15 ps), mul_example s1 / s2
  FAIL (-129 / -259, RAMB18 DIADI). Ours: no SLOW number moves; 2 kernel arcs on horner_s2 (FAST_MIN only), 0 on lfsr_s1.
- ST17 / ST18: setup CRPR (dyn_sta.py --crpr, sta_so_crpr) and U = 0.03 P as a separate factor (u_frac,
  sta_so_crpr_u = sta_so_crpr / (1 - u_frac)); evidence/setup_crpr.txt. CRPR on ours: not done (corner_audit is a memo
  key; audit 11-3: ours' shared clock stem median 0 ps).
- ST21: DSP setup at SLOW_MAX only; ST25: DSP arc on a combinational cycle = error (see HOLE 1 below).
- ST24 / ST26: the table marks 'e' on kernels with a registered DSP (the old edge column is no check there; the GLS
  cannot check a registered DSP) and states that the static figure is the sufficient check on DSP routes.
- ST2 / ST9 / ST5 / ST7: requests_NOT_FILED/dynsta_a21.sh (all 247 routes, one a18 arm, hold, a GLS sample at the static
  period with a P/2 negative control); static_table.py --a18 takes Dynamatic ONLY from those routes; mk_static.sh
  builds table37_a21 / table37_a21_signoff / table_val_a21 once dyn_cols_a21.tsv and kwin's ours_kw.tsv exist.
- LOCAL CHECK of requests_NOT_FILED/dynsta_a21.sh (evidence/local_check_dynsta.txt, local_check_hold_*.txt):
  - share_test_2 s1 OK: GLS PASS at P = 8330 and FAIL at P/2; hold PASS (+2 ps);
  - mul_example s2 OK: hold FAIL (-186 ps, 12 RAMB18 DIADI + 1 D);
  - digitdiv s1 OK: GLS PASS at 7900 and FAIL at 3950; hold FAIL (-33 ps on 7 flop D pins: FF -> FF at the fast
    corner, same-clock bound -19 ps).
  Hold failures are therefore not only a RAMB18 matter on a18 routes. One route each: not a rate.
- The interim tables here (table37*.txt, table_val.txt: 6e5d routes, ours bench-inclusive) predate ST21. Their
  sta_meas / sta_rule on share_test_2 s1-s4 and mul_example s1 / s2 take the DSP setup at the window's LOW end
  (dyn_cols_local.tsv col 4; the max-setup figure is col 5, sta_meas_dmax: e.g. share_test_2 s3 8883.5 vs 9269.0).
  So Dynamatic is up to ~4 % too fast on those 2 kernels there. They are superseded by the a18 tables. Do not quote
  them as the headline.
- Found on the way: xray_delay's DSP patch wrote every DSP CLK -> P IOPATH twice (CLK was in the routed pins and
  appended again). The values were identical, so no delay changed, but annot_gate.py (gls38's gate since the switch
  chain) refuses it: the a18 GLS of share_test_2 s1 failed on it. Fixed in patches/dynsta/xray_delay.patch (6e5d s3 SDF:
  only the duplicate lines go, everything else byte-identical). The same gate then refused the DSP SETUPHOLD lines
  ("no-check": the simulators' DSP48E1 model has none, ST24). So a GLS image's SDF is now written with
  XRAY_DSP_REG=iopath (DSP arcs, no DSP checks), and the STA reads a second SDF that must equal it plus exactly the
  DSP checks (research/tools/static/strip_dsp_checks.py; negative control: a 1-byte change fails the cmp). The gate is
  unchanged.

## HOLE 1: Dynamatic's STA had no registered DSP48E1 (dyn_sta_dsp.patch -> research/tools/suite/dyn_sta.py)
- Found: in gls/xray.sdf a registered DSP48E1 has NO IOPATH and NO TIMINGCHECK (nextpnr writes none; xray_delay.py
  times combinational DSPs only), so dyn_sta.py never launched from, captured at, or crossed one. nextpnr's own SDF also
  has no RAMB18 arcs (its "Max frequency" ignores RAM and DSP paths: the nextpnr_ps column is short too).
- Fix: every arc-less DSP48E1 gets prjxray-db timings/DSP_L.sdf's arcs (zynq7, speed grade -1: the xc7z010-1's) by its
  register configuration (routed JSON beside the SDF): clock-to-out, combinational in->out, setup (window banded like the
  IOPATHs; --dsp-setup max for the window's top), and the register-to-register paths inside the cell (A2/B2 -> M/P,
  M -> P). A census of connected cells left with no arc prints on every run (now: PS7_PS7 only; $PACKER_GND LUTs on
  ours). nextpnr's own SDF is untouched (auto mode needs san_routed.json): it still reproduces nextpnr's period
  (share_test_2 s1: 8877.0 ps = 1e6 / 112.65 MHz).
- THE CHECK (hole1_before.tsv: every recorded row; hole1_check.tsv: the re-timed ones; research/tools/static/
  dyn_sta_check.py --cols, from dynsta_cols.sh rows): 546 distinct recorded (route, corner) rows of
  headline38/dyn*.tsv, validation/table/dyn_*.tsv and unroll8's edge.txt. BEFORE: 11 rows with the GLS edge above the
  static period -- mul_example s1, s2 (band), s2 (SLOW_MAX); share_test_2 s1-s4 (both corners); edge / STA 1.005-1.345.
  AFTER (25 routes re-timed so far, 43 recorded rows, all 11 BELOW rows among them): 0 below; edge / STA 0.907-0.988 on
  the 11. Every re-timed route reproduced its recorded sta_ps exactly with --dsp off (the route check).
  WITHDRAWN (audit T270 ST25): "ALL 546 rows, by construction ... no period can fall ... 0 of 546 below after". Wrong
  three ways. (1) A period CAN fall: on xray_delay's patched SDF the DSP setup window was read at its low end, and
  share_test_2 s3 fell 9269.0 -> 8883.5 ps against the fill's figure; DSP setup is now SLOW_MAX only (ST21, no knob)
  and the two agree on all 4 local DSP routes (9269.0, 8469.4, 5823.3, 5994.1). (2) A new arc can close a combinational
  loop, which the STA dropped silently; it is now an ERROR (dyn_sta.py exit 4; negative control flags 2 arcs). (3) 133
  rows of the 19 multiply kernels were never re-timed. What stands: 0 below on the 43 re-timed rows. The table no
  longer leans on the argument: requests_NOT_FILED/dynsta_a21.sh re-times every route it uses (ST9 one arm).
  On the 19 local routes without a registered DSP on the critical path the period is unchanged (digitsum, dot2, memsum
  have DSPs off the critical path).
- Not shown: the new periods of the routes not yet re-timed (the table's '*' rows; requests_NOT_FILED/dynsta_a.sh,
  dynsta_u8.sh cover all 247 table routes -- drop the rows already re-timed locally, rb2_results.txt); STA >= edge is necessary, not
  sufficient; the GLS models a registered DSP with a NOMINAL 1000 ps clock-to-out and no setup (cells/gls/prims.v), so
  it cannot confirm the DSP's own timing either way; clock skew is in the GLS and in neither STA.

## HOLE 2: ours
- Ship >= edge on every row of headline38/ours*.tsv (1652 rows) and validation/table/ours_val.tsv (60): no exception;
  and no SHIP-FAILED / SHIP-META-FAILED in any result.txt on origin/claude/cluster (1108 EDGE, 11 EDGE-AT-FLOOR): the
  shipped rung passed its GLS on every edge task ever run. (By construction: the edge rungs are the ship's lines trimmed.)
- Arcs (hole2_census.txt, research/tools/static/arc_census.py): census on our routes' xray.sdf (test_memory_10,
  fibcall, countnegative, lfsr; horner u8 from rcache's entry):
  every connected primitive has arcs except PS7 (the bench boundary) and $PACKER_GND constant LUTs. Our DSPs are
  combinational and timed, but on horner u8 46710 of their IOPATHs keep nextpnr's flat number in all three columns
  (xray_delay.py "kept"): A -> P / PCOUT 5400 ps on the 9 A_INPUT=CASCADE cells (A tied to constants there), and FALSE
  arcs C / B / OPMODE / ALUMODE / CARRYIN -> ACOUT (B -> ACOUT 3850 ps, B driven by LUTs, ACOUT cascaded on 9 cells).
  Not a hole (nothing is missed); a lead: if the rule walks B -> ACOUT -> ACIN -> P, it over-sizes our multiply lines.
- The rule's primitives: corner_audit / skew / tighten read the same xray.sdf, so every arc above is in the rule.

## THE MARGIN: MARGIN.md (each term, file:line; the matched margin for Dynamatic; what is not matched and why)

## THE TABLE: research/tools/static/mk_static.sh -> table37.txt, table37best.txt, table_val.txt, table37_smax_v25.txt
Figure at 2026-12-22 23:23 UTC ( BENCH-INCLUSIVE ours = lat_ship, until kwin's kernel window lands; Dynamatic re-timed on
the local routes, the rest at P_meas x the median factor):
  the 37 (same input): static, matched margin 0.566; no margin on Dynamatic 0.656; old edge-vs-edge 0.782
  Dynamatic's best form (dyn_u8mbest): 0.593; 0.687; old 0.825
  validation (13 with both sides): 1.276; 1.469; old 1.741
  SLOW_MAX (flow v25's routes, the last with our ship at SLOW_MAX): 0.803; old 0.881 -- the conservative figure
(updated by mk_static.sh as re-timed rows land; see the tables' headers for the counts).

## LANDING dyn_sta_dsp.patch (what changes for the patch's other callers)
- Default --dsp auto fills only when san_routed.json sits beside the SDF (a gls/ directory): nextpnr's own SDF
  (route/dynsil_top.sdf) is never filled, so the "nextpnr SDF" columns keep reproducing nextpnr's Fmax.
- Nothing filled -> stdout byte-identical to the unpatched script (checked 23:25 UTC: binary_search s1 gen_cover build
  at the GLS band with --paths 1, at band 1, at dyn_corner's band; share_test_2 s3 with --dsp off). The census goes to
  stderr (stdout too with --census, which dynsta_cols.sh / dyn_sta_check.py pass).
- On a route WITH a registered DSP48E1 the period and stdout change (that is the fix). Then:
  - research/data/speed/gen/suite/dyn/dg_task.sh byte-compares sta.txt against references made before the patch: on
    DSP routes the route check will fail (rchk sta.txt) although the route is the same. Either its sta() pins
    --dsp off (it is a route-identity check) or the DSP routes' references are re-made.
  - research/tools/dyn38/edge38.sh centres its ladder on STA(b): on DSP routes the grid, the 0.5 x STA negative
    control and the "sta_ps" column move; edges before and after the patch are not the same experiment there.
  - research/tools/dynsil/*, corner/*, ouredge/compare.py also call it on gls/xray.sdf: same caveat.
- prjxray-db: --xray-db (env XRAY_DB, default /root/dev2/lib/xray/prjxray-db/zynq7, falling back to
  ~/dev2/lib/xray/prjxray-db/zynq7); --dsp on/auto stops if a registered DSP's netlist entry is missing.
- RAMB18E1 setups in xray.sdf sit at the window's max (unbanded): slightly conservative for Dynamatic at the GLS band.

## After the 23:16 / 22:47 sections (sta owns the re-based table; plan: TABLE_PLAN.md, kept beside this file)
- cells/gls/fid/xray_delay.py (patch keep/xray_delay_dspreg.patch): registered DSP48E1s get prjxray's arcs in xray.sdf
  itself (clock-to-out, combinational, SETUPHOLD lo:hi:hi), so the GLS (prims.v's TCLK_* specify paths, both builds)
  and dyn_sta.py read the same numbers. XRAY_DSP_REG=0 = the unpatched output (byte-identical, checked). On
  share_test_2 s3 the GLS's DSP clock-to-out moves from a nominal 1000 ps to 197 ps (PREG=1) and 1443 / 1505 ps
  (PREG=0: P / PCOUT through the multiplier) at the GLS band; ANNOTATE_DONE with 0 SDF warnings. dyn_sta on that SDF
  = its own fill (8883.5 / 9269.0 / 17173 ps). cells/gls is a memo key: land it when no AUTO_CKPT flow is in flight.
- dyn_sta.py --signoff slow [--uncertainty PS]: setup sign-off at the slow corner (data, clock-to-out and the launch
  clock path from the PS7 FCLK through the BUFG at SLOW_MAX; the capture clock path at SLOW_MIN; setups at their max;
  no CRPR; U added to every setup). Refuses an SDF without a clock network. dynsta_cols.sh's sta_so_slow column
  (DYNSTA_U_PS, default 0 until the PS7 FCLK value is sourced).
- research/tools/static/area.py: area columns from a routed JSON (whole design and kernel-attributed; delay-line LUTs).
- research/tools/static/forms_table.py: each side's best form per kernel (mk_static.sh -> table_forms.txt, interim).
- dynsta_route.sh: NP_WANT / TC (Dynamatic on npnr_a18), sdf-only gls38 (DYNSTA_FULL_GLS=1 for all of it), area.tsv.
  requests_NOT_FILED/dynsta_a21.sh + dynsta_a18_u8.sh: every table route on npnr_a18, two arms.
- research/tools/static/area.py also writes lut_thru (LUT bels holding a nextpnr pass-through or constant LUT, included
  in lut). Whole-design cross-check on share_test_2 s3: lut - lut_thru = 1016 = synth.log's 978 LUT + 38 INV; FF,
  CARRY4, DSP, RAMB18 and F7/F8 equal its stat.
- research/tools/static/hold_fast.py XRAY_SDF --arcs ARCS_TSV: Dynamatic's hold check at the fast corner (xray_delay.py
  --arcs gives FAST_MAX, which the SDF drops). Bounds same / crpr / nocrpr; with --crpr (research/tools/static/
  clock_crpr.py: the clock net's prjxray RC tree per clock pin, built by xray_delay.py's own code, totals checked
  against the SDF's) the EXACT common-path-removed slack and its verdict. evidence/hold_fast_exact.txt: FAIL on all 4
  routes checked (share_test_2 s3/s4 -88 / -167 ps at flops straddling the clock-region boundary; mul_example s1/s2
  -129 / -259 ps, mostly RAMB18 DIADI with prjxray's 667 ps hold). Both depend on reading prjxray's per-element
  min/max (a range across instances) as variation; AUDIT_ASK Q17. evidence/hold_fast_dyn.txt: the bounds only.
  dynsta_route.sh runs all of it per route (fields hold, hold_exact_ps, hold_same_ps, hold_crpr_ps, hold_nfail_*).
- evidence/ab_a18.tsv (+ ab_a18_routes.txt, ab_lane.sh, ab_lane2.sh): npnr_a18 vs 6e5d on Dynamatic, 2 kernels x
  4 seeds x 2 arms. a18 as is: 0.944 / 0.957 of 6e5d's period at the GLS band (means; ranges cross 1.0).
- build38.sh DYN38_ABC9=1 (keep/build38_abc9.patch): synth_xilinx -abc9; only the value 1 turns it on. evidence/
  abc9_test.txt: one route, OK (NOT a result); requests_NOT_FILED/dyn_abc9.sh is the 4 x 4 sample.

## npnr_a21 (PROGRAM.md 675f4b3f95 section 4.2: the same nextpnr binary as ours' shipped flow), 2026-12-23 02:10-02:22Z
- The request is now requests_NOT_FILED/dynsta_a21.sh: one arm on npnr_a21 (e5015ac1c00ecc25, toolchain.sh with
  BD_NPNR_REQUIRE=a21). Its patches are research/data/static/patches/dynsta/ (9 files, md5 b52ce8af1757; they apply at
  675f4b3f95). Everything else is unchanged from the a18 draft, which is dropped.
- a21 vs a18 on share_test_2 s1 (9 registered DSPs): the same route. fasm is cmp-identical; nextpnr SDF and netlists
  are identical with the task path normalised. No async-specific mechanism fires on Dynamatic's netlist: no RLOC /
  PLACE_WEIGHT attribute, no kernel / delay-line / latch cell name, no sizer. What does act is a18's generic timing
  model and router cost (LUT pin delays, A6 pin choice, crit_weight, delay prediction). See
  evidence/a21_vs_a18_share_test_2_s1.txt.

## THE kernel-only table (PROGRAM 5 item 3; helper table, 2026-12-23)
- FORMS RULE FIX (forms_table.py pick_full; test research/tools/static/test_forms_table.sh): a form is a candidate for
  a kernel only with OK rows on the kernel's FULL seed set on that side (every seed on which any form has an OK row).
  The old rule (each form's mean over its own OK seeds) let v32's x8 rows, which exist only where x8 won per seed at
  build time, compete on a partial mean. The test FAILS on the old tool (lucky: x8 2 seeds picked over x4 4 seeds;
  mixed: x4 3 seeds picked) and passes on the new.
- research/tools/static/mk_kernel_table.sh [OUTDIR]: ONE command, from whatever is on origin/claude/cluster when it
  runs: table_kw.py on kwin_ship (+ kwin_ship_r30 reruns), kwin_ship_x8, kwin_ship_cmp; collect_ours_area.py;
  collect_dyn_routes.py (Dynamatic cycles per route from its own est.txt, area.tsv, failure reason); kernel_table.py
  (the table: SLOW_MAX both sides as the headline, Dynamatic slow sign-off and the measured band beside it, per-kernel
  picks by pick_full, CLEAN / PROVISIONAL / NOT-CLEAN / WAITING / NO-REQUEST / REFUSED / NO-ROUTE rows, geomeans,
  complements, model error, metrics, gaps). Default OUTDIR research/data/static/kernel_table.
- Dynamatic's cycles come per route from its task's est.txt, never by pairing tables: dyn_routes.tsv paired fold64
  s3 / s4's x4 table rows (cycles 139) with an x2 recipe, so dynsta_a21 routed x2 there (est cycles 223).
- dyn_routes_cmp.tsv + requests_NOT_FILED/dynsta_cmp.sh (mkreq_dyncmp.py KERNEL_TABLE_TSV): Dynamatic's complement
  routes (horner, iterative_sqrt, lfsrfind, varshift: 19 routes, each a dyn_routes recipe with only the seed changed).
