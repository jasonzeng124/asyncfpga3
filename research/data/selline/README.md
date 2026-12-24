# selline REPORT, round 2 (keep/README.md; the harness refused REPORT.md beside keep/)

Helper selline, 2026-12-23/24, round 2 (after the 22:3xZ requeue). Times from date -u. Every routed number: nextpnr
npnr_a21, sha256 e5015ac1c00ecc25 (toolchain.sh ok: a18 + a21 patches, toolchain_a21_r2.txt), through the v34 refresh's own
body research/data/v34/v34_build.sh (form x2, seed 1, its tasks_v34.txt rows 4 / 87) in private clones (run1.sh): control =
origin/claude/research 1411481167b (rule code 9e84d69e6af3, flow code 4d7c9b50b038); arm = the same + the patch committed +
the emission pins re-pointed and both codes re-pinned in the private tree only (arm_private.sh). Round-1 record (v1 / v2,
census, round-1 rows, README_round1.md) is kept as it was.

## 1. Step 1: the rebase (patches/selline_v3.patch, then v4)
- v3 = v2 rebased onto 1411481167b (git apply --check OK there; v2 does not apply). One conflict: corner_audit.py
  rule_a_from_link, where v34.1b put ack_cut in the A' / A'm launch loop; v3 skips a launch the leg does not own BEFORE the cut
  is computed. bd_mux.v and emit.py hunks byte-identical to v2 (every other file's hunks too).
- v34.1b's new code searched for one-line-per-mux assumptions (SITES.md, round-2 section): none that matters; ack_cut reads
  sites by parent but never runs at a mux (no uhold there), and would refuse (the conservative side) if it did.
- Rule codes: HEAD 9e84d69e6af3, v3 c0cf706efd71, v4 fd59c327dfeb. Unit tests (every cells/verify/test_*.py, test_ceret_both,
  test_ce_return_lag) and tb_mux (zero-delay, legs 2 / 9, back to back) PASS at HEAD+v4 (tests/RESULTS_v4.txt).
- Identity: rejudge_rule.sh at the v3 AND the v4 code on the collatz v34.1b CONTROL route (one line per mux): signoff_rows
  identical at slow and fast (83 rows each); verdicts, gating, negatives, race, ceret identical (routed2/rejudge/SUMMARY.txt).

## 2. A rule defect of v3, found on the collatz arm's rows, fixed in v4 (conservative side)
collatz umux2.uleg1 came out at 6 elements (A' +340 ps slow, +22 ps fast) where the control's one line is 1 element (A'j
+16650). Cause (dbg2/aj_arm_v3_why.txt, an instrumented copy of corner_audit): rule A'j walks the request from the SELECT's
link, a launch both legs keep, on the whole graph, so the earliest path to the bench capture goes through the OTHER, shorter leg
(uj0 > uleg0 > uzor); A'j then found the capture event reached around leg 1's own tail and kept A'. Every leg that is not its
mux's shortest is hit. v4 = v3 + tighten.leg_request_graph: a leg's request walks in rule_a_joined (early walks, derivations,
sibling credits) run on the graph without the arcs into another leg's anchor (while leg k's token is out every other join holds
0: CELL.md sec. 8, FORMAL_ASK.md Q5). Unit test + NEG in test_mux_legs.py (the uncut walk takes the short leg; a mutant
without the cut fails the test). Static check: v4's rule on the v3 arm route moves exactly one row, umux2.uleg1 A'j applies
(+18932 / +18805 ps), nothing else; on the control route v4 = HEAD (identical rows).

## 3. Routed proof (single seed 1 each; routed2/<route>/ROW.txt, result.txt, rj/, auto/, gls2.txt)
| route | verdict | so_slow / so_fast | kwin_smax_ps (arm/ctl) | kwin_meas_ps | mux lines | k_lut / k_dline_lut | GLS SLOW_MAX / FAST_MIN |
|---|---|---|---|---|---|---|---|
| collatz ctl | PASS CLEAN (rj CLEAN, a:0 b:0 c:0) | CLEAN(a0/88) / CLEAN(a0/17) | 21041415 | 10786792 | 5 / 4 / 1 | 1953 / 129 | PASS 17/17 EQUIV (both) |
| collatz arm v3 | PASS CLEAN | CLEAN(a2/-177) / CLEAN(a2/-51) | 21196304 (1.0074) | 10841319 (1.0051) | 5,3 / 3,3 / 1,6 | 1970 / 141 | PASS 17/17 EQUIV (both) |
| collatz arm v4 | PASS CLEAN | CLEAN(a3/-177) / CLEAN(a2/-51) | 21139317 (1.0047) | 10818847 (1.0030) | 5,3 / 3,3 / 1,1 | 1965 / 136 | PASS 17/17 EQUIV (both) |
| if_loop_3 ctl | sizer final CLEAN at round 5; its own final judge CLEAN at both corners (0 sized rows below slack, 0 other gating rows; F udivsi0.udly +7513 slow / +4383 fast); rj / GLS / kwin NOT FINISHED (stopped 02:37Z for the deadline) | - | - | - | 5 / 3 / 5 / 159 / 3 / 5 / 1 | kernel delay elements 2391 (no k_lut) | - |
| if_loop_3 arm v3 | sizer FINAL NOT CLEAN at round 5 (both corners: 1 sized row, F udivsi0.udly -235 ps slow / -939 ps fast, unfixable; 64 G rows); its own final judge the same (NOT CLEAN at both corners, F -235 / -939, G 64 = S-cut at ulink_n30.lat pair LUTs); rj / GLS / kwin NOT FINISHED (stopped 02:37Z for the deadline) | - | - | - | 6,6 / 3,6 / 5,2 / 5,166 / 3,4 / 3,4 / 1,5 | kernel delay elements 4622 (no k_lut) | - |

if_loop_3 (v34.1b netlists control 6350564e, arm d9cca824; routed2/if3_*/sizer/: each sizer round's audit, sizes, status).
umux3 / udivsi0 / ULINK_N30_UACK elements by sizer round, control: r2 886 / 682 / 1, r3 159 / 682 / 26, r4-r5 159 / 682 /
1293; arm (umux3.uleg1): r2 921 / 747 / 1, r3 166 / 747 / 31, r4-r5 166 / 747 / 3431. In BOTH, umux3's line is held by rule F
at udivsi0.udly, udivsi0 by A'm at umux3 (umux3 has no A'j row, so v4's change does not reach it), and F is padded through
link n30's acknowledge line (each element ~505 ps of line at slow: the control's 1293 = 653 ns, lines.tsv). Control: +1267
elements took F from -1072 to +7513 ps slow (final judge; +4383 fast). Arm: +3400 elements took it from -2605 only to -235 ps
slow (-939 fast), and the sizer calls the rest unfixable (the walk back stops running through the line). Before that padding the arm's
F was -2605 ps against the control's -1072: its flush is not longer (9948 vs 10288 ps) but its reusable time is shorter (7343
vs 9216 ps); why the arm's walk back is 1.9 ns shorter on this one seed (placement, or the legs) is NOT shown. The control closed F;
the arm ends at -235 ps, unfixable, and its 3431-element line adds 64 G rows (S-cut: starts_reaching's pin
limit at ulink_n30). The one operator the arm keeps on A' is umux6.uleg1 (its 'j' row): the v3 defect of sec. 2 (umux6 1|5
against the control's 1), fixed in v4; it does not touch F.
GLS = cells/gls via bench_gate.sh GATE_ANNOTATE=1 (gls2.sh), routed SDF, every collatz route: ANNOTATE_DONE, 0 SDF warnings / errors,
expected values from the C (the suite's exp.txt). Every collatz route also: bits EQUIVALENT (fasm_equiv), ffmux-clean, controls ok
(every line at 1 must FAIL, one flipped word fails its call), both SLOW vertex runs PASS, kernel windows PASS with a whole
window. rowcover (every rule family with a row at a control mux has one at every arm leg): 0 LOST at both corners for collatz
v3 and v4; NEG (the arm's A'm leg rows removed = v1's defect) gives LOST, rc 1. The arms' so_slow (a2-a3/-177) are rule-E rows
(select vs request at umux0.uj0 / umux2.uj0 / umux1.uj1) below 0 in the non-gating variant (a) only, +119..+388 in the gating
(b); the joins are not changed by the patch (a placement draw: the control's E rows are all positive). The arms' bench needed
a 16 ns PS-bench period at SLOW_MAX (2 bench pins miss 12 ns); the kernel window excludes the bench.

## 4. Scored against PREDICTION.txt (stamped 2026-12-23T20:06:27Z; round-2 notes appended, nothing revised)
- collatz (sec. C), v4: kwin 1.0047 IN (0.97-1.07); k_lut +12 IN (+10..+25); legs within +-2 of 5 / 4 / 1: IN (v3: umux2.uleg1
  +5, the defect of sec. 2).
- if_loop_3 (sec. B), v3 arm vs v34.1b control, at the stop (both final judges done; neither route reached rj / GLS / kwin;
  the v4 if_loop_3 arm was stopped at 00:56Z for time):
  - umux3.uleg0 5 (B: 1-10) IN; umux3.uleg1 166 (B: 380-520) MISS, low: the v34.1b control's own line is 159 (round 1's
    441 came from the divider acknowledge path that v34.1b's divack4 / ack_cut changed; the 22:55Z note said sec. B's
    figures were made against a control that no longer exists).
  - other muxes within +-3 of the control's line: umux0 6,6 vs 5; umux1 3,6 vs 3; umux2 5,2 vs 5; umux4 3,4 vs 3; umux5 3,4
    vs 5: IN. umux6 1,5 vs 1: MISS (uleg1 +4 = the v3 defect, sec. 2).
  - "arm: same verdict class": MISS as it stands (arm NOT CLEAN on gating rows F + G in its final judge; control CLEAN in its
    final judge; neither rj-judged).
  - kwin 0.24 (0.18-0.35), P_meas, trip times, k_lut +20..+45: NOT MEASURED (no finished route).

## 5. The A/B request (ab/README.md): part A FILE-READY, part B to be completed by the picks; NOT filed
Arm = the refresh's own lines with v4 committed in each task's checkout (ab/arm.sh), base checked: CTL_RULE_CODE=9e84d69e6af3
= research/data/v34/v34_code.sh's pin AND v34_check rc 0. Part A = the 7 one-form kernels of the 20:10:31Z sample x seeds 1-4
= 28 tasks (ab/research_data_v34sel/requests_NOT_FILED/selab1a_l.sh + _r1); part B = the 9 several-form kernels x seeds 2-5
of the picked form (36 tasks), written by sel_rows.py --part B from picks_at_wave2.tsv (all 100 candidate rows are pinned
already). Arm codes fd59c327dfeb / 51ceeaf175d1. NEGs: arm_neg.sh 4/4 refusals; compare_sel.py 7 mutants; pin_arm.sh's.
Start-test (ab/starttest/, ab/st_req.sh: a fresh clone of the A/B clone's head 4147cad3b24, build/frontend from
cloud/fixtures, own RUNS / OUT / SHARED, CPUs 20-21 shared, 00:00:16Z-01:51:58Z): selab1a_l.sh task 13 = row 39 memsum s1.
arm.txt: base 4147cad3b24 (v34 rule code 9e84d69e6af3 = CTL_RULE_CODE, v34_check rc 0) + selline.patch 19fe6424 (= v4) ->
local commit; task line: rule_code=fd59c327dfeb flow_code=51ceeaf175d1 (the pins), emits a7c457a5 (control row's d3a5a6e8),
nextpnr e5015ac1c00ecc25. Result: PASS CLEAN (rj CLEAN, so_slow CLEAN(a4/-1105,b0) / so_fast CLEAN(a4/-588,b0)), kwin_smax
3944231 ps, kwin_meas 2008593, k_lut 1400 / dline 216, legs 3,3 / 3,6 / 5,6 / 1,1, bits EQUIVALENT, ffmux-clean, selab=1;
wall 1:51:41 (contended), max RSS 1.8 GB. compare_sel.py reads it (INCOMPLETE without the control row, as it must).

## 6. What this does NOT show
- One seed per arm and per kernel: no seed scatter; the A/B (4 seeds, 16 kernels) is what decides landing.
- if_loop_3: no finished route on either side, so no kwin, no GLS, no k_lut for it. The arm shown is v3 (the v4 arm was
  stopped). The arm's NOT CLEAN sits in v34.1b's F-through-an-ack-line padding, which the control has too (26 -> 1293
  elements); whether the arm's 1.9 ns shorter F walk-back is the patch or this seed's placement is NOT shown: the A/B's four
  if_loop_3 seeds decide, and PREDICTION sec. D's "CLEAN fraction" clause will count it.
- Formal A121 answered (origin/claude/formal 0263f058d56, read about 02:08Z): no counterexample. Q1 yes (masked-input glitch
  freedom of the data mux: Lean on bd_mux's INITs, untrusted ternary check on yosys's bdc_muxn N 3/4/5/9/17); Q2 yes under
  rules E and F (untrusted speed-independent search); Q3 yes (Lean drain_any_leg); Q4 confirmed for the shipped flow, but
  leg_launch_filter FAILS OPEN when a mux input is not fed directly by a link (BDC_NO_LINK): formal's fail-closed fix is NOT
  in v4 (a no-op on the shipped flow by emit rule 1, per formal; not checked here). Formal also found a PRE-EXISTING race no
  rule times (another input's acknowledge fall vs z_ack's next rise; one LUT against >= 5 LUTs + a line) that per-input lines
  make tighter (the cheap leg): unmeasured.
- The uzor hop's cost is measured on collatz only (+0.3-0.5 % kwin, inside routing scatter on one seed).
- Q5 (v4's cut, FORMAL_ASK.md) is not answered; v4's premise is the same one-hot property as A121's Q2 / Q4.
- No board run; GLS is the prjxray-SDF iverilog model, not silicon.

## 7. What main must do
1. Land patches/selline_v4.patch (applies at 1411481167b; cells/rtl/bd_mux.v edit: reason = owner 18:48 12-23, routed GLS
   above) only through the A/B; until then nothing of it goes on the branch (memo-key files: tighten.py, skew.py,
   corner_audit.py).
2. Post FORMAL_ASK.md Q5 to formal beside A121.
3. A/B: `git am ab/v34sel_commits.patch` (3 commits adding research/data/v34sel, made at 1411481167b; v34's own codes unchanged
   with it committed: v34_check rc 0, start-tested; re-checked at the 02:13Z head 728b14cd47a: git am OK, v34_check rc 0, the
   arm's pins hold with v4: ab/head_check_728b14cd47a.txt), test one task locally if the stack moves again (ab/st_req.sh), file
   selab1a_l.sh; after the refresh's picks, sel_rows.py --part B + mk_requests_v34.py for selab1b (ab/README.md).
4. Collect with compare_sel.py against the refresh's rows; decision rule = PREDICTION.txt sec. D (unchanged).
5. Before landing (after a LAND): fold in formal A121's fail-closed leg_launch_filter (FOR-RESEARCH.md A121 Q4: drop a launch
   from leg k only if it reaches ANOTHER leg's join: `lambda c: bool(own & R) or not ((own | other) & R)`), with a unit test
   that fails without it and a rejudge identity check on a shipped route (formal says it is a no-op there by rule 1); and
   decide on formal's suggested acknowledge-race row (per mux, per pair j != k), which no rule times today.
6. if_loop_3: read the A/B's if_loop_3 rows for F at udivsi0.udly before anything else; the F-through-an-ack-line padding
   (sec. 3) is v34.1b's, in the control too.
