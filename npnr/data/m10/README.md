# m10: npnr-m9 + npnr-v34b, the one line that ships

A helper run on 2026-12-23, 22:43 UTC to 00:55 UTC (12-24). Predictions: `scratch/m10/PREDICT.txt`, written after the merge and before
any check result (scored in sections 4 and 5). Bulk: `runs/m10/` (not backed up). Scripts: `scratch/m10/`.

STATUS: **done; every check of the brief ran** (results in section 4; two predictions missed, section 5). Branch head **aa3449b3** (`npnr-m10`, local, never pushed), worktree `runs/m10/npnr`.

## 1. The branch

`git -C nextpnr worktree add -b npnr-m10 <absolute path runs/m10/npnr> npnr-m9`, then:

| commit | what |
|---|---|
| `69713225` | merge npnr-v34b (5960a99c) into npnr-m9 (56bf4b35); the conflicts resolved (section 2); run_so gets v34b's missing-JSON refusal (2.3) |
| `aa3449b3` | v34b's residue tolerance at the sign-off's and A'j's own decisions, counted (section 3.1); the sign-off's corner label b1_c0_i0 (3.2) |

**Patch:** `repo/npnr/patches/m10/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m10` (64 files, 31216 lines),
sha256 **`ee7a7277362a1de41443d6a07f0ec7bc442a9fa311bacca47a472df04b5b5b39`** (not committed: the caller commits).

npnr-m9 and npnr-v34b are both ancestors of npnr-m10. git found two merge bases, npnr-m5b fa4b9d09 and npnr-m6 f59f67fc
(a recursive merge). Against npnr-m9: 27 files, +3092 / -273; against npnr-v34b: 33 files, +4278 / -267; against
e79c6b16: 64 files, +30410 / -15.

## 2. The merge: conflicts and resolutions

Eight files conflicted, 29 regions (`git merge-tree`: line_size.cc 12, rulec_round.cc 6, Makefile 5, family.cmake 2,
.gitignore, rulec_size.cc, rulec_size_cli.cc, xray_rc.cc 1 each); git merged the rest by itself (common/*, arch.*, hold_fix.cc, race*.{h,cc},
rulec_round.h, rulec_size.h, xray_rc_core.*).

### 2.1 line_size.cc (12 regions here; the brief expected fix2's 14)
**v34b's side in every region**, as fix2's trial merge found, then m9's own additions put back on it:
- v34b: the round is always in-process; NEXTPNR_SIZER_INPROC, NEXTPNR_SIZER_XRAY and NEXTPNR_SIZER_XRAY_NEGCTL are gone
  (with SizerXray's `on` / `inproc` flags and the stale:R / skip:R plant of the negative control); its header text.
- m9 (M7): the in-memory arcs.tsv hand-over to the races: `SizerXray::arcs_text` (reset with the round, set beside
  `sdf_text` after the files are written and checked), passed to `rulec::run_round(..., sx.arcs_text)`. git had already
  carried `sx.arcs_text.reset()` in sizeLines.
- m9 (fix2): `#include "rulec/rulec_stepcmd.h"` and `check_step_command` on `rulec::step_command_refusal` (it auto-merged:
  v34b had not touched it).
- The test hooks stay compile-time only (`#ifdef NPNR_TEST_HOOKS`, v34b's regions).
- The header now says what m10 checks (c100d8aad5's REV for the band step, REV34 for the sign-off, chosen by the step's
  RULE_CORNERS; race scripts by check_race_rev), lists fix2's hooks (XRAY_RC_NEGCTL=pip|fanout, NEXTPNR_XRAY_SDF,
  RULEC_TRACE / RULEC_SENS_LIMIT) and that `NEXTPNR_SIZER_INPROC_RACE=script` is gone.
- `git diff npnr-v34b npnr-m10 -- xilinx/line_size.cc` is exactly those additions.

### 2.2 rulec_round.cc (6 regions)
- **run_bash / RACE_SCRIPT:** v34b removed both. m9 needs `run_bash`: the sign-off runs research's
  `signoff_netsplit.py` and `signoff_size.py --dip-gate` through it. So run_bash is kept (with `<sys/wait.h>`, which the
  auto-merge had dropped on v34b's side) and **RACE_SCRIPT is dropped**.
- **The race stage's `=script` branch: v34b's** (no branch; the C++ races always), as m8 README section 5 said. In m9 it
  was read only in test builds; now no build reads NEXTPNR_SIZER_INPROC_RACE (strings, 4.0).
- **REV / REV34 / RESEARCH_PIN: m9's** (c100d8aad5, REV34 for the sign-off), with the two `=script` sentences taken out
  of the REV comment.
- **json_path and run_band's netlist line: m9's text, which already was** M7b's
  `nojson_test ? read_netlist(json_path) : netlist_of(docp, json_path)` **plus v34b's refusal** `if (!nl.present) throw
  RoundUnsupported("routed JSON ... missing")`: m9's side already held both, so it was kept.

### 2.3 Semantic: run_so had no missing-JSON refusal (fixed in the merge commit)
M5c-2's sign-off band (`run_so`) reads `read_netlist(json_path)` with no check, so under RULE_CORNERS="slow fast" (every
c100d8aad5 round) the test hook `NEXTPNR_SIZER_INPROC_FAIL=R:nojson` -- or any future path that loses the JSON -- would run
the sign-off on an empty netlist (no rule J, no bd_link_dc scan, no A'j netlist reads), silently. Now the same refusal
as run_band (the round falls back, loudly). Exercised by lane e4 (4.3).

### 2.4 The rest
- **family.cmake, rulec/Makefile, rulec/.gitignore:** m9's lists (rulec_signoff.cc, rulec_verdict.cc, fix2's
  rulec_unit_test target, its .gitignore line and `clean` line), v34b's comments merged (hold_fix.cc and race_pad.cc
  among the test-hook files; race_cli's NEXTPNR_SIZER_INPROC_RACE_NEGCTL among the drivers' hooks).
- **rulec_size.cc:** v34b's (its residue tolerance and notes: the verdict row margin, the Ix margin, the pad's need and credit).
- **rulec_size_cli.cc:** m9's (it already had v34b's `--json` refusal, through M7b).
- **xray_rc.cc:** v34b's (`hook_options()` inside the same `#ifdef NPNR_TEST_HOOKS`).
- **race*.cc / race.h:** git merged them; the result equals m9's but one comment in race.h (v34b's wording of from_env's).

## 3. The m10 commit (aa3449b3)

### 3.1 The residue tolerance at the sign-off's own decisions
v34b's tolerance (`Sizer::below_slack`, `tol()` = 1e-6 ps in the flow build, 0 in the compat build) sits in the Sizer's
loop, which the sign-off's (b) margins already go through. What the sign-off and A'j decide before that, on sums of the
run's weights, compared exactly. Each is now tolerant in the flow build and exact in the compat build (no knob):

| where | decision | exact | flow build |
|---|---|---|---|
| rulec_signoff.cc so_b_value, rule E | the bridge credit applies only if the captured prefix's MIN equals the row's tc | `tmin != tc` | `abs(tmin - tc) > tol` |
| so_b_value, rules A / B | which check() record is the row's (its (a) = the row's (a)) | `!=` | differ by more than tol |
| so_pair_min (A / B) | a replayed pair binds below the minimum so far | `v < best` | `v < best - tol` (the first of equals) |
| so_b_value, C / Ch / S best_of | the best start, by (value, start name) | value ties exact | values within tol tie: the name decides |
| so_b_value, S | the binding part, min((vb, credit, base, how)) | exact | vb and credit within tol tie |
| rulec_ctx.h check() | a pair is replayed when its (a) is below m* + bridge* + SO_CAP | `q.m >= thr` skips | `q.m >= thr - tol` skips (at the bound) |
| rulec_aprime.cc A'j | the knob: the credited margin equals the own-request bound | `m_own == m` | within tol |
| A'j | the credited guard: the credited capture later than the own one | `t_e > t_o` | `t_e > t_o + tol` |
| A'j | the sibling floor (max), the candidate (min by value, name, ...), the worst pair (min) | exact | the first of equals within tol |

A'j's lines are shared with the band rule; there the band round is unreachable with the hash check on (REV is
c100d8aad5's, whose step is the sign-off), so in the flow they act under the sign-off only.

**Counting.** `rulec::ResidueLog` (rulec.h): every comparison where the tolerant and exact answers disagree is recorded
as a distinct text ("what difference key"), so FULL and INCR runs and any thread count give the same set. It is written:
- in report.txt, after v34b's Sizer line: `residue (full precision), the rule's own comparisons: N decision(s) within
  1e-06 ps of their bound read as at the bound:` and the first 8;
- in pnr.log, per band or corner: `band B: floating-point residue: ...` (v34b's Sizer count and the new set). The
  sign-off's corners (run_so) had no residue line at all in the merge; now they log as run_band does.
- rulec_size --signoff writes the same report lines.

### 3.2 The corner label
`run_so` wrote `so.corner_name = "b1_c1_i0.20"`; corner_audit.py names its corner `"b%g_c%s_i%s" % (band, "1" if
a.cell else "0", "+".join(inst bands) or "0")` (CA:2180), and signoff_size.py runs it with `--uniform 1`, no cell and no
instance band: **b1_c0_i0**, which research's ca/rule*/sizes.vh headers say. Now run_so and `rulec_size --signoff`
write b1_c0_i0. (rulec_size --signoff's per-corner sizes.vh is now byte-equal to the Python's, check 1.)

## 4. Checks

All on the desktop, my processes pinned to CPUs 6-7 under `nice -n 10` (the desktop's load was 5-10 from other
sessions throughout; timings are under that load), flow lanes one at a time under `flock scratch/arm.lock`. Bulk in
`runs/m10/` (pruned or deleted once recorded; results quoted here). P# = the prediction in PREDICT.txt, scored at the end
of each item: **hit** / **miss**.

### 4.0 Builds and binaries
- The standalone drivers (`make -C xilinx/rulec`, -j2): **0 warnings** (twice: before and after the label edit).
- build/m10 (flow), build/m10c (`-DRULEC_PY_COMPAT=ON`), build/m10t (`-DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON`), new
  dirs with build/dev's configuration, -j2: rc 0, 379 / 343 / 379 s, **0 warnings** each, worktree clean at aa3449b3.
  Installed as new **tc/m10, tc/m10c, tc/m10t** (tc/m9's layout: symlinks to the installed toolchain; our binary and export.sh are files, 173 MB each).

| toolchain | sha256 of nextpnr-xilinx |
|---|---|
| tc/m10 (flow) | `39739e7a8028e533b9ae57e2aff44d11e9ba1c56e7c17d8d13d5ec2fa6eefecc` |
| tc/m10c (compat) | `b01ded57b48b4faec6e67bcac86c3c907d87b418893fa7315a73db18ac5b9774` |
| tc/m10t (compat + test hooks) | `1b78d58b06350f808848f95eb80cd10e167705f2d7dc278e1480e92e9fcfdef0` |

- `TC=<dir> cells/verify/toolchain.sh` (BD_TOOLCHAIN_LOG in runs/m10), from claude/npnr's tree and from research's
  c100d8aad5 tree: rc 0, **10 / 10 ok** on each of the three (6 runs).
- Strings (`scratch/m10/literals_m10.sh`, `runs/m10/literals.txt`): v34b's 7 fingerprint literals, the sign-off's two
  and m10's residue line in each binary:

| binary | v34b's 7 | "the v34 sign-off at %s" | "join dip gate (research's signoff_size.py --dip-gate): " | m10's "decision(s) of the rule's own (sign-off credits, A'j)" |
|---|---|---|---|---|
| tc/m10, tc/m10c, tc/m10t | 7 / 7 | yes | yes | yes |
| tc/m9, tc/m9c | 2 / 7 (race, verdict) | yes | yes | no |
| tc/v34b | 7 / 7 | **no** | **no** | no |
| tc/a21, installed (6460a077) | 0 / 7 | no | no | no |

  Hook names in the strings: tc/m10 and tc/m10c hold none but four dead strings: `RULEC_TRACE verify %d:%s` (a trace
  format, as v34b), `nojson` (the hook's value text, as v34b), `so_dip_plant` and `so_c_plant` (M5c-2's sign-off
  negative-control names, as tc/m9; read only under NPNR_TEST_HOOKS). **NEXTPNR_SIZER_INPROC_RACE, NEXTPNR_SIZER_INPROC
  and NEXTPNR_SIZER_XRAY are in no m10 binary** (tc/m9 has both of the latter); tc/m10t holds the test hooks (19 variable names).
- The farm's source path (`scratch/m10/srcchk_m10.sh`, v34b's srcchk): upstream bfdeaf7c + the repo's 10 nextpnr patches
  in np_build's order + the m10 patch = `git archive npnr-m10`: diff -r rc 0, 1076 files, **0 lines**.
- P0: compile with no further fix (hit), 0 warnings (hit), toolchain 10 / 10 (hit), literals (hit), hook names (hit),
  RACE gone (hit).

### 4.1 m9's offline checks with m10's compat tools (`scratch/m10/checks_m10.sh`, `runs/m10/checks.log`)
- **cmp34** (M5c-2's tm_r1-4, cl_r1, cl_r4 at research c100d8aad5, slow and fast, `--py-round`): **0 DIFFER lines**;
  12 / 12 corner runs RESULT SAME (families E, A, B, J, C, Ch, S; every run matched), sizes.vh / negative_sized SAME
  12 / 12, merged sizes.vh SAME 6 / 6, the dip gate's joindip / dip.tsv SAME. `runs/m10/cmp_a1.txt` equals m9's
  cmp_a1.txt line for line once rc / time lines are left out. P1 cmp34: hit.
- **verdict.tsv:** every corner run's verdict.tsv equals m9's (the tree comparison below), which m9 found byte-equal to
  the Python on all 12 (m9 README 1b): so = the Python, 12 / 12. P1 verdict: hit.
- **The label, new:** rulec_size --signoff's per-corner sizes.vh is now **byte-equal to the Python's** (runs/m5c2/ref1a
  rule_{slow,fast}/sizes.vh, header included) on **12 / 12** corner runs; m9's differed in each (its header said
  b1_c1_i0.20).
- **soincr** (tm_r1, cl_r1; `--mode check`, INCR checked against FULL inside the run, and threads 2 against 1): 66 / 67
  runs checked against FULL on tm_r1, 239 / 242 on cl_r1, and the a1chk outputs = the Python (RESULT SAME, sizes.vh,
  negative_sized, dip gate SAME); threads 2 = 1 but report.txt's corner-SDF path and timing.txt (as m9). Equal to m9's
  soincr.txt but the cpu seconds. P1 soincr: hit.
- **round34, compat (a1z; rulec_round_compat on the six rounds, hash check on):** rc 0, short **3 / 16 / 11 / 11 / 38 /
  30**, each = the Python's count; the file equals m9's but timings. Its **ca/rule*/sizes.vh now say b1_c0_i0**. P1
  round34: hit; label: hit.
- **round34, flow (a1zF; tm_r1, cl_r1):** short 3 / 38 as m9, every output file = m9's but **one new line**: tm_r1's slow
  band counted **1 rule-own residue decision**, `check(): replayed pair (b) - minimum -9.0949470177292824e-13 ps
  bridge_i.udut.ustore2.ujoin...g3.u.u/O6 -> ...umem0.uram/DIADI11` (report.txt, inproc log, round.txt). It is so_pair_min:
  a replayed pair's (b) below the minimum so far by 2^-40 ps; the tolerant comparison keeps the first of the two (the
  exact one takes the second); they differ by 9e-13 ps and nothing downstream moved (every other output = m9's). cl_r1: none. P1 flow =
  m9: hit; residue none on tm_r1: **miss** (1); none on cl_r1: hit.
- **refusals** (rulec_round, the flow semantics, 9 cases): equal to m9's refuse56.txt: so / so_nr / so_ackcut rc 0 short 3;
  v34 (5b6a08845e) refused by name; slow / slow_nr refused (RULE_CORNERS="slow"); band refused (size_step.sh differs),
  band_nr rc 0 short 5; r1 refused (REV). First run: band / band_nr found no tree, because my step list ran `refuse` before
  `tests`, which makes runs/m10/pinband1a (m9 ran tests first); re-run after it: equal (`runs/m10/refuse.txt`). P1
  refuse: hit (after the re-run).
- **Every output tree against m9's** (`scratch/m10/cmp_tree.py`, `classify_vsm9.py`; `runs/m10/vsm9.txt`,
  `vsm9_classified.txt`): cmp34 trees, round34 trees, c1, incr, unit tests: 247 files differ from m9's; **244 only in
  timings, the label or the path**; the other 3 are the tm_r1 flow round's residue line above. Files only in m9's tree:
  its negtwin runs (82 + 258, not part of these checks); only in m10's: the corner SDFs m9 deleted.
- P2 **prime re-check** (`scratch/m10/chk_round_m10.sh` = scratch/prime/chk_round_m9.sh with B = m10's rulec, on
  runs/prime/pr2 r1-6, read only): every line equal to m9's chk9/rN.txt but max RSS (+1 %) and timings: C++ status
  short 60 / 8 / 6 / 5 / 22 / 4 = the lane's, every base row equal at both corners, A'j 8 records / 34 derivations equal,
  sizes.vh and negative_sized SAME, the same 12 DIFFER lines as m9 (netsplit_cands.json and so netsplit.json). P2: hit.

### 4.2 m8's band checks on m10 (compat)
- **c1** (M7b's five jobs + tm_r1_dead, rv_t0-3; `--mode check --check-every 8`): **OUTCOME=SAME EXACT=SAME(8)**, VERIFY
  and DEPS SAME at 0.20 / 0.31, verdict 2 / 2 SAME on all 7; CHECK 0 differ; every file = m9's c1 and M5d's rc1a (16 / 16
  each). (The c1 lines read "m9 vs M5d rc1a": a label left in my copy of the script; it is m10's output.) P3 c1: hit.
- **INCR = FULL, threads 1 = 2** (`runs/m10/incr.txt`): 18 comparisons, **0 files differ**; equal to m9's but wall. P3
  INCR: hit.
- **fix2's unit tests:** jstate 21 PASS, stepcmd 35 PASS, 0 FAIL, identical to fix2's. P3: hit.
- **negctl:** with the C++ races, equal to m9's (9 rule faults caught; the 3 race-script faults run clean, the C++ races
  not reading the planted scripts). With `NEXTPNR_SIZER_INPROC_RACE=script`: the knob is gone, so its 3 race faults now
  run the C++ races and come out clean 0 too (m9: caught by the scripts), and the file equals the C++ one. That is the
  expected consequence of taking v34b's side (m8 README section 5); the script-race negative control has no target left.
  P3 negctl C++: hit; =script differs: hit.
- **review** 6 / 6 PASS, equal to m9. P3: hit.

### 4.3 v34b's checks on m10
- **Staging** (`scratch/v34b/stage_m152.sh`: a repo worktree at ec1908c88c in runs/holddyn/rtree, Dynamatic's frontend
  for mul_example, the farm's front_v22 manifest): mul_example ok, 3 calls, 0 differ; the manifest's two log-only files
  (est.txt, export.log) re-hashed locally as v34b did. The script waits for the lane lock unless STAGE_NOLOCK=1 (it is
  not a flow lane); it was queued behind another session's lane, so I stopped its own `flock` wait (my process): the
  same as STAGE_NOLOCK=1.
- **Hold fix on, mul_example task 152, tc/m10** (`NEXTPNR_HOLD_FIX=1` and `NEXTPNR_HOLD_REPORT`, holddyn/run_task.sh):
  **hold=PASS, hold_exact_ps 0.0**; hold_fix.txt: before 2135 checks timed, **13 < 0** (worst -186.0 ps at mem_a_1/DIADI8),
  after round 1 **0 < 0**; **fasm 4c9d7a44fa27**, npsdf 109ddf327078; hold_fix.txt equal to v34b's but timings. P4 on:
  hit.
- **Fix off, no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable in the environment** (dumped before the run): **hold=FAIL,
  -186.0 ps, 13 failing**; **fasm e71f3953af2f, npsdf cae4c5558502 = tc/a21's** (v34b's record), so with no environment
  a Dynamatic route on m10 equals tc/a21's byte for byte. P4 off: hit.
- **The test build's faults (v34b's e4, now under the sign-off):** test_memory_10 s2 lane with tc/m10t,
  `XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson`: "TEST BUILD (NPNR_TEST_HOOKS): test hooks read from the
  environment"; **round 1 refuses** ("xray in-process: 1 routing element(s) did not resolve against prjxray-db ... the
  step runs it"; "IN-PROCESS ROUND FAILED (not supported: no in-process xray SDF ...) FALLING BACK"), the Python step ran
  it (277 s); **round 3 refuses "routed JSON .../r3/routed.json.absent-for-test missing"** -- run_so's refusal from 2.3;
  without it the sign-off would have run on an empty netlist -- and falls back (271 s). "in-process rounds: 2 ok, 2 fell
  back". **Route and every round file = tm_m10c's** (final sdf 174ccc1f, fasm 591d6be4; cmp_round: all equal but the
  pruned routed.json / arcs.tsv of tm_m10c). The forced-failure / negative-control hooks (v34b's e1-e3) and the races'
  NEGCTL were not re-run on m10: their code is v34b's and m9's, unchanged by the merge (line_size.cc's hook regions are
  v34b's). P4 faults: hit.

### 4.4 Lanes at research c100d8aad5 (runs/m9/res1a, read only)
- **test_memory_10 s2, tc/m10c, no environment** (`scratch/m10/lane_m10.sh`): 4 rounds in-process ok (47.2 s), 0 fell
  back; short 3 / 1 / 6 / clean; **final sdf 174ccc1f, fasm 591d6be4** (= tm_pQ); routed.untrimmed 31b55f4f, and
  **523ffb8d with tm_pQ's creator line put back** (= tm_pQ). Every round file = tm_pQ's (scratch/m5b/cmp_round.py: chains,
  status, sizes.vh, sizer.log, ca/rule/sizes.vh, negative_sized, race / racek / race_pad, specs; the 8 "differences" are
  tm_pQ's pruned routed.json / arcs.tsv, as m9lane's), and **ca/rule/sizes.vh, ca/rule_slow, ca/rule_fast = tm_pQ's on all
  4 rounds** (12 / 12, round dir masked). m9's tm_m9c differed in ca/rule/sizes.vh's header (m9lane/RESULTS.md); **the
  label fix closes it**. Residue lines: 0. P5 tm: hit; every round file: hit.
- **horner x8 s2, tc/m10 (flow), no environment:** 5 rounds in-process ok (278.2 s), 0 fell back; short 60 / 17 / 22 / 2 /
  clean, as m9; **final sdf 2b433cc1, fasm d8fe3629 = hn_m9's**. Of hn_m9's 47 recorded outputs, 39 equal byte for byte;
  the 7 routed JSONs equal with m9's creator line put back (0.9.2-213-gcb8a86cd); the .bit differs in its header (the
  frames file's path). Residue: **0** Sizer comparisons and **0** rule-own decisions in the 5 rounds (pnr.log, report.txt).
  - Round time: in-process round totals **65.6 / 52.0 / 53.2 / 54.1 / 52.7 s** against hn_m9's 57.1 / 46.2 / 46.0 / 47.2 /
    47.7 s (+12-16 %); the engine's cpu is up as much (36 s per corner against 32.5), while the whole lane's user time is
    equal (868.8 s against 871.0 s) and its wall +8 % (613 s against 567 s). The desktop's load was 6.5-9.6 during my lane.
  - So I timed the code itself, A/B, alternating m9 and m10 under the same load (`scratch/m10/ab_time.sh`: standalone
    rulec_size --signoff, flow semantics, cl_r1, two runs each): slow m9 15.58 / 15.64 s, m10 15.44 / 15.11 s; fast m9
    15.34 / 15.35 s, m10 15.46 / 15.90 s: **equal within 2 %** (and the outputs equal but the label and the output path). The lane's +12-16 % is
    the load, not the residue code.
  - P5 horner 5 ok: hit; rounds within 42-63 s: **miss** (round 1 at 65.6 s, the others in range: 52-54 s; all +12-16 %);
    route = hn_m9: hit; 0 Sizer residue: hit; 0 rule-own: hit.

## 5. Predictions scored (PREDICT.txt, written before any result)
| # | prediction | p | result |
|---|---|---|---|
| P0 | builds with no further source fix / 0 warnings | 80 / 75 % | hit / hit |
| P0 | toolchain.sh 10 / 10 on all three | 90 % | hit |
| P0 | v34b's 7 literals in all three; no hook name in flow / compat but the dead strings | 95 / 85 % | hit / hit (plus tc/m9's two dead sign-off names) |
| P0 | NEXTPNR_SIZER_INPROC_RACE gone | 90 % | hit |
| P1 | cmp34 = m9's (0 DIFFER) | 90 % | hit |
| P1 | verdict.tsv = the Python, 12 runs | 90 % | hit (through m9's) |
| P1 | soincr 0 differ, threads 2 = 1 | 85 % | hit |
| P1 | round34 compat short 3 / 16 / 11 / 11 / 38 / 30; label b1_c0_i0 | 90 / 95 % | hit / hit |
| P1 | flow round34 = m9's | 80 % | hit (but the residue line) |
| P1 | residue: none on tm_r1 / none on cl_r1 | 70 / 55 % | **miss** (1) / hit |
| P1 | refusals = m9's 9 / 9 | 85 % | hit, after re-running in m9's step order |
| P2 | prime re-check = m9's | 90 % | hit |
| P3 | c1 / INCR / unit tests / negctl C++ / negctl =script differs / review | 85 / 85 / 90 / 80 / 80 / 80 % | hit x 6 |
| P4 | hold fix on: PASS, 13 -> 0, fasm 4c9d7a44fa27 | 85 % | hit |
| P4 | fix off, no env: -186, fasm e71f3953af2f, npsdf cae4c5558502 | 85 % | hit |
| P4 | test-build faults fall back or are caught | 85 % | hit (e4: both refusals fall back, route = tm_m10c) |
| P5 | tm lane = tm_pQ's route / every round file incl. ca/rule/sizes.vh | 85 / 75 % | hit / hit |
| P5 | horner 5 ok / rounds 42-63 s / route = hn_m9 / 0 Sizer residue / 0 rule-own | 80 / 80 / 65 / 60 / 55 % | hit / **miss** (65.6 s in round 1; all rounds +12-16 %, the load) / hit / hit / hit |

**30 of 32 hit** (stated probabilities 55-95 %, mean 81 %). The two misses: tm_r1's flow round met one rule-own residue
decision (I gave 70 % to none), and horner's rounds ran 12-16 % slower than m9's under a load of 6.5-9.6, which the A/B
timing puts on the load, not the code.

## 6. Open items
- **Not filed:** the farm request draft `scratch/m10/np_build_m10.sh` (np_build_v34b.sh with V=m10, the m10 patch path and
  sha256, the desktop shas, and two more fingerprints: `fp signoff "the v34 sign-off at %s"` and `fp signoff-dip "join dip
  gate (research's signoff_size.py --dip-gate): "`, both in tc/m10, absent in tc/v34b and tc/a21). Its header points at
  npnr/data/m10/README.md for this file.
- **The script-race negative control is gone with `=script`** (v34b's side): NEXTPNR_SIZER_INPROC_RACE=script no longer
  exists, so negctl's three race-script faults have no target, and the C++ races' own negative control
  (NEXTPNR_SIZER_INPROC_RACE_NEGCTL, test builds) is the one left. m8 README section 5 already chose this.
- **A'j's tolerance also binds the band rule in the flow build** (rulec_aprime.cc is shared). With the hash check on, a
  c100d8aad5 tree never runs the band round in-process (REV34 / RULE_CORNERS select the sign-off), so in the flow it acts
  under the sign-off only; with --no-rev-check on a band tree it would act there too. The compat build is exact in both.
- **The residue set is counted, not bounded:** report.txt and pnr.log both give the count and the first 8 (sorted text;
  report.txt then "... and N more", pnr.log "; ..."). In these runs it was 1 (tm_r1 flow, cl_r1 0, both lanes 0).
- **The bitstream header** carries the frames file's path, so a .bit compares only with its path put back; fasm / frames
  are the route's identity (as before).
- **research's v34.1b**: ignored, as told (c100d8aad5 is the reference). `runs/v341b` belongs to another run.
- m9's own open items stand (m9 README).

## 7. What this run left, and where
- nextpnr: local branch **npnr-m10** (69713225, aa3449b3), never pushed; its worktree `runs/m10/npnr` (sources and the
  standalone drivers' objects, 0.6 GB). Remove with `git -C nextpnr worktree remove --force <absolute path>` when done.
- Build dirs `build/m10`, `build/m10c`, `build/m10t` (0.67 GB each, outside runs/, as build/m9*); toolchains `tc/m10`,
  `tc/m10c`, `tc/m10t` (new folders).
- `repo/npnr/patches/m10/npnr-async-timing.patch` (untracked; sha256 above).
- `scratch/m10/`: this README, PREDICT.txt, the scripts (build, checks, lanes, literals, srcchk, A/B timing, tree
  comparison and its classifier, the merge resolver), and the farm request draft np_build_m10.sh (not filed).
- `runs/m10/` 0.7 GB: the check logs and texts quoted here (checks.log, lanes.log, builds.log, cmp_a1.txt, round_a1z*.txt,
  soincr.txt, refuse.txt, tests.out, negctl_*.txt, review.txt, c1_*.txt, incr.txt, prime/r1-6.txt, vsm9*.txt,
  literals.txt, toolchain_*, ab_*.txt), the three lanes pruned with prune_lane.sh (outputs.md5 kept), and d_keep/ (the
  hold-fix results). Deleted once recorded: the cmp34 and prime trees, the A/B outputs, the negctl / review trees, the
  srcchk tree, and runs/holddyn (my staging tree; its repo worktree removed with `git worktree remove --force`).
- Nothing of mine is running.
