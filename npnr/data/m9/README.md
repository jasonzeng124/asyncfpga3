# m9: the whole C++ round at research v34.1a (npnr-m8 + npnr-m5c2 + ixtwin)

A helper run on 2026-12-23, 21:03-21:58 UTC. Predictions: `scratch/m9/PREDICT.txt`, written after the merge and before any
check result (scored in section 4). Bulk: `runs/m9/` (not backed up). Scripts: `scratch/m9/`.

STATUS: final. Branch head **56bf4b35** (`npnr-m9`, local, never pushed).

## 1. The branch

`npnr-m9`, worktree `runs/m9/npnr`, made with `git -C nextpnr worktree add -b npnr-m9 <path> npnr-m8`, then:

| commit | what |
|---|---|
| `3d8ffa18` | merge npnr-m5c2 (2fac8901) into npnr-m8 (489a7f02); the round takes the sign-off for RULE_CORNERS="slow fast"; V34_ALL_PARTS gone; one semantic fix (walk_derive vs M7's LWalk, section 2.3) |
| `cb8a86cd` | part 9 (ixtwin): comment only; leg_pins already searches the twin's MIN (section 2.5) |
| `56bf4b35` | the sign-off round no longer refuses `uhold$LUT5` (ack-cut) sites, as M5d's band round (section 2.4) |

npnr-m8 and npnr-m5c2 are both ancestors of npnr-m9. Against npnr-m8: 18 files, +2381 / -46; against npnr-m5c2: 33
files, +1883 / -311; against e79c6b16: 60 files, +27591 / -15.

## 2. Conflicts and resolutions

### 2.1 Textual (six files)
- **family.cmake, rulec/Makefile (source lists):** m8's lists (with M6's race sources) plus `rulec_signoff.cc`, and
  `rulec_signoff.h` in the Makefile's HDRS.
- **rulec/.gitignore, Makefile unit-test rule and `clean` line:** m8's (fix2's rulec_unit_test; m5c2 had nothing there
  that m8 lacks; the second `clean` hunk was a duplicate line on m5c2's side, dropped).
- **rulec_round.h:** both declarations (M5d's `check_corner_rule`, M5c-2's `check_research_rev_of`); check_corner_rule
  now takes `bool *signoff` (2.2).
- **rulec_round_cli.cc:** both options (`--arcs-file` from M7b, `--signoff` from M5c-2): `cfg.check_rev = rev && !so`,
  `cfg.signoff = so`, and M7's in-memory arcs.tsv hand-over.
- **rulec_round.cc, run_round's revision check:** rewritten (2.2).
- Everything else auto-merged: rulec.h, rulec_ctx.h, rulec_aprime.cc, rulec_arb.cc, rulec_engine.cc, rulec_price.cc,
  rulec_size.{h,cc}, rulec_size_cli.cc, rulec_skew.cc, rulec_state.cc, rulec_verdict.cc (m5c2 touched only rule_s
  there; M5d's rule_i_cross / reach_one_edge / leg_pins are untouched by m5c2), rulec_signoff.{h,cc} (new).

### 2.2 The round's choice of rule (run_round, check_corner_rule)
- **The step's RULE_CORNERS decides the round** (land34 F4), read from `$SZ_R/research/tools/inplace/size_step.sh`, the
  step the round replaces (c100d8aad5's auto_size.sh carries the same `RULE_CORNERS="slow fast"` line and is in REV34's
  hash list, so with the check on both are pinned):
  - no `RULE_CORNERS=` line: the band round, hashed against REV (m8's list, c100d8aad5's files);
  - `RULE_CORNERS="slow fast"` (word-split, as `for c in $RULE_CORNERS`): the sign-off round, hashed against REV34
    (M5c-2's list: REV's 16 + auto_size.sh);
  - any other value: refused, with or without the hash check ("corner sign-off at RULE_CORNERS="slow" ... does not
    implement").
- **The pin 5b6a08845e** (so_mode, REV34 fails, the pin's hashes hold): refused by name, M5c-2's text ("its rule F reads
  the side tap at MIN as a fall candidate; this build follows c100d8aad5 (v34.1a)'s ftap_late").
- `rulec_round --signoff` (tests) still takes the sign-off without reading the step or the hashes.
- **V34_ALL_PARTS is gone**, and with it the refusal "parts 4, 5, 5b, 8, 10 are not in this build". REV's comment, the
  REV34 comment and rulec_signoff.h's head comment say what is now implemented.
- REV (the band round's list) is c100d8aad5's, whose size_step.sh has the RULE_CORNERS line, so with the hash check on
  no checkout reaches the band round (as in m8); it runs on band test trees with --no-rev-check.
- `RULEC_SO_FTAP_LATE_COMPAT` untouched (=1).

### 2.3 Semantic: walk_derive against M7's lazy walks (fixed in the merge commit)
M5c-2's `walk_derive` (A'j's derivations, rulec_aprime.cc) read `w.pprev[e - w.ent.data()]`, the pre-M7 flat LWalk.
M7 split LWalk into immutable per-level `Level{ent, pprev}`. Now `w.lv[lvl]->pprev[e - w.lv[lvl]->ent.data()]` (find()
has already made level lvl). The drivers did not compile before it; checks 1-2 show the derivations equal the Python's
(52 on countloop r1, 10 on tm per corner) in INCR, CHECK and threads 2.

### 2.4 Semantic: the ack-cut refusal (56bf4b35)
M5d dropped npnr-m5b's refusal at `<unit>.uhold$LUT5` sites from run_band (v34 has no ACK CUT: R1 item 1 is not in it).
M5c-2's run_so (written on npnr-m5b's band round) kept it, so a c100d8aad5 round on such a design was refused although
c100d8aad5's corner_audit.py (which signoff_size.py drives) has no ACK CUT either (grep: no ack-cut code in
corner_audit / signoff_size / signoff_audit / ca_fast / tighten). Removed, with M5d's reasoning in a comment. Shown
by refuse case so_ackcut: cb8a86cd's rulec_round rc 3 "ack-cut site bridge_i.udut.uload0.uhold$LUT5: corner_audit's ACK
CUT (research R1 1) is not ported"; 56bf4b35's rc 0, short 3.

### 2.5 Part 9, ixtwin: holds by construction (cb8a86cd, comment only)
research: `corner_audit._leg_pins` must search the twinned edge dicts, or every Ix chain falls back. In the C++,
`Ctx::leg_pins` searches `T.W[EARLY]`, and under the sign-off the engine sets `wc.ptr[EARLY] = SoTwin::twin_min(w)` for
every arc (rulec_engine.cc), so early_edges and fall_edges (MASK_EARLY / MASK_FALL select arcs, not weights) are both
searched at the twin's MIN, the same weights T.early / T.early_fall (which reach_one_edge walks and the check compares)
are made from. No code change; a comment at leg_pins and in rulec_signoff.h says so. Checked with a negative control
(check 1c).

## 3. Checks

All my processes ran pinned to CPUs 6-7 (taskset), nice 10: at most 2 cores. The checks ran on the standalone drivers
of cb8a86cd (`runs/m9/npnr/xilinx/rulec`) while build/m9 and build/m9c built; every check that runs run_round
(rounds, refusals, the race round) was then re-run on 56bf4b35's drivers (built in `runs/m9/drv56` from HEAD's sources,
checked equal to git HEAD file by file; deleted at the end, after the worktree's drivers were rebuilt at 56bf4b35).
56bf4b35 changes only run_so's ack-cut test, which no other path reads; the round outputs of the two builds are equal
but for paths and timings.

### Check 1: M5c-2's cmp34 at c100d8aad5 (compat rulec_size --signoff, "slow fast") (`runs/m9/cmp_a1.txt`)
`scratch/m9/cmp34.sh` = M5c-2's with outputs in runs/m9/cx and m9's binary. Against M5c-2's references
`runs/m5c2/ref1a` (c100d8aad5's Python):

| round | runs matched SLOW / FAST | rows | jd records / jd tsv | sizes.vh / negative_sized per corner | merged | dip gate on C++ jd |
|---|---|---|---|---|---|---|
| tm_r1 | 66 / 66, 67 / 67 | all equal in (b) and how (A 660, B 132, C 132, Ch 132, E 1452, J 528, S 132, other 5874 at SLOW) | 3 A'j, 10 derivations, 0 diff; 4 + 137 rows equal | SAME / SAME | sizes (83) SAME, negative_sized SAME | joindip.tsv (3), gated negative_sized, dip.tsv SAME |
| tm_r2 | all matched | all equal | 0 diff | SAME | SAME | SAME |
| tm_r3 | all matched | all equal | 0 diff | SAME | SAME | SAME |
| tm_r4 | all matched | all equal | 0 diff | SAME | SAME | SAME |
| cl_r1 | 242 / 242, 239 / 239 | all equal (A 7260 / 7170, E 22506 / 22227, J 2420 / 2390, other 81796 / 80782) | 10 A'j, 52 derivations, 0 diff; 10 + 471 rows equal | SAME / SAME | sizes (282) SAME, **negative_sized SAME** | joindip.tsv (10), gated negative_sized, dip.tsv SAME |
| cl_r4 | all matched | all equal | 0 diff | SAME | SAME | SAME |

0 DIFFER lines in the whole output.

**1b: verdict.tsv byte for byte against the Python** (`runs/m9/verdict_vs_py.txt`): **SAME on all 12 corner runs**
(tm 39-50 lines with 13 Ix rows each; countloop 154-165 lines with 61 Ix rows each). M5c-2's own a1 outputs differ from
the Python in every Ix row (13 per tm corner, 61 per cl corner, 62 at cl_r1 SLOW).
- **cl_r1's Ix row is closed:** `COVERED Ix 2653 G I-noup bridge_i.udut.ulink_n40_folink.ctl.u.u ... close >= 10602 ps,
  data <= 7949 ps, guard 0, margin 2653; rise and fall legs: one-edge walks whose chains wait at every step`, the
  Python's row exactly. M5c-2 had `Ix -463 ... unfixable` (close >= 7486) at SLOW, hence short 39.
- m9 vs M5c-2's a1 outputs (all 12 corner runs): only verdict.tsv (Ix rows only), report.txt (the rule_i_cross lines and
  the corner SDF's path; on cl_r1 SLOW also the verdict summary "1 other gating row (Ix 1)" -> "0") and, on cl_r1 SLOW,
  negative_sized.tsv (the Ix row gone) differ. Every other file equal.

**1c: ixtwin's negative control** (`runs/m9/negtwin.txt`): a scratch rulec_size (`runs/m9/negtwin`, deleted after the run: m9's
xilinx/rulec with one line of leg_pins changed, `const ps_t *W = T.W[LATE];`, the untwinned MAX weights, as the Python
without ixtwin; outputs kept in `runs/m9/cx/{tm_r1,cl_r1}/negtwin_slow`), tm_r1 and cl_r1 at SLOW:
every Ix chain falls back ("could not be rebuilt pin by pin": 13 / 13 and 61 / 61; m9: 0, with 7 / 25 one-edge legs
accepted), verdict.tsv differs from the Python in 13 / 62 lines, and cl_r1 gets **exactly M5c-2's row back**:
`GATE Ix -463 ... close >= 7486 ps`. So M5c-2's one differing row was the ixtwin fallback, and the comparison sees it.
Rows of the audit runs, sizes and jd are unchanged by it (RESULT SAME): Ix is a gating row only.

**1d: the sign-off's INCR = FULL and threads 2 = 1** (`runs/m9/soincr.txt`), tm_r1 and cl_r1:
- `--mode check --check-every 1`: "runs checked against full" 66 / 67 (tm_r1) and 242 / 239 (cl_r1), 0 "CHECK: the
  incremental ... differ" lines; rows, jd, sizes, merge and gate all SAME against the Python.
- `--threads 2`: every file of every corner's output equal to the 1-thread run (81 / 82 files on tm_r1, 257 / 254 on
  cl_r1) except report.txt (the output dir's own path in its "corner:" line, 1 line) and timing.txt.

### Check 2: M5c-2's round34, the round choosing the sign-off itself (`runs/m9/round_a1z.txt`)
`scratch/m9/round34.sh` = M5c-2's with outputs in runs/m9/rnd, **without `--signoff`** (SO=1 adds it): the round reads
size_step.sh's RULE_CORNERS="slow fast" and checks REV34 with the hash check on. SZ_R = runs/m5c2/res1a (c100d8aad5).
Compat round (`rulec_round_compat`, 56bf4b35):

| round | rc | inproc.txt | status (Python) | equal to the Python |
|---|---|---|---|---|
| tm_r1 | 0 | "research files of c100d8aad5 (v34.1a) checked: yes" | short 3 (3) | cur sizes, each corner's sizes / negative_sized / jd records / jd tsv, merged sizes, gated negative_sized, joindip.tsv, dip.tsv, chains.tsv (81 lines) |
| tm_r2 | 0 | yes | short 16 (16) | all of the above |
| tm_r3 | 0 | yes | short 11 (11) | all of the above |
| tm_r4 | 0 | yes | short 11 (11) | all of the above |
| cl_r1 | 0 | yes | **short 38 (38)** | all of the above (M5c-2: short 39, the Ix row) |
| cl_r4 | 0 | yes | short 30 (30) | all of the above |

The only differences, on every round, are M5c-2's known ones: the in-net split's candidate list (30 vs 25 on tm; 87 vs
64 SLOW and 93 vs 69 FAST on cl_r1), so netsplit.json and signoff.txt's pair count. The same rounds on cb8a86cd's
drivers (`round_a1.txt`) give the same lines (outputs differ only in paths and xray_delay's timing line).

**Flow round** (`rulec_round`, tag a1zF, `round_a1zF.txt`): tm_r1 as M5c-2's a1F (sizes, negative_sized, merged, gate,
chains equal; jd tsv rule J (b) 1 ps lower, full precision); cl_r1 short 38 = the Python, **rule_slow/negative_sized
and the merged negative_sized now SAME** (M5c-2's a1F: both DIFFER, short 39); still M5c-2's one SLOW tie
(rule_slow/sizes.vh, merged sizes.vh, chains.tsv: ulink_n44__0) and the candidate list.

### Check 3: what the round accepts and refuses (`scratch/m9/refuse_m9.sh`; `runs/m9/refuse56.txt` on 56bf4b35's flow rulec_round, `refuse.txt` on cb8a86cd's)
test_memory_10's round-1 route (M5c-2's ref1a/tm_r1), round34's environment, no races:

| case | tree | rc | outcome |
|---|---|---|---|
| so | runs/m5c2/res1a (c100d8aad5), check on | **0** | sign-off round, short 3, "research files of c100d8aad5 (v34.1a) checked: yes" |
| so_nr | the same, --no-rev-check | 0 | sign-off round from RULE_CORNERS alone, short 3 |
| v34 | runs/r34/res (5b6a08845e), check on | **3** | "is research 5b6a08845e (the v34 pin): its rule F reads the side tap at MIN as a fall candidate; this build follows c100d8aad5 (v34.1a)'s ftap_late" |
| slow | runs/m9/slow1a (res1a's farm, RULE_CORNERS="slow"), check on | **3** | "size_step.sh's rule is the corner sign-off at RULE_CORNERS="slow", which this build does not implement (...)"; size_step.sh differs |
| slow_nr | the same, --no-rev-check | 3 | the RULE_CORNERS reason alone |
| band | runs/m9/pinband1a (band step on c100d8aad5), check on | 3 | size_step.sh differs from c100d8aad5's |
| band_nr | the same, --no-rev-check | 0 | band round, short 5 |
| r1 | runs/m5b/resR1, check on | 3 | REV: size_step.sh, corner_audit.py, ca_fast.py, tighten.py, skew.py, _walkc.c, station_row.py, ... differ |
| so_ackcut | res1a, tm_r1's SDF with uload0.uhold renamed uhold$LUT5 | 0 (cb8a86cd: 3) | section 2.4 |

### Check 4: m8's checks on m9 (the band rule)
`scratch/m9/c1_m9.sh`, `incr_m9.sh`, `tests_m9.sh` = m8's with m9's binaries and outputs in runs/m9:
- **M5d's five-job compat bar** (`c1_m9.sh run|ref`, `runs/m9/c1_run.txt`, `c1_ref.txt`; compat rulec_size, both bands
  + merge, `--mode check --check-every 8 --threads 1`, against M5d's `runs/m5d/ref1a`): tm_r1, tm_r4, tm_r1_dead, rv_t0,
  rv_t1 each **OUTCOME=SAME EXACT=SAME(8), VERIFY SAME / SAME, verdict 2/2 SAME**; every file (16 per job) equal to M5d's
  rc1a and to **m8's own c1 outputs** (also rv_t2, rv_t3: `c1_vs_m8_rv23.txt`); CHECK mode 22 / 20 / 22 / 58 x 4 runs
  compared with FULL, 0 differ.
- **INCR = FULL, threads 1 = 2** (`runs/m9/incr.txt`): tm_r1, tm_r4, tm_r1_dead: compat FULL, INCR 1 thread, INCR 2 threads = the CHECK run; flow
  FULL = INCR 1 thread = INCR 2 threads; rv_t0: compat INCR 1 and 2 threads = the CHECK run, flow INCR 2 = 1. **0 files
  differ in all 15 comparisons** (16 files each), as m8.
- **fix2's unit tests** (`runs/m9/tests.out`, `runs/m9/ut/`): jstate 7 runs rc 0, stepcmd rc 0, both outputs
  **identical** to fix2's "after" results and to m8's (`runs/m8/ut/`).
- **negctl / review** on the band test tree `runs/m9/pinband1a` (`mk_pinband.sh`, PIN = runs/r34/res1a, size_step md5
  fec178b0, PYTHONDONTWRITEBYTECODE=1): negctl with `=script` races 12 / 12 PASS, negctl with the C++ races (9 rule
  faults PASS; the 3 race faults clean 0 under NOREV's --no-rev-check, as m8 explained), review 6 / 6 PASS; all three
  files **identical to m8's** (paths masked).
- **The race check under the sign-off, hash check on** (not in m8's list; `runs/m9/round_race.txt`): tm_r3's route as
  round 3, AUTO_RACE_Z=4.5, AUTO_RACE_KAPPA=0.13, SZ_R = res1a, compat round of 56bf4b35: rc 0, "checked: yes", the C++
  races accept c100d8aad5's race scripts ("a3cb05fa07 + R1 2"; also `race_cli rev` on res1a and runs/r34/res1a,
  `runs/m9/race_rev.txt`), 12 races, 6 rows: short 17 (the rule's 11 + 6), as M5c-2 found at the pin. Against
  `NEXTPNR_SIZER_INPROC_RACE=script` (research's race scripts at c100d8aad5): status, chains.tsv, sizes.vh and the merged
  negative_sized identical (the merged sizes.vh differs only in its path comments); race stage 0.83 s against 17.5 s.
  So M5c-2's open item 6 (race_mc.py refused at v34) is closed by m8's race-REV.

### Check 5: builds
`scratch/m9/build_m9.sh` (build_m8.sh with new names: build_m7b.sh's cmake line, new build dirs, -j2, CPUs 6-7, nice 10;
tc/m8's layout: every file of the installed toolchain linked, nextpnr-xilinx copied), both at 56bf4b35, worktree clean:
- **tc/m9** (build/m9, the flow build, hooks off): nextpnr-xilinx sha256
  `ff2ee9e35fb328089f071bb962568a9f69d69335d0e9aec6fb31ac98fa5d9746`
- **tc/m9c** (build/m9c, `-DRULEC_PY_COMPAT=ON`, hooks off): sha256
  `79120653a28420e96c211860b915a8ae9a1a8739acb6291ec7adc2589943225c`
- `TC=tc/m9 cells/verify/toolchain.sh` and `TC=tc/m9c ...`, with claude/npnr's toolchain.sh and with c100d8aad5's
  (runs/m5c2/res1a), each with `BD_TOOLCHAIN_LOG` in runs/m9: **rc 0, 10 / 10 patch fingerprints ok** (4 runs;
  `runs/m9/toolchain_{m9,m9c}_{repo,res1a}.txt`). res1a's `git status --porcelain` stayed empty.
- Both binaries lack the removed ack-cut text (strings), so both compiled 56bf4b35's rulec_round.cc (build/m9 had started
  at cb8a86cd; rulec_round.cc.o was compiled after the commit).
- The standalone drivers: 0 warnings (`runs/m9/build_drivers2.out`, `runs/m9/drv56/make.log`).
- **strings -a** (`scratch/m8/strings_m8.sh`, `runs/m9/strings.txt`): build/m9 and build/m9c as build/m8 / m8c: fix2's
  hook names 1 of 17 (the dead format string `RULEC_TRACE verify %d:%s`), NEXTPNR_SIZER_INPROC_RACE / _NEGCTL 0 / 0, flow
  knobs 9 of 9, RULEC_INJECT 0. M5c-2's control names `so_dip_plant` / `so_c_plant` appear as dead comparison strings
  (`inject` is set only under -DRULEC_TEST_HOOKS, rulec_rules.cc), like fix2's RULEC_TRACE string.

## 4. Predictions scored (PREDICT.txt)
| | predicted | outcome |
|---|---|---|
| P0 | builds with no further source fix (85 %) | **held**: build/m9, build/m9c and the drivers built first time from the merge on; 0 warnings. (The merge commit itself needed the walk_derive fix before the drivers compiled; that was found before PREDICT was written.) |
| P1 | cmp34 equal on all six at both corners (80 %); cl_r1's Ix row gone (75 %); tm / cl_r4 = M5c-2's a1 (85 %) | **held** on the first two; the third **wrong in its letter**: tm and cl_r4 equal M5c-2's in rows, sizes, jd and negative_sized, but verdict.tsv / report.txt differ in every Ix row (the leg notes of M5d's ixrow v2 that M5c-2's old Ix code lacked; the comparison scripts do not read verdict.tsv). Against the Python, m9's verdict.tsv is byte-equal on all 12 runs, M5c-2's is not |
| P2 | round34 without --signoff: rc 0 on all six, equal but the candidate list; short 3 / 16 / 11 / 11 / 38 / 30 (75 %); flow round as M5c-2's a1F minus the Ix row (70 %) | **held**, both |
| P3 | c1 5 / 5 and = m8 (90 %); INCR = FULL 15 / 15 (90 %); unit tests, negctl, review identical to m8's (85 %) | **held** (INCR: see check 4) |
| P4 | res1a rc 0 (85 %); the pin refused by name (90 %); "slow" refused with and without the check (90 %); band tree 3 / 0 (90 %) | **held**, all four |
| P5 | toolchain.sh rc 0, 10 ok on both (90 %) | **held** (4 / 4 runs) |
| P6 | part 9 needs no code change; evidence cl_r1's Ix row (75 %) | **held**, and the negative control (leg_pins on MAX) shows the evidence has teeth: it gives back exactly M5c-2's -463 row |
| not foreseen | | the ack-cut refusal M5c-2's run_so kept (section 2.4), fixed in 56bf4b35 |

## 5. The patch
`repo/npnr/patches/m9/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m9` at 56bf4b35 (untracked, for the main
session to commit): 28333 lines, 60 files, sha256 `e5d2d78db0d5d15f82232e61f9b3e0c4ff8f01594a4dc2fc653da2b91857d08b`.
Scrub grep (CLAUDE.md's list) empty on the patch, this file, PREDICT.txt and the scripts; no e-mail address.

## 6. Open
1. **No lane was run** (the lane lock was busy; offline only, as asked): tc/m9 and tc/m9c have not routed a design.
   nextpnr's own call of the round under the sign-off (line_size.cc -> run_round -> run_so, with research's
   signoff_netsplit.py under PYTHONPATH = $TC/openxc7-src/prjxray and the --dip-gate subprocess) is checked by the
   builds and by the standalone drivers of the same source only. Next: a lane with NEXTPNR_SIZER_INPROC=1 and SZ_R at
   c100d8aad5, round by round against the step (NEXTPNR_SIZER_INPROC=0), e.g. M5c-2's lane_m5c2.sh on test_memory_10 and
   countloop.
2. **ixtwin on research's own case** (digitdiv s1, land34: Ix -118 ns at SLOW without it) needs a route; here it is
   shown on test_memory_10 (13 Ix rows, 7 one-edge legs accepted) and countloop (61 Ix rows, 25 accepted), with the
   negative control.
3. **The in-net split's candidate list** (M5c-2's open item 5: 25 vs 30 pairs on tm, 64 / 87 and 69 / 93 on cl_r1) and
   **countloop r1's one SLOW tie in the flow build** (ulink_n44__0; part 1's item 9): unchanged.
4. **No route with an A'j sibling credit** (M5c-2's item 7: prime s1 x2): the "f" leaf, credit_paths_ok's refusals and a
   dip > 0 are compared with the Python only through so_dip_plant.
5. **AUTO_RULE_CORNERS:** RoundConfig::from_env still refuses any value but "0.20 0.31", also when the step is the
   sign-off, whose size_step.sh does not read it. It fails safe (the Python step runs); if a flow spec sets it, drop the
   check in so_mode.
6. **The band round is reachable only with --no-rev-check** (REV is c100d8aad5's files, whose step is the sign-off), as
   in m8. If research ever pins a band step again, REV needs that step's hash.
7. v34.1b (racehole's race patches, CARRY4 DI arcs) is not ported (as in m8 and M5c-2). m8's open items (the `=script`
   gating choice, check_race_rev's label, line_size.cc's header text, the v34b merge) are unchanged.

## 7. Storage, research trees, what is running
- **Research trees:** runs/r34/res and runs/r34/res1a were only read (hash checks, the band farm's symlinks, the v34
  refusal). `git status --porcelain --ignored`: runs/r34/res1a empty; runs/r34/res lists `cells/build/` and
  `cells/verify/__pycache__/`, both dated 17:27-17:57 UTC, before this run (not mine). runs/m5c2/res1a (M5c-2's
  c100d8aad5 worktree) ran research's signoff_netsplit.py, --dip-gate, race scripts and size_io.py chains, all with
  PYTHONDONTWRITEBYTECODE=1: its `git status --porcelain` is empty, its three ignored __pycache__ dirs are M5c-2's (newest
  file 18:58 UTC). toolchain.sh wrote its logs only to runs/m9 (BD_TOOLCHAIN_LOG).
- M5c-2's and m8's folders (runs/m5c2, runs/m8, runs/m5d, runs/m7b, runs/fix2, runs/m5b) were only read.
- **One slip, undone:** my first `git worktree add` used a relative path under `git -C nextpnr`, so the worktree landed in
  `nextpnr/runs/m9/npnr`; I removed it with `git worktree remove --force` and the two empty folders I had made
  (`nextpnr/runs/m9`, `nextpnr/runs`), and re-added it at `runs/m9/npnr` on the same branch. The merge command that
  followed in the same shell ran in repo/ and failed at once ("not something we can merge"); repo/ has no merge state.
- **Storage:** runs/m9 776 MB at the end (the worktree with its built drivers 603 MB; cx 118 MB; rnd 27 MB; the rest
  under 8 MB each). Deleted after their results were written: the corner SDF copies in cx (438 MB), the copied arcs.tsv /
  SDFs in negctl_*, review, refuse*, the scratch builds negtwin and drv56, the symlink farms pinband1a and slow1a
  (`tests_m9.sh` and `refuse_m9.sh` remake them). runs/ in total 18 GB. build/m9, build/m9c, tc/m9, tc/m9c are outside
  runs/ (new).
- Nothing of mine is running.

## 8. Files
- `scratch/m9/`: README.md, PREDICT.txt, `build_m9.sh` (drivers / m9 / m9c), `checks_m9.sh` (the driver of every check),
  `cmp34.sh` / `round34.sh` (M5c-2's, outputs in runs/m9; round34 without --signoff), `c1_m9.sh`, `incr_m9.sh`,
  `tests_m9.sh` (m8's), `refuse_m9.sh` (new: the accept / refuse cases).
- `runs/m9/*.txt`: cmp_a1, verdict_vs_py, negtwin, soincr, round_a1 / a1z / a1F / a1zF, round_race, race_rev, refuse /
  refuse56, tests.out (+ ut/, negctl_*.txt, review.txt), c1_run / c1_ref / c1_vs_m8_rv23, incr, strings,
  toolchain_{m9,m9c}_{repo,res1a}, build_*.
