# land341b: the v34.1b landing (FINAL, 2026-12-23 21:0xZ)
The harness refuses REPORT.md for helpers. This README and land341b's final message to main are the report.

Helper land341b was restarted after the 19:32Z requeue onto node3600, CPUs 16,80,18,82.
- Every routed number names its nextpnr:
  - Dynamatic start-tests: npnr_a21 e5015ac1c00ecc25.
  - Our rcache routes (tm12 / dd1 / cl1 s1) and carrydi's DI case: npnr_a18 8eb763d9512916cd.
- On this node, toolchain.sh passed for both binaries at 19:43Z (final/toolchain_a18.txt, final/toolchain_a21.txt).
- **Final: rule code 9e84d69e6af3. landing.patch md5 9fefcf081b796eba37f591ede4644f95, 36 files, at origin/claude/research d3421c97375.**

## 0. What main runs to land it
```
cd <a clean checkout of origin/claude/research at d3421c97375 or later; the commits after it must not touch the 36 files>
git apply $SHARED/helpers/land341b/keep/landing.patch          # plain; no --3way
bash research/tools/static/rule_code.sh .                       # must print rule_code=9e84d69e6af3
( . research/data/v33/v33_code.sh; v33_check ); echo rc=$?      # rc=0 (full checkout)
TESTS_TREE=$PWD bash $SHARED/helpers/land341b/keep/bin/run_unit2.sh $PWD final   # 45 tests (it pins CPUs 16,80,18,82: sed them)
python3 $SHARED/helpers/land341b/keep/bin/cmp_unit.py research/data/signoff/v34p1/landing_a/unit_v341a.txt /tmp/bot/tmp/l341b/out/unit_final.txt   # IDENTICAL 45/45
git add -A; git commit -F $SHARED/helpers/land341b/keep/COMMIT_MSG.txt   # (+ research/LOCK by the helper)
```
The landing tree's `git diff` md5 must be 9fefcf081b796eba37f591ede4644f95. That is the value at d3421c97375. The index
lines name blob ids, so it holds at a later head as long as none of the 36 files changed.

## 1. The stack, in order, with the rule code after each part (stacks/fin/stack.txt)
Every part is applied with plain `git apply`: no fuzz, no 3-way merge.
- Offsets only, and only at parts 5, 14, 15, 16 and 17.
- After each part, bin/stack2.sh records the rule code and runs route_body.sh's dynsta patch loop on a clean copy, under
  LC_ALL=C (bin/dynsta_loop.sh).

| # | part (keep/parts/) | md5 | files | rule code after | dynsta loop |
|---|---|---|---|---|---|
| 0 | base d3421c97375 | - | - | 38b998c0e8d1 | 9/9, set 79eab0fba0d5 |
| 1 | racehole_v34p1 | 6634ab17 | race_find.py, auto_size.sh, size_step.sh, rejudge_rule.sh, hold_fast.py | 095a98f12935 | 9/9 |
| 2 | carrydi_carry4_di_arcs | 53b88ac2 | xray_delay.py | 4dd267b28a30 | 8/9 (xray_delay.patch: the next part fixes it) |
| 3 | dynwave_dynsta_xray_delay_recut | 5de84b91 | dynsta/xray_delay.patch | 4dd267b28a30 | 9/9, 5771ea9150d8 |
| 4 | b2t_carrydi_tests (mine: carrydi's tests in the repo) | 2b2dae1a | research/tools/dynsil/carry4_di/*, test_xray_carry4_di_pip.sh | 4dd267b28a30 | 9/9 |
| 5 | dyntool_portb_readfirst | b716482e | fasm2net.py, xray_delay.py, gen.py, wrap38.py | dc87c9bcecf9 | 9/9 |
| 6 | b1_test_readfirst (mine) | 56a55489 | research/tools/dynsil/test_portb_readfirst.sh | dc87c9bcecf9 | 9/9 |
| 7 | dyntool_dynsta_clockband_landing | dd6d3965 | dynsta/dyn_sta.patch, dynsta_cols.patch, test_dynsta_clockband.sh | dc87c9bcecf9 | 9/9, 902edb1d502b |
| 8 | dynwave_route_body_lc_all | 1621045b | route_body.sh, test_body_locale.sh | dc87c9bcecf9 | 9/9 |
| 9 | b5_ceret_both (mine, audit V-14) | 8156bb5e | ceret_gate.py, rejudge_rule.sh, auto_size.sh, test_ceret_both.py | 3274dc908f5d | 9/9 |
| 10 | b6_v4_size_step (mine, audit V-4, sizer half) | d59534ad | rule_code.sh | ff9d9f9cd8f1 | 9/9 |
| 11 | rev2fix P1_unread_cut_gate | 1e19f9f4 | tighten.py, corner_audit.py | 63a985f5fe42 | 9/9 |
| 12 | rev2fix P2_ixclose_early | 37d2481b | corner_audit.py | e393dfe76d8d | 9/9 |
| 13 | rev2fix P3_minmax_sort | 56fffed1 | signoff_audit.py, signoff_size.py | 63459ebf4733 | 9/9 |
| 14 | rev2fix P4_minmiss_gate | c46763b1 | corner_audit.py, signoff_size.py, signoff_audit.py | 3d6a352b4c89 | 9/9 |
| 15 | synth11 sdf_unescape | 59285d05 | xray_delay.py, fasm2net.py | 3a6cfed80937 | 9/9 |
| 16 | divack4_main | 6add8ca1 | bdc/compute.py, corner_audit.py, research/data/v33/fingerprints.txt, research/data/signoff/tests/ackcut_checks_test.py | 35edfb1115c2 | 9/9 |
| 17 | divack4_d12 (separable) | 3b80f9b0 | corner_audit.py, research/data/signoff/tests/ix_d12_test.py | **9e84d69e6af3** | 9/9, **902edb1d502b** |

The intermediate stacks are kept in stacks/:
- n6r: parts 1-10 at 8cca605118d, a916bd82;
- n7: parts 1-14 at 2fa02a000fd, d255e44a;
- n8: parts 1-15, 5669359c;
- fin: parts 1-17.

My own parts b1 and b6 were rebuilt byte-identical after the requeue. b5 was re-cut against the real stacked state:
- md5 31d39984 -> 8156bb5e;
- the stacked tree is identical (the n6 landing md5 a916bd82 was reproduced).

divack4's own codes (fc29d9507b16 / aa79ea668453) are for n7 + main (+ D12), without sdf_unescape. Here sdf_unescape comes
before them, so the codes differ.

## 2. Checks at the FINAL stack (checks/fin/, divack4/, sdf_unescape/, rev2fix_fin/; full checkout at d3421c97375)
Every new test was also run against HEAD's code, and FAILS there (checks/head/: 8 of 8).

**land34's 45 unit tests** (run_unit2.sh; CPUs 16,80,18,82; TESTS_TREE = the stack): exit codes IDENTICAL to unit_v341a,
45 / 45. The same holds on n6r, n7, n7f and the final stack. No test moved.

**racehole:** test_race_disc, test_race_unset and test_hold_cov PASS. test_hold_cov was run with racehole's dyn_sta.patch
and with the stack's re-cut.

**carrydi:** test_carry4_di.sh PASS (POS o5 / x / unk; NEG noroute / noiopath exit 2), from its in-repo path. The pip test
also PASSes. Both were re-run after rev2fix and after sdf_unescape, which both edit files these tests read.

**READ_FIRST** (test_portb_readfirst.sh): PASS. HEAD: TypeError.

**Clock band** (test_dynsta_clockband.sh, on a clean copy with the dynsta loop applied): PASS, 1796.0 / 1235.0, NEGs
refuse. HEAD gives 1766.0 / 1250.0.

**dynwave's four guard lines** (its dynrj341b drafts, on the patched copy): 4 / 4 present. HEAD: 1 / 4.

**ceret_both:** PASS.

**V-4 NEG:** one comment line in size_step.sh moves the code (9e84d69e6af3 -> 5334808877a6). Restored, it is 9e84d69e6af3
again.

**LC_ALL** (test_body_locale.sh): PASS, 902edb1d502b under both C and en_US.utf8. NEG with HEAD's route_body.sh: FAIL
(en_US 759b9957b020).
- Run on the landing minus research/data/{signoff,v33} (stacks/fin/landing_body.patch, 33 of 36 files): the test's
  reset() cleans only research/tools and cells, so it cannot apply a patch with new files elsewhere twice.
- Worth knowing for the next landing that adds data or tests.

**v33_check:** rc 0. NEG (HEAD's bdc/compute.py with the new fingerprints): rc 1, digitdiv emits 20898c34, v33 wants
62eca274.

**Dynamatic patch loop from a clean copy:** 9 / 9 after every part except part 2 alone. Set 902edb1d502b.

**divack4:**
- ackcut_checks_test.py: 16 / 16. On n7 it fails: corner_audit has no ack_cut.
- ix_d12_test.py: PASS. FAIL on the final tree minus D12, and on n7.

**rev2fix** (rcache tm12 / dd1 / cl1 s1, signoff_size.py --no-size with rule()'s knobs, both corners):
- At n7, every verdict.tsv is byte-identical to rev2fix's own HEAD and stack runs (6 / 6).
- HEAD -> stack: only Ix rows move, 176 / 176, all down (SLOW -70..-177 ps, FAST -29..-74 ps). No status changes. The
  same holds with the stack's DI xray.sdf.
- NEG1 (unread arc line): HEAD goes CLEAN at SLOW. The stack GATEs (G 1) at both corners.
- Cone limit 20: HEAD is silent. The stack gives G 4.
- NEG4 (MIN-map misses): HEAD is silent. The stack gives X 1.
- twin-order FAST: HEAD has 3 / 7 / 4 arcs with negative credit; the stack has 0.
- test_ixclose: HEAD FAIL, stack PASS, on tm12 (6 controllers) and dd1 (34). rev2fix reports 33 on dd1 with different close
  values; its input SDF is not named, and I did not reproduce it on 4 SDFs I tried. The PASS / FAIL direction is the same
  on all of them.
- At the final stack: NEG1 / cut / NEG4 gate, twin and ixclose PASS, and the base verdict / negative_sized / signoff_rows
  are byte-identical to n8's on 3 routes x 2 corners. So divack and D12 move none of these rows: dd1's cached route
  predates the LUT6_2 uhold.

**sdf_unescape** (synth11; keep/tests/test_sdf_unescape.py, mine):
- What the test checks: TREE's xray_delay.py and fasm2net.py on the route.
  - Cells with a backslash name: tm12 / dd1 / cl1 each have the harness's 92 (80 LUT halves + 12 CARRY4).
  - X: their IOPATHs must not stay nextpnr-nominal (a:a:a).
  - F: their BELs must have a fasm.sdf CELL entry, and their inter-slice inputs must not be 0 ps.
- HEAD and n7: 232 / 232 IOPATHs nominal; 52 / 52 BELs without an entry; 80 / 80 inputs at 0 ps. FAIL on all 3 routes.
- n8 and the final stack: 0 / 0 / 0. PASS on all 3 routes.
- NEG, a mutant that does not un-escape at all: FAIL (every escaped name misses).
- n7 vs n8 (bin/sdfu_diff.py): xray.sdf differs on 1004 lines and fasm.sdf on 1036 per route, every one on a backslash
  cell. NEG, n8 vs the mutant: about 70k lines off those cells, reported.
- Static verdict / negative_sized / signoff_rows: byte-identical, n7 vs n8, on 3 routes x 2 corners.
- Dynamatic: build38 netlists DO have kernel cells with backslash names:
  - iir s1 x2: 6 DSP48E1 (dut.muli*);
  - single_loop s1 x2: 7 SLICE_LUTX + 2 CARRY4 (dut.cmpi0's compare) + 3 DSP48E1.

  Their rows were NOT optimistic. gls38.sh step 0 (sanitize_names.py) already renames those cells before xray_delay /
  fasm2net. f22clk 342 and f20clk 489 at n8 are field for field the n3 rows. Without the sanitizer, the fix does change
  their xray.sdf (dynx remakes: md5 0b512f4b -> 10feb8c1, 4f7fd376 -> 8fa2836b).

## 3. Start-tests (farm-like: a full fresh worktree at origin/claude/research, the landing applied, cloud/fixtures/frontend, JOBS=2)
| stack | task | result | CPUs / wall / RSS |
|---|---|---|---|
| n6r | f22clk 342 (iir x2) | = n3 row field for field (sta_meas_old 4344.7, sta_meas 4374.1, fasm abdddb055aea, npsdf 7c356207925e, hold FAIL -134, ctl ok/ok), patches=902edb1d502b | 16,18 / 4:08 / 1.8 GB |
| n6r | portb 672 (video_filter x2, WRAP38_PORTB=1) | = portb672_b123 row except patches= (fasm fcee717ef0c5, npsdf b087aef1a6ce, sta 7366.3, hold FAIL -33 / 3 pins, ctl ok/ok); PREDICTION 7 held | 80,82 / 7:16 / 3.8 GB |
| n7 | f22clk 342 | = n3 row | 80,82 / 3:16 |
| n8 | f22clk 342, f20clk 489 (single_loop x2) | = n3 rows (489: 6907.1 / 6914.2, fasm 244cf9db0529) | 80,82 + 16,18 |
| **fin** | **f22clk 342** | **= n3 row field for field, patches=902edb1d502b, landing md5 9fefcf081b79 at d3421c9737** | 80,82 / 5:11 / 1.8 GB |

## 4. What is in, what is out, and why
- IN: all 17 parts above. Every one passes its own test (FAIL at HEAD, PASS on the stack, NEG fails) by 20:48Z. D12 is the
  last part and separable: reverse it with `git apply -R keep/parts/divack4_d12.patch` on the landed tree. The code
  without D12 is 35edfb1115c2.
- OUT (v34.1c):
  - The V-4 suite-verdict half. A verdict code needs the whole bench / GLS / generator list; in RULE_PATHS it would refuse
    every re-judge row after any bench edit.
  - dyntool's own DI test. It fails on carrydi's patch by design (its synthetic route has no ROUTING pips), and carrydi's
    test_carry4_di.sh replaces it.
  - The other 25 `replace("\\", "")` sites synth11 lists (gen.py, match.py, tighten.py ...). Only the two proven ones are
    fixed here. npnr should audit the rest.
  - synth11's synth_arm.patch: a flow knob, not part of this landing.

## 5. Memo keys, pins, and drafts that must be re-cut
- Rule code 38b998c0e8d1 -> 9e84d69e6af3. **v34flow: re-pin V34_RULE_CODE to 9e84d69e6af3.** v34's flow_code moves
  too; synth11 says sdf_unescape alone moves it. I did not compute it.
- dynsta patch-set md5 in dynbuf result rows (patches=): 79eab0fba0d5 -> 902edb1d502b. The last four parts leave it
  unchanged.
- **dynwave's drafts:** the four guard lines find their tokens on the final tree (4 / 4), and their statement "902edb1d502b
  if nothing else in dynsta moves" holds. No re-cut is needed. Check at filing that origin carries v34.1b.
- rck_key moves. It covers corner_audit.py, cells/verify/tighten.py, signoff_size.py, signoff_audit.py, xray_delay.py,
  ceret_neg_I.txt and the rule() text.
- stk_key and vck_key move (the cells/gls tree: xray_delay.py, fasm2net.py, gen.py).
- Routes' xray.sdf content moves:
  - CARRY4 DI arcs (tm12 132, dd1 2462, cl1 1442 IOPATH DI lines at the final stack);
  - the 92 harness backslash cells now carry prjxray arcs.
- No AUTO_CKPT flow may straddle the landing.
- research/tools/dyn38c/pin38.sh: the pin commit is unchanged. It is the oldest commit whose pinned trees match, so a new
  tip cannot change it. It was checked on a simulated landing commit earlier today, with READ_FIRST's wrap38.py and
  cells/gls changed (checks/pin38.txt: ea374ddf62). It was not re-run on the final stack.
- Validation Dynamatic rows (vdyn.sh at the pin) keep the pin's model: no DI arcs, port B WRITE_FIRST.
- Emission: divack's bdc/compute.py changes the netlists of 8 kernels: digitdiv, digitsum, divmods, divmodu, expint,
  if_loop_3, prime and test_divui (divack4 emitcmp.tsv; 11 fixture files). Their routes need re-routing before their rows
  show the LUT6_2 uhold. v33 fingerprints are updated (v33_check rc 0); v32_check refuses a divack head by design.
- Rows of WRAP38_PORTB routes get a new bitstream (READ_FIRST): do not mix their rows across v34.1b.

## 6. What this does NOT show
- No route was rebuilt, sized or GLS-simulated under v34.1b. Every check here is a unit or constructed test, a static
  re-judge of 3 cached routes (n = 1 seed per kernel), or one Dynamatic start-test.
- No CLEAN divider route. divack4 expects prime's gain lost wherever rule A's bound is positive (pr_R1 +512 / +402 ps).
- The C++ rulec is untouched. Its equality with the Python breaks where Ix rows exist (P2) and where P1 / P4 gate rows
  appear.
- sdf_unescape: on shipped routes it changes only harness cells. Its effect on kernel timing shows only with abc9-style
  names (synth11's varshift A1: 66 kernel LUTs).

## 7. Files in keep/
- landing.patch: FINAL. MANIFEST.txt: part, md5, files, rule code after. COMMIT_MSG.txt.
- parts/: the 17 parts.
- stacks/{n6r,n7,n8,fin}: landing.patch, stack.txt, rule codes.
- checks/: fin, n7, n7f, n6r, head, rev2fix, rev2fix_fin, divack4, sdf_unescape.
- st/: start-test rows.
- tests/: test_sdf_unescape.py, test_ceret_both.py, test_portb_readfirst.sh, rev2fix/.
- bin/: stack2.sh, dynsta_loop.sh, checks.sh, final.sh, run_unit2.sh, cmp_unit.py, cmp_row.py, st2.sh, r2f_one.sh,
  mkxray.sh, sdfu_diff.py. The older stack.sh, st.sh and run_unit.sh pin CPUs 16,17.
- PREDICTION.txt: addendum 7 (portb 672 at n6r) held.
- Superseded: stacks/n3, n5, n6 (the interim before the requeue).
