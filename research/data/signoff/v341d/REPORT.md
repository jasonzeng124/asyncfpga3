# v341d: the rule part of v34.1d, as tested patches (NOT landed)

Helper v341d, 2026-12-24 21:40Z to 2026-12-25 ~08:30Z. Nothing was committed to a shared branch or pushed. All code was edited in my worktree (/tmp/bot/tmp/wt_v341d) and is delivered as patches. Every routed number names its nextpnr.

## 1. The patch

**`keep/patches/v341d_rule.patch`** (md5 43233ea9) is cut at origin/claude/research **69707e22fee**. It also passes `git apply --check` at the head when I finished, **653acf8c47d**: no file it touches changed in between.

The patch is split into five parts. Each part applies alone at both commits, and the five together equal the full patch.

`alt_fprime_gate_only.patch` applies on top of it (see 5d / 7).

| part | file | what it does |
|---|---|---|
| 1 | part1_tie.patch | Tie order by name. `find_chains` returns its bases in sorted order. `skew.stop_order(stops)` = `tuple(sorted(stops))` (one tuple per stops object) gives the crossing seeds of `skew.walk` (Python loop `pos` and the compiled loop) and of `corner_audit.walk_floor`. |
| 2 | part2_polf_fprime_elemarc.patch | polf (polf_rule_f_polarity.patch b4472d82; (2b) then replaces its forced-element weight) plus formal A124's two conditions: (2a) **rule F'**, which is `audit_oneside(rise=True)`: the same code as F with the polarities swapped. F' is a gating AND sized row (in `corner_audit.SIZED_RULES`, like F). An NA gates (GAP F'-unmeasured), except an exhaustive, polarity-blind no-path (NO_PATH_BACK, COVERED). (2b) **elem_arc on every cell hop** of `shortest_to_pol`. A walk past its limit now raises `WalkLimit`: F reads that as None, as before, and F' turns it into a gap. |
| 3 | part3_unescape_npnr.patch | npnr's sdf_unescape_all.patch parts 1 + 2, applied as given: `re.sub(r"\\(.)", r"\1", s)` in tighten, corner_sdf, arb_fork, ce_return, rloc_dist, arb_holdreach, arb_roundtrip. |
| 4 | part4_hold_fast.patch | hold_fast.py imported `unescape` from dyn_sta.py, which defines none (so `--help` gave an ImportError at HEAD). It now has a local unescape with the same body. |
| 5 | part5_tests.patch | research/data/signoff/v341d/tests/test_v341d_rule.py. It lives outside cells/verify, so it is in neither the rule code nor the flow code. |

Codes (keep/rule_code.txt): rule_code f21ecea3e632 -> **dc2a14e47be8**. v34 flow code c8694ee0c33b -> **72c0bd9be91b**: part 3 touches cells/gls/fid, which is a flow path. That flow code equals npnr's part-2 flow code.

Two choices go beyond the brief's words. Main decides both:
- **elem_arc is charged on EVERY through-cell hop, not only on LUT hops.**
  - Why: the tie rule holds for every primitive with specify paths, and a smaller t_back is the safe direction.
  - Effect on the census: 0 F rows and 8 F' rows (each with margin > +2500).
- **F' is sized as well as gating.**
  - Effect: lines that only an F' walk measures become shrinkable (section 5d).
  - `alt_fprime_gate_only.patch` makes F' gate-only instead.

## 2. Unit tests (each check can fail, and each NEG was shown to fail)

- **test_v341d_rule.py** (part 5, cases 1-9 plus 3b). Every expected value is a sum of the arcs written in its docstring.
  - Patched tree: PASS.
  - HEAD tree and polf-only tree: exit 1. polf-only fails case 1 with 330 vs 290 and has no audit_fastrise.
  - Every NEG exits 1 and fails exactly its cases:

    | NEG | what it does | cases that fail |
    |---|---|---|
    | nohopmin | polf's walk | 1 and 3b; 3b gives (350, 370, +20) where the patch gives (350, 330, -20) |
    | nofprime | turns F' off | 2-6, 3b, 7a |
    | excuseall | excuses every None | 5 |
    | unsorted | HEAD's order | 8a, 8b |
    | oldunesc | HEAD's unescape | 9 |

  - The planted violations:
    - Case 3 is a line still filling: F' gives -760.
    - Case 3b is a violation that only elem_arc sees.
- **polf's test_rule_f_polarity.py** on the patched tree: PASS 9/9. Its 5 NEGs (blind, notap, nobinate, nomin, notwin) each exit 1.
- **cells/verify test_*.py** (15 files): all pass on the patched tree.
- **polf's run_unit**, 46 blocks: exit codes are identical by name on HEAD and on the patched tree. Three blocks fail on both trees, all already failing or environmental:
  - a115 floorleads NEG: already BAD in polf's run;
  - suite_ctl: collatz fixture;
  - collect_rejudge: needs research/data. In the full patched checkout it passes.
- **hold_fast.py --help**: rc 1 (ImportError) at HEAD, rc 0 patched.
- **alt_fprime_gate_only.patch**: the unit test (with 7a expecting GATE_ONLY) passes on its tree, and its 7a fails on the sized tree.

## 3. Census (polf's 128 rcache final routes, npnr_a18 8eb763d9; sign-off twin, guard 0; SLOW and FAST)

**Method.**
- Tool: keep/tools/v341d_census.py.
- For every F and F' row it computes four t_back walks:
  - H: HEAD's blind walk;
  - P: polf's walk;
  - VL: elem_arc on LUT hops only;
  - V: the patch.
- Each route is run with the new and with the old unescape, to isolate part 3.
- Tables: keep/census/summary.txt, rows.tsv.

**The tool reproduces polf's census exactly.** H = margin_head and P = margin_pol on all 2394 / 2142 F rows. P = polf's P3 margin on all 915 / 839 F' lines (census/xpolf.txt).

**F rows (SLOW 2394 on 128 routes; FAST 2142 on 119):**

| part | SLOW: raised / lowered (median / p90 / max ps) | FAST: raised / lowered |
|---|---|---|
| (1) tie order | 0 / 0. Order-free by construction; chains_reversed_same on all 494 runs | 0 / 0 |
| (3) unescape alone | 0 / 0 (although every route carries escaped backslashes: 92 bench CARRY4s) | 0 / 0 |
| polf alone (H -> P) | 338 raised (+411 / +2239 / +3850) / 0 | 311 (+194 / +1004 / +1631) / 0 |
| (2b) elem_arc (P -> V) | 0 / **299 lowered (27 / 29 / 56)** | 0 / 513 (4 / 6 / 10) |
| of which on non-LUT cells (VL -> V) | 0 | 0 |
| all parts (H old -> V new) | 338 / 229 | 310 / 414 |

**F' (rule F', walk V):**

| corner | lines | measured | excused (exhaustive no path) | gating NA | VIOL | minimum | p10 |
|---|---|---|---|---|---|---|---|
| SLOW | 915 on 107 routes | 834 | 81 | **0** | **0** | **+1038** (countloop s4, ulink_n141__0.uack) | +1650 |
| FAST | 839 on 98 routes | 759 | 80 | **0** | **0** | **+474** (share_test_2 s3, ulink_n39__3.uack) | +724 |

- elem_arc lowers 156 F' rows on LUT hops (max 31 ps).
- On non-LUT cells it lowers 8 F' rows (max **89 ps** FAST, fold64 s2 n30 stage[0].uack). All 8 keep a margin of at least +2500. These 8 are the only rows on which charging every cell, not only LUTs, makes any difference.
- Part (3) changes no F' row.

**Verdicts.**
- Row level: F ok -> ok on 2394 / 2142 rows. F' rows go from absent to ok or excused.
- Routes: CLEAN <-> NOT-CLEAN changes **0** at SLOW (128 / 128 CLEAN in both arms) and **0** at FAST (119 / 119).
- These are final routes, every row already >= 0, so a verdict can change only during sizing. The routed runs test that.

**Tie sample** (keep/census/tie/: 8 routes chosen by md5 of the route key before any result; SLOW twin base run, every rule's rows):
- HEAD vs HEAD+part1: 3493 rows. 0 margin changes, 0 rule/knob changes, 0 text changes. rc, gaps and negative rows are identical.
- Hash-seed control: HEAD at PYTHONHASHSEED 1 vs 2 vs 3, and HEAD+part1 likewise, on sumi3_mem s1, vector_rescale s1 and xorshift s3: 0 changes in all 12.
  - HEAD itself shows no seed dependence in these rows. Part (1)'s benefit is therefore shown only on constructed graphs (unit case 8), not on a real route.
  - The comparison can fail: HEAD vs the full patch on xorshift s3 gives 4 F margin changes and 4 new F' rows.
- Every rule's rows on polf's if3 r1 route (census/attr_if3r1/):
  - HEAD vs part 3: 0 of 193 rows change.
  - HEAD vs part 2 and HEAD vs full: identical, 11 F margins and 47 new F' rows.

**Planted F' violation** (keep/census/neg_route/). polf's if3 r1 route, +20000 ps on the chain wire g[0] -> g[1] of ulink_n10.many.stage[1].u.uack:
- F' on that line: +2092 -> **-17437** SLOW, +929 -> **-18841** FAST.
- Every F row is byte-identical with and without the defect, so rule F (HEAD or polf) cannot see it.

## 4. Predictions (keep/PREDICTION.txt, 21:47:51Z, before any census row or routed number) vs outcomes

| item | predicted | measured | result |
|---|---|---|---|
| C1 part (1) alone | 0 F / F' rows changed; 0 margin or verdict changes on the tie sample; text-only changes on 0-2 routes | 0 / 0; 3493 rows, 0 changes, 0 text-only | hit |
| C2 elem_arc vs polf | 1-10 % of F rows lowered, by <= 40 SLOW / <= 20 FAST; 0 raised; CARRY4 / MUXF7 rows 0-5; verdicts 0 | 12.5 % SLOW / 24 % FAST lowered, max **56** SLOW / 10 FAST; 0 raised; non-LUT F rows 0; verdicts 0 | **miss** on the fraction (both corners) and on the SLOW size |
| C3 parts (2) vs HEAD | raised ~14 % / ~15 % (338 / 311 +-10); lowered 0-10 % by <= 40; verdicts 0 | 338 / 310 raised; lowered 9.6 % SLOW (max 56) and 19 % FAST (max 10); verdicts 0 | hit on raised and verdicts; **miss** on the lowered size (SLOW) and fraction (FAST) |
| C4 F' | ~915 / ~839 lines, ~834 / ~759 measured, ~81 / ~80 excused, 0 (0-3) gating NA, min +900..+1038 / +420..+474, 0 rows < 0 | 915 / 839, 834 / 759, 81 / 80, 0, **+1038 / +474**, 0 | hit |
| C5 all parts | verdict changes 0 | 0 | hit |
| R1 digitdiv s3 | N24__2_UACK 1-60 (point 20); k_dline_lut 500-1000 (650); kwin_smax 38-45 ms (41); PASS CLEAN; GLS 18/18; EQUIVALENT; F' >= 0; P(rounds before F binds N24 identical) = 0.8 | 25; 760; 44.86 ms; PASS CLEAN; 18/18; EQUIVALENT; F' >= +722 | hit on all but the last. Round 1 already differs (down 62 vs 60). |
| R2 if3 s3 | N30_UACK 2-60 (18); k_dline_lut 900-1200 (1016); kwin 49-53 ms (50.95); PASS CLEAN; 10/10; EQUIVALENT; P(byte-equal to polf's s3 arm) = 0.5 | 20; 1010; 51.11 ms; PASS CLEAN; 10/10; EQUIVALENT; not byte-equal | hit on all but the last |
| R3 if3 s1 | N30_UACK 2-60 (26); k_dline_lut 1000-1300; kwin within +-5 % of 114.45 ms; PASS CLEAN | 22; 1119; 112.31 ms (-1.9 %); PASS CLEAN | hit |

## 5. Routed runs (one route per arm; Python sizer; toolchain.sh ok before the first build, keep/tc/)

| run | nextpnr | seed | padded line: control -> arm | kwin_smax control -> arm | verdict / GLS SLOW_MAX / fasm |
|---|---|---|---|---|---|
| digitdiv x2 s3 (selline arm) | a21 e5015ac1c00ecc25 | 3 | N24__2_UACK 1422 -> **25** | 154.99 -> **44.86 ms (-71.1 %)** | PASS CLEAN / PASS 18/18 / EQUIVALENT |
| if_loop_3 x2 s3 | m13 9bddef0ae9102339 | 3 | N30_UACK 1112 -> **20** | 51.63 -> 51.11 ms (-1.0 %) | PASS CLEAN / PASS 10/10 / EQUIVALENT |
| if_loop_3 x2 s1 | m13 9bddef0ae9102339 | 1 | N30_UACK 1299 -> **22** | 114.45 -> 112.31 ms (-1.9 %) | PASS CLEAN / PASS 10/10 / EQUIVALENT |

n = 3 routes, one per (kernel, seed). The kwin change has mean -24.7 % and range -71.1 % to -1.0 %. The mean is not meaningful: digitdiv's padded line sat on the critical cycle, and if_loop_3's did not.

In every arm:
- the meas-band GLS also passes;
- the kernel-window GLS rerun with GATE_ANNOTATE=1 gives ANNOTATE_DONE with 0 SDF warnings or errors, and reproduces kwin to the ps;
- the seed is pinned: the same seed number, kernel.v md5 and nextpnr as the control, start_0.vh cmp-identical, and `--seed N` on the arm's nextpnr command line.

The arms leave the control's path at sizing round 1 (5d), so no bitstream is shared, and a cmp of the bits cannot apply.

The F / F' rows below come from v341d_census.py on each shipped route, using the xray SDF regenerated from that route's routed.json + nextpnr SDF (cmp-equal to the flow's r/xray.sdf).

### 5a. digitdiv x2 s3, the selline A/B arm (row 93)

**Setup.**
- Arm tree: dba9dde94e8 + selline.patch (19fe6424) + v341d, rebased with 3-way merge. The only difference from the head diff is that SIZED_RULES has no W, because rule W is absent at that base.
- Codes: rule d61b8e883fea, flow cad4bcfc8219.
- Body: research/data/v34sel.
- nextpnr: **a21 e5015ac1c00ecc25** (toolchain.sh ok, keep/tc/).
- Sizer: Python (signoff_size.py), as in the control.
- Control: selab1a_l task 11 (farm), the same base and selline patch with the HEAD rule.

**Seed.**
- Both arms ran with seed 3: the arm's nextpnr command line shows `--seed 3`, and the control's task.txt / seed_0.txt say 3.
- Both arms had the same inputs to the first placement: kernel.v md5 e57ebc6f in both, start_0.vh is cmp-identical, and nextpnr is the same.
- The arms diverge from sizing round 1 on. Round 1 had the same short/up count (30 / 3), but downs were 62 vs 60.
- So no route is shared byte for byte, and a cmp of the bitstreams cannot apply.

| | control (HEAD rule) | arm (v341d) |
|---|---|---|
| status / clean / so_slow / so_fast | PASS / CLEAN / CLEAN(a3/-227) / CLEAN(a4/-89) | the same |
| ULINK_N24__2_UACK | **1422** | **25** |
| N24__1_UACK / N24__0_FOLINK_UACK / UDIVUI0 | 225 / 125 / 455 | 13 / 80 / 454 |
| sizer rounds (it 0) / elements | 7 / 3815 | 5 / 758 |
| P (suite, ps) | 509953 | 135878 |
| kwin_smax_ps (SLOW_MAX GLS) | 154988493 | **44856037 (-71.1 %)** |
| kwin_meas_ps | 78666838 | 22673227 (-71.2 %) |
| k_dline_lut / k_lut / k_slices | 3817 / 7362 / 1671 | 760 / 4305 / 894 |
| GLS vs the C, SLOW_MAX / meas | PASS 18/18 / PASS 18/18 | PASS 18/18 / PASS 18/18 |
| ANNOTATE_DONE, SDF warn/err | (not rerun) | DONE, 0 / DONE, 0 (kwgate rerun; kwin reproduced to the ps) |
| fasm_equiv / ffmux | EQUIVALENT / clean | EQUIVALENT / clean |
| sdf / fasm | b3368255 / 4cd2b432 | dddf523c / 27fe8ce5 |
| wall_s | 10497 (farm) | 13061 (2 CPUs, shared with the census) |

**Static rows on the arm's shipped route** (v341d_census.py, sign-off twin, guard 0):
- F udivui0.udly:
  - patched: **+4019 SLOW / +659 FAST**;
  - HEAD's blind walk on the same route: **-1257 / -1594**. HEAD's rule would gate this route, and padding N24 is how the control met it.
- F': 6 lines, all measured, none excused or NA. Minimum **+1601 SLOW / +722 FAST**, at ulink_n24__2.many.stage[1].u.uack (25 elements).

### 5b. if_loop_3 x2 s3 (row 174)

**Setup.**
- Arm tree: 69707e22fee + v341d. v34_code.sh is re-pinned locally to rule dc2a14e47be8 / flow 72c0bd9be91b (local commit 4cb6b904cdb).
- Body: research/data/v34.
- nextpnr: **m13 9bddef0ae9102339** (toolchain.sh ok).
- Sizer: Python. sizer=rulec:0/4, because the C++ round refused the changed tree: "corner_audit.py differs from research 203da2033c2 + v34.1c part 1's ...".
- Control: v34c1_l/129 (farm, v34.1c, the C++ round, rulec:4/4).

**Seed.** Both arms used seed 3, with kernel.v md5 6350564e in both, start_0.vh cmp-identical and the same nextpnr.

| | control (v34.1c, C++ round) | arm (v341d, Python sizer) |
|---|---|---|
| status / clean | PASS / CLEAN | PASS / CLEAN |
| so_slow / so_fast | CLEAN(a6/-1865) / CLEAN(a7/-855) | CLEAN(a7/-1865) / CLEAN(a8/-855) |
| ULINK_N30_UACK | **1112** | **20** |
| UDIVSI0 / UMUX3 | 719 / 7 | 719 / 7 |
| other final size changes | - | 4 FOLINK lines 3 -> 1, UCONTROL_MERGE3_OLINK 2 -> 1, N23_FOLINK 4 -> 5 |
| sizer rounds / elements | 4 / 2104 | 4 / 1004 |
| kwin_smax_ps | 51627015 | 51105992 (-1.0 %) |
| kwin_meas_ps | 26427974 | 26109045 (-1.2 %) |
| k_dline_lut / k_lut / k_slices | 2110 / 6413 / 1392 | 1010 / 5313 / 1167 |
| GLS vs the C, SLOW_MAX / meas | PASS 10/10 / PASS 10/10 | PASS 10/10 / PASS 10/10 |
| ANNOTATE_DONE, SDF warn/err | (not rerun) | DONE, 0 / DONE, 0 (kwin reproduced to the ps) |
| fasm_equiv / ffmux | EQUIVALENT / clean | EQUIVALENT / clean |
| sdf / fasm | 5e48b13b / ee1bbda3 | bcf79373 / 5ab8e1a4 |

- polf's s3 arm (m11, polf only) had N30_UACK 18 and 1010 elements, sdf ae6b785e / fasm 4f209cd1. This arm is not byte-equal to it.
- Static rows on the arm's shipped route:
  - F udivsi0.udly: **+3708 SLOW / +1128 FAST** with the patch; HEAD's walk gives **-1985 / -1487**, so HEAD would gate it.
  - F': 5 lines, minimum +2369 / +1029. n30.uack (20 elements): +5784 / +3022.

### 5c. if_loop_3 x2 s1 (row 87)

**Setup.** As for s3:
- arm tree 4cb6b904cdb;
- nextpnr **m13 9bddef0ae9102339**;
- Python sizer (rulec:0/4);
- control v34c1_l/49 (C++ round, rulec:5/5);
- seed 1 in both, kernel.v 6350564e in both, start_0.vh cmp-identical.

Both arms re-placed once ("bench_clock 81.2348 below fmin 83"), in the same way.

| | control (v34.1c, C++ round) | arm (v341d, Python sizer) |
|---|---|---|
| status / clean / so_slow / so_fast | PASS / CLEAN / CLEAN(a9/-1933) / CLEAN(a8/-877) | the same |
| ULINK_N30_UACK | **1299** | **22** |
| UDIVSI0 / UMUX3 | 682 / 159 | 682 / 159 |
| other final size changes | - | 3 FOLINK lines 3 -> 1, UCONTROL_MERGE3_OLINK 2 -> 1, N23_FOLINK 7 -> 6 |
| sizer rounds / elements | 5 / 2398 | 4 / 1113 |
| kwin_smax_ps | 114453000 | 112309030 (-1.9 %) |
| kwin_meas_ps | 57425261 | 56323433 (-1.9 %) |
| k_dline_lut / k_lut / k_slices | 2404 / 6709 / 1479 | 1119 / 5424 / 1161 |
| GLS vs the C, SLOW_MAX / meas | PASS 10/10 / PASS 10/10 | PASS 10/10 / PASS 10/10 |
| ANNOTATE_DONE, SDF warn/err | (not rerun) | DONE, 0 / DONE, 0 (kwin reproduced to the ps) |
| fasm_equiv / ffmux | EQUIVALENT / clean | EQUIVALENT / clean |
| sdf / fasm | 60ed2f28 / b2d2b955 | 158cea4a / 6b9b930f |

- polf's s1 arm (m11) had N30_UACK 26; its control had 1293.
- Static rows on the arm's shipped route: F udivsi0.udly patched **+4951 SLOW / +1374 FAST**, HEAD's walk **-559 / -1088** (HEAD would gate it); F' 5 lines, min +2092 / +929; n30.uack (22 elements) +7176 / +3527.

### 5d. Why round 1 differs from the control: F' as a SIZED rule

On all three kernels the arm's round 1 shrinks more lines than the control's:

| kernel | arm downs / removed | control downs / removed |
|---|---|---|
| if3 s3 | 71 / 103 | 66 / 94 |
| if3 s1 | 73 / 102 | 69 / 95 |
| digitdiv s3 | 62 / 90 | 60 / 86 |

polf's arms (polf only) did not do this. It traces to F' being in SIZED_RULES.

I reran the round-1 sizer step (signoff_size.py at SLOW, size_step.sh's environment) on the if3 s3 arm's round-1 route. Setup:
- The route's routed.json is f2a50ced.
- The xray SDF was regenerated; its size matches the flow's stamp and arcs.tsv c7141c40 equals the flow's.
- The rerun with the arm's own tree reproduces the arm's rule_slow sizes.vh and lines.tsv byte for byte, except for the header path.

Results:

| tree | proposal vs HEAD |
|---|---|
| HEAD | (reference) |
| HEAD + part 1 | identical sizes.vh, negative_sized and signoff rows. lines.tsv has the same rows in name order: **part (1) moves no proposal** |
| full patch | differs in exactly **5 lines**: N13__2 / N22__0 / N36__0 / N42__0 _FOLINK 3 -> 1 and UCONTROL_MERGE3_OLINK 2 -> 1. These are the 5 extra downs and 9 elements |
| full patch with F' gate-only (alt_fprime_gate_only.patch) | sizes.vh **byte-identical to HEAD's** |

Mechanism:
- At HEAD each of the 5 lines is "on no measured constraint: kept".
- In the full patch, each is measured by exactly one new row: the F' row of its own link's .uack (knob None, margin +2427 to +6466). F' rows are attributed to the link's request line, because the F' back-walk crosses it.
- The sizer then shrinks the line to the floor, since F' has slack.

Those lines ship shrunk in both if3 arms: 5 lines in s3, 4 in s1. In digitdiv, N19__0_FOLINK and N24__0_FOLINK also went 3 -> 1, but I did not rerun its round 1 (its round files were not kept), so the cause there is not shown. Every arm is CLEAN with GLS PASS.

This is the one behaviour of the patch that goes beyond "F' gates". **Main should decide it** (section 7).

## 6. What this does NOT show

- **Routed results are samples, not distributions.** There is one route per arm, at three (kernel, seed) points, and every arm ran the Python sizer on 2 shared CPUs. Rule 2 of CLAUDE.md asks for 4 or more seeds; the brief's budget allowed 3 routes. The kwin changes on if_loop_3 (about -1 %) are within routing scatter. The digitdiv change (-71 %) is not: N24's padding sat on the critical cycle (P 509953 -> 135878 ps). That is still one seed.
- **No C++ round under this rule.** The arms are Python. m14 must reproduce the Python, case for case: spec_delta_m14.txt plus the unit test.
- **F' >= 0 on final routes says nothing about intermediate routes.** F' gates, but no routed arm had an F' row below 0 at any round (no gating F' row appeared in negative_sized). The planted violations are the only F' failures shown.
- **Part (1) is shown neutral, not useful.** On real routes, HEAD's rows do not depend on the hash seed in the sample. Its effect is shown only on constructed graphs (unit case 8).
- **Part (3) moves no row of any rule** on the 128 routes (F / F') or on the if3 r1 route (all rules). Its 92 bench CARRY4 names were mis-unescaped at HEAD without consequence here. It matters for npnr's C++ parity, not for these verdicts.
- **GLS is the routed-delay GLS at SLOW_MAX and at the measured band, not board fidelity.** A delay that is too short under PVT is not excluded by it (CLAUDE.md). The lines this patch lets shrink are:
  - FASTRISE uack lines that HEAD's blind walk padded;
  - (sized F' only) FOLINK lines that F' alone measures.
  They are justified by the static rule (formal A124) and by the sign-off, not by silicon.
- **The census is static, on final routes made under HEAD's rule.** It predicts that no verdict moves. Only the sizing runs show what the patched rule then builds.

## 7. What main must do to land it

1. Wait for the v34c re-run to end and for npnr's m14, which carries the C++ side (spec_delta_m14.txt). Until m14 hashes the new bytes, the C++ round refuses this tree and every route falls back to the Python sizer (about 3x slower here).
2. **Decide F' sized vs gate-only.**
   - v341d_rule.patch makes F' sized + gating.
   - `alt_fprime_gate_only.patch`, applied on top, makes it gate-only. It is one hunk in corner_audit plus test 7a; rule code 349d36eebe26.
   - Sized: the sizer can repair an F' row, but lines that only F' measures shrink to the floor.
   - Gate-only: those lines stay "kept", but a negative F' row is unfixable (NOT CLEAN).
3. Apply at origin/claude/research's head: `git apply keep/patches/v341d_rule.patch`, or parts 1-5 in any order. Re-pin REV / REV34, rule_code and flow_code (v34_code.sh / pin_codes.sh).
   - Checked at the head when I finished, **72de0d610e4** (2026-12-25T07:58Z): `git apply --check` passes for the full patch and for each of parts 1-5 alone, and alt_fprime_gate_only.patch passes on top of the full patch.
   - Between 69707e22fee and 72de0d610e4 no touched file, rule path or flow path changed, so rule_code dc2a14e47be8 and flow code 72c0bd9be91b hold at that head.
4. Run research/data/signoff/v341d/tests/test_v341d_rule.py with its 5 NEGs, and polf's test_rule_f_polarity.py.
5. Not included (listed only):
   - npnr's sdf_unescape_all.patch parts 3-4 (C++ side);
   - kwin_start.patch;
   - trim_plan.py's own SIZED set, which lacks F' (and W, S). That file was not touched.

## 8. Files (keep/; MANIFEST.txt lists every file with its md5)

- patches/: v341d_rule.patch, part1-5, alt_fprime_gate_only.patch.
- rule_code.txt.
- spec_delta_m14.txt: the C++ delta beyond polf_spec_cxx.patch, covering F', elem_arc on every hop, WalkLimit, the F' print format, corner_audit wiring, the tie order, the unescape and the hashed files.
- tests/: the unit test and the outputs of every run of it; polf's test; cells/verify; run_unit.
- census/:
  - summary.txt, rows.tsv, xpolf.txt;
  - neg_route/;
  - tie/;
  - attr_if3r1/;
  - r1_sizer/.
- routed/<arm>/: result files, sizes, sizer rounds, compare_vs_<control>.txt, F_Fp_final_*, kwgate_annotate.txt, annotate logs.
- tc/: toolchain.sh logs.
- tools/: every script that produced a number here.
- PREDICTION.txt, PROGRESS.txt.
