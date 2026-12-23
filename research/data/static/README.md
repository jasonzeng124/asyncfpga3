# Static timing on both sides (owner 2026-12-22 22:38 UTC): the holes, the matched margin, the re-based table

Helper sta, 2026-12-22 22:43 - 2026-12-23. Tree: origin/claude/research 38514ef3ff. Dynamatic routes: the image's
nextpnr 6e5d224472232d5d (build38.sh's toolchain.sh passed on every rebuild); our routes: as recorded (npnr_a18
8eb763d9512916cd). Nothing here is a board result.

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
  ALL 546 rows, by construction: the fill only ADDS arcs, launch points and setup checks to cells that had none (no
  existing arc changes; unsorted pins stayed 0 on every re-timed route), so no period can fall: a row not below before
  cannot be below after, and the 11 that were are all re-timed -> 0 of 546 below after. (150 recorded routes, older
  flows' dyn.tsv / dyn_v20 / ..., are not in dyn_routes.tsv and are not re-timed; this argument covers them.)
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
  requests_NOT_FILED/dynsta_a18.sh + dynsta_a18_u8.sh: every table route on npnr_a18, two arms.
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
