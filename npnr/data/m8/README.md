# m8: one branch with the three finished pieces of the C++ sizing round (npnr-m5b + m7b + m5d + fix2)

Predictions: `scratch/m8/PREDICT.txt`, written after the merge and before any build or check result. Bulk: `runs/m8/`.

## 1. The branch

**`npnr-m8`** (local, nextpnr-xilinx worktree `runs/m8/npnr`, never pushed), made with
`git -C nextpnr worktree add -b npnr-m8 runs/m8/npnr npnr-m5b`, then:

| commit | what |
|---|---|
| `5986d284` (fast-forward) | npnr-m7b is made from npnr-m5b, so its merge is a fast-forward: M7's engine speed-ups, M6's C++ races (the round's default), the cherry-pick of v34b's race-REV commit (de2d5fef = v34b's a4c6e9c9), the missing-JSON refusal |
| `a9c53d7d` | merge npnr-m5d (af4c829c): research v34.1a's band-rule parts (ixrow v2, strict_fall), REV and RESEARCH_PIN at c100d8aad5, the RULE_CORNERS refusal, the ack-cut refusal dropped |
| `9e0e6222` | merge npnr-fix2 (5b43ff53): rule J's state, the step-command check, test hooks compiled out (NPNR_TEST_HOOKS) |
| `489a7f02` | m8's own: M6's two race environment reads gated as fix2 gates the other test hooks |

npnr-m7b, npnr-m5d and npnr-fix2 are all ancestors of npnr-m8. Against npnr-m5b: 34 files, +4947 / -223; against
npnr-m7b: 19 files, +1225 / -100. Not merged (as asked): npnr-m5c2, npnr-v34b.

**The patch:** `repo/npnr/patches/m8/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m8` (untracked, for the main
session to commit): 25986 lines, 58 files, sha256 `69901d72cdc6546a2849b429f8497df8eb839d80129d85f6866d1c8c90fd9f11`;
scrub grep (CLAUDE.md's list) empty, no e-mail address.

## 2. Conflicts and resolutions

### m5d into m7b (`a9c53d7d`)
- **Textual, one region: rulec_round.cc, the comment above REV.** Taken: M5d's text (v34 parts, v34.1a's strict_fall /
  ftap_late / benchclk3 / fasm2net, the RULE_CORNERS refusal, RESEARCH_PIN "c100d8aad5 (v34.1a)"), with M7b's two race
  statements put back where M5d's said "research's race Python, run as is": R1 item 2 (= v34 part 1) is in the C++ race
  check (race_mc.cc, the cherry-pick of v34b's a4c6e9c9), and the race scripts are not in REV because
  `race::check_race_rev` gates them by their own FNV-1a (else the round falls back; `=script` runs research's Python).
- **REV[] itself merged without a conflict:** M5d's 16 entries at c100d8aad5 (M7b had not touched REV[]).
- **M7b's race-REV still accepts the race scripts at c100d8aad5.** `check_race_rev` was not changed: c100d8aad5's four race
  scripts (race_find.py, race_mc.py, race_kappa.py, auto/race_pad.py) have exactly the FNV-1a 64 of "a3cb05fa07 + R1 2"
  (ae8d1d3f59fd1860, 1b30858b65b7e55a, fc235a048a1377de, 8daeb52787a42a1e; computed in Python before the merge). Shown with
  m8's `race_cli rev` (`runs/m8/race_rev.txt`): runs/r34/res1a (c100d8aad5), runs/r34/res (v34 5b6a08845e),
  runs/m5b/resR1 and runs/m8/pinband1a are accepted as "a3cb05fa07 + R1 2" (rc 0); the three trees with one race script
  broken (negctl's res_race_find / _pad / _kappa) are refused naming that script (rc 1). The REV comment says so.
- **rulec_verdict.cc: no conflict, and no fix needed.** The ed_compute signature change (M7's sorted target list) was
  already handled in M7b's merge (rule S's `ed_to_f` passes `{target}`). M5d's rewrite of `rule_i_cross` (ixrow v2,
  strict_fall) calls `ed_all`, `T.early` / `T.early_fall` / `T.late` and its own `reach_one_edge` / `leg_pins` / `Waits`,
  none of which M7 changed; `ed_all` has its own search (no ed_compute). So the file is M5d's plus that one M7b line
  (`git diff npnr-m5d npnr-m8 -- rulec_verdict.cc`: +3 -1). Read against M7's caches: the triage (with rule_i_cross) runs
  only in each band's base run, before it exports its state, so M7's "reads recorded only in kept runs" and lazy walks
  do not touch it (M7b's own reading, section "Read and kept as merged"). Checks 1-2 confirm it (Ix rows equal the Python's).
- rulec_ctx.h, rulec_round.h, rulec_skew.cc (muxn_decode_sites no longer static), the RULE_CORNERS check, the ack-cut
  refusal's removal: auto-merged as M5d wrote them.

### fix2 into that (`9e0e6222`)
- **line_size.cc, header comment:** fix2's text (test hooks compiled only with -DNPNR_TEST_HOOKS=ON) plus M7b's note on
  the FAIL stage "nojson" (v34b).
- **line_size.cc, SizerInproc::run:** fix2's `#endif` closing the forced-failure / planted-error block, then M7b's
  `run_round(..., hk, sx.arcs_text)` (the round reads arcs.tsv from memory). M7b's `arcs_text` member and resets sit
  outside fix2's `#ifdef` blocks (checked by reading).
- **rulec/Makefile `clean`:** fix2's line (adds rulec_unit_test, rulec_unit_test.o) and M7b's race_cli line.
- family.cmake (M6's race sources; fix2's NPNR_TEST_HOOKS option, after them), .gitignore, rulec_ctx.h, rulec_rules.cc,
  rulec_round.cc (fix2's RULEC_SENS_LIMIT guard): no conflict.

### The hook gating (`489a7f02`, m8's own commit)
fix2 compiles every test hook out of the flow build, but it was made from npnr-m5b, which had no C++ races. npnr-m7b
(M6) brought two environment reads fix2 had not seen:
- `race_pad.cc` **NEXTPNR_SIZER_INPROC_RACE_NEGCTL** (a planted error on one race's pad): now under `#ifdef NPNR_TEST_HOOKS`,
  with npnr-v34b's exact text (and race.h's comment), so tomorrow's merge with v34b takes it once.
- `rulec_round.cc` **NEXTPNR_SIZER_INPROC_RACE=script** (M5b's race path by bash): read only in a test build; the flow
  build always runs the C++ races (`rsel = nullptr`). npnr-v34 removed this knob outright; here the test drivers keep it,
  because M5b's / M5d's negctl race faults need it (check 3). **A choice:** M7b's flow build honoured `=script`; m8's does
  not. If the flow should keep it, revert the `#ifdef` in rulec_round.cc only.
- The nojson hook's comment now says the flow build never sets `hooks.fail_stage` (only `rulec_round --fail` and line_size's
  compiled-out NEXTPNR_SIZER_INPROC_FAIL do). line_size.cc's hook list names the two race knobs.
- The standalone drivers (Makefile: `-DNPNR_TEST_HOOKS`) keep both.

## 3. Checks (all on CPUs 6-7 with taskset, nice 10; at most 2 cores at any time)

### Check 1: M5d's compat bar at research c100d8aad5 (P1: held)
The corner SDFs M5d's references read (`runs/m5d/ref1a/ID/rule_B/soak.sdf`) were deleted in M5d's cleanup. I used the
ones M7b regenerated (`runs/m7b/c1/in`, `rulec_round --corner --m36`, md5-equal to M5b's recorded Python inputs;
corner_sdf.py is unchanged at c100d8aad5) with runs/m5b/in's routed JSON and sizes.vh (byte-equal to ref1a's copies).
m8's rulec_size, compat (`--py-round --line-order cpython --set-order cpython --mode check --check-every 8 --threads 1`,
both bands + merge; `scratch/m8/c1_m8.sh run|ref`, `runs/m8/c1_ref.txt`), against M5d's research references
`runs/m5d/ref1a` (the Python at c100d8aad5) with M4's rulec_cmp.py --exact, cmp4.py and verdict.tsv byte for byte:

| job | OUTCOME / EXACT | verify | verdict.tsv | m8 vs M5d's own rc1a outputs (16 files, paths masked) | CHECK mode |
|---|---|---|---|---|---|
| tm_r1 | SAME / SAME(8) | SAME / SAME | 2/2 | 0 differ | 22 runs vs FULL, 0 differ |
| tm_r4 | SAME / SAME(8) | SAME / SAME | 2/2 | 0 differ | 20, 0 |
| tm_r1_dead | SAME / SAME(8) | SAME / SAME | 2/2 | 0 differ | 22, 0 |
| rv_t0 | SAME / SAME(8) | SAME / SAME | 2/2 | 0 differ | 58, 0 |
| rv_t1 (NOT CLEAN, J 2 per band) | SAME / SAME(8) | SAME / SAME | 2/2 | 0 differ | 58, 0 |

So the regenerated corner SDFs are the inputs M5d's rc1a read in effect (its outputs are reproduced byte for byte).

**Negative controls** (`c1_m8.sh neg|neg2`, `runs/m8/c1_neg.txt`, `c1_neg2.txt`), the same inputs and arguments against ref1a:
- M7b's rulec_size (a3cb05fa07's Ix code; its c1/m7b outputs, route dir rewritten in the copy): tm_r1 EXACT=SAME(8), verify
  SAME, verdict **0/2** (13 Ix lines per band); rv_t0 EXACT=SAME(8), verify SAME, verdict **0/2** (61 per band). As M5d's negIx.
- e6eab859's rulec_size (M5d's v34 Ix code without strict_fall; `git archive e6eab859` built in runs/m8/neg_e6eab):
  tm_r1 verdict **0/2** (5 lines per band), rv_t0 **0/2** (30 per band), EXACT=SAME(8), verify SAME: exactly M5d's negIx1a.
- So the verdict comparison still has teeth on m8: it sees both the v34 Ix port and strict_fall.

### Check 2: M7b's equalities on its inputs (P2, P2b: held)
**m8's compat outputs vs M7b's** (`runs/m7b/c1/m7b`, the same inputs and arguments; `scratch/m8/cls_m8.py`,
`runs/m8/c2_cls.txt`): every differing line classified (verdict.tsv column 2 = "Ix"; negative_sized.tsv column 1 = "Ix";
report.txt: rule I's cross-check line "rule I across the request's storage crossings (rule_i_cross)"):

| input | files differing (of 16) | lines differing per band (old + new) | Ix margins moved per band | non-Ix lines |
|---|---|---|---|---|
| tm_r1, tm_r4, tm_r1_dead | report.txt, verdict.tsv (both bands) | 26 + 26 (all 13 Ix rows: the leg notes) | 0 | 0 |
| rv_t0, rv_t1, rv_t2, rv_t3 | report.txt, verdict.tsv (both bands) | 122 + 122 (all 61 Ix rows) | 5, all up | 0 |

- sizes.vh, lines.tsv, negative_sized.tsv, verify.txt, sens.tsv and the merged files: equal on all 7.
- The 5 margins (rv_t0, 0.20): ulink_n28__1 4719 -> 5071, ulink_n40_folink 827 -> 2848, ulink_n46 6158 -> 6510,
  ulink_n80__0_folink 1888 -> 4847, ulink_n_trueResult_10 5270 -> 5622 (0.31 alike); every Ix row COVERED on both sides.
  This is M5d's "net of ixrow v2 and strict_fall against R1's rows: 5 Ix margins up per band, none down": m8 = the
  c100d8aad5 Python (check 1), M7b = the R1 Python (M7b's check 1).
- The classifier can fail: a planted change to a non-Ix verdict row and a line added to sizes.vh in a copy were
  reported as "3 NON-Ix line(s) differ".

**INCR = FULL, threads 1 = 2** (`scratch/m8/incr_m8.sh` = M7b's incr_m7b.sh with m8's rulec_size, `runs/m8/incr.txt`):
tm_r1, tm_r4, tm_r1_dead: compat FULL, INCR 1 thread, INCR 2 threads = the CHECK run; flow FULL = INCR 1 thread = INCR 2
threads. rv_t0: compat INCR 1 and 2 threads = the CHECK run; flow INCR 2 threads = 1 thread. **0 files differ in all 15
comparisons** (16 files each). CHECK mode in check 1 also compared 22 / 20 / 22 / 58 x 4 sensitivity and verify runs with
FULL: 0 differ.

### Check 3: tests (P3: held but one part, see below)
- **fix2's unit tests** with m8's rulec_unit_test (`scratch/m8/tests_m8.sh`; fix2's cases on runs/fix2/in):
  jstate 14 / 14 PASS (7 runs, rc 0), stepcmd 34 / 34 PASS (rc 0); both outputs **identical** to fix2's own "after"
  results (`runs/fix2/ut/final2_*.txt`). (`runs/m8/ut/`)
- **The band test tree** `runs/m8/pinband1a` = `scratch/m5d/mk_pinband.sh` with PIN = runs/r34/res1a (a symlink farm into
  the read-only c100d8aad5 checkout, one file replaced: size_step.sh = resR1's band step, md5 fec178b0), run with
  `PYTHONDONTWRITEBYTECODE=1`; `git status --porcelain --ignored` of runs/r34/res1a was empty before and after.
- **M5b's negctl** (`scratch/m5d/negctl_m5d.sh`, NOREV=1, tm_r4 round 4, RES_DIR = pinband1a, m8's rulec_round_test):
  - with `NEXTPNR_SIZER_INPROC_RACE=script` (M5d's race path; `runs/m8/negctl_script.txt`): controls clean 0, **12 / 12
    PASS**; the file is **identical** to M5d's `runs/m5d/negctl1a.txt` (Ch -567, short 8, short 4, ...).
  - with the default C++ races (`runs/m8/negctl_cxx.txt`): the 9 rule faults PASS with the same rows; the 3 race faults
    give **clean 0** (rc 0), not R! rows and not a refusal. Not a bug of m8: NOREV=1 passes `--no-rev-check` (pinband1a's
    step is not REV's), which also skips `check_race_rev`, and the C++ races never run research's (broken) scripts. In
    the flow the check is always on (NEXTPNR_SIZER_INPROC_ANYREV is a compiled-out test hook), and `race_cli rev` shows
    it refuses each broken tree (check above). **P3 missed this:** I predicted rc 3 refusals as in M7b's negctl_cxx,
    which ran at resR1 with the hash check on.
- **M5b's review** (`scratch/m5d/review_m5d.sh`, the same tree; `runs/m8/review.txt`): ok, wrongpip, selfcheck, linkdc,
  ackcut (rc 0 clean 0, as at the pin), noswitch: **6 / 6 PASS**, identical to M5d's `review1a.txt`.

- **M5d's refusal cases** with m8's flow round (`scratch/m5d/refuse_m5d.sh`, PIN_TREE = runs/r34/res1a, BAND_TREE =
  runs/m8/pinband1a; `runs/m8/refuse1a.txt`, full texts in `runs/m8/refuse1a/CASE/err.txt`): pin rc 3 RULE_CORNERS alone
  (no "differs": REV = c100d8aad5's files); pin_nr rc 3 RULE_CORNERS; v34 (5b6a08845e) rc 3 RULE_CORNERS + corner_audit.py
  / tighten.py differ; r1 (resR1) rc 3 REV (size_step.sh, corner_audit.py, ca_fast.py, ...); band rc 3 size_step.sh only;
  band_nr rc 0 clean 0; ackcut rc 0 clean 0. Every case as M5d's refuse1a (texts equal but for the paths).

### Check 4: speed
Offline rounds, `scratch/m8/time_m8.sh` (+ the extra pairs in `runs/m8/time_cl1.txt`, `time_more.txt`; table
`runs/m8/time_table.txt`): `rulec_round_compat` / `rulec_round`, `--threads 1` (one thread per band, both bands at once =
2 cores, pinned to CPUs 6-7, nice 10), alternating M7b / m8 runs, the lane's environment (SZ_R = runs/m5b/resR1). m8 runs
with `--no-rev-check` (its REV is c100d8aad5's, so resR1's files would be refused; that also skips check_race_rev: the
same race work, unchecked). Nothing else of mine was running; the desktop's load was 4.4-7.2 (other agents).

| round | runs | M7b wall s | m8 wall s | m8/M7b wall (mean) | M7b cpu s | m8 cpu s | m8/M7b cpu (mean) | rule stage cpu M7b -> m8 | race stage wall M7b -> m8 |
|---|---|---|---|---|---|---|---|---|---|
| compat countloop s1 r1 | 4 + 4 | 14.97 / 16.34 / 19.77 / 19.40 | 15.81 / 19.68 / 19.37 / 18.79 | 1.045 | 28.95 / 31.54 / 37.63 / 37.61 | 30.09 / 37.41 / 37.50 / 36.09 | 1.039 | 33.4 -> 34.8 | 0 -> 0 (no race stage) |
| compat countloop s1 r4 | 4 + 4 | 19.13 / 18.90 / 18.24 / 19.18 | 19.42 / 18.33 / 19.08 / 18.19 | 0.994 | 35.35 / 34.93 / 34.52 / 36.07 | 36.10 / 35.25 / 36.17 / 34.28 | 1.007 | 32.4 -> 32.7 | 1.40 -> 1.35 |
| compat test_memory_10 r4 | 1 + 1 | 2.84 | 2.90 | 1.021 | 4.86 | 4.68 | 0.963 | 3.6 -> 3.6 | 0.56 -> 0.66 |
| flow countloop s1 r4 | 1 + 1 | 18.95 | 18.24 | 0.963 | 35.03 | 34.87 | 0.995 | 32.5 -> 32.2 | 1.67 -> 1.31 |

- **m8 is within 5 % of M7b on every round** (the bar was ~10 %). The countloop r1 spread (15-20 s for either binary) is the
  load moving under the runs; pairs 3-4 (load 7) are m8 <= M7b. M7b's own record had countloop r4 compat at 20.7 s.
- **Horner r4 was not timed: its inputs are gone.** runs/m7b/rd's horner rounds hold arcs.tsv and the round outputs
  only; their routed.json is a link into the pruned lane runs/m7b/hn_c7b (deleted), and no xray SDF of it was kept
  (the round read the lane's xray.inproc.sdf). No horner routed JSON with its xray SDF is left anywhere in runs/
  (searched; M5's off_hn_t2/r5 has a routed.json but no xray SDF). Remaking one needs a lane, which this brief excluded.
- The offline rounds' outputs, m8 vs M7b (`cmp_rd8.sh`, `runs/m8/time.txt`, `time_cls.txt`): of 51 (countloop r4) / 37
  (test_memory r4) / 21 (countloop r1) files, only ca/rule_0.20 and rule_0.31's report.txt and verdict.tsv differ, and
  those only in the Ix rows (cls_m8.py; the other 2 lines per report are each run's own corner SDF path); status, chains.tsv,
  sizes.vh, the race files, lines, verify and negative_sized are equal (countloop r4: clean 0, 30 lines changed, both).

### Check 5: builds
`scratch/m8/build_m8.sh` (build_m7b.sh's cmake line, new build dirs, -j2 on CPUs 6-7, nice 10; tc/m5b's layout: every
file of the installed toolchain linked, nextpnr-xilinx copied), both from 489a7f02's clean tree:
- **tc/m8** (build/m8, the flow build, hooks off): nextpnr sha256 `1d61b1c88ddc291089f99203b3f915cb6d58fa893235350f78067a832825dd0d`
- **tc/m8c** (build/m8c, `-DRULEC_PY_COMPAT=ON`, hooks off): `97979c3ae37a8fdd52ca614817ff4d724e331f127d9350ba6dd0e1cc44e2e317`
- `TC=tc/m8 cells/verify/toolchain.sh` and `TC=tc/m8c ...`: **rc 0, all 10 patch fingerprints ok**, with claude/npnr's
  toolchain.sh and with c100d8aad5's (`runs/m8/toolchain_{m8,m8c}_{repo,res1a}.txt`; the res1a run's log went to
  runs/m8 by BD_TOOLCHAIN_LOG, see section 5).
- **No build/m8t:** no test needed a nextpnr with the hooks (fix2's unit tests, negctl and review use the standalone
  drivers, which the Makefile builds with -DNPNR_TEST_HOOKS).
- The standalone drivers (rulec_size, rulec_round, rulec_round_compat, rulec_round_test, rulec_size_test, rulec_unit_test,
  rulec_cli, race_cli, race_cli_compat) built in runs/m8/npnr/xilinx/rulec from the same tree, 0 warnings.
- **strings -a** (`scratch/m8/strings_m8.sh` = fix2's strings_check.sh + M6's two race names; `runs/m8/strings.txt`):

| binary | fix2's 17 hook names | NEXTPNR_SIZER_INPROC_RACE / _RACE_NEGCTL | flow knobs (9) |
|---|---|---|---|
| build/m8 | 1 of 17: the dead format string `RULEC_TRACE verify %d:%s` (as fix2's and v34's flow builds); no getenv name | 0 / 0 | 9 of 9 |
| build/m8c | the same 1 of 17 | 0 / 0 | 9 of 9 |
| tc/m7b (control) | 16 of 17 | 2 / 2 | 9 of 9 |

  So none of fix2's hook names is read by the flow build, and the gating commit removed M6's two race names too.

## 4. Predictions scored (PREDICT.txt)
| | predicted | outcome |
|---|---|---|
| P0 | builds without a source fix (75 %) | **held**: drivers (0 warnings), build/m8, build/m8c built first time; no conflict resolution needed a code change |
| P1 | check 1: 5 jobs SAME / SAME(8) / verify / 2/2 (90 %); = M5d's rc1a byte for byte (80 %) | **held**, both |
| P1n | M7b's Ix code vs ref1a: verdict 0/2, 13 / 61 Ix rows, EXACT SAME | **held** (and e6eab859: 5 / 30 rows, as M5d's negIx1a) |
| P2 | vs M7b: only verdict.tsv (and maybe negative_sized.tsv) differ, Ix rows only; rv margins move; other files equal (85 %) | **held in substance, one file wrong**: report.txt differs too (it prints each Ix row's rule_i_cross line with the leg note), negative_sized.tsv does not (no Ix row is negative here); every differing line is an Ix row; rv_t0-t3: 5 margins up per band, none down |
| P2b | INCR = FULL, threads 1 = 2: 0 differ (90 %) | **held**: 15 / 15 comparisons |
| P3 | unit tests 14/14, 34/34; negctl script 12/12 as M5d; C++ races: race faults refused rc 3; review 6/6 | unit tests, negctl (script) and review **held** (identical files). **Wrong** on the C++-race negctl: clean 0, not rc 3, because NOREV's --no-rev-check also skips check_race_rev (race_cli rev shows the check itself refuses each broken tree) |
| P4 | within 10 % on countloop r4 and horner r4 (85 %) | **held on countloop / test_memory** (within 5 %); horner **not run** (inputs gone) |
| P5 | toolchain.sh rc 0; strings: 1 of 17 (the dead format string), no race names | **held** |

## 5. Open
- **Horner timing** (check 4): not done; no horner round with its routed JSON and xray SDF survives. A horner lane (or the
  next lane that keeps its round inputs) would give it.
- **The `=script` gating is a choice** (section 2): m8's flow build no longer honours NEXTPNR_SIZER_INPROC_RACE=script;
  the test drivers do. v34b removes the knob, so tomorrow's merge agrees with m8 here.
- **Tomorrow's merge with npnr-v34b**, from what this merge showed: run_band's netlist line (take M7b's, as M7b's README
  says); race_pad.cc's NEGCTL guard is now v34b's text (merges once); rulec_round.cc's race stage: v34b has no `=script`
  branch (take v34b's); fix2's 14 regions against v34b (fix2's trial merge: all to v34b's side but the Makefile clean
  line); REV / RESEARCH_PIN: m8 is at c100d8aad5, v34b at whatever it pins.
- **check_race_rev's label**: c100d8aad5 and 5b6a08845e trees are reported as "a3cb05fa07 + R1 2" (the same four scripts;
  inproc.txt prints that name). Cosmetic; a separate label would need its own table entry before the R1 one.
- **line_size.cc's header** still says "the race scripts are research's Python, run as the step runs them" (M5b's text,
  not updated by M6 / M7b); left as is to keep the v34b merge small.
- **At the pin itself** every in-process round is still refused (RULE_CORNERS) until M5c-2's sign-off is merged: the round
  m8 implements is exercised only on the band test tree (pinband1a, --no-rev-check), as in M5d.
- **The C++ races' own R! paths** (an unparsed race line, sd = 0 with mean <= 0) are still not exercised by M5b's harness
  (as in M7b); v34b's tests cover them on its branch.
- v34.1b (racehole, CARRY4 DI arcs) is not in m8 (as in M5d).
- No lane was run (offline only, as asked), so tc/m8 and tc/m8c have not routed a design: nextpnr's own call of the round
  (line_size.cc, with the round's arcs.tsv handed over in memory) is checked by reading and by the builds, the round
  itself by the standalone drivers built from the same tree.

## 6. What touched research's trees, storage, what is running
- runs/r34/res1a and runs/r34/res (read-only): `git status --porcelain --ignored` is empty for both at the end. One slip,
  undone: running c100d8aad5's own toolchain.sh on tc/m8 made it write its log, `cells/build/toolchain.log`, into
  runs/r34/res1a (the folder did not exist before; one line, tc/m8's sha). I deleted that file and the folder I had
  created, and ran the res1a toolchain.sh again with `BD_TOOLCHAIN_LOG=runs/m8/toolchain_res1a.log`. claude/npnr's
  toolchain.sh appended its usual lines to repo/cells/build/toolchain.log (untracked, as M5d's and M7b's runs did).
  The band test tree's runs set PYTHONDONTWRITEBYTECODE=1, so no __pycache__ was written into res1a.
- runs/m5b, runs/m5d, runs/m7b, runs/fix2: read only (inputs, references, M7b's c1 outputs and binaries).
- runs/m8: 568 MB at the end, of which the worktree with its built drivers 524 MB. Deleted after their results were
  written: the arcs.tsv / SDF copies in rd, negctl_*, review and refuse1a (725 MB), the e6eab859 build
  (runs/m8/neg_e6eab), the symlink farm runs/m8/pinband1a (`PIN=runs/r34/res1a scratch/m5d/mk_pinband.sh` remakes it).
  runs/ in total: 17.5 GB. build/m8, build/m8c and tc/m8, tc/m8c are outside runs/.
- Nothing of mine is running.

## 7. Files
- `scratch/m8/`: PREDICT.txt, this README; `build_m8.sh` (drivers / m8 / m8c / m8t), `c1_m8.sh` (checks 1-2, negative
  controls), `cls_m8.py` (the Ix classification), `incr_m8.sh`, `tests_m8.sh` (check 3), `round_m8.sh` / `time_m8.sh` /
  `cmp_rd8.sh` (check 4), `strings_m8.sh` (check 5).
- `runs/m8/*.txt`: every result quoted above (c1_run / c1_ref / c1_neg / c1_neg2 / c2_cls, incr, tests.out, ut/,
  negctl_script / negctl_cxx / review / refuse1a, race_rev, time / time_cl1 / time_more / time_table / time_cls,
  strings, toolchain_*, build_*).
- `runs/m8/` (bulk, not backed up): the worktree `npnr` (with its built drivers), the outputs named above.
