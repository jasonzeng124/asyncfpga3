# memtree2p: what was done and what it shows (helper memtree2p, 2026-12-23 19:40Z-; times from date -u)
(The harness refused REPORT.md; this file is the report.)

Brief: $SHARED/helpers/memtree2p/BRIEF.md (heldout5's proposal 2, lost in the 19:32Z requeue before its routed start-test).
Every routed number below: npnr_a21 **e5015ac1c00ecc25** (cells/verify/toolchain.sh with BD_NPNR_REQUIRE=a21: rc 0,
starttest/toolchain_a21.txt). Local runs on CPUs 53,117 (one core and its sibling), TMPDIR=/tmp/bot/tmp/m2p.

## 1. The patch (t2p.patch = research_data_heldout5/t2p.patch)
- md5 **8bfa16df0c95322491a45d46d6c2929d**, byte-identical to heldout5's: bdc/ did not change from c100d8aad5 to
  8cca605118d or to 9859dca1bb5 (origin head at 20:30Z). `git apply --check` passes at 8cca605118d and 9859dca1bb5.
- ONE knob: **BDC_MEM_TREE2P** (the A/B arm's define; it acts only under the flow's BDC_MEM_2PORT=1, which is on).
- bdc/emit.py is a rule path: arm rule code 9f881ef517ee vs 38b998c0e8d1 at 8cca605118d; on land341b's stack n7
  d01a21cbf46b vs 3d6a352b4c89. A landing moves the rule code.

## 2. Census at 8cca605118d (census/)
v32_emit's environment over cloud/fixtures frontend / _u4 / _p8 / _u8: 166 fixture files, 123 emit, the same 43 refused in
all three runs. Knob unset (patched): **123 / 123 byte-identical** to HEAD unpatched. Knob set: **121 / 123**; exactly
test_memory_10 (9056abb5 -> 5dcf5804) and test_memory_18 (04285b92 -> 22faf77c) change; only those two print the
BDC_MEM_TREE2P port line. Matches census.tsv.

## 3. Start-test 1: the approved task (starttest/)
test_memory_18 s1 x2 t2p through heldout5's t2p_ab.sh at 8cca605118d (full local clone + research/data/heldout5 committed
locally, as the farm would see it). 19:45:30Z -> 20:26:51Z (41:20 wall, 4327 s user), maxrss 1.8 GB.
- `status=PASS draws=2/2 rule=clean it=0 bits=EQUIVALENT ffmux-clean so_slow=CLEAN(a4/-751,b0,c0,g0,dip0)
  so_fast=CLEAN(a7/-586,b0,c0,g0,dip0) ctl_fail=ok ctl_flip=ok kwin=1149029 kwtail=244854/101670 collision_files=0`
  (sdf 08ca8b85, luts 820, lat_max_cyc 17; sim gensim@5384c269). Both SLOW vertices PASS 4/4 against the C (oracle_mem.sh,
  arrays read back, GATE_NRUNS 3). The (a) rows below 0 are the non-gating variant; gating (b) and G are 0 at both corners.
- In-place sizer: 4 rounds, clean at round 4, kernel elements 256 -> 186 (CERET ok, worst guarded 123 ps).
- built_from: lane head = the local t2p commit, compiled kernel.v 22faf77c (= census), routed netlist 1 bdc_memport_2parb + 2 bd_mem2p.
- **Kernel-only window vs HEAD: NOT AVAILABLE.** No test_memory_18 (or _10) route is in $SHARED/rcache (128 entries, all a18,
  other kernels). The only control is the refresh's row (section 5).
- PREDICTION addendum 1 (stamped 19:45:01Z, before launch): every item held (PASS, CLEAN, collision 0, kwin 1149029 inside
  650000-1500000, wall inside 40-120 min) except one: I predicted DCO_B would carry a margin row; it has none (section 4).

## 4. RAMB18 port B, read explicitly (starttest/signoff/{slow,fast}.tsv; gating variant (b), ps)
| line | rule | SLOW | FAST |
|---|---|---|---|
| umem0 port-B setup (DSETUP_B = 8 el.) | B "uram #2" | +1247 | +94 |
| umem1 port-B setup (DSETUP_B = 6 el.) | B "uram #2" | +1246 | +120 |
| umem0 usetup_b fast-fall flush | F | +2784 | +1209 |
| umem1 usetup_b fast-fall flush | F | +2423 | +1067 |
| umem0 / umem1 DCO_B (uco_b = 1 el. each) | **none** | - | - |
- **Finding (inherited, not new to this patch): DCO_B is audited by no rule.** tighten.py rule A: "uco_b ... not an outgoing
  request -- see rule B or C"; rule C / Ch read only lines ending ".uco"; the gap triage lists nothing (B gate rows 0). So the
  sizer floored uco_b 12 -> 1 element on both RAMs. Its job (bd_mem2p.v header: port B's payload hold after the write edge,
  and the clock-high width) is checked only by the GLS hold windows; there is no RAMB18 minimum-pulse-width model. Same code
  path for every landed BDC_MEM_2PORT route (LS pair, pstore, bank). Written up as Q4 in formal_question_addendum.md.
- **The collision race (formal Q2), measured** (starttest/fast_min/): the shipped route, every arc at FAST_MIN, with a
  private trace of each RAM clock edge (diagnostic rt_ext.c writing to a side file; the control run from the unmodified tree
  has an identical run.log): PASS 4/4, 0 RAMB18 lines (no collision, no port-A/B setup or hold violation). Same-word port-A
  access -> port-B write: min **26536 / 27160 ps** (two RAMs, 36 writes each; UG473 3000 ps: 0 pairs under it); any port-A
  clock -> next port-B clock min 16366 ps; port-B clock high min 2048 ps (port A 5442). One route, one corner, the model:
  data for Q2, not a bound. (corner_tri.py fast refuses this route's SDF: one INTERCONNECT has FAST_MIN 387 > FAST_MAX 327;
  so the fast vertices were not simulated; suite_one only simulates SLOW vertices anyway.)

## 5. The A/B re-cut (research_data_heldout5/; NOT filed)
- Control = the v34 refresh's own tm10 / tm18 x2 rows, seeds 1-4 (v34flow's tasks_v34.txt rows 83, 167-169 / 86, 170-172,
  all in wave 1's single part v34w1s_*), at the refresh's rule code. 8 arm tasks (tasks_t2p_v34.txt).
- t2p_v34.sh (arm task): checks the checkout is the refresh's code (v34_check) at CTL_RULE_CODE; finds the refresh row;
  makes a private tree with t2p.patch committed; requires the arm's rule-code listing to differ from the control's in
  bdc/emit.py only and the flow code to be unchanged; re-pins v34_code.sh there (not a flow path); checks the arm emission =
  census; runs the refresh's v34_build.sh on that row with BDC_MEM_TREE2P=1; afterwards refuses a build whose kernel.v or
  netlist is not the arm's; appends arm tokens before " || suite: ".
- memtree2p_ab_request.DRAFT.sh: `array=1-8 cores=2 mem=16G time=@TIME@`, `CTL_RULE_CODE=@V34_RULE_CODE@` (both filled at
  filing; filing checks 1-4 in its header).
- pair_v34.py (reader) + test_pair_v34.sh: 10 / 10 (NEGs: lost PASS, collision, a NOT-CLEAN corner, a slow kernel, a control
  row at another rule code, an undeclared duplicate, the suite part's status not read as the refresh's).
- Stub plumbing test (stubtest/, no route): 7 / 7 (P1 / P2 arm rows; NEGs refuse: body unsets the knob, wrong / unset
  CTL_RULE_CODE, no refresh row, a patch touching a second rule path).
- PREDICTION.md kept; addenda 1 (19:45:01Z), 2 (20:13:18Z), 3 (20:31:32Z) appended, each stamped before what it predicts.
  Figure and decision rule unchanged (kwin= as stamped; kwin_smax_ps / kwin_meas_ps beside it).
- **Start-test 2** (the re-cut request itself, task 1 = refresh row 86; starttest2/) at 2fa02a000fd + land341b stack n7
  (landing.patch d255e44a, rule 3d6a352b4c89) + v34flow's research_data_v34 (v34_build.sh c4f4f0e5; pin_codes.sh locally:
  flow ba4bcfa2bbfb, not v34flow's 0922a5a1e6ec):
@ST2@
- **Gates before filing:** formal's answer (heldout5's Q1-Q3 + Q4); the refresh filed at the same rule code (fill
  @V34_RULE_CODE@ with its V34_RULE_CODE; if v34.1b's final code differs from 3d6a352b4c89, start-test 2 is plumbing only).

## 6. What this does NOT show
- No speed figure: no control row exists yet for tm18 s1 under either rule code; kwin values are levels, not ratios.
- One seed of one kernel routed; tm10 not routed (census and heldout5's RTL cover it).
- The FAST_MIN trace bounds nothing beyond this route and the GLS model; formal's Q2 decides.

## 7. To land (main)
- research/data/heldout5/ = research_data_heldout5/ (t2p.patch, PREDICTION.md, README.md, census.tsv, t2p_v34.sh,
  tasks_t2p_v34.txt, pair_v34.py, test_pair_v34.sh, the re-cut DRAFT, heldout5's t2p_ab.sh / tasks.txt kept as start-test
  1's body); research/data/heldout5/starttest/ = starttest/; starttest2/ = starttest2/; census_8cca605118d/ = census/;
  stubtest/ = stubtest/. No code lands (bdc unchanged until the A/B adopts).
- Post formal_question_addendum.md with heldout5's keep/formal_question.md.
- File the request only after formal's answer, with the refresh's rule code and @TIME@ filled.
