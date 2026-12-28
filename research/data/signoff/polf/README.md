# polf: rule F's back walk by polarity (helper polf, 2026-12-24). Report

**Status: a patch; nothing is landed.** Landing needs two more things: the C++ port of the same walk (npnr), and a
formal review of ARGUMENT.md. See section 8.

**In short:**
- Rule F's t_back now follows each transition's polarity: through LUT unateness from the routed INITs, and through the
  one-sided taps of the delay lines. A fall through a FASTRISE ack line is charged the whole chain.
- **Census.** On 128 rcache routes, 14-15 % of F rows get more t_back (median +412 ps SLOW, max +3850). None gets less,
  and no verdict changes on final routes.
- **if_loop_3, two seeds, routed on m11 2dc4edc13efbf58f.** The arm keeps N30_UACK at 26 / 18, where the control pads it
  to 1293 / 1112.
  - Both arms are PASS CLEAN, with identical so_slow / so_fast, and GLS PASS 10/10 at both vertices.
  - Delay-line LUTs drop by 1266 / 1094 (-53 % / -52 %).
  - Kernel time changes by -0.04 % / -1.3 %: no speed gain beyond scatter.
- **P3** (a FASTRISE line is filled before its input falls) is a premise no rule checks. It held on every measured line,
  min +1038 ps SLOW / +474 ps FAST. Rule F' would make it a gate.

## 1. What changed

`patches/polf_rule_f_polarity.patch` touches cells/verify/tighten.py only (md5 b4472d828d34004f223f5e86bc60f8b9).

- **`arc_unateness()`** reads each LUT's INIT from the routed JSON next to the SDF, through X_ORIG_PORT_A<k>. This is
  the same decode false_arcs() uses.
  - It returns {(input pin, output pin): +1 or -1}.
  - A binate input gets no entry. Neither does a pin with no single logical port, or a cell with no INIT.
- **`shortest_to_pol()`** is a Dijkstra over (pin, rise/fall) states:
  - A wire keeps the polarity.
  - A LUT arc maps the polarity by unateness. Where unateness is unknown, both polarities are kept.
  - A FASTFALL side tap is relaxed only on a fall. A FASTRISE side tap (a Muller link's `.uack`) is relaxed only on a
    rise.
  - A delay element on its chain-forced polarity is charged the min of its live input arcs.
  - Every arc goes through arc_later, so the sign-off twin applies its corner MIN.
- **audit_fastfall** now computes `t_back = shortest_to_pol(tail FALL -> src RISE)`. HEAD computed
  `shortest_to(tail, src)`.
- **Rule code** moves from 9e84d69e6af3 to 7a46d7590e7f.
- **Applies cleanly** (`git apply --check`) at origin/claude/research a18a32239e0 (the head at 11:08Z), at f2f5e67979c, and
  at a88da481e98. RULE_PATHS did not change between a88da481e98 and a18a32239e0, so the patched rule code is
  7a46d7590e7f at all three.
- **C++ port spec:** `patches/polf_spec_cxx.patch` (md5 34889e2f5a709fad24e5f8c7add1db66) changes
  research/data/speed/rulec/SPEC.md: §20.5 step 5, §10.12, and the F row of the table.

The argument is in ARGUMENT.md, and the question for formal in FORMAL_ASK.md.

## 2. Tests

`tests/test_rule_f_polarity.py` has 9 cases. Every expected value is a sum of arcs written in the test, not a value
copied from a run.
- On the patched tree: **PASS** (tests/out/patched.txt).
- On HEAD: exit 1, `no attribute shortest_to_pol` (tests/out/head.txt).

Each of the 5 NEGs exits 1 and fails exactly the cases it targets (tests/out/neg_*.txt):

| NEG | what it breaks | cases failed |
|---|---|---|
| blind | polarity-blind walk | 1, 4, 6, 7, 9 |
| notap | a one-sided tap is refused on both polarities | 2, 3, 5 |
| nobinate | a binate pin is read as + (reads 5050 against 370) | 3 |
| nomin | the forced element is charged its chain arc | 6 |
| notwin | arcs are not read through arc_later | 7 |

**run_unit** (evidence/unit/): HEAD 43/45, patched 43/45, with identical exit codes by name. The 2 BAD blocks are
already BAD at HEAD:
- a115 q1 floorleads NEG, exit 0;
- test_suite_ctl.sh, "collatz ... no handshake fixture".

**pytest** of test_fastfall_audit.py and test_rule_h_hold.py: 16 passed, both trees.

The test lives outside cells/verify on purpose. RULE_PATHS includes all of cells/verify, so a file there would change the
rule code. Commit it at research/data/signoff/polf/tests/.

## 3. Census (static re-judge, guard 0, sign-off twin)

Tool: tools/fdiag.py. Data: census/f_rows_rcache.tsv and census/F_summary_rcache.txt.

The census covers 128 rcache final routes (npnr_a18 8eb763d9512916cd), of forms x2 42, u8 23, p8 21, u4 15, x4 5, and
22 unknown. The HEAD column reproduces the sizer's own sign-off F rows on the if_loop_3 r1 route, 15 of 15, to the ps.

| corner | F rows | t_back raised | median / p90 / max raise | lowered | verdict changes |
|---|---|---|---|---|---|
| SLOW | 2394 on 128 routes | 337 (14 %) on 111 routes | +412 / +2239 / +3850 ps | 0 | 0 |
| FAST | 2142 on 119 routes | 311 (15 %) on 104 routes | +194 / +1004 / +1631 ps | 0 | 0 |

- 9 old SDFs carry no FAST corner, so they have no FAST rows.
- **Verdict changes are 0 by construction.** These are final routes, so every row is already >= 0 at HEAD. The smallest
  HEAD margin of any changed row is +2379 ps. A verdict can change only during sizing, which is what the routed A/B
  tests (section 4).
- **Which tap HEAD crossed, among the changed SLOW rows:**
  - FF, 242 rows: a FASTFALL request line crossed on its rise. Mostly RAM-port uco rows reaching usetup.
  - FR, 71 rows: a FASTRISE ack line crossed on its fall. This is the n30 kind.
  - other, 24 rows: bd_mux loops where the blind walk arrives at src on a fall.
- **4 local refresh routes** (m11 / a21: bit_count p8 s1, lfsrfind x2 s1, test_memory_12 x2 s1, and test_memory_18
  t2p): 8 of 38 rows change per corner, and none is < 0 at HEAD. See census/f_rows_refresh.tsv.
- **NEG route edits** on the if_loop_3 r1 route (evidence/neg_route/):
  - ripple: +20 ns on one udivsi0 chain wire. The patched rule still FAILS: -14842 SLOW / -17376 FAST (HEAD -14843 /
    -17391).
  - init: the two LUT INITs on the uco row's path are flipped. Patched t_back returns to exactly HEAD's value (5817 SLOW
    / 2869 FAST), so the walk follows the netlist's INIT.

**P3** is the premise that a FASTRISE line is filled before its input falls. No rule checks it today. It was measured
with tools/frdiag.py, as rule F's mirror (census/P3_summary_rcache.txt, census/p3_rows_rcache.tsv):

| corner | FASTRISE lines | measured | min margin | below 0 | no path back |
|---|---|---|---|---|---|
| SLOW | 915 on 128 routes | 834 | +1038 ps | 0 | 81 |
| FAST | 839 on 119 routes | 759 | +474 ps | 0 | 80 |

- On the refresh routes the min margin is +2050 SLOW / +886 FAST.
- **The "no path back" lines** are entry links fed by the clocked bridge (6 of 6 sampled). Their tail reaches only 33-60
  pins with no walk limit (tools/nachk/).
- **No rule F walk can cross such a line** (cycle argument, ARGUMENT.md 4(e)). So every line where the patch relies on
  P3 has P3 measured.

## 4. Routed proof: if_loop_3 x2 s1 (tasks_v34 row 87), control vs arm

**Setup.**
- Both arms ran v34_build.sh on private trees, with a fake SHARED so their state does not collide with the farm's row 87.
- **Control:** tree a88da481e98, HEAD rule 9e84d69e6af3.
- **Arm:** tree a88da481e98 plus the patch, rule 7a46d7590e7f. Its rule code is re-pinned locally in research/data/v34/v34_code.sh (commit 223fe157c42, never pushed).
- **Shared:** flow f2f2d732fa0d; npnr m11, nextpnr sha256 **2dc4edc13efbf58f** (toolchain.sh ok, routed/*/toolchain.txt); seed 1; one route per arm. This is a sample, not a distribution.
- **Both arms used the PYTHON sizer, for different reasons** (sizer=rulec:0/5; routed/*/inproc_failed_by_round.txt):
  - Control: the C++ round refused every round with "not supported: ack-cut site ... udivsi0.uhold$LUT5" (divack4, not ported).
  - Arm: the C++ round refused every round with "cells/verify/tighten.py differs from research c2d4f478bc3 (v34.1b)'s". As the brief expected, it refuses a changed rule tree and falls back to size_step.sh / signoff_size.py.

**The two arms are one run until round 3.**
- Round 1 and round 2 produced identical sizes (sizes.vh equal). So round 3 started from the same route, xray.sdf 9280cd8c, in both arms.
- On that route, F udivsi0.udly (N30_UACK = 26) reads:
  - HEAD: **-1072 SLOW / -1433 FAST**. HEAD's walk crosses ulink_n30.uack by the rise-only tap of g[25] (evidence/if3_r3/).
  - Patched: **+4438 / +1029**.
- At round 3 the control padded N30_UACK from 26 to **1293**. The arm kept **26**.
- The only other size difference at the end is ULINK_N23_FOLINK: 6 in the control, 7 in the arm.
- **The sizer's own lines on the r3 route** (evidence/if3_s1_r3_sizer/):
  - Control, FAST: "26 -> 1293 PAD 26->123 for F udivsi0.udly (-1433 ps); PAD 123->212 ...". Each padded element bought
    about 1 ps of credit. HEAD's walk keeps crossing the line by its last tap.
  - Arm: "26 -> 21 bound by F udivsi0.udly (12 ps left)" FAST, and "26 -> 17 (178 ps left)" SLOW.
  - So the patched rule credits about 200 ps per element at FAST and about 470 ps at SLOW. That matches one element's
    real delay (FAST ~210 ps, SLOW ~505 ps). The arm's 26 sits 5 elements above its own F floor.

| | control (HEAD rule) | arm (patched rule) |
|---|---|---|
| status / clean | PASS / CLEAN | PASS / CLEAN |
| so_slow / so_fast | CLEAN(a9/-1933) / CLEAN(a8/-877) | the same |
| ULINK_N30_UACK (r1 -> r5) | 2, 1, 26, **1293**, 1293 | 2, 1, 26, **26**, 26 |
| UDIVSI0 / UMUX3 | 682 / 159 | 682 / 159 |
| F udivsi0.udly, final route, own rule | +7513 SLOW / +4383 FAST | +4438 SLOW / +1029 FAST |
| the same row under the other rule | patched +13023 / +6845 | HEAD -1072 / -1433 (HEAD would gate it) |
| kwin_smax_ps (SLOW_MAX GLS) | 114499740 | 114453000 (**-0.04 %**) |
| kwin_meas_ps (measured band GLS) | 57468797 | 57425261 (**-0.08 %**) |
| k_dline_lut / k_lut / k_slices | 2397 / 6702 / 1477 | **1131 / 5436 / 1164** (-1266 / -1266 / -313) |
| GLS vs the C, SLOW_MAX / meas | PASS 10/10 / PASS 10/10 | PASS 10/10 / PASS 10/10 |
| ANNOTATE_DONE, SDF warn/err (both vertices) | DONE, 0 | DONE, 0 |
| fasm_equiv / ffmux | EQUIVALENT / clean | EQUIVALENT / clean |
| sdf / fasm | 0f58f9f2 / 89ca26b0 | 05fb6f45 / 029ff299 |
| sizer seconds (5 rounds) / wall_s | 5794 / 9464 | 5200 / 8451 |
| P3 on the final route, n30.uack | +5610 SLOW / +3014 FAST (1293 elements) | +6858 / +3544 (26 elements) |

How the table was produced:
- **ANNOTATE_DONE.** v34_build.sh's kernel-window GLS (gensim) does not run the annotation gate, and it deletes its work
  directories. So both vertices were re-run on the judged bits with GATE_ANNOTATE=1 (tools/kwgate.sh: block (c) of
  v34_build.sh plus that one variable). The re-runs reproduced kwin to the ps in both arms, and annot_gate.py printed
  ANNOTATE_DONE with 0 SDF warnings or errors (routed/*/annotate_*.log).
- **Static rows.** F and P3 on the final routes come from fdiag.py / frdiag.py on each arm's corner-audit route
  (routed/*/F_final_*.tsv, routed/*/P3_final_*.tsv).

**Reading.**
- On this kernel, the patch's benefit is area: -1266 delay LUTs (-53 % of the kernel's delay-line LUTs, -21 % of
  kernel slices) and a shorter sizer run. Kernel time is not improved.
- The 1267 extra elements on n30's acknowledge fall cost 0.04 % of kernel time. They are not on the critical cycle.
- Both arms' kwin, about 2.2x that of seeds 3 and 4 on the farm, comes from UMUX3 = 159. That size is set at round 2,
  "886 -> 159 bound by A'm bridge_i.udut.umux3 (7 ps left)". This is rule A'm, not rule F, and it is identical in both
  arms: a separate lead.

## 5. The second routed pair: if_loop_3 x2 s3 (tasks_v34 row 174)

**Why s3, and not another kernel.** The census found no other kernel where the patch could change sizing:
- no changed F row is within +2379 ps of failing on a final route;
- the farm's refresh pads no other acknowledge line beyond about 10 elements;
- only if_loop_3 pads its acknowledge line: the farm's s3 row has N30_UACK 1102.

Both if_loop_3 arms fall back to the Python sizer, so the pair is like for like. Another kernel's control would run the
C++ round while its arm ran Python. The pair was stamped in PREDICTION.txt section 4 before launch.

**Setup.** As for s1: m11 **2dc4edc13efbf58f**, flow f2f2d732fa0d, seed 3, one route per arm.
- Control: rule 9e84d69e6af3, C++ round refused as "ack-cut site".
- Arm: rule 7a46d7590e7f, C++ round refused as "tighten.py differs".
- Rounds 1 and 2 were identical in both arms.
- At round 3 the control padded N30_UACK from 18 to **1112**: "PAD 18->199 for F udivsi0.udly (-1526 ps); PAD
  199->351 (-1282 ps) ...". The arm kept **18**: "18 -> 12 bound by F (508 ps left)" FAST
  (evidence/if3_s3_r3/).
- That is the only size difference at the end.
- **The control is byte-equal to the farm's a21 row** v34w1s_l/107: sdf 5e48b13b, fasm ee1bbda3, the same kwin. So
  m11 with the Python fallback reproduces a21 with Python on this row.

| | control (HEAD rule) | arm (patched rule) |
|---|---|---|
| status / clean | PASS / CLEAN | PASS / CLEAN |
| so_slow / so_fast | CLEAN(a6/-1865) / CLEAN(a7/-855) | the same |
| ULINK_N30_UACK (r1 -> r4) | 2, 1, 18, **1112** | 2, 1, 18, **18** |
| UDIVSI0 / UMUX3 | 719 / 7 | 719 / 7 |
| F udivsi0.udly, final route, own rule | +7314 SLOW / +2389 FAST | +3667 SLOW / +1089 FAST |
| the same row under the other rule | patched +9384 / +3298 | HEAD -2014 / -1526 |
| kwin_smax_ps | 51627015 | 50952633 (**-1.31 %**) |
| kwin_meas_ps | 26427974 | 26053135 (**-1.42 %**) |
| k_dline_lut / k_lut / k_slices | 2110 / 6413 / 1392 | **1016 / 5319 / 1168** (-1094 / -1094 / -224) |
| GLS vs the C, SLOW_MAX / meas | PASS 10/10 / PASS 10/10 | PASS 10/10 / PASS 10/10 |
| ANNOTATE_DONE, SDF warn/err (both vertices, kwgate re-run, kwin reproduced) | DONE, 0 | DONE, 0 |
| fasm_equiv / ffmux | EQUIVALENT / clean | EQUIVALENT / clean |
| sdf / fasm | 5e48b13b / ee1bbda3 | ae6b785e / 4f209cd1 |
| P3 on the final route: n30.uack / min over all lines | +5507 / +2866 FAST; min +2369 SLOW / +1029 FAST | +5755 / +2983 FAST; min +2369 / +1029 |

- **Wall time is not comparable.** The control ran on 2 CPUs and the arm on 3-6, so the sizer seconds (4919 vs 2626) and
  wall_s (13486 vs 7254) are not compared.
- **kwin -1.3 % is one route per arm, below the routing-scatter scale.** It is consistent with the farm's s3 (N30_UACK
  1102, 51.6 ms) vs s4 (N30_UACK 1, 50.3 ms) difference of 2.5 %, but one pair cannot separate it from re-placement
  scatter.

## 6. Prediction vs result (PREDICTION.txt; the section 1-2 numbers are the scored ones)

**Census.**
- Direction: patched >= HEAD on every row. Hit: 0 decreases in 4536 rows.
- Rows changed: predicted 30-70 %. **Missed**: 14 % SLOW / 15 % FAST.
- Size: uco rows predicted +1.5..+4 ns. Hit: +2.4..+3.85 ns.
- Verdict changes: predicted 0-6. Hit with 0, but trivially (these are final routes).

**if_loop_3 s1, section 2.**
- Control N30_UACK, predicted 400-1400 (point 1293). Hit: 1293.
- Control F final, predicted +4..+9 ns SLOW. Hit: +7513.
- Arm N30_UACK, predicted 2-60. Hit: 26.
- UMUX3 within +-50 %. Hit: equal.
- Verdict class, GLS, fasm_equiv, ffmux, ANNOTATE_DONE. Hit.
- Area, predicted about -1200 k_dline_lut. Hit: -1266.
- **kwin, predicted 15-60 % lower. MISSED**: -0.04 %.
  - The 06:18Z addendum, written before any routed result, had already falsified the mechanism from the farm rows of
    s2, s3 and s4. It revised the expectation to |delta| < 5 % unless the arm's UMUX3 drops below 30, which held (UMUX3
    159 in both arms).
  - The addendum's P(UMUX3 < 30) = 0.4 did not happen.
- Decision rule (arm N30 < 10 % of the control's, arm CLEAN, both GLS PASS): met.

**if_loop_3 s3, section 4** (stamped 06:53:59Z, before launch).
- Control: PASS CLEAN; N30_UACK 400-1400, point 1102. Hit: 1112.
- Control kwin 45-60 ms, point 51.6. Hit: 51.63.
- P(control byte-equal to the farm row) = 0.4. It was byte-equal.
- Arm: N30_UACK <= 60, point 26. Hit: 18.
- Arm k_dline_lut lower by 700-1300, point 1050. Hit: -1094.
- Arm kwin within +-5 %, point -2 %. Hit: -1.3 %.
- GLS, fasm_equiv, ffmux, ANNOTATE_DONE. Hit.
- Decision rule met.

## 7. What this does NOT show

- **Not a silicon or board result.** Every number is static analysis or gensim GLS with prjxray delays. Nothing here
  tests premise P4 (no opposite-polarity glitch on a handshake's dependency chain). That is the board-fidelity GLS's
  job (research/PROGRAM.md).
- **Not a speed gain.** On if_loop_3 the gain is area. Kernel time moved -0.04 % / -0.08 % (s1) and -1.3 % / -1.4 %
  (s3), each from one route per arm, which is within routing scatter. No other kernel was routed.
- **No sizing change elsewhere is shown, only predicted.** Across the census, no changed row was close to binding on a
  final route (smallest HEAD margin +2379 ps), so the census predicts no sizing change in other kernels. A refresh
  under the patched rule would show it; the census cannot.
- **Not a distribution.** Two seeds (1 and 3), one route per arm, and each pair shares its routes up to the
  divergence. The kwin differences mean "no change beyond scatter", not a gain.
- **Not the C++ round.** Both arms ran the Python sizer. The C++ port (polf_spec_cxx.patch) is not written, and a C++
  round under this rule has never run.
- **P3 is measured, not gated.** No rule enforces it. The patch relies on it at every FASTRISE line its walk crosses on a
  fall. It held on every measured line: min +1038 SLOW / +474 FAST on 128 routes, and at least +2866 FAST on the
  n30.uack of all four routed arms. A future route could still violate it unseen.
- **Not proven by formal.** FORMAL_ASK.md is the open question.
- **The s1 control was not compared with the a21 farm row 87.** The farm's if_loop_3 s1 row (v34w1s_l task 27) had not
  finished when I last read the cluster branch (06:37Z). The s3 control is byte-equal to the farm's a21 row 174.
- **A small note on git.** I ran one `git fetch` of origin/claude/{cluster,research} in /tmp/bot/repo at about 06:40Z,
  to read the farm's results. It changed only remote-tracking refs: no checkout, branch or working-tree change.

## 8. What main must do to land it

1. **Wait** for the v34 refresh's last filing (rule 9e84d69e6af3 is pinned there). The patch moves the rule code to
   7a46d7590e7f.
2. **Apply** patches/polf_rule_f_polarity.patch.
   - Commit tests/test_rule_f_polarity.py at research/data/signoff/polf/tests/, and ARGUMENT.md, FORMAL_ASK.md and
     this report at research/data/signoff/polf/. The code comment cites research/data/signoff/polf/ARGUMENT.md.
   - Add the test (and its 5 NEGs, each must exit 1) to run_unit.
   - Re-pin V34_RULE_CODE, or the next flow's pin, with pin_codes.sh.
3. **npnr: port the walk** (polf_spec_cxx.patch: §20.5 step 5, §10.12 arc_unateness and shortest_to_pol, the F row).
   PROGRAM 4.5 says a rule change lands in Python and C++ at once. Until the port lands, every C++ round refuses the
   changed tighten.py and falls back to the Python sizer (seen in both arms). That is correct but slow.
4. **Formal:** file Q-POLF (FORMAL_ASK.md) in research/ONCALL/formal.md. The main questions are P3 and the element-arc
   rule under IOPATH semantics.
5. **Recommended, separately: rule F'.** Make P3 a gating row: the same code as F with the polarities swapped
   (tools/frdiag.py is the diagnostic version). On these 128 routes it would gate nothing.
6. **Correction to v34p1c README part 3.** It says "A polarity-aware F can only remove credit, so it can turn passes
   into fails". It is the other way round. The polarity-aware walk removes arcs from the blind graph, so t_back can
   only grow, apart from the forced-element re-pricing (0 cases in the census). It can turn fails into passes. That is
   why the fail-open check (ARGUMENT.md 4) is the thing to review.
