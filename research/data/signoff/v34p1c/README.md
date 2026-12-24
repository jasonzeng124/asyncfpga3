# v341c: the v34.1c safety parts (helper report)

Helper v341c, cluster-research-34200543-1, 2026-12-24. Both patches apply on origin/claude/research 203da2033c2 (HEAD at the
start), singly or together, in either order (checked with `git apply --cached` on a 203da2033c2 index). Nothing is landed.
Times come from `date -u`. Every prediction is in PREDICTION.txt, stamped before its result. nextpnr for each routed number:
the census and NEG routes are rcache routes, npnr_a18 8eb763d9512916cd; the part 2 routes are local rebuilds, npnr_a21
e5015ac1c00ecc25 (toolchain.sh rc=0 for both binaries at the start).

- patches/part1_rule_w.patch. Files: cells/verify/tighten.py (rule W), research/tools/corner_audit.py (W sized, gap kind
  W-unmeasured gates), cells/verify/test_rule_w.py (new). It moves the **rule code** only: rule_code.sh on 203da2033c2 +
  both patches gives cc78d91194c6. RULE_PATHS has no part 2 file.
- patches/part2_ctl_static_all1.patch. Files: research/tools/ctl/route_ctl.sh, research/tools/suite/suite_one.sh,
  research/tools/ctl/test_route_ctl.sh, research/tools/suite/test_suite_ctl.sh. It moves the **flow code** only:
  v34_flow_code gives 7a763e823e49. No part 1 file is under V34_FLOW_PATHS.

## Part 1: rule W, a sign-off row for the mux acknowledge race (formal A121 Q2)

**What it is.** Section W of cells/verify/tighten.py, the rule that owns acknowledge timing. There is one row per mux and
per ordered pair of inputs j != k, for both bd_mux (uxa/uya) and bdc_muxnN (ua<k>, with the ctl pin from
muxn_decode_sites):

    t_rise(j,k) = [D -> join k's ctl_req pin] + [ctl pin -> join k] + [join k -> D] + arc_later(D -> ack_j's z pin)
    margin      = t_rise - late(D)[ack_j's z pin] - (ack_j O6 -> I2 pin + I2 pin -> O6) - req_guard

- D is the single driver of the z pins.
- Walks: the first and third segments are shortest walks (cross_shortest, Timing.early) that never cross the mux's own
  acknowledge outputs. Without that rule the walk takes join k -> ack_k -> input link -> D, which is not a causal chain.
  The walk aims at join k's ctl_req pin, not at its s pin: the join fires on ctl_req.
- Corners: earliest at MIN arcs and latest at MAX (signoff_audit's twin), guard 0 at the sign-off corners.
- Gating: a row < 0 gates. W is in SIZED_RULES, sized like F, with no knob.
- An untimeable mux prints "-- not audited". That is gap kind W-unmeasured, and it gates. The same holds when no routed
  netlist is found.

**Census.** census/CENSUS_PART1.txt and census_w_{routes,rows,summary}. Static re-judge (rejudge_static.sh, --no-size) of
every rcache route with muxes: **106 routes, 40 kernels** (x2 42, u8 23, p8 21, u4 15, x4 5), **974 muxes** (921 bd_mux, 53
bdc_muxn), **2168 ordered pairs per corner**.

| corner | rows < 0 | min | p5 | median | p95 | max | per-route minimum (n 106) |
|---|---|---|---|---|---|---|---|
| SLOW | **0** | +4143 | +5248 | +7138 | +9826 | +14672 | +4143 .. +8034 (median +5250) |
| FAST | **0** | +1848 | +2337 | +3182 | +4446 | +6612 | +1848 .. +3652 (median +2371) |

- The worst row at both corners is ns_search s2 x2 umux9.ack1.vs0.
- The prediction of 0 rows < 0 held. The per-route minima came out above the predicted SLOW 1-5 ns / FAST 0.7-3 ns.
- One mux could not be timed: iterative_sqrt s2 u8 umux3, a 17-input bdc_muxn whose select decode muxn_decode_sites
  cannot read. It becomes a W-unmeasured gate. HEAD already gates that route on the same mux's decode gap ("?", "its
  select decode is not checked").
- Census scope: all census routes are npnr_a18 rcache routes from older flows. Every one is NOT-CLEAN today for other
  rows, which is expected for routes built by an older flow.

**W on refresh routes, npnr_a21** (evidence/w_a21/W_A21.txt). This is the patched signoff_verdict.sh, run with
v34_build.sh's exports exactly as the suite runs it, on the 6 shipped routes rebuilt for part 2:
- **38 W rows per corner, 0 below 0.**
- min **SLOW +4644** (collatz p8 umux2.ack1.vs0) and **FAST +2113** (crcu8 u4 umux0.ack1.vs0).
- All 6 so_slow / so_fast verdicts are identical to the farm's.
- Without those exports, signoff_verdict.sh gates A' umux2 on bit_count x2 and collatz p8. HEAD code without the exports
  does the same on bit_count. That is a property of the environment, not of the patch.

**Other rows are unchanged** (census/HEADCMP.txt). HEAD code (4d110da4e checkout, rule code 9e84d69e6af3, code_dirty=0) was
compared with the patched code on fir s1 x2, fold64 s2 x4 and iterative_sqrt s2 u8:
- gating.tsv without W rows: identical (12, 62 and 25 rows).
- report rows without W rows: identical (109, 416 and 557 per corner).
- Gaps: identical, except iterative_sqrt's W-unmeasured gate above (gating 25 -> 27).

**NEG (route edit).** evidence/neg1. fir s1, with umux0.uxa.u's feedback wire O6->A4 raised by 20000 ps at every corner:
- umux0.ack0.vs1 goes from +6638 to **-13362 SLOW** and from +3143 to **-16857 FAST** (predicted -13.4 / -16.9 ns).
- It gates once per corner (W:2). The other three W rows are unchanged.
- Q, the C-element return gate on the same cell, gates too. So this edit does not show that W is the only check that
  catches it. test_rule_w.py isolates W.

**W is sized.** evidence/neg1s. The same edited route with the sizing rule on (tests/rejudge_rule_size.sh, a copy without
--no-size):
- The W row lists "depends on: ULINK_N12__0, ULINK_N8__4_UACK, UMUX0".
- The sizer pads the select link's line ULINK_N12__0 3->62 at SLOW and 3->180 at FAST, with "PAD ... for W ...;
  trimmed by verify".

**Constructed test.** cells/verify/test_rule_w.py; runs in evidence/part1_test. Expected values are sums of arcs written
out in the file. The graph has two traps that are shorter than the real chain: the backward ack path, and the select
latch's s path to the join.
- Healthy pairs: +2998 / +2948.
- ack0's feedback set to 5000 ps: -1862, below 0.
- mux_ack_sites reads permuted pins. A bad feedback pin is reported, not guessed.
- NEG modes noavoid, selpin and noloop: each FAILs (rc 1).
- At HEAD it FAILs (AttributeError: no audit_mux_ack).

**Unit tests.** evidence/unit. run_unit (land341b's list), with test files from one tree:
- HEAD code (4d110da4e): 45 blocks.
- 203da2033c2 + both patches: the same 45 blocks have **identical exit codes (45/45 by name)**, plus test_rule_w.py exit 0.
- At HEAD, "a115 q1 floorleads NEG" exits 0, as it does in the landed reference unit_v341a.txt. That is pre-existing and
  unchanged.

**Fixed after the census.** The W summary line ("N mux(es) ... worst margin X ps") was read by parse_logs as one more row,
labelled with the mux count. That doubled the worst row in "NEGATIVE at this corner". It now reads "the worst row at X ps".
- No margin and no gating.tsv changed.
- NEG re-run (evidence/neg1/after_fix): the same two W rows, W:2, and the negatives at SLOW go from 13 to 12.
- The census numbers above come from before the fix. The fix does not change them.

## Part 2: a must-FAIL control that can fail (route_ctl.sh, flow code)

**Finding first** (from the farm's own files, before any run). The all1 GLS already ran at vertex v1: chains at SLOW_MIN,
everything else at SLOW_MAX. ctl_flip's run there prints the same "narrowest / loops" as draw v1. On crcu8 x2 s1 it still
PASSed 12/12, because the sizer had left that route near 1 element: only 22 elements came off 10 lines, and 19 lines were
already at 1. Moving the GLS to another vertex would not have changed this.

**Change.** At all1, route_ctl.sh also runs research/tools/verdict/signoff_verdict.sh on the all1 routed JSON with the
route's 4-corner xray.sdf. suite_one.sh now passes that SDF as the 8th argument.
- The all1 JSON carries the trimmed INITs, and tighten's false_arcs cuts each dead ripple pin, so every walk sees each
  line at 1 element.
- **(b) is required.** ctl_fail=ok only when the static sign-off at all1 is NOT-CLEAN at a corner.
- Both corners CLEAN gives **BAD(static_CLEAN_at_all1:gls_<verdict>)**, also when the GLS FAILs.
- A NO-CHECK, or no SDF, gives BAD(tool:..).
- (a), the GLS at v1, still runs and is recorded ("verdict at all1"). A run that gives no verdict is BAD(tool:..).

Why (b) and not "(a) or (b)": the static sign-off at both corners decides the suite verdict (PROGRAM 4.3). The vertex GLS
is a diagnostic. A must-FAIL point that only the GLS can fail does not show that the deciding judge can fail. If the GLS
fails at all1 while the static check is CLEAN, the deciding judge missed something the simulation saw. That is BAD.

**Results.** evidence/part2/*. All six routes are local rebuilds of the refresh rows at the pinned code 4d110da4e,
npnr_a21 e5015ac1c00ecc25, each byte-identical to the farm's sdf/fasm. HEAD's controls reproduce the farm's verdicts. The
patched code is 203da2033c2 + part2, and tests/p2run5.sh sets the suite's environment (p2run3/4 are the same script
with fewer overrides).

| route (sdf / fasm) | HEAD ctl (farm = local) | (a) all1 GLS | (b) static at all1: gating SLOW / FAST (worst) | patched ctl | NEG 2 / NEG 3 |
|---|---|---|---|---|---|
| crcu8 x2 s1, row 75 (a7886420 / eb710907) | BAD(PASS_at_all1:PASS_12/12), CONTROL-FAILED | PASS 12/12 | **NOT-CLEAN 12 / 12** (-1164 / -518): A'j ucmpi2, A'j uselect3, E umux0-2 joins, A'm umux0/1, A ucontrol_merge0 | **ok / ok** | PASS / PASS |
| bit_count x2 s1, row 71 (b362d675 / c99617d9) | ok (GLS FAIL 0/14) | FAIL 0/14 | NOT-CLEAN 16 / 17 (-23796 / -10783) | ok / ok, unchanged | PASS / PASS |
| collatz p8 s1, row 5 (8748e88e / 2d270c55) | ok (GLS FAIL 0/17) | FAIL 0/17 | NOT-CLEAN 14 / 14 (-33795 / -15602) | ok / ok, unchanged | PASS / PASS |
| *extension:* crcu8 u4 s1, row 76 (f75cdb54 / c480ca9f) | BAD(PASS_at_all1:PASS_12/12), CONTROL-FAILED | PASS 12/12 | **NOT-CLEAN 11 / 10** (-3128 / -1291) | **ok / ok** | PASS / PASS |
| *extension:* modul64 x2 s2, row 176 (e701caa2 / 3b7f5b13) | BAD(PASS_at_all1:PASS_13/13), CONTROL-FAILED, with 87 elements off 20 lines | PASS 13/13 (its runt monitor: "<150/500/1000 ps 75/125/400 x 2 on 10 of 168 nets", report-only) | **NOT-CLEAN 22 / 24** (-8890 / -4155) | **ok / ok** | PASS / PASS |
| *extension:* collatz64 x2 s1, row 6 (7d772ae9 / 856c215a) | ok (GLS FAIL 0/18) | FAIL 0/18 | NOT-CLEAN 16 / 17 (-23078 / -10138) | ok / ok, unchanged | PASS / PASS |

Over the 6 routes, every farm CONTROL-FAILED of the "PASS at all1" kind (3 of 3) becomes ok, and every farm ok (3 of 3)
stays ok. In all 6 the static check at all1 gates at both corners, with 10 to 24 rows. modul64 is the clearest case for
(b): 87 elements came off, the GLS still passed, and the static check found 22 gating rows.

- NEG 2 makes bench_gate.sh always PASS. ctl_flip must become BAD, and ctl_fail must stay what (b) decided (ok).
- NEG 3 makes signoff_verdict.sh always CLEAN. ctl_fail must become BAD(static_CLEAN_at_all1:..). On bit_count and collatz
  this happens while the GLS FAILs: BAD(static_CLEAN_at_all1:gls_FAIL_0/14), and gls_FAIL_0/17.
- test_suite_ctl.sh, on stubs: the patched tree PASSes all cases and its NEG. With HEAD's suite_one.sh (SUITE_ONE=) it FAILs
  only the new case-a check, which requires route_ctl.sh to be called with the route's xray.sdf. Both outputs are in
  evidence/part2/suite_ctl.
- Cost: route_ctl wall goes from 71-149 s (HEAD, local) to 111-287 s, because the sign-off runs beside the GLS. The
  machine was loaded, so these walls are only indicative.

## Part 3: why the sizer pads if_loop_3 x2 s1's divider rule F through ULINK_N30_UACK (diagnosis only)

Evidence is in evidence/part3: evidence.txt, and PART3.txt, which has the same text with more numbers. The data is
research/data/selline/routed2.tar.xz, if3_ctl: the v34.1b control route, npnr_a21 e5015ac1c00ecc25.

**The mechanism.** Rule F compares the flush of bridge_i.udut.udivsi0.udly with t_reuse = t_exit + t_back
(tighten.py:820-871). t_back = shortest_to(edges, tail, src) walks the raw edge graph and does not track which transition
it follows. The way back from the divider's line tail to its request input runs through its input link n30:
1. the line's fall reaches the tail;
2. the divider's acknowledge to n30 FALLS;
3. that fall goes through n30.uack;
4. n30's sender raises the request again, at src.

n30.uack is a Muller ack-hold line and FASTRISE: its rise passes by the last stage's side tap, and its fall ripples through
every element. The transition there is a fall. Timing.fall_edges drops the rise-only taps, but rule F does not use it, so
t_back takes the tap. The line's ~505 ps per element (lines_slow: 1293 elements, D 653325 ps) barely reaches t_back.

**The sizer's numbers match this.**
- r2: F was -2481 SLOW / -2238 FAST with N30 at 1 element, and the rounds merged to 26.
- r3 at 26: F -1072 SLOW / -1433 FAST, "depends on: N30_UACK" only. The divider's own line is on both sides of F, so it is
  never a pad candidate.
- The in-route pad bought about **1.1 ps per element** (FAST 26->123: -1433 -> -1326; 1268->1281: -198 -> -183). FAST ran
  to 1293 and was still short (-171).
- Nothing stopped it. CA_PAD_STALL_PS=10 did not, because each step bought ~100 ps. pad_target's slope floor of 1.0
  nominal element hides how little each element bought.
- The max-merge then gave 1293.
- Final judge: F +7513 SLOW / +4383 FAST, "depends on: N30_UACK(-10070)". That is about 7.8 ps per element of 505,
  roughly 1.5% of the delay added.
- The shrink pass makes the mirror error. "1293 -> 1279 bound by F (434 ps left)" charges the full ~505 ps per element on
  the way down.

**Is 1293 what the rule should want?** No. A polarity-aware t_back (fall_edges on the acknowledge's fall segment) would
credit each element its ~505 ps. 26 elements (~13 ns) would then already exceed the -1072 ps shortfall. That figure is
arithmetic only: the route is not kept, and another return path may be shorter. The 653 ns sits on n30's acknowledge fall,
which is on the divider's token cycle, but its cost in the kernel window was not measured (the farm's if_loop_3 row 87,
v34w1s_l task 27, was still RUNNING at 04:00Z).

**Suggested fixes, not written.** Either:
- make F's t_back a polarity-tracking walk, or
- as a smaller step, have the sizer refuse a pad whose observed credit is below a stated fraction of its nominal delay.

Both touch memo-key files (tighten.py, signoff_size.py). [ERRATUM 2026-12-24, helper polf: backwards. A polarity-aware walk restricts the paths, so its t_back can only RISE (more credit): it can turn fails into passes, the fail-open direction; hence formal (Q-POLF).] Was: "A polarity-aware F can only remove credit, so it can turn passes
into fails. It needs its own census before it gates.

## What this does NOT show

- **W across the refresh.** The 106-route census is npnr_a18. Only 6 a21 routes were judged (38 rows per corner).
- **W against silicon.** The row bounds z_ack's next rise by the select (ctl) path alone. That is a lower bound: join k
  also waits for its data request. The walk is polarity-blind, like rule E's. Nothing board-side or board-fidelity
  reproduces A121.
- **W's sizing on a real violation.** It was shown on the edited route only. Whether padding the select line is the best
  fix in practice is untested.
- **Part 2 across the refresh.** It was shown on 6 routes, all with a static check that gated at all1. A route CLEAN at
  all1 (its lines longer than any static rule needs) would now be CONTROL-FAILED where HEAD said ok, if its GLS failed.
  How often that happens is not measured: most refresh routes are not kept, and rcache routes are NOT-CLEAN at ship, so
  they cannot tell. modul64 s1 and s3 (the other farm CONTROL-FAILEDs) were not rebuilt.
- **Part 3.** No walk was re-run, and the polarity-aware number is arithmetic.

## Landing (what main must do)

1. Land after the v34 refresh has finished. Both patches move pinned codes, and the refresh's v34_check pins rule
   9e84d69e6af3 and flow 4d7c9b50b038.
2. Apply on the research stack: `git apply patches/part1_rule_w.patch patches/part2_ctl_static_all1.patch`. Then re-pin
   with research/data/v34/pin_codes.sh. Expect rule_code cc78d91194c6 and flow_code 7a763e823e49 if the stack is still
   203da2033c2; recompute them if it is not. Re-run checks/v34check_neg.sh.
3. Run run_unit. Expect HEAD's 45 blocks unchanged, plus `verify test_rule_w.py` exit 0.
4. Run test_suite_ctl.sh (stubs).
5. For part 2, run research/tools/ctl/test_route_ctl.sh on one real route. Use the argument order in its header, the
   8th argument being the route's xray.sdf; tests/p2run5.sh shows the environment.
6. Commit message, in the house style. Say what was measured: the W census (0/2168 rows < 0 per corner on 106 a18 routes),
   the NEG, W on the 6 a21 routes, and the six part 2 routes. Say what it does not show: the list above.
7. Part 3 needs a decision: patch rule F (polarity), or add a sizer refusal. Either one needs its own census first.
