# m13: npnr-m12 (m11 + divack4) + npnr-rw (rule W), 2026-12-24

A helper run from about 08:52 UTC. Predictions: `scratch/m13/PREDICT.txt`, written after the merge commit and the drivers'
build, before any nextpnr build or check result (scored in section 8). Bulk: `runs/m13/` (not backed up). Scripts:
`scratch/m13/`.

STATUS: **done; every check ran; nothing of mine is running.** One merge commit, **6eaaa187** on npnr-m13 (not
pushed): npnr-rw into npnr-m12, one comment conflict, the c2d4f478bc3 refusal now naming npnr-m12. tc/m13, tc/m13c,
tc/m13t build with 0 warnings in xilinx/ and pass toolchain.sh 10 / 10 from both trees; m12's twelve literals plus m13's
own are in all three, and the flow / compat binaries hold no test-hook name. At the patched tree runs/rw/res the compat
drivers equal research's Python on every row of every run, W included, on rw's 12 reference rounds (output files = rw's)
and on divmodu r1-3 (ACKCUT lines, sizes, verdicts; the Python itself unchanged from c2d4f478bc3 there). In lanes at the
patched tree, tc/m13c gives the step's rounds and route on divmodu s1 and on prime s1 (ack-cut sites and four muxes in one
route: ACKCUT lines, W rows, verdicts, sizes, arcs, final sdf / fasm equal); the flow build tc/m13 gives divmodu's route
and, on prime, its own route 14f78569 / 626bdd03, the one dack's flow build gave (its roundings). mul_example with no
environment = tc/a21; hold fix PASS. c2d4f478bc3's tree is refused by name and falls back; test-hook faults fall back;
the parallel-arc hook still refuses. Predictions: 17 of 18 held (section 8).

## 1. The merge

Branch `npnr-m13` (nextpnr, local only, never pushed), head **6eaaa187**, in the worktree `runs/m13/npnr`
(`git -C nextpnr worktree add -b npnr-m13 <absolute path> npnr-m12`, then `git merge --no-ff npnr-rw`).

| commit | what |
|---|---|
| `6eaaa187` | merge npnr-rw (b2fde375) into npnr-m12 (71652b66); merge base npnr-m11 3e539126 |

- **One textual conflict**, a comment: line_size.cc's paragraph on what the round refuses. Both are kept: the pin is
  rw's (203da2033c2 + v34.1c part 1, rule W, rule code cc78d91194c6), the refused-by-name trees are c2d4f478bc3
  (now npnr-m12's) and c100d8aad5 (npnr-m10's), and m12's text on the ACK CUT (ported; the parallel-arc site refused)
  replaces m11's "uhold$LUT5 ... is not ported". The hook list gains rw's `RULEC_W_TEST=sites|noavoid`.
- **Auto-merged**, checked by reading each hunk: rulec_ctx.h (m12's ACK CUT state + rw's `Shared::wsetup` and
  `Ctx::rule_w`), rulec_rules.cc (W after I), rulec_round.cc (rw's REV / REV34 / REV34_B and the c2d4f478bc3 refusal;
  m12's removal of both uhold$LUT5 refusals and its ACKCUT lines in ca_<corner>.txt), rulec_verdict.cc (m12's ACK CUT
  triage + rw's W in exit codes, GAP_KINDS W-unmeasured, section order "AHIFWLKBCD"). rulec_round.h, rulec_signoff.cc,
  rulec_size.cc and rulec_skew.cc come from rw alone; rulec_ackcut.cc, ackcut_cli.cc, rulec_level.*, rulec_walk.cc,
  rulec_aprime.cc, rulec_engine.cc, rulec_size.h, rulec_size_cli.cc, family.cmake and the Makefile from m12 alone.
- **Kept from m12:** divack4 (ack_cut, the walk cut, D12), the parallel-arc refusal (RoundUnsupported from the J check),
  ack_cut's H / A tests under m10's tolerance, RULEC_NEG_ACKCUT / RULEC_DEBUG_FOREIGN only under NPNR_TEST_HOOKS.
  **Kept from rw:** rule W (rows, sizing "AEFHIKLBCSW", the join-dip gate set, W-unmeasured, section order), REV / REV34
  at the patched tree, REV34_B (c2d4f478bc3 recognised by name).
- **Edits in the merge commit** (besides the conflict):
  - the c2d4f478bc3 refusal ends "**npnr-m12 is the build for c2d4f478bc3**" (rw's said npnr-m11);
  - the parallel-arc refusal ends "npnr-m12 and npnr-m13 do not match it" (was "npnr-m12 does not match it"; m12's
    fingerprint literal "parallel arc(s) into the joined pin %s from %s" is unchanged);
  - comments: rulec_round.cc's header and REV34_B's note name m13 / npnr-m12.
- 203da2033c2's rule files are c2d4f478bc3's, and part1_rule_w.patch touches no ACK CUT code in corner_audit.py (its
  three hunks: W in SIZED_RULES, GAP_KINDS, GAP_GATE_WHY), so divack4 is the same code at both pins.

**Patch:** `repo/npnr/patches/m13/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m13` (67 files, +32845 / -15),
sha256 **`2e1e244ffe254e53f11bb3ffcf5aa542ef9b632dd5af249493546f5d53e32171`** (untracked: the caller commits).
srcchk (`srcchk_m13.sh`): upstream bfdeaf7c + repo/patches + the m13 patch = `git archive npnr-m13`, 1079 files,
0 diff lines.

## 2. Builds

`build_m13.sh` (build_m12.sh with new names, -j4 on CPUs 4-7, nice 10), new build dirs, installed as new tc/ dirs
(tc/m12's symlink layout: only nextpnr-xilinx is a file). The standalone drivers (runs/m13/npnr/xilinx/rulec, hooks on)
built first: 0 warnings.

| toolchain | build dir | configuration | nextpnr-xilinx sha256 | toolchain.sh repo/ | runs/rw/res |
|---|---|---|---|---|---|
| tc/m13  | build/m13  | flow | `9bddef0ae91023391af0922ade7f839ba4c8cbc09c5aa28e67ea9a57a13efe4a` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m13c | build/m13c | `-DRULEC_PY_COMPAT=ON` | `2c1cb94cf220f1d3e1202013b54505e6381638e7db61404f7c66ed453c888f62` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m13t | build/m13t | compat + `-DNPNR_TEST_HOOKS=ON` | `1cdcbe253ba0a90ab88de107c11c7d940f40d8c50718ba56e86e7d04df8c3838` | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |

- Build times: m13c 165 s, m13 268 s, m13t 269 s (sharing CPUs 4-7 with the first checks).
- Warnings: 206 lines in each build, all upstream (205 hashlib.h, 1 pybindings.cc); **0 in xilinx/**.

**Literals** (`literals_m13.sh`, `runs/m13/literals.txt`):
- All 15 columns (m12's 14 + m13's own) are present in tc/m13, tc/m13c and tc/m13t.
- Farm fingerprints (m12's twelve + m13's own "npnr-m12 is the build for c2d4f478bc3"): tc/m13* 13 / 13; tc/m12* 12 / 13;
  tc/rw* 11 / 13; tc/a21 and the installed binary 0 / 13. **m13's own literal is absent in tc/m12*, tc/rw*, tc/a21 and
  the installed binary** (tc/rw says "npnr-m11 is the build for c2d4f478bc3").
- Hook names in the flow and compat binaries: only m10's dead strings (RULEC_TRACE's verify format, nojson,
  so_dip_plant, so_c_plant), as tc/m12 and tc/rw. No RULEC_NEG_ACKCUT, RULEC_DEBUG_FOREIGN or RULEC_W_TEST in tc/m13 /
  tc/m13c; all three are in tc/m13t.

## 3. Check 1: rw's check 2 on m13 (compat), at runs/rw/res

`chk1_13.sh` = rw's chk2.sh with m13's drivers (`cmp13.sh` = cmprw.sh, `round13.sh` = roundrw.sh), against rw's
references in runs/rw/ref (still there: refrw.sh at the patched tree), each output file against rw's own
(runs/rw/cmp_ID.txt, round_ID.txt) with times and the runs/<run>/ path masked and **W lines not masked**.

| round | status (Python = C++ round) | runs (slow / fast) | W rows equal slow / fast | RESULT | vs rw's cmp / round files |
|---|---|---|---|---|---|
| tm_r1 | short 5 = short 5 | 67 of 67/67 / 67 of 67/67 | 536 of 536 / 536 of 536 | 2 / 2 SAME | cmp SAME, round SAME |
| tm_r2 | short 18 = short 18 | 72 of 72/72 / 78 of 78/78 | 576 of 576 / 624 of 624 | 2 / 2 SAME | cmp SAME, round SAME |
| tm_r3 | short 15 = short 15 | 69 of 69/69 / 72 of 72/72 | 552 of 552 / 576 of 576 | 2 / 2 SAME | cmp SAME, round SAME |
| tm_r4 | short 15 = short 15 | 69 of 69/69 / 72 of 72/72 | 552 of 552 / 576 of 576 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r1 | short 60 = short 60 | 72 of 72/72 / 72 of 72/72 | 864 of 864 / 864 of 864 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r2 | short 8 = short 8 | 72 of 72/72 / 72 of 72/72 | 864 of 864 / 864 of 864 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r3 | short 7 = short 7 | 72 of 72/72 / 74 of 74/74 | 864 of 864 / 888 of 888 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r4 | short 6 = short 6 | 70 of 70/70 / 85 of 85/85 | 840 of 840 / 1020 of 1020 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r5 | short 23 = short 23 | 76 of 76/76 / 77 of 77/77 | 912 of 912 / 924 of 924 | 2 / 2 SAME | cmp SAME, round SAME |
| pr_r6 | short 5 = short 5 | 70 of 70/70 / 70 of 70/70 | 840 of 840 / 840 of 840 | 2 / 2 SAME | cmp SAME, round SAME |
| cl_r1 | short 38 = short 38 | 242 of 242/242 / 239 of 239/239 | 9196 of 9196 / 9082 of 9082 | 2 / 2 SAME | cmp SAME, round SAME |
| cl_r4 | short 31 = short 31 | 223 of 223/223 / 225 of 225/225 | 8474 of 8474 / 8550 of 8550 | 2 / 2 SAME | cmp SAME, round SAME |

- The flow round (rulec_round): tm_r1 short 5 and cl_r1 short 38, verdict.tsv flow = compat at both corners; tm_r1's
  one residue line is the A'j sign-off credit rw recorded (-9.09e-13 ps); both files equal rw's round_IDF.txt.

## 4. Check 2: divack4 at the patched tree

**divmodu r1-3** (runs/dack/du_py, KEEP; one uhold$LUT5 site, no mux):
- `refdu13.sh` (scratch/dack/refdack.sh at runs/rw/res): research's Python step re-run on each lane round with every
  audit run dumped, the xray SDF made again by xray_delay.py (arcs.tsv = the step's).
- The re-run against dack's at c2d4f478bc3 (runs/dack/ref/du_rN): verdict.tsv, negative_sized.tsv, signoff_rows.tsv,
  sizes.vh and the ACKCUT lines equal at both corners on all three rounds, and every run's dump equal
  (`cmp_pydumps.py`: r1 31 / 30 runs, r2 11 / 11, r3 11 / 11, all matched). 0 W rows (divmodu has no mux). Status
  short 6 / short 1 / short 1, as dack's (the R! row, AUTO_RACE_Z unset).
- `cmpdu13.sh` (m12's cmpdack12.sh against the re-run): rulec_size --signoff compat at both corners, 13 SAME / 0 DIFFER
  lines per round: every run matched (r1 30 / 29), RESULT SAME with family W checked, ACKCUT lines 14 / 3 / 3 SAME,
  verdict.tsv, sizes.vh (13 defines), negative_sized, merged sizes.vh SAME.
- `rounddu13.sh` (rulec_round_compat at the patched tree): 24 SAME / 0 DIFFER per round, status short 6 / 1 / 1 SAME,
  ACKCUT lines SAME at both corners (14 / 3 / 3).

**prime pr2 r1-4** (check 1's references at the patched tree): W rows equal (864 / 864 / 864 / 840 at SLOW per round,
12 per run), sizes, verdicts and statuses SAME. **pr2's routes have no uhold$LUT5 cell**, so 0 ACKCUT lines on both
sides: the ACK CUT is not exercised there (pr2 predates the bdc that emits the divider's uhold as a fractured LUT6_2).
The route with both W sites and ack-cut sites is prime s1 built from c2d4f478bc3's frontend (dack's pr_py): see 4.1.

### 4.1 prime s1 at the patched tree (ack-cut sites and W sites in one route)

prime s1 (research/data/validation/specs/x2/prime_s1.spec, its fixture frontend copied into
runs/rw/res/build/frontend/prime for the lanes and deleted after): the route dack's pr_py and m12 used, with ack-cut sites
(udivui0.uhold$LUT5) and four muxes, umux0-2 (bd_mux) and umux3 (a 3-input bdc_muxn): 12 W rows per run.
Three lanes at the patched tree, no environment, CPUs 4-5:
- **pr_m12** (tc/m12): every round refuses the tree by hash ("corner_audit.py differs from research c2d4f478bc3
  (v34.1b)'s; cells/verify/tighten.py differs ...") and falls back: **the patched step's lane** (275-491 s per round).
  Rounds short 24 / 2 / 10 / 6, final sdf 15760e55 / fasm e650e8aa = pr_py at c2d4f478bc3 (W changes nothing here).
- **pr_m13c** (tc/m13c, compat): 4 / 4 in-process (48.3 s in all), 0 fell back. Against pr_m12, every round:
  cmp_round.py equal on chains.tsv, status.txt, sizes.vh, sizer.log, ca/rule/{sizes.vh, negative_sized.tsv}, the race
  files and specs (routed.json / arcs.tsv were pruned on pr_m12's side: their md5s in outputs.md5 are equal, 4 / 4);
  **ACKCUT lines** equal at both corners (14 / 3 / 3 / 3 distinct); **verdict.tsv** equal at both corners; **W rows**
  of the report (the last audit run: 12 per corner, key and margin) equal on 8 / 8 round-corners, all positive; final
  sdf **15760e55** / fasm **e650e8aa**, the same.
- **pr_m13** (tc/m13, flow): 4 / 4 in-process, shorts 24 / 2 / 11 / 6, final **14f78569 / 626bdd03**, elements
  942 / 833 / 834 / 834 against the step's 943 / 834 / 835 / 835. This is exactly dack's flow-build lane pr_f (tc/dack,
  scratch/dack/README.md: "the flow build's own roundings, by design not the step"). Round 1's merged sizes.vh differs
  from the step's (status and negative_sized equal); its ACKCUT decisions are the step's with the margins masked, and
  its W rows equal the step's on r1 (the routes part after r1).

## 5. Check 4: no environment, and the hold fix (mul_example task 152, tc/m13)

Staged again with scratch/v34b/stage_m152.sh (runs/holddyn/rtree, a repo worktree at ec1908c88c + dynsta), run with
repo/npnr/data/holddyn/run_task.sh, as m12:
- **No environment** (no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable): status=OK, fasm **e71f3953af2f**, npsdf
  **cae4c5558502** = tc/a21 and m12; hold=FAIL at -186.0 ps (13 failing), as expected without the fix.
- **Hold fix on** (NEXTPNR_HOLD_FIX=1): **hold=PASS**, hold_exact 0.0 ps, 0 failing; fasm 4c9d7a44fa27 = m11 / m12.
- Both result lines equal m12's (runs/m12/d_keep) with the nextpnr sha masked.
- The staging's manifest check reports est.txt and export.log not matching (path-only lines), as m12 recorded.

## 6. Check 5: the refusals

- **c2d4f478bc3 by name** (`drv13.sh`, rulec_round on rw's tm_r1 round): SZ_R=runs/v341b/res rc 3, "UNSUPPORTED: SZ_R
  <tree> is research c2d4f478bc3 (v34.1b), which has no rule W: this build follows 203da2033c2 + v34.1c part 1 (rule W,
  rule code cc78d91194c6) (...); a tree without W cannot be sized by a W build: **npnr-m12 is the build for
  c2d4f478bc3**"; c100d8aad5 (runs/m5c2/res1a) rc 3 with rw's message; the patched tree rc 0, short 5. Both messages
  equal rw's but for npnr-m11 -> npnr-m12.
- **c2d4f478bc3's tree in a lane** (divmodu s1 v20 spec at runs/v341b/res, tc/m13, no environment): every round logs
  "IN-PROCESS ROUND FAILED (not supported: SZ_R ... is research c2d4f478bc3 (v34.1b), which has no rule W: ... npnr-m12
  is the build for c2d4f478bc3)" and falls back: 0 ok, 3 fell back to c2d4f478bc3's size_step.sh. Rounds short 6 /
  clean / clean; final sdf **de17aa27**, fasm **26f23c3b** = du_py (dack's c2d4f478bc3 step lane, KEEP); cmp_round.py
  against du_py: VERDICT SAME (0 differences); 40 distinct ACKCUT lines (12 CUT), the step's.
- **The parallel-arc hook P** (`drv13.sh`: m12's pa_route.sh with m13's driver, divmodu r2 at the patched tree):
  - the xray SDF's INTERCONNECT line into `udivui0.uhold$LUT5/A4` written twice: rc 1, "ack-cut site
    bridge_i.udut.udivui0: 2 parallel arc(s) into the joined pin ... npnr-m12 and npnr-m13 do not match it", verdict.tsv
    not written;
  - hook P (RULEC_NEG_ACKCUT=P) on the unedited SDF: rc 1, the same refusal "(one planted: RULEC_NEG_ACKCUT=P)";
  - plain: rc 0, verdict.tsv = the step's and = the patched tree's Python;
  - the output equals m12's pa_route_final.txt with the refusal's last words masked.
- Also on m13's drivers: the synthetic parallel-arc case (parallel_synth.py) = m12's output; research's ackcut tests
  17 / 18 agree (NEG-EXC by class name, as dack) and ix D12 4 / 4, byte-equal to dack's t2.txt / t2ix.txt;
  research's test_rule_w.py cases through rulec_cli (rw's w_test_cxx.py) RESULT PASS, the output = rw's.
- **Test-hook faults** (tc/m13t, `XRAY_RC_NEGCTL=unresolved` + `NEXTPNR_SIZER_INPROC_FAIL=3:nojson`, test_memory_10 s2
  at the patched tree): the log names the TEST BUILD; round 1 falls back ("no in-process xray SDF for this round": 1
  routing element did not resolve, so nothing is written in-process and the step runs xray_delay.py) and round 3 falls
  back (routed JSON absent-for-test); rounds 2 and 4 in-process (2 ok, 17.6 s). Rounds short 5 / 1 / 6 / clean, final
  sdf **dbe85ae6** / fasm **5c5ebe43** = tm_m13c (below) and rw's tm_rwc / tm_m11; cmp_round.py against tm_m13c:
  VERDICT SAME (0 differences).
- **tm_m13c** (the comparison lane: test_memory_10 s2, 4 bd_mux, at the patched tree, tc/m13c, no environment): 4 / 4
  in-process (38.3 s in all), rounds short 5 / 1 / 6 / clean, final sdf dbe85ae6 / fasm 5c5ebe43 = rw's tm_rwc (W in
  the C++) and tm_m11 (the patched step); cmp_round.py against the pruned tm_rwc: every round file equal
  (chains.tsv, status.txt, sizes.vh, sizer.log, ca/rule/sizes.vh, negative_sized.tsv, the race files) but routed.json /
  arcs.tsv, which the prune deleted on tm_rwc's side.

## 7. Check 3: one lane in-process at the patched tree

divmodu s1 (v20 spec), no environment, CPUs 4-5, each lane under scratch/arm.lock:
- **du_m12** (tc/m12): refuses the patched tree by hash on 3 / 3 rounds and falls back: the patched step's lane
  (80-170 s per round). Rounds short 6 / clean / clean, final sdf **de17aa27** / fasm **26f23c3b** = du_py (c2d4f478bc3).
- **du_m13** (tc/m13, flow): 3 / 3 in-process (26.5 s in all). The same rounds (up / down / added / removed per round)
  and the same final de17aa27 / 26f23c3b. cmp_round.py against du_m12: every file equal but r1's sizer.log, whose
  second proposal says "kernel links 188 -> 942" against the step's 941 (the flow build's roundings; the sizes, status
  and route are equal). Its ACKCUT REFUSED lines carry other margins (other audit runs); the decisions with margins
  masked are the step's.
- **du_m13c** (tc/m13c, compat): 3 / 3 in-process (26.7 s). Against du_m12: every file equal including sizer.log
  (routed.json / arcs.tsv pruned on du_m12's side; arcs.tsv md5s equal 3 / 3); ACKCUT lines equal per round and corner
  (14 / 3 / 3); verdict.tsv equal; final sdf / fasm equal.
- prime s1 at the patched tree: section 4.1 (tc/m13c = the step; tc/m13 = dack's flow route).
- The lanes were pruned with prune_lane.sh after their rows were written (700-1300 MB -> 14-18 MB each).

## 8. Predictions scored

| | p | result |
|---|---|---|
| P0a builds with no further fix | 90 % | held |
| P0b toolchain.sh 10 / 10 on all three | 90 % | held (both trees) |
| P0c literals: m12's twelve + m13's own, absent elsewhere | 95 % | held |
| P0d no test-hook name in flow / compat; tc/m13t has all three | 90 % | held |
| P0e srcchk 0 diff lines | 90 % | held |
| P1a 12 / 12 RESULT SAME with W | 85 % | held |
| P1b every output = rw's (W lines kept) | 80 % | held (cmp and round files, 12 / 12) |
| P1c flow round status / verdict = compat, tm_r1's residue line | 80 % | held |
| P2a divmodu patched re-run = c2d4f478bc3's, 0 W rows | 85 % | held (every run's dump equal) |
| P2b C++ = the re-run on divmodu | 85 % | held; my status wording was wrong: the standalone round's status is short 6 / 1 / 1 on both sides (the R! row, AUTO_RACE_Z unset), as m12 recorded |
| P2c pr2: 0 ACKCUT lines both sides, W rows equal | 90 % | held |
| P2d prime: tc/m13 in-process = the step | 70 % | **missed for tc/m13** (the flow build's own route, dack's pr_f); held for tc/m13c |
| P3 divmodu lanes: same rounds and route | 80 % | held (tc/m13: sizer.log differs by one rounded count; tc/m13c: every file) |
| P4a no env = tc/a21 | 90 % | held |
| P4b hold fix PASS, 4c9d7a44fa27 | 90 % | held |
| P5a c2d4f478bc3 refused by name, lane falls back, du_py's route | 85 % | held |
| P5b test-hook faults: r1 / r3 fall back, tm_rwc's route | 75 % | held |
| P5c hook P refuses, plain rc 0 | 90 % | held |

17 / 18 held. The miss is my own forgetting: dack had recorded that the flow build's prime lane takes its own route.

## 9. What is open

- **The flow build on prime** gives 14f78569 / 626bdd03, not the step's 15760e55 / e650e8aa: its full-precision
  roundings change round 1's merged sizes (one element). This is dack's recorded behaviour of the flow build (pr_f), not
  a merge effect (the compat build equals the step on every file). The farm runs the flow build, so a farm prime route
  will follow it.
- **W rows on the ack-cut route (prime s1)** were compared through the rounds' report.txt (the last audit run's 12 rows
  per corner) and the sizes / verdicts, not run by run: research's per-run dumps of a prime round take about 20 minutes
  per corner. Run-by-run W equality is shown on pr2 (no ack-cut site) and on tm / countloop.
- **No route has a W row below 0**, so W's sized path and its tolerant `opt.below` are exercised here only by rw's neg1
  edit (rw, section 6), not re-run on m13.
- **The farm request is not written.** np_build_m13.sh's 13 fingerprints are listed in literals_m13.sh.
- **Left for the caller:** the patch `repo/npnr/patches/m13/npnr-async-timing.patch` and `scratch/m13/` (untracked);
  the worktree `runs/m13/npnr` (npnr-m13, 739 MB); `tc/m13`, `tc/m13c`, `tc/m13t`, `build/m13`, `build/m13c`,
  `build/m13t`. runs/m13 is 1.1 GB (the worktree, references, pruned lanes); runs/ is 18 GB.
- **What this run touched outside runs/m13:** runs/holddyn (made by stage_m152.sh at 09:08, its rtree worktree removed
  with `git worktree remove --force`, then deleted, after d's results were copied to runs/m13/d_keep); prime's fixture
  frontend copied into runs/rw/res/build/frontend/prime twice and deleted both times (runs/rw/res is otherwise as rw
  left it). My lanes held scratch/arm.lock from 09:08 to 10:19, one lane at a time.
- The mul_example staging's manifest reports est.txt and export.log not matching (path-only lines), as m12 recorded.

## Files

- **scratch/m13:** build_m13.sh, builds.sh, post_build.sh, literals_m13.sh, srcchk_m13.sh; chk1_13.sh, cmp13.sh,
  round13.sh; refdu13.sh, cmpdu13.sh, rounddu13.sh, chk2_13.sh, cmp_pydumps.py; drv13.sh; lane_m13.sh, lanes_m13.sh,
  prune_watch.sh, after_m13.sh; PREDICT.txt; this README.
- **runs/m13** (not backed up): builds.log, post_build.log, literals.txt, srcchk.txt, toolchain_*.txt / .log,
  chk1.log, cmp_ID.txt / round_ID.txt (+ .vsrw), refdu.log, ref/du_rN, du_pydumps.txt, chk2.log, cx_du_rN.txt,
  rnd_du_rN.txt, drv.log, drv/, lanes.log, lanes_compat.txt, the pruned lanes (outputs.md5 kept), d_keep/, after.log.
