# v34 rule set: landing material (helper land34, 2026-12-23)

DRAFT for the main session. Nothing here is committed or filed. Every time below is from `date -u`.
Toolchain for every routed number: `cells/verify/toolchain.sh` with BD_NPNR_REQUIRE=a18 rc 0, nextpnr npnr_a18 sha256
8eb763d9512916cd (all routes are rcache hits of shipped seed-1 routes; nothing was re-routed).

## 1. What lands

ONE patch: `keep/landing.patch`, md5 **d84ec212ea6622e26560eb7454051c12**, 37 files. It is 11 parts applied in order at
claude/research **26ab27ce75** (ctlfix), restricted to the parts' files. mkstack self-checked it against a git archive
of the base. It also applies (git apply --check) at claude/research d4e23c8dbf (17:00Z), where no code file has changed
since 26ab27ce75.
- Rebuild it with `keep/tools/mkstack.sh keep/tools/parts11.txt <worktree>`. This resets the worktree to wt_l34h's
  HEAD, applies the parts, writes the patch, compiles / bash -n's the touched files and runs rule_code.
- To add a part: one line in a copy of parts11.txt, then `keep/tools/rerun_all.sh`.
- The previous cuts: parts 1-9 at 573a103eee, c3381edda1f9481808cca2cb5825d427 (keep/landing_1-9.patch); parts 1-8,
  f1a94fc4305e3a40c2b2d1e5b6d39cca.

| # | part | md5 | files | evidence (land34 test; NEG or HEAD shows the test can fail) |
|---|------|-----|-------|------|
| 1 | racemc_sd0 (`research/data/signoff/racemc_sd0/racemc_sd0.patch`) | b1fa0f6f26d53c65a2c908bcf2d1e943 | race_mc.py | R1 constructed: PASS on the stack, FAIL at HEAD |
| 2 | a115_raw (`.../a115_raw/a115_raw.patch`) | 1955e5b68d0e08e07ebc8ccdd87af52a | tighten.py, corner_audit.py | R1 constructed A115 Q1/Q2/Q3 PASS with NEGs failing (the floorleads NEG passes, as recorded). Route: the Ch rows on the 2 RAM routes move (mul_example 0.20: +5119/+5012 to +4818/+4711, matching its README). **a116_q3_gather NOT run** (it needs a gather_s4 rebuild) |
| 3 | rulefast (`R1/rulefast/combined_at_a3cb.patch`) | d15e2a76f86d511469eeb3d510ac4312 | _walkc.c, skew.py, tighten.py, ca_fast.py, corner_audit.py | EXACT: no verdict, gating or report line HEAD -> parts 1-5 on 7 routes x 2 bands is attributable to it (sec. 4). The only change is the _walkc .so hash |
| 4 | ixrow_v2 (`R1/ixrow_v2/ixrow_v2.patch`) | c9c2969f0ffc95e348ce13ae939a94eb | corner_audit.py, ix_onedge_test.py | ix_onedge_test PASS on the stack, FAIL at HEAD. Routes: digitdiv's 3 Ix GATE rows, prime n46 and sqrtsub n139 go to COVERED |
| 5 | benchclk (`research/data/benchclk/benchclk.patch`) | fe64048a51558fba34ad067431aeaa13 | bench_sta.py (new), kwin_sum.py, bench_gate.sh, suite_one.sh | test_benchclk.sh TEST PASS. HEAD: CHECK FAIL 9/11. Patched: 11/11 at 15000 ps (setup_fail 0, hold_fail 0, gsplit 0). NEG at 12 ns: FAIL. Hold NEG: 789 caught (twoloops s1 x8, rcache, sdf 74c3cb5c) |
| 5b | benchclk_v2 (`$SHARED/helpers/benchclk/v2/keep/benchclk_v2.patch`; at research/data/benchclk/v2/ after the next push) | c406dc13c1c88200fa81332a2456b501 | cells/gls/ps/gsplit.py, eventgraph/bench_gate.sh, research/data/gls_halfread/test_halfread.sh | Applies after part 5 in this order. test_halfread.sh on v3: patched PASS 11/11, NEG FAIL 7/11 (bad 1,4,9,10), TEST PASS. test_bc2.sh (PATCHED = v3, BASE = the 1-9 tree, i.e. benchclk without v2; twoloops s1 x8 hw from the rcache) TEST PASS in 628 s. Steps: (1) e2e PASS 11/11 at bench_sta's 15000 ps, split checked at 15000, whole netlist identical; (2) the NEG with gsplit at 12000 is refused, GENSIM-FAILED; (3) pert2: BASE silent, PATCHED names EDGEREAD c_000504 / n671 (12300 > 11900), the NEG's n672 is one period late; (4) pert5: HALFDRIVE c_014857 named, the NEG differs from 608277 ps; (5) NEG names. Same lines as the helper's own log |
| 6 | sosize v3 (`sosize/v3/sosize_B_v34_combined.patch`) | 161f518c9dba201c8d001d90799068a8 | auto_size.sh rule(), size_step.sh, signoff_audit.py, signoff_size.py, suite_one.sh, test_suite_ctl.sh, verdict/* (new), sosize/tests/* (new) | All of sosize's tests PASS with their NEGs failing; at HEAD they cannot run. test_b_equal/test_equal on lfsr_s1, mul_s1 (and digitdiv_s1 on 1-9) at SLOW and FAST: 0 of 119 / 114 / 105 rows differ, B tokens equal to v3's. NEG (VARIANT=a sizer): 21 / 35 / 15 differ. test_fork_eq PASS, --neg FAIL (17 / 25) |
| 7 | derive_ro (`sosize/v4/derive_ro.patch`) | 8ad5c4a75756fe19076a21edacffda68 | corner_audit.py | test_derive_ro.py: 1-7 PASS 5/5; 1-6 FAIL (check 2); NEG FAIL. test_derive_ro_route.sh on r2: 1-6 FAIL (1 closed, ucmpi2), 1-7 PASS, NEG FAIL (5 closed). joindip before/after on shipped lfsr_s1 and mul_s1: 0 dips; joindip.tsv, slow.tsv and fast.tsv byte-identical |
| 8 | rejudge_corners v2 (land34, `keep/parts/rejudge_corners_v2.patch`) | c57fb2175867abd51d06738ac75965d0 | rejudge_rule.sh, rule_code.sh, collect_rejudge.py | F1: without it every re-judge on the stack is RULE-FAILED (shown on mul_example with 1-6). With it, 7/7 routes judge, with vslow= vfast= exitsslow= exitsfast=. Re-cut at 26ab27ce75: audit T273's collect_rejudge.py change moved the context; added / removed lines byte-identical to v1 (ef5ba417). HEAD's new test_collect_rejudge.sh passes 8/8 (ID, CWD, M1-M6) on v3 |
| 9 | ixtwin (land34, `keep/parts/ixtwin.patch`) | 1e353d0316818905e7a7a6ccba249af5 | signoff_audit.py | sec. 2 |
| 10 | station_row_report (`$SHARED/helpers/sofast/keep/v2/station_row_report.patch`) | 9ddf82e5ed52cbb455bd93f284383c6e | station_row.py (one line: `parts_terms` on rule S rows) | p10.sh (B = signoff_verdict.sh, both corners, on shipped mul_s1, which has 2 S rows per vertex run; 1-9 vs v3) PASS. The 53 text files are identical once each run's own output path is masked. The 23 result.json are identical once `parts_terms` and the cache's code hash are dropped. parts_terms appears on rule S rows only (20) and never in 1-9. B tokens are equal. NEG (+1 ps on one S margin in a copy) FAILs. Re-judges of the two RAM routes (mul_example, while_loop_3) with 1-9 vs v3: every verdict, gating, negative and report file SAME |

Rule codes (`rule_code.sh`; the hash is over working-file blob ids, so committing does not move it):
- HEAD 573a103eee and 26ab27ce75: 6ad3ba5224b9.
- Parts 1-5: 653f9337e014.
- Parts 1-8: 917c4aba78ba.
- Parts 1-9: 248d8b2c18ee.
- **v3 (all 11): c52cb4fbabec.** station_row.py is in RULE_PATHS, so part 10 moves it. Parts 5b and 10 are memo-key /
  sizer-key files and land in the same commit. Every task of the wave must report c52cb4fbabec with code_dirty=0.
- Code difference between the 1-9 tree and v3, outside ctl / dyn38 / dynbuf / collect_cols: gsplit.py and
  bench_gate.sh (5b), station_row.py (10), and collect_rejudge.py / test_collect_rejudge.sh (HEAD's audit change).
  No other file in RULE_PATHS differs.

## 2. Part 9 (ixtwin): what it fixes, and its tests

Cause: `signoff_audit.install_twin` runs shortest walks on MIN arcs and longest on MAX. It hooks T.walk, skew.walk,
CA.walk_floor and CA.walk_derive, but not `corner_audit._leg_pins`. That function runs its own Dijkstra over
timing.early_edges / fall_edges, which are the untwinned arcs. ixrow v2's one-edge check then requires
`best[b] == tab_of(a).get(b)` and found the two disagreeing. Every Ix row on every route therefore fell back with "its
chain could not be rebuilt pin by pin". Under parts 1-8 that is 10-33 rows per route on all 7 routes, and digitdiv's n24
rows read -118597 ps at SLOW. Part 9 gives _leg_pins a view whose two edge dicts are twinned, the same way the walk is.

1. Test FAILS on 1-8, PASSES on 1-9 (`test_ixtwin.py`, digitdiv s1 shipped route, rule()'s knobs):
   - SLOW: 1-8 FAIL (15 Ix rows, 0 accepted, 15 not rebuilt); 1-9 PASS (8 accepted, 7 fell back for "does not wait"
     reasons, 0 not rebuilt).
   - FAST: same split, 1-8 FAIL and 1-9 PASS.
   - prime s1: 1-9 PASS at SLOW and at FAST (11 accepted, 9 fell back).
2. NEG (`--neg`): on 1-9, whenever _leg_pins accepts a chain, the test raises one arc on that chain by +50 ps in a copy of
   the twinned dict and calls it again. Result: every row falls back again (fail closed), so the test FAILS:
   - digitdiv SLOW: 15/15 not rebuilt (60 chains perturbed).
   - digitdiv FAST: 15/15 not rebuilt (60 chains perturbed).
   - prime SLOW: 20/20 not rebuilt (86 chains perturbed).
3. Same accept / fall-back split as the band rule (`ixsplit.py`, per Ix row: class plus fall-back reason, 1-9 corner run
   vs the parts-1-5 band re-judge):
   - SAME for digitdiv SLOW vs 0.20 (8/7), digitdiv FAST vs 0.31 (8/7), prime SLOW vs 0.20 (11/9) and prime FAST vs 0.31
     (11/9).
   - The check can fail: 1-8 vs band gives DIFFERENT, 15 rows at each corner.
   - Q-IX2 holds: prime's n_index_31 / n_index_29 stay negative on 1-9: SLOW -164550 / -2574, FAST -72463 / -2973
     (band: -79868 / -791 at 0.20, -91101 / -952 at 0.31).
4. Sizer = B with part 9 (digitdiv s1 shipped route, `beq9.sh` on 1-9; the sizer goes through install_twin):
   - B: so_slow=NOT-CLEAN(a5/-2109, b3, c0, g3, dip0) and so_fast=NOT-CLEAN(a6/-1807, b5, c1, g5, dip0). No Ix row gates.
   - test_b_equal and test_equal PASS at SLOW (105 gating rows, 3 gate rows, 0 differ) and at FAST (105, 5, 0 differ).
   - Ix rows are not in B's TSV, but they are in its twin run's gaps. All 15 Ix margins there equal the sizer's verdict at
     both corners (0 differ; n24 +36317 / +36873 / +36905 at SLOW in both).
   - NEG (VARIANT=a sizer) FAIL, 15 rows differ.
5. Divider re-judges on 1-9 (rj_task.sh, as the wave runs it):
   - digitdiv s1: NOT-CLEAN A:7,I:1, worst -2109. Under 1-8 it was A:7,I:1,Ix:6 at -118597, so the Ix rows are gone.
   - prime s1: NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4. The Ix rows left are n_index_29 / n_index_31 at both corners; n46 is gone.
   - Unit and constructed run on 1-9: 45/45 exit codes equal to 1-8's.

## 3. Exactness: the static re-judge, per route (HEAD / parts 1-5 / all parts)

Setup:
- `rjx.sh` runs `cells/verify/toolchain.sh` (npnr_a18 8eb763d9512916cd, rc 0 every time), then `rj_task.sh
  research/data/reaudit/routes_rj_a.tsv N OUT`, which is exactly what rj_ship_a's request body runs.
- Each arm has its own RUNS. All 7 routes are rcache hits; sdf / fasm in result.txt are identical in every arm.
- The 7 routes cover a RAM kernel (mul_example; while_loop_3 is RAM and p8), the dividers (digitdiv; prime, set v),
  p8 (while_loop_3, sqrtsub), x4 (xorshift) and lfsrfind (sosize's lfsr_s1 route).
- Arms:
  - HEAD = 573a103eee, judged by the bands.
  - 1-5 = parts 1-5, still the bands.
  - 1-8 / 1-9 / v3 = the corner rule.
- `rjeq.py`, v3 vs 1-9: **SAME** on the 4 routes run on both (mul_example, while_loop_3, digitdiv, prime). That covers
  every verdict, gating, negative, ceret, race, sizes file, report text and result token, except rule_code / build_tree /
  wall. Parts 5b and 10, and the rebase onto 26ab27ce75, change no judgement there. The check can fail: 1-8 vs 1-9 is
  DIFFERENT on digitdiv.
- The other 3 (sqrtsub, xorshift, lfsrfind), v3 vs 1-8: every differing line in verdict_*.tsv and report_*.txt is a rule
  I / Ix line (part 9), plus sqrtsub's verdict header. sqrtsub loses its Ix row (n139, -27493 / -12597) and goes from
  A:4,I:3,Ix:2 to A:4,I:3. xorshift and lfsrfind keep their gating rows; only COVERED Ix margins / notes change.
- Cross-check: my HEAD arm reproduces the farm's verdicts at the same rule code 6ad3ba5224b9 on all 7 routes. That is
  rj_ship_a for 6 of them, and rj_ship_ar/37 for prime (NOT-CLEAN Ix:6, -91101; rj_ship_a/210 was NO-CHECK).

| task | route | HEAD (bands) | 1-5 (bands) | 1-8 (corners) | 1-9 | all parts (v3) |
|---|---|---|---|---|---|---|
| 49 | mul_example s1 x2 (RAM) | CLEAN | CLEAN | NOT-CLEAN A:5,B:4,I:2 (-2210) | NOT-CLEAN A:5,B:4,I:2 (-2210) | NOT-CLEAN A:5,B:4,I:2 (-2210) |
| 81 | while_loop_3 s1 p8 (RAM) | CLEAN | CLEAN | NOT-CLEAN A:1,B:2,I:1 (-2072) | NOT-CLEAN A:1,B:2,I:1 (-2072) | NOT-CLEAN A:1,B:2,I:1 (-2072) |
| 136 | digitdiv s1 x2 | NOT-CLEAN Ix:6 (-73043) | CLEAN | NOT-CLEAN A:7,I:1,Ix:6 (-118597) | NOT-CLEAN A:7,I:1 (-2109) | NOT-CLEAN A:7,I:1 (-2109) |
| 210 | prime s1 x2 | NOT-CLEAN Ix:6 (-91101) | NOT-CLEAN Ix:4 (-91101) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:6 (-164550) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550) | NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550) |
| 178 | sqrtsub s1 p8 | NOT-CLEAN Ix:2 (-16041) | CLEAN | NOT-CLEAN A:4,I:3,Ix:2 (-27493) | - | NOT-CLEAN A:4,I:3 (-658) |
| 190 | xorshift s1 x4 | CLEAN | CLEAN | NOT-CLEAN A:21,H:1,I:6 (-840) | - | NOT-CLEAN A:21,H:1,I:6 (-840) |
| 167 | lfsrfind s1 x2 | CLEAN | CLEAN | NOT-CLEAN A:7,I:2 (-311) | - | NOT-CLEAN A:7,I:2 (-311) |

"-" = not run in that arm. 1-9 was run only on the 4 routes part 9's tests needed; v3 covers all 7.

Binding rows under all parts (v3): gating.tsv rows, with the PAD target the corner's report gives the row. (b) and (c)
come first in each route.
- (a): a line the corner sizer would lengthen (fix=line).
- (b): a row class padding cannot fix (fix=unfixable, or rule Q / R / R! / Ix / G / X / U / J! / Q!, or not measured).
- (c): a tool failure.
- Rule H rows (link hold: "enable vs data (outside)", knob = the acknowledge line) carry fix=line and a PAD target from
  the corner sizer, so they are counted under (a) here. If main counts every hold-at-FAST row as (b), these are the H rows
  in the list. No Ch (RAM hold) or J row gates on any of the 7.
- A'm rows (mux data per peer) have fix=line but print no "PAD to" in the report.
- Summary: (b) only prime s1 (4 Ix rows); (c) none; everything else (a). Some (a) targets are large: udivui0 PAD to
  322-392, uori6 87, uandi6 77, umuli1 / umuli3 55 / 50.

**mul_example s1 x2** (task 49): NOT-CLEAN A:5,B:4,I:2 (-2210)
  - (a) A fast -2210 `A'j bridge_i.udut.umuli1` fix=line, PAD to 55
  - (a) A fast -2046 `A'j bridge_i.udut.umuli3` fix=line, PAD to 50
  - (a) I fast -1008 `I bridge_i.udut.ulink_n16.many.stage[0].u.ctl.u.u` fix=line, PAD to 2
  - (a) I fast -718 `I bridge_i.udut.ulink_n22.many.stage[0].u.ctl.u.u` fix=line, PAD to 2
  - (a) B fast -419 `B bridge_i.udut.umem_controller1_uport.umem0.uram` fix=line
  - (a) B fast -385 `B bridge_i.udut.umem_controller1_uport.umem3.uram` fix=line
  - (a) B fast -372 `B bridge_i.udut.umem_controller1_uport.umem2.uram` fix=line
  - (a) B fast -223 `B bridge_i.udut.umem_controller1_uport.umem1.uram` fix=line
  - (a) A fast -44 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) A slow -228 `A'j bridge_i.udut.ucmpi0` fix=line, PAD to 8
  - (a) A slow -129 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
**while_loop_3 s1 p8** (task 81): NOT-CLEAN A:1,B:2,I:1 (-2072)
  - (a) A fast -2072 `A'j bridge_i.udut.uandi6` fix=line, PAD to 77
  - (a) B fast -131 `B bridge_i.udut.umem_controller1_uport.umem1.uram` fix=line
  - (a) B fast -109 `B bridge_i.udut.umem_controller1_uport.umem0.uram` fix=line
  - (a) I slow -65 `I bridge_i.udut.ulink_n_trueResult_0.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
**digitdiv s1 x2** (task 136): NOT-CLEAN A:7,I:1 (-2109)
  - (a) A fast -1807 `A bridge_i.udut.udivui0` fix=line, PAD to 326
  - (a) A fast -1677 `A'j bridge_i.udut.uaddi0` fix=line, PAD to 42
  - (a) A fast -194 `A'j bridge_i.udut.uselect0` fix=line, PAD to 19
  - (a) I fast -97 `I bridge_i.udut.ulink_n_trueResult_6.many.stage[1].u.ctl.u.u` fix=line, PAD to 4
  - (a) A fast -39 `A bridge_i.udut.ucontrol_merge1` fix=line, PAD to 3
  - (a) A slow -2109 `A bridge_i.udut.udivui0` fix=line, PAD to 322
  - (a) A slow -117 `A bridge_i.udut.ucontrol_merge1` fix=line, PAD to 3
  - (a) A slow -27 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
**prime s1 x2** (task 210): NOT-CLEAN A:8,E:4,H:3,I:1,Ix:4 (-164550)
  - (b) Ix fast -72463 `Ix bridge_i.udut.ulink_n_index_31.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix fast -2973 `Ix bridge_i.udut.ulink_n_index_29.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix slow -164550 `Ix bridge_i.udut.ulink_n_index_31.many.stage[0].u.ctl.u.u` fix=unfixable
  - (b) Ix slow -2574 `Ix bridge_i.udut.ulink_n_index_29.many.stage[0].u.ctl.u.u` fix=unfixable
  - (a) A fast -2406 `A bridge_i.udut.udivui0` fix=line, PAD to 392
  - (a) E fast -223 `E bridge_i.udut.ucond_br10.u$LUT5/A4` fix=line
  - (a) E fast -223 `E bridge_i.udut.ucond_br10.u$LUT6/A4` fix=line
  - (a) A fast -223 `A'j bridge_i.udut.ucmpi3` fix=line, PAD to 44
  - (a) A fast -122 `A'm bridge_i.udut.umux2` fix=line
  - (a) H fast -100 `H bridge_i.udut.ulink_n1__0.ctl.u.u` fix=line, PAD to 2
  - (a) H fast -80 `H bridge_i.udut.ulink_n11__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A fast -47 `A'm bridge_i.udut.umux0` fix=line
  - (a) E fast -17 `E bridge_i.udut.ucond_br11.u$LUT5/A1` fix=line
  - (a) E fast -17 `E bridge_i.udut.ucond_br11.u$LUT6/A1` fix=line
  - (a) A fast -16 `A'j bridge_i.udut.ucmpi5` fix=line, PAD to 12
  - (a) A slow -191 `A'm bridge_i.udut.umux0` fix=line
  - (a) H slow -113 `H bridge_i.udut.ulink_n11__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A slow -54 `A bridge_i.udut.udivui0` fix=line, PAD to 372
  - (a) I slow -34 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -15 `A'm bridge_i.udut.umux2` fix=line
**sqrtsub s1 p8** (task 178): NOT-CLEAN A:4,I:3 (-658)
  - (a) A fast -658 `A'j bridge_i.udut.uori6` fix=line, PAD to 87
  - (a) I fast -73 `I bridge_i.udut.ulink_n9.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -68 `A'm bridge_i.udut.umux1` fix=line
  - (a) A fast -44 `A'm bridge_i.udut.umux2` fix=line
  - (a) I slow -93 `I bridge_i.udut.ulink_n_trueResult_6.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -91 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 3
  - (a) I slow -89 `I bridge_i.udut.ulink_n_falseResult_3.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
**xorshift s1 x4** (task 190): NOT-CLEAN A:21,H:1,I:6 (-840)
  - (a) A fast -331 `A'j bridge_i.udut.uxori11` fix=line, PAD to 13
  - (a) A fast -171 `A'm bridge_i.udut.umux8` fix=line
  - (a) A fast -126 `A'j bridge_i.udut.ucmpi4` fix=line, PAD to 12
  - (a) I fast -102 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A fast -97 `A'm bridge_i.udut.umux4` fix=line
  - (a) I fast -91 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -77 `A'm bridge_i.udut.umux9` fix=line
  - (a) H fast -57 `H bridge_i.udut.ulink_n_falseResult_43.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -50 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A fast -49 `A'm bridge_i.udut.umux0` fix=line
  - (a) I fast -48 `I bridge_i.udut.ulink_n26__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -48 `A'j bridge_i.udut.usubi0` fix=line, PAD to 7
  - (a) A fast -44 `A'm bridge_i.udut.umux6` fix=line
  - (a) A fast -40 `A'm bridge_i.udut.umux2` fix=line
  - (a) A fast -17 `A'm bridge_i.udut.umux7` fix=line
  - (a) A fast -11 `A bridge_i.udut.ucontrol_merge5` fix=line, PAD to 2
  - (a) A slow -840 `A'j bridge_i.udut.uxori11` fix=line, PAD to 12
  - (a) A slow -264 `A'j bridge_i.udut.ucmpi4` fix=line, PAD to 12
  - (a) A slow -200 `A'm bridge_i.udut.umux0` fix=line
  - (a) A slow -190 `A'j bridge_i.udut.usubi0` fix=line, PAD to 6
  - (a) A slow -187 `A'm bridge_i.udut.umux6` fix=line
  - (a) A slow -170 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A slow -116 `A'm bridge_i.udut.umux2` fix=line
  - (a) I slow -99 `I bridge_i.udut.ulink_n26__1.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -81 `A'm bridge_i.udut.umux9` fix=line
  - (a) I slow -72 `I bridge_i.udut.ulink_n22.many.stage[1].u.ctl.u.u` fix=line, PAD to 3
  - (a) A slow -21 `A'm bridge_i.udut.umux8` fix=line
  - (a) I slow -8 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[2].u.ctl.u.u` fix=line, PAD to 2
**lfsrfind s1 x2** (task 167): NOT-CLEAN A:7,I:2 (-311)
  - (a) A fast -234 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 16
  - (a) A fast -85 `A'm bridge_i.udut.umux1` fix=line
  - (a) A fast -51 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) I fast -25 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A fast -11 `A bridge_i.udut.ucontrol_merge3` fix=line, PAD to 2
  - (a) I slow -311 `I bridge_i.udut.ulink_n_trueResult_24.many.stage[1].u.ctl.u.u` fix=line, PAD to 2
  - (a) A slow -198 `A'j bridge_i.udut.ucmpi2` fix=line, PAD to 15
  - (a) A slow -92 `A bridge_i.udut.ucontrol_merge0` fix=line, PAD to 2
  - (a) A slow -76 `A bridge_i.udut.ucontrol_merge3` fix=line, PAD to 3

Rows by class under v3, over the 7 routes: (a) 83, (b) 4, (c) 0. The (b) rows are prime's n_index_31 / n_index_29 Ix rows
at both corners (Q-IX2, formal). No route has a (c) tool failure: all 7 judged at both corners, every audit exit
was recorded, and ceret=ok race_rows=0 everywhere.

## 4. HEAD -> parts 1-5 (same bands, same rejudge tool): every change attributed

Comparison: 7 routes x 2 bands, across verdict_*.tsv, report_*.txt, negative_*.tsv, ceret, race, sizes_judged and
rebuild.txt. The only lines that differ:
- **Rule I (Ix) lines: ixrow v2.** It is the only part with rule_i_cross code. Digitdiv's 3 GATE rows (n24) go to
  COVERED, digitdiv goes CLEAN, sqrtsub n139 goes GATE -13925 / -16041 to COVERED (+6406 / +4368) and sqrtsub goes CLEAN,
  and prime n46 goes GATE to COVERED (prime stays NOT-CLEAN on n_index_29 / 31). On every route, COVERED Ix rows get new
  margins and a why-text note ("rise and fall legs: one-edge walks ...").
- **Ch lines on the 2 RAM routes: a115_raw.** mul_example 0.20: Ch +5119 / +5012 become +4818 / +4711; while_loop_3:
  +4553 / +4256 become +4358 / +4061. These are hold bounds (not gating) and match a115_raw's README.
- **Verdict header lines**, following the Ix changes; the run path / corner header (RUNS dir); and rebuild.txt's
  run path, bit md5 and time. BITCFG is equal, so the bitstream header differs only by its time stamp.
- **Nothing attributable to racemc_sd0, rulefast or benchclk, and nothing unattributable.** A line-class count over every
  report diff found 0 "other" lines (`results/report_h_s5.txt`).

## 4b. What the re-judge wave would show, and what it costs

- **Expected outcome: almost no route CLEAN under c52cb4fbabec.** Of 8 shipped routes judged with all parts (the 7 above
  plus the start-test's binary_search s1), 0 are CLEAN. 5 of the 8 were CLEAN at HEAD under the bands (the farm's rj_ship_a agrees); digitdiv and
  sqrtsub were CLEAN under 1-5.
  - The cause is structural. Shipped routes were sized to just meet the two bands. The corner rule puts each leg at its
    own corner's MIN or MAX, a wider spread than the band, so nearly every route fails on rows the sizer would pad (class
    (a)).
  - Estimate for the 249 routes: under 5% CLEAN. My 8 are a small sample (0/8 bounds the rate under about 30% at 95%),
    but the mechanism applies to every band-sized route.
- What the wave adds:
  - the (b)/(c) list across all routes, i.e. rows padding cannot fix. On my 7 that is only prime's n_index_29 / 31 Ix rows
    (Q-IX2).
  - per-route PAD targets, i.e. how far v34's refresh must move each route.
  - It does not show whether v34's refresh will be CLEAN; that needs re-sized routes.
- Cost:
  - Same body as rj_ship_a: 90.8 core-h on the farm for 221 tasks; rj_ship_x8 13.3 core-h for 23. With the 3 + 2 cpl
    routes, roughly 105 core-h in total.
  - The corner rule's own step costs about the same as the bands': on the 7 routes the whole re-judge task took
    1472 s in total on 1-8 against 1554 s at HEAD (3 contended CPUs).
  - rj_ship_a's wall time was 1 h 41 min (11:28 to 13:09Z) and rj_ship_x8's 2 h 44 min. 136 of the 224 a-routes are
    rcache misses and rebuild, as in rj_ship_a.
- **Recommendation (main's call):** the wave's verdict column is predictable (nearly all NOT-CLEAN, class (a)). Run it
  before v34's refresh only if the per-route PAD targets or the (b) list are needed to plan the refresh. Otherwise the
  refresh's own sign-off judges the re-sized routes under the same rule code.

## 5. Unit and constructed tests (results/unit_{head,stack,full,full9,v3}.txt)

Each test was shown able to fail, by its NEG or by running it at HEAD. Test files come from the stack tree, so HEAD runs
the same test. Full runs: 1-6 (base 422700278f), 1-8, 1-9 and **v3** (26ab27ce75). All 45 exit codes are identical across
1-8, 1-9 and v3 (results/unit_{full,full9,v3}.txt).

| test | stack (1-8, 1-9, v3) | HEAD or NEG |
|------|-------------|-------------|
| R1 run_constructed.sh (racemc, A115 Q1/Q2/Q3, A114 x3) | the 30 exit codes are identical to constructed_RESULTS.txt; only the _walkc .so hash text differs (rulefast) | racemc_sd0 FAIL at HEAD. NEGs fail as recorded (floorleads NEG passes, as recorded). a115 q3 delta PASSes at HEAD too: it is A115's, already landed (my PREDICTION was wrong there). Item 1 (divack) is out and changes none of them |
| cells/verify test_*.py | 14/14 rc 0 | 14/14 at HEAD (not stack-specific) |
| ix_onedge_test.py | PASS | FAIL at HEAD |
| test_signoff_verdict.sh | PASS | its NEG (case 2) fails; HEAD has no B |
| test_b_env / test_b_gate | PASS | NEGs FAIL; FAIL at HEAD |
| test_pairmin overstates / ships | PASS | NEGs FAIL; FAIL at HEAD |
| test_dipgate | PASS | NEG FAIL; FAIL at HEAD |
| test_b_equal + test_equal (lfsr_s1, mul_s1, digitdiv_s1 on 1-9; SLOW and FAST) | 0 differ (119 / 114 / 105 rows) | VARIANT=a NEG: 21 / 35 / 15 differ |
| test_fork_eq FAST (lfsr_s1, mul_s1) | PASS (0 differ) | --neg FAIL (17 / 25 differ) |
| test_corner_tri.py | PASS | NEG: 3 cases fail. The module is new, so HEAD is not a control here |
| test_suite_ctl.sh | PASS a-m (after copying build/frontend in) | NEG: i, j, k fail. HEAD's own a-g pass |
| test_collect_rejudge.sh | PASS; on v3 it is HEAD's new version, 8/8 (ID, CWD, M1-M6) | its mutants fail as NO-CHECK. PASS at HEAD (part 8 changes only the column names) |
| test_derive_ro.py / test_derive_ro_route.sh | sec. 1, part 7 | |
| test_benchclk.sh | TEST PASS | sec. 1, part 5 |
| test_halfread.sh / test_bc2.sh | sec. 1, part 5b | |
| p10.sh | sec. 1, part 10 | |
| test_ixtwin.py / ixsplit.py | sec. 2 | |
| test_rejudge_neg.sh | NOT RUN: it needs a route that is CLEAN under the full stack, and none of the 7 is | |
| a116_q3_gather (a115_raw's own route test) | NOT RUN: it needs a gather_s4 rebuild | |

## 6. AUTO_CKPT memo keys: every key class moves with this landing

The keys are committed git ids at the run's HEAD (`ck_tools`), so they move at the commit, not before it:
- **rck_key** (auto_size.sh rule_memo, the trim-step rule runs). Keyed on: corner_audit.py, station_row.py, ca_fast.py,
  merge_rules.py, cells/verify, plus (after part 6) signoff_size.py, signoff_audit.py, signoff_netsplit.py,
  cells/gls/fid/xray_delay.py, signoff_joindip.py, plus `declare -f rule`, plus the CA_/BD_/PYTHONHASHSEED environment.
  The landing changes corner_audit.py (parts 2, 3, 4, 7), ca_fast.py (3), cells/verify/{_walkc.c, skew.py, tighten.py}
  (2, 3), signoff_size.py and signoff_audit.py (6, 9), station_row.py (10) and rule()'s text (6). Part 6 also changes the key's own file list
  and drops AUTO_GUARD_E / AUTO_RULE_CORNERS from its environment grep; the stack's rule() reads neither.
- **stk_key** (auto_size.sh l2run / cycd, the full stacks). Keyed on: research/tools/eventgraph, lane2_run.sh,
  ffmux_scan.py, cells/gls, speed/gen files. The landing changes eventgraph/bench_gate.sh (5, 5b),
  cells/gls/ps/{bench_sta.py (new), kwin_sum.py} (5) and cells/gls/ps/gsplit.py (5b).
- **vck_key** (suite_one.sh vtx, the vertex draws). Keyed on: eventgraph, cells/gls, research/tools/verdict (new with
  part 6), band_inst_list.py, compile_slot.sh, gen files, `declare -f vtx`. Parts 5, 5b and 6 change it.

So any AUTO_CKPT resume or repeat filed after the landing misses every memo: it re-sizes and re-simulates, possibly
onto another route.

## 7. Landing precondition and farm requests

**Precondition: no local AUTO_CKPT flow on a worktree that tracks HEAD, and no pending resume part.** (Main, 12-23.)
- Every task of a submitted farm request runs at its submission commit. Its memos are keyed on that checkout's trees, so
  no request in flight needs a hold. That covers fofall_a2 / a8 / a8l (63b6bca298, 1-5 tasks left) and selab_ab / ab8
  (2f6cb8163e, submitted; sel_ab.sh exports AUTO_CKPT=1, and its private worktree is made from the same checkout).
  None of them files resume parts.
- No local AUTO_CKPT flow is known to land34. At 16:55Z no auto_size.sh / suite_one.sh / size_step.sh process was
  running on this node. The one sizing-related process was another helper's lane2.sh under /tmp/bot/tmp/rh_runs, which
  is not memoized.

Farm state read by `farmstate.sh` (origin/claude/cluster 5f185b2a35c, 16:30Z; claude/research 57e5edfc96c). Not done:
- fofall_a2 / a8 / a8l: running.
- selab_ab / ab8: submitted.
- kwin_ship_x8r: running 5/6, f2c1e29f89. It uses bench_gate.sh and kwin_sum.py, which part 5 changes. Do not mix kwin
  rows measured before and after the landing in one table.
- dynbuf_f20b / f20c / f22a / f22d and val_dyn_pr3: Dynamatic flows, untouched by the landing.

Flows that export AUTO_GUARD_E=0.90,1.10 (fofall_ab.sh, sel_ab.sh, single_loop/*, twophase/build2.sh) get no effect
from it in rule() after the landing. sosize intends this, but nothing warns. A knob A/B must not straddle the landing.

## 8. The re-judge wave (drafts in keep/draft/; NOT filed)

- `research/cluster/requests/rj_v34_a.sh`: array=1-224, cores=2, mem=32G, time=290. 224 routes: rj_ship_a's 221, plus
  edn_fir s2 u4, iterative_sqrt s2 x4 and lfsrfind s1 x4 from routes_cpl.tsv.
- `rj_v34_x8.sh`: array=1-25, mem=32G, time=420. rj_ship_x8's 23 plus horner s1 and s3.
- Body = rj_ship_a's. The routes file is `research/data/reaudit/v34/routes_rj_{a,x8}.tsv`, made by
  `mkroutes_rj.py --outdir <that dir>`. Never use its default outdir, which overwrites rj_ship_a's routes. keep/draft's
  copies were regenerated at 26ab27ce75: the same 249 rows as at 573a103eee, only with built_at ids abbreviated to 11
  characters. Regenerate them at the landing tree or copy these.
- Time = 3 x the max of the same body's history, under 720:
  - rj_ship_a: 221 tasks, median 409 s, p90 2086 s, max 5634 s, 90.8 core-h.
  - rj_ship_ar: max 2128 s.
  - rj_ship_x8: 23 tasks, median 246 s, p90 2973 s, max 8340 s, 13.3 core-h.
- At drafting, 88 of the 224 a-routes are rcache hits and 136 are misses. Misses rebuild, which is where the long tasks
  come from.
- START-TEST (16:33:53Z): rj_v34_a.sh's body, task 1 (binary_search s1 x2, rcache hit), in the 1-9 tree as the farm runs
  it:
  - rc 0, 170 s, 1.0 GB.
  - status=NOT-CLEAN rows=A:11,B:2,I:1 worst=-246 vslow=NOT_CLEAN vfast=NOT_CLEAN rule_code=248d8b2c18ee (code_dirty=1:
    uncommitted).
  - Repeated in the v3 tree (16:55:32Z): the same status, rows and worst, with rule_code=c52cb4fbabec (code_dirty=1),
    87 s.
  - 26ab27ce75's `collect_rejudge.py --local`, which now checks sdf= against the spec, reads it back.
  - The x8 body was not start-tested (it needs 32G; my budget was 16G). It differs only in the routes file.
- READ: `collect_rejudge.py rj_v34_a=...routes_rj_a.tsv rj_v34_x8=...routes_rj_x8.tsv`, then
  `kernel_table.py --rejudge-code c52cb4fbabec`.
- File it only from the landing commit. Every task must report rule_code=c52cb4fbabec code_dirty=0.

## 9. Findings

Fixed by the landing:
- **F1 (part 8).** sosize v3 moves rule()'s corners into a global, RULE_CORNERS="slow fast", outside rule(), and
  replaces corner_audit's line with signoff_size.py's. rejudge_rule.sh seds --no-size onto ` $GE --out`, which is no
  longer there, so every re-judge on the stack is RULE-FAILED "auto_size.sh's rule() has no corner_audit line to add
  --no-size to". This was shown on mul_example with parts 1-6. Without part 8 the wave cannot run.
- **F2 (part 8).** rule_code.sh's RULE_PATHS lacked signoff_size.py, signoff_audit.py, signoff_netsplit.py and
  signoff_joindip.py, which after part 6 are the rule. Two checkouts differing only there got the same rule code.
- **F3 (part 9).** Under the corner rule, ixrow v2's chain check compared twinned walks with an untwinned Dijkstra.
  Every Ix row on every route fell back with "could not be rebuilt", and digitdiv Ix read -118597 ps. See sec. 2.

Open, NOT changed (main's call):
- **F4.** RULE_CORNERS sits outside rule(). Neither rule_code.sh (it hashes rule()+race_check() text) nor rck_key
  (`declare -f rule` prints `$RULE_CORNERS`, not its value) sees its value. A change of RULE_CORNERS alone would move
  neither the rule code nor the memo keys.
  - Fix for rule_code.sh: one line, add `/^RULE_CORNERS=/p` to FN's sed. HEAD is unaffected because it has no such line.
  - Fix for rck_key: add `echo "$RULE_CORNERS"`.
  - Either fix changes the rule code (and the memo key) again.
- **F5.** Research tools that eval rule() on their own break or change meaning after the landing. None of them is used by
  a request on claude/research.
  - research/tools/corner/rule_static.sh (and rule_static_route.sh): RULE_CORNERS is unset there, so its loop runs no
    corner (not run).
  - research/tools/twophase/flowtrim4p.sh greps ` $GE --out ` and fails loudly.
  - trim_plan.py hard-codes 0.20/0.31; it is used only with AUTO_TRIM_PLAN=1.
- **F6 (doc only).** rule()'s comment block still describes AUTO_GUARD_E as an active opt-in, but rule() no longer reads
  it (sec. 7).

Prediction misses (keep/PREDICTION.txt, written 15:56:42Z before any run):
- a115 q3 delta at HEAD: predicted FAIL, got PASS (it is A115's test, already landed).
- The twin/_leg_pins bug (F3) was not predicted.
- "5 of 7 NOT-CLEAN under the full stack" (range 3-7): got 7 of 7 (sec. 3).
- Everything else came out as predicted.

## 10. Not shown

- a116_q3_gather and test_rejudge_neg.sh: not run (sec. 5).
- x8: the x8 body was not start-tested, and the 7 exactness routes contain no x8. benchclk's test used an x8 route from
  the rcache, which needed no rebuild.
- The stack-1-6 unit run was at base 422700278f. Its code is identical to 573a103eee (only data commits differ). The 1-8
  and 1-9 runs are at 573a103eee; v3 is at 26ab27ce75.
- test_benchclk.sh was run on 1-8, not re-run on v3. test_bc2.sh covers the v3 bench_gate / gsplit end to end
  (step 1: PASS 11/11 at bench_sta's 15000 ps).
- No PREDICTION was written before the 5b / 10 tests that ran first (keep/PREDICTION.txt addendum 2 says which).
- Everything here is static (rule and verdict on routed delays). No GLS and no board.
