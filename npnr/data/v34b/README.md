# v34b: npnr-v34 with M5b merged in (the round at research a3cb05fa07 + R1 1-3), NEXTPNR_NET_WEIGHTS removed, the residue fixed

Helper, 2026-12-23 17:19-22:30 UTC.  Predictions first: `PREDICT.txt` (written at ~17:30 UTC, before any v34b binary
ran).  All paths are relative to the afpga-npnr folder (`~/dev2/proj/afpga-npnr`) unless they start with `xilinx/` or
`common/` (the nextpnr tree).

## The branch

nextpnr local branch `npnr-v34b` (worktree `runs/v34b/npnr`, never pushed), from `npnr-v34` c25046da:

| commit | what |
|---|---|
| `24dbf496` | merge `npnr-m5b` fa4b9d09 (the round at research a3cb05fa07 + R1 1-3; the review's fail-open items closed).  Merge base npnr-m5 f5d7eda6 |
| `cdc058ff` | NEXTPNR_NET_WEIGHTS removed |
| `a4c6e9c9` | research R1 item 2 (racemc_sd0) in the C++ race check |
| `07626993` | the residue: the flow build compares against slack with 1e-6 ps of tolerance |
| `30f6294a` | a missing routed JSON is refused (the M7 helper's finding) |
| `5960a99c` (HEAD) | the residue tolerance's decisions are counted and logged |

Patch: `repo/npnr/patches/v34b/npnr-async-timing.patch` = `git diff e79c6b16 npnr-v34b` (untracked; 27181 lines, 60 files,
+26399 / -15; sha256 `6d66c06c98e6eee7ee760e825cb0ed3a4c13b1d6f956f185324e224cb36b81a1`; the scrub grep finds nothing in
it).  The farm's source path, checked locally (`scratch/v34b/srcchk_v34b.sh`): upstream bfdeaf7c + `patches/nextpnr-xilinx-*.patch`
in the request's order + this patch = npnr-v34b's tree, all 1072 files identical (`diff -r` rc 0; its 38 MB tree deleted after).

### The merge and its conflicts (24dbf496)

git merged 17 of M5b's 21 files by itself: rulec_verdict.cc (new), rulec.h, rulec_ctx.h, rulec_engine.cc, rulec_graph.cc,
rulec_rules.cc, rulec_size.cc / .h, rulec_arb.cc, rulec_aprime.cc, rulec_skew.cc, rulec_walk.cc, rulec_round.h,
line_size.cc, xray_rc.cc / .h, xray_rc_core.cc.  Four files conflicted:
- **rulec_round.cc, the race step.**  v34 had removed `run_bash` and `RACE_SCRIPT` (the races in C++, M6).  M5b had
  updated `RACE_SCRIPT` to size_step.sh's race lines at f095e385ee / a3cb05fa07 (`--failed race_find / race_kappa`, and an
  R! row when race_pad.py fails), with a note that R1 item 2 needs no port because research's own race_mc.py ran.
  Resolved as v34's removal.  M5b's intent still holds:
  - the C++ race port already writes those R! rows: the review checked it ("a failed race_find or race_kappa, a
    race_pad failure, an unparsed race_find or race_kappa line ... R!");
  - R1 item 2 is ported to C++ in a4c6e9c9 (below), because the C++ race_mc now runs in place of research's;
  - the REV comment now says the race scripts are checked by `race::check_race_rev`, not "run as research's Python
    whatever their revision".
- **rulec_round.cc, RoundConfig::from_env.**  Both: v34's `RULEC_SENS_LIMIT` refusal (under NPNR_TEST_HOOKS) and M5b's
  refusal of `XRAY_NEGCTL_WRONG_PIP=1` / `CA_FAST_SELFCHECK=1` (review item 10).
- **family.cmake, rulec/Makefile, rulec/.gitignore.**  Both source lists (M6's race_*.cc, M5b's rulec_verdict.cc) and both
  sets of standalone test drivers (race_cli / race_cli_compat; rulec_round_test / rulec_size_test, whose RULEC_INJECT
  faults stay in those drivers only: `-DRULEC_TEST_HOOKS`, never in a nextpnr build).
- **xray_rc.cc (auto-merged, fixed in the merge commit).**  M5b's new test hook `XRAY_RC_NEGCTL=noconn` was read in every
  build; it is now inside `#ifdef NPNR_TEST_HOOKS` like v34's other hooks.  M5b's `=unresolved` already sat inside
  xray_rc_core.cc's NPNR_TEST_HOOKS region (v34's `=pip` / `=fanout` block).

Checked after the merge, both sides' intent:
- v34's knob removals hold.  The upper-case identifier strings of tc/v34b (`strings`, `^[A-Z][A-Z0-9_]{3,}$`) differ
  from tc/v34's, among names that read as variables, only by NEXTPNR_NET_WEIGHTS (gone) and CA_FAST_SELFCHECK,
  XRAY_NEGCTL_WRONG_PIP (new: the step's own self-check and negative control, which M5b's RoundConfig::from_env refuses
  when set to 1, so the round falls back; review item 10).  The rest of the diff is code bytes and the verdict's words
  (COVERED, MEASURED, SUPERSEDED, VIOLATED, RESEARCH_PIN, RESIDUE_PS).  So v34 README's list of the variables the flow
  build reads holds, less NEXTPNR_NET_WEIGHTS, plus those two refusals.  M5b's line_size.cc additions read only
  `NEXTPNR_SIZER` (the step-command check, review item 5).
- M5b's refusals and gates are all in: the verdict / triage / X, J, U, G, Ix rows (rulec_verdict.cc, rulec_size.cc), the
  bd_link_dc and ack-cut refusals in run_band, the step-command check, the xray refusal on unresolved elements or
  unconnected ports (SizerXray::write), the config lines and warnings in pnr.log, the chains.tsv / status / restore /
  thread-start fixes, REV = a3cb05fa07 + R1 1-3's 12 files.
- `strings` on the builds (`scratch/v34b/literals_v34b.sh`, `runs/v34b/literals.txt`): tc/v34b and tc/v34bc carry no
  test-hook name and no NEXTPNR_NET_WEIGHTS.  Two dead strings remain, as v34's one: the format "RULEC_TRACE verify
  %d:%s" (no read), and "nojson" / "/routed.json.absent-for-test" in run_round, compared against a fail stage that only
  the test build's hook sets.

### NEXTPNR_NET_WEIGHTS removed (cdc058ff)

common/place_common.cc: the `getenv("NEXTPNR_NET_WEIGHTS")` reader and its "cw:" log line are gone.  The storage stays
for the cycle pass, which loads its nets with `load_net_place_weights(file)` (a direct call, as before).  With the
variable unset, behaviour is unchanged.

### R1 item 2 in the C++ race check (a4c6e9c9)

research's racemc_sd0.patch (race_mc.py at R1, md5 7f6a1feb): with sd = 0, z is "inf" only for a positive mean, else
"degenerate", which race_pad's line regex does not parse, so the race is an R! row; and no normal-tail text when sd = 0.
- race_mc.cc: the same text and the same tail rule (it used to throw f095e385ee's ZeroDivisionError).
- race_pad.cc: no change to the code.  "degenerate" fails `m_race_line`, so "R! unparsed race_find line", as research's
  race_pad.py at R1 (it has the same branch).  The "race_mc failed after its distribution line" path stays for any
  other late failure.
- `race::check_race_rev` accepts three revisions: "a3cb05fa07 + R1 2" (f095e385ee's race_find / race_kappa / race_pad +
  R1's race_mc.py: resR1, and the pin 5b6a08845e too), f095e385ee and 08a7630309.  On the two older trees the port is
  stricter only where their race_mc read sd = 0 with a mean <= 0 as z = inf (a pass).
- Without this, every countloop round from 3 on would have refused at resR1: v34's check knew only f095e385ee's and
  08a7630309's race_mc.py.

### The residue (07626993, 5960a99c)

**Where.**  The flow build's rule margins are differences of path sums of the run's scaled weights (w x f, unrounded:
`Engine::weights`).  Each sum is accumulated arc by arc in walk order (rulec_walk.cc's tables).  Rule A's margin is
`te - tl - guard` (`Ctx::check`, rulec_ctx.h): te is the early table's sum to the request's tail, tl the late table's
sum to the peer.  The sizer then compares `margin < slack` exactly (rulec_size.cc: the verify loop, the pad step's
"already short" set, negative_sized.tsv, verdict.tsv's rows, the Ix gaps).  M5b's case, cyc_cw8_s3_r3 band 0.20 rule A
ucontrol_merge4 at 1 element, had a margin of -1.1368683772161603e-13 ps.  That is exactly -2^-43, one ulp of a double
in [512, 1024).  te (about 957) and tl (about 907) both lie there, and te - tl and (te - tl) - 50 are computed exactly
(Sterbenz).  So the whole residue sits in the two accumulated sums.  M5b found the margin to be 0 in exact arithmetic
(te - tl = the 50 ps guard), and one ulp at that magnitude is what accumulating the sums arc by arc leaves.  (The
Python's own numbers, req 958, peak 907, margin +1, come from its per-arc integer weights, another arithmetic.)  The same thing shows in a credit: 233.99999999999997 for 234 (cyc_cw8_s5_r1).  This could not be re-run
here: that round's routed.json was in runs/cyc, which has been deleted (ref/cyc_cw8_s3_r3's soak_routed.json is a
dangling link, and its corner SDF is gone).  The location and the mechanism come from the trace that remains
(`runs/m5b/trace/cyc_cw8_s3_r3_0.20_fp.err`: "below slack: [A bridge_i.udut.ucontrol_merge4 -0.000]", fixed by verify's
+1) and from the code.

**The fix.**  `Sizer::tol()` = 1e-6 ps in the flow build and 0 in the harness build (`opt.py_round`).  It is used:
- by `Sizer::below_slack(m)` (`m < slack - tol`) at every margin-vs-slack decision in rulec_size.cc: verify, the pad
  step's set, negative_sized.tsv, verdict.tsv, the gating U / J / Ch / superseded selection, the Ix gaps and their counts;
- by the same boundary tests in the proposal: the pad's `need <= tol`, its `credit < need - tol`, and the greedy's
  `drop <= budget + tol`.  These are the same exact-zero ties: a credit of 233.99999999999997 against a need of 234 would
  pad one element more.
- There is no knob.  The harness build's comparisons are byte-for-byte as before (tol = 0), so it stays identical to
  the Python.

Why 1e-6 is safe:
- The weights are integer ps x factors of two decimals x line scales p / n.  A true nonzero margin is a rational with a
  small denominator, far above 1e-6 ps; M5b's real flow-only deficits were -0.1 and -0.3 ps.
- The residue of a sum of a few hundred arcs near 1e4 ps is below 1e-8 ps.

Every comparison the tolerance decides (exact and tolerant disagree) is counted.  report.txt lists it ("residue (full
precision): N comparison(s) ..."), and the round logs it per band in pnr.log ("band B: floating-point residue: ..."), so
a residue met on the farm is on record.  In this campaign it was met **0** times in (b), the one flow-build lane whose
rounds ran in-process ((c) and (e) are harness builds, where tol = 0; (d) has no sizer; (g)'s rounds all fell back).  The audits' own exit codes (tighten's `margin < 0`) are unchanged: they decide only verdict.tsv's
RC row text ("decided by the rows"), which gates nothing.

### A missing routed JSON (30f6294a; the M7 helper's finding)

`read_netlist()` (rulec_graph.cc) returns an empty Netlist (`present = false`) when the JSON is neither in memory nor on
disk.  The rules that need it (J / arb_fork, the bd_link_dc and ack-cut scans) then silently see nothing.
- **In the round** (run_band, rulec_round.cc): `if (!nl.present) throw RoundUnsupported("routed JSON <path> missing")`, so
  the round falls back, loudly.  In nextpnr the JSON is always handed over in memory and run_round already refuses a
  round dir without routed.json, so the guard is a second line.  It is tested through a test hook:
  `NEXTPNR_SIZER_INPROC_FAIL=R:nojson` (test build only; the flow build never sets a fail stage) names a JSON path that
  does not exist and leaves the text out of memory (check e4).
- **In rulec_size and rulec_cli:** `--json` given but missing is an error, exit 2 (rulec_size requires --json; for
  rulec_cli it stays optional).

## Builds and toolchains

`scratch/v34b/build_v34b.sh v34b|v34bc|v34bt` (build_v34.sh's cmake line with the source runs/v34b/npnr, -j3, nice 10),
from the tree committed as 5960a99c.  Fresh build dirs, 260-284 s each (v34bc was rebuilt once incrementally, 30.6 s,
after the last commit, before any lane ran).

| toolchain | build dir | cmake | nextpnr sha256 | toolchain.sh (claude/npnr's and resR1's) |
|---|---|---|---|---|
| `tc/v34b` | `build/v34b` | flow (RULEC_PY_COMPAT=OFF, NPNR_TEST_HOOKS=OFF) | `c40156b7cee341a29be71560848cbd5d20abcee86e9ce7d8338c146848397f1d` | 10 ok, rc 0 |
| `tc/v34bc` | `build/v34bc` | -DRULEC_PY_COMPAT=ON | `33454001697f107c0812c7d230945d9d2af46f63c888abe8b3d93e284a02eb6a` | 10 ok, rc 0 |
| `tc/v34bt` | `build/v34bt` | -DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON | `f67bc470d8f58a82a88c75c4620b561981516302dbab679f7a3f8494762ad7eb` | 10 ok, rc 0 |

toolchain.sh outputs: `runs/v34b/toolchain_{v34b,v34bc,v34bt}_{repo,resR1}.txt`.

## The checks (predictions in PREDICT.txt, written first)

Countloop s1 lanes: `scratch/v34b/lane_v34b.sh` (v34's lane script; LANE_NOPRUNE=1 keeps the bulk until the queue
has compared it) with the research tree `runs/m5b/resR1` (a3cb05fa07 + R1 1-3) unless noted.  They were run by
`scratch/v34b/queue_v34b.sh` (log `runs/v34b/queue.log`), one at a time under scratch/arm.lock, nice 10.  Two other
helpers' lanes (m5d, m5c2) shared the lock, so my lanes waited between steps.  "cmp" = data/m5b/cmp_round.py (every
round's files, verdict.tsv included, and the final route).  M5b's references cl_p (the Python step at f095e385ee),
cl_cA and cl_fA are pruned: their routed.json and arcs.tsv are gone, so cmp against them reports exactly those two
files per round as "only in B", and the final route is compared by md5.

| check | toolchain, env | predicted | result | route (sdf / fasm / routed.untrimmed without creator) | lane wall | score |
|---|---|---|---|---|---|---|
| (a) | tc/v34bc | 5 ok, 0 fell back; short 47 / 9 / 36 / 2 / clean 0, 509 elements; route = cl_p (M5b's Python at f095e385ee) = cl_cA; races in C++ naming "a3cb05fa07 + R1 2" | "in-process rounds: 5 ok (157.6s in all), 0 fell back"; short 47 / 9 / 36 / 2 / clean 0, 509 elements, 91.1494 MHz; "races in C++ (py-compat decisions; research race scripts a3cb05fa07 + R1 2): 26 race(s) ... (0 R!)" in r3-r5 (race_find 1.8 s); cmp vs cl_p and vs cl_cA: every round file the same (chains, status, sizes, sizer.log, ca/rule*, lines.tsv, verdict.tsv, race.txt, racek.txt, race_pad.txt, the 26 race specs, race_lines.txt, summary.txt); the 10 "differences" are each round's routed.json and arcs.tsv, which the pruned references no longer hold | 254909f6 / e4aa7797 / 1ca3114c (= cl_p, cl_cA, v34's cl_v34c) | 397.2 s (v34: 381.5 s) | hit |
| (b) | tc/v34b | 4 ok; short 47 / 9 / 15 / clean 0, 505 elements; route = cl_fA; no residue met | "4 ok (126.7s in all), 0 fell back"; short 47 / 9 / 15 / clean 0, 505 elements; cmp vs cl_fA (M5b's flow lane): every round file the same, verdict.tsv included (8 "differences": the pruned routed.json / arcs.tsv); 0 residue lines in pnr.log and 0 in the rounds' report.txt | acb61192 / f0381de0 / b57cfe4e (= cl_fA) | 408.8 s | hit |
| (e1) | tc/v34bt, NEXTPNR_SIZER_INPROC_FAIL=2:rule | round 2 fails loudly, the step runs it, 4 ok, 1 fell back; route and round files = (a) | "Warning: sizer: round 2: IN-PROCESS ROUND FAILED (error: test hook: forced failure at stage rule) after 0.2s; FALLING BACK to the step command (NEXTPNR_SIZER) for this round"; size_step.sh took 246.5 s (rc 0); "4 ok (100.8s), 1 fell back"; cmp vs (a): VERDICT SAME, 0 differences | 254909f6 / e4aa7797 / 1ca3114c (= (a)) | 578.3 s | hit |
| (e2) | tc/v34bt, NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1 | caught in round 1; differs from (a) from then on | "Warning: sizer: round 1: NEGATIVE CONTROL (NEXTPNR_SIZER_INPROC_NEGCTL): +1 element(s) on BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK's final proposal at band 0.20" (N127 3 at band 0.20 against (a)'s 2); 5 ok, 0 fell back; cmp vs (a): 74 differences from round 1 on (v34: 66) | 8affae35 / ff07dc59 / e1ca17b8 | 376.4 s | hit |
| (e3) | tc/v34bt, NEXTPNR_SIZER_INPROC_RACE_NEGCTL=BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1 | r1, r2 = (a); r3 pads N81 one more; differs after | "Info: sizer: round 3:   races: NEGATIVE CONTROL: +1 element(s) on BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK's pad"; r1 and r2 the same as (a), r3's chains.tsv and ca/rule/sizes.vh differ (N81 5 against (a)'s 4, "race_pad: latch-fed steer below 4.5 sd"), the rest differs after; 4 ok, 0 fell back (clean at round 4); 41 differences | 3920205b / 96a04c77 / d011f5e5 | 321.4 s | hit |
| (e4) | tc/v34bt, XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson (two refusals in one lane) | round 1 refuses (an unresolved element), round 3 refuses "routed JSON ... missing"; 3 ok, 2 fell back; route and round files = (a) | round 1: "xray in-process: 1 routing element(s) did not resolve against prjxray-db, 0 single cell port(s) with no net: xray_delay.py fails on this route, so nothing is written in-process and the step runs it", then "IN-PROCESS ROUND FAILED (not supported: no in-process xray SDF for this round (the xray pass did not run))"; round 3: "IN-PROCESS ROUND FAILED (not supported: routed JSON .../r3/routed.json.absent-for-test missing) after 0.5s"; the step ran both (461.6 s, 388.8 s; the desktop's load was 7-8); "3 ok (113.6s in all), 2 fell back"; cmp vs (a): VERDICT SAME, 0 differences | 254909f6 / e4aa7797 / 1ca3114c (= (a)) | 1237.2 s | hit |
| CLIs | rulec_size, rulec_cli (standalone, `make -C xilinx/rulec`) with `--json` of a missing file | exit 2, "missing or unreadable" | both: "...: --json .../absent.json: missing or unreadable", rc 2.  Control (M5b's tm_r1 inputs, `runs/m5b/ref/tm_r1`): rc 0.  Before the fix (M5b's rulec_size.r1, same missing JSON): rc 0 and a verdict, "NOT CLEAN -- 7 sized row(s) below slack, 1 other gating row(s) (X 1)", against the control's 2 rows: the missing netlist changed the verdict silently.  `runs/v34b/clitest/clitest.txt` | - | - | hit |
| (d) fix | tc/v34b, NEXTPNR_HOLD_FIX=1 (+ NEXTPNR_HOLD_REPORT), mul_example s2 x2 (task 152), data/holddyn/run_task.sh at the dynsta tree (`scratch/v34b/stage_m152.sh`) | hold=PASS exact 0.0 ps, 13 failing before, 0 after, 13 detours; fasm 4c9d7a44fa27, npsdf 109ddf327078 (= hold3's m152_h3 = v34) | "hold=PASS hold_exact_ps=0.0 hold_same_ps=15.0 hold_crpr_ps=-33.0 hold_nfail_exact=0 hold_nfail_crpr=45"; "13 failing endpoints before, 0 after; 13 detours on 13 nets [...out_reg[16] a_dw[1] ... a_dw[29]]; nextpnr bench clock 121.91 -> 121.91 MHz; 2.1 s"; sta_so_slow 9680.0 | fasm 4c9d7a44fa27, npsdf 109ddf327078 (= v34, hold3) | 135 s task | hit |
| (d) off | tc/v34b, no hold fix, same task | hold=FAIL -186.0, fasm e71f3953af2f, npsdf cae4c5558502 (= a21's m152_off) | "hold=FAIL hold_exact_ps=-186.0 hold_same_ps=-171.0 hold_crpr_ps=-219.0 hold_nfail_exact=13 hold_nfail_crpr=51" | fasm e71f3953af2f, npsdf cae4c5558502 (= a21, v34) | 65 s task | hit |
| (d) agreement | data/holddyn/dsp_cmp.sh | 2135 / 2135 equal before and after | before (the fix run's NEXTPNR_HOLD_REPORT against hold_fast.py on the off route, the run directory in yosys's generated names mapped fix -> off as v34 did: `runs/v34b/d_cmp_before_mapped.txt`): 2135 / 2135 common, every column equal (max diff 0), failing 13 = 13, same set (unmapped: 612 names differ only by the run directory, `d_cmp_before.txt`).  After (the repaired route): 2135 / 2135, all equal, failing 0 / 0 | - | - | hit |
| (f) | `scratch/v34b/literals_v34b.sh` (`runs/v34b/literals.txt`); toolchain.sh | toolchain.sh 10 ok on all three; the five v34 literals in all three, none in tc/a21; no hook name and no NEXTPNR_NET_WEIGHTS in the flow build | toolchain.sh: 10 ok, rc 0 on each of tc/v34b, tc/v34bc, tc/v34bt with both scripts.  All 8 literals (the 2 hold ones, in-process rounds, races in C++, cycle selection, M5b's verdict line, the residue line, the race-revision error) in all three new builds; tc/v34 has the first 5; tc/a21 and the installed binary none.  Hook names: tc/v34b and tc/v34bc only RULEC_TRACE (the dead format string, as v34) and "nojson" (dead, see above); no XRAY_RC_NEGCTL, no NEXTPNR_NET_WEIGHTS (tc/v34 had it).  tc/v34bt has every hook name | - | - | hit |
| (c) | tc/v34bc, NEXTPNR_CYCLE=data/cyc/cycle_step.sh, CYC_R=wt/v29 | "pass 1 P=16166 ps (sizer CLEAN), pass 2 P=15359 ps (sizer CLEAN): pass 2 ships", 0 fell back in both passes (5 and 4 rounds); shipped = v34's cy_v34c 48dfc394 / 8d96ed07 / 54bfe9bc; sig.sh vs sig_sel2_s1.txt: only the creator line and pc_worst.txt | "cycle: selection: pass 1 P=16166 ps (sizer CLEAN), pass 2 P=15359 ps (sizer CLEAN): pass 2 ships"; pass 1 "5 ok (118.2s in all), 0 fell back", pass 2 "4 ok (102.4s in all), 0 fell back"; nets.txt = scratch/cyc/cw8.txt (14 nets); pass 2's measure "VERDICT: EQUIVALENT".  sig.sh vs sig_sel2_s1.txt: routed.json's md5 with its creator line (e2f6eb00 vs sel2_s1's 1079a0ff) and pc_worst.txt (sel2_s1 ran the P measurement afterwards; this lane did not), as in v34.  (runs/cyc4/fx/sel2_s1 itself is deleted, so v34's full round-file cmp cannot be repeated; the signature has pass 2's four rounds' chains.tsv, status and routed.json md5s, chains_final.tsv, race_lines.txt and summary.txt, all equal) | 48dfc394 / 8d96ed07 / 54bfe9bc (= v34's cy_v34c, sel2's cw8_ip) | 948.5 s | hit |
| (g) | tc/v34b (flow), the pin 5b6a08845e (`runs/v34b/res34`: a clean worktree of runs/r34/res's commit + resR1's build/frontend, which r34/res lacks and the lane copies) | every round "IN-PROCESS ROUND FAILED (not supported: SZ_R ...: ... differs from research a3cb05fa07 + R1 1-3 ...)" and falls back to the pin's size_step.sh; 0 ok; route = a Python lane with tc/a21 on the same tree | all 5 rounds: "Warning: sizer: round N: IN-PROCESS ROUND FAILED (not supported: SZ_R .../res34: research/tools/inplace/size_step.sh differs from research a3cb05fa07 + R1 1-3 (divack_recut_noknob, racemc_sd0, a115_raw)'s; ..." naming 7 of REV's 12 files (size_step.sh, corner_audit.py, ca_fast.py, tighten.py, skew.py, _walkc.c, station_row.py) "... after 0.0s; FALLING BACK to the step command (NEXTPNR_SIZER) for this round"; "in-process rounds: 0 ok (0.0s in all), 5 fell back"; the pin's step took 483.6 / 296.4 / 316.4 / 273.8 / 310.8 s; its rule (the corner sign-off) gave short 38 / 6 / 19 / 2 / clean 0, 527 elements, 91.1494 MHz (resR1's rule: 47 / 9 / 36 / 2 / clean, 509).  The Python comparison lane (pyG) was not run (see below) | b532ac28 / d3130f73 / e91ff3e3 | 1898.9 s | hit (the refusals); route comparison not run |

**The Python reference at resR1 (pyR1) was not run.**  Other helpers' lanes shared the lock this evening (m5c2, m5d,
m7b, clocked), and the Python lanes (about 25-40 minutes each at the desktop's load) did not fit before 22:30 with (c)
and (g) first.  What stands for it: (a) = M5b's cl_p (the Python step at f095e385ee) and cl_cA, every round file; and
in (e1) and (e4) research's own size_step.sh at resR1 ran rounds 1, 2 and 3 (on the same routes, as the round files
before them were equal) and the lanes' round files and routes equal (a)'s, byte for byte.  Rounds 4 and 5 at resR1
have no Python counterpart in this campaign.  pyG (the pin's Python step with tc/a21, (g)'s reference) was not run
either.


## Predictions scored (PREDICT.txt)

- P0 (builds, toolchain.sh 10 ok, the flow build's strings): hit.
- (a) 90 %: hit for the lane (5 ok, the rounds, the route, the race-revision name); its pyR1 half was not run.
- (b) 80 %: hit (route = cl_fA, every round file; no residue met).
- (c) 85 %: hit (the selection line, both passes in-process, the shipped route, the signature's two expected lines).
- (d) 90 %: hit (fix and off, both md5 pairs; dsp_cmp 2135 / 2135 before, with v34's run-directory mapping, and after).
  The staging needed one fix first: dynamatic_est.py finds Dynamatic through DYNAMATIC_DIR (no ~/dynamatic on this
  desktop), so stage_m152.sh sets it; the first try's estimator failed on the missing components.json.
- (e) e1, e2, e3: hit.  e4 85 %: hit (both refusals, worded as predicted, 3 ok, 2 fell back, route and round files =
  (a)).  CLIs: hit.
- (f): hit.
- (g) 85 %: hit for the refusals (all five rounds, by hash, loud, falling back to the pin's step); the route comparison
  was not run.
- Residue (none expected in (b)): hit.  Timing: (a) 397.2 s, inside 380-480 s: hit; pyR1 not run.
No prediction missed; two halves were not run (pyR1, pyG).

## What is open

- **The pin is not followed.**  Research pinned v34 at claude/research 5b6a08845e, whose size_step.sh runs the corner
  sign-off (research/tools/signoff_size.py at the slow and fast prjxray corners, merged by merge_rules.py, plus the join
  dip gate `signoff_size.py --dip-gate` and dip.tsv pad targets).  v34b's C++ round implements a3cb05fa07 + R1 1-3
  (corner_audit's rule on one SDF) and refuses every round of the pin by its REV hashes: check (g).  So on the pin, v34b
  is a21's placer and router with the Python step every round, at the Python's speed.  Porting the sign-off is the next
  M-step; until then np_build_v34b.sh should not be filed (its header says so).
- signoff_*.py are not in REV[] (they were not part of a3cb05fa07's rule).  A port of the pin must add them.
- The cyc_cw8_s3_r3 residue was not re-measured (its inputs are deleted).  The tolerance's decisions are counted in
  report.txt and pnr.log, so the first farm run that meets one will show it.
- Two dead strings in the flow and compat builds ("RULEC_TRACE verify %d:%s"; "nojson" and
  "/routed.json.absent-for-test"): harmless, but a strings-based hook audit must allow them.  Moving the nojson branch
  under `#ifdef NPNR_TEST_HOOKS` would remove the second.
- The standalone `rulec_cli` keeps `--json` optional (an X / J check without a netlist is still useful offline); only a
  given-but-missing path is an error.

## Files

- `scratch/v34b/`: build_v34b.sh, lane_v34b.sh, queue_v34b.sh (the check queue), stage_m152.sh (the holddyn staging
  for (d)), srcchk_v34b.sh (the farm source path), literals_v34b.sh, PREDICT.txt, np_build_v34b.sh (the farm request,
  drafted, not filed), this README.
- `repo/npnr/patches/v34b/npnr-async-timing.patch` (untracked).
- nextpnr branch `npnr-v34b` (local, never pushed), worktree `runs/v34b/npnr`.
- `tc/v34b`, `tc/v34bc`, `tc/v34bt` (165 MB each); `build/v34b`, `build/v34bc`, `build/v34bt` (about 640 MB each).
- `runs/v34b/` (1.2 GB at the end: cl_v34bc 791 MB, the nextpnr worktree 191 MB, the 8 pruned lanes about 20 MB each): queue.log (every step's result lines), the lanes (pruned by prune_lane.sh, md5s in each
  lane's outputs.md5; `cl_v34bc` kept whole with KEEP: one countloop route with its round dirs), the cmp files, the
  toolchain.sh outputs, literals.txt, clitest/, d_keep/ ((d)'s result and hold_fix lines, the staging's manifest
  substitutions), d_cmp_*.txt.

Deleted at the end: runs/v34b/res34 (`git -C runs/r34/res worktree remove --force`; runs/r34/res itself untouched),
runs/holddyn (the dynsta worktree rtree, by `git -C repo worktree remove --force`, and its staging: all made by
stage_m152.sh for (d)), runs/v34b/srcchk.  Left for the main session: the nextpnr worktree runs/v34b/npnr (branch
npnr-v34b), tc/v34b*, build/v34b* (rebuildable: `scratch/v34b/build_v34b.sh V`), cl_v34bc (KEEP, with its lane
worktree `cl_v34bc/lane/wt/vb_lane` of resR1, which prune_lane.sh removes when the lane is pruned).



