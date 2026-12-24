# m11: npnr-m10 + npnr-v341b, the C++ round at research's refresh pin c2d4f478bc3

A helper run on 2026-12-24, 01:01 UTC to 02:58 UTC. Predictions: `scratch/m11/PREDICT.txt`, written after the merge
commit and before any check result (scored in section 5). Bulk: `runs/m11/` (not backed up). Scripts: `scratch/m11/`.

STATUS: **done; every check passes on the final head 3e539126, after one defect found and fixed.** The merge
(ec97119f) resolved 4 textual conflicts; the first hold-fix check then showed a semantic conflict git could not see:
v341b's sdf_unescape changed xray_rc_core's unesc, which v34b's hold_fix shares while modelling research's older hold
check, and mul_example's DSP clock rows were lost (625 failures at -inf ps). Commit 3e539126 gives hold_fix the older
xray model by an option set in code (2.4). On 3e539126: compat build = v341b on every output at c2d4f478bc3 (check 1
10 / 10, check 2 12 / 12, trees: only labels and timings); tm lane = v341b's route (dbe85ae6 / 5c5ebe43); horner 5 / 5
in-process; divui refuses and falls back on all 3 rounds with the fixture's route; hold fix PASS 0.0 ps, 13 -> 0, fasm
4c9d7a44fa27, and off = tc/a21; the test build's faults fall back with tm_m11c's route. Three test-side misses (jstate's
lost input, review's old ackcut expectation, my "0 warnings"), none in the code. Nothing of mine is running.

## 1. The branch

`git -C nextpnr worktree add -b npnr-m11 <absolute path runs/m11/npnr> npnr-m10`, then `git merge npnr-v341b`:

| commit | what |
|---|---|
| `ec97119f` | merge npnr-v341b (0951e291) into npnr-m10 (aa3449b3); the conflicts resolved (section 2); header comments, c100d8aad5's refusal names npnr-m10, the residue note (2.3) |
| `3e539126` | hold_fix keeps the xray model before v34.1b (`xray_rc::Options::v341b` false); the sizer follows c2d4f478bc3 (2.4: the semantic conflict the first hold-fix check found) |

**Patch:** `repo/npnr/patches/m11/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m11` (65 files, 31921 lines),
sha256 **`5c67db8eae0b7b51aba69e8d19ef45989fc96703f8a9294c2ea997059013232f`** (untracked: the caller commits; the merge
commit alone gave b86b69fa..., superseded). Scrub
grep (the home path and the names CLAUDE.md lists): 0 lines, on the patch, this README, scratch/m11 and runs/m11/d_keep.

The merge base is npnr-m9 56bf4b35 (one base: both branches start there). At 3e539126, against npnr-m10: 19 files, +794 / -95
(v341b's parts and 2.4); against npnr-v341b: 28 files, +3154 / -284 (v34b's half, m10's commit, 2.4); against e79c6b16:
65 files, +31109 / -15.

## 2. The merge: conflicts and resolutions

Two files conflicted, 4 regions; git merged the other 16 files by itself (line_size.cc, Makefile, .gitignore, rulec.h,
rulec_graph.cc, rulec_signoff.cc/.h, rulec_size.cc, rulec_verdict.cc, race_find.cc, race_pad.cc, xray_rc.cc/.h,
xray_rc_core.cc/.h; xray_rc_cli.cc added).

### 2.1 The conflicts
- **rulec_round.cc, the race-script comment above REV:** v341b's text ("c2d4f478bc3 changed race_find.py (racehole's
  nofind lines)"; "moved: differs from c100d8aad5's") without its `NEXTPNR_SIZER_INPROC_RACE=script` sentence, which m10
  had removed with the knob (npnr-v34b).
- **rulec_round.cc, run_so's twin set-up:** both: v341b's `tw.swapped = nsw / 2` (P3's write_corner count) and m10's
  `ResidueLog rlog; tw.residue = &rlog`.
- **rulec_round.cc, run_so's corner label:** both sides wrote `so.corner_name = "b1_c0_i0"` (m10's aa3449b3 and v341b's
  0951e291, the same fix); one comment naming both.
- **rulec_size_cli.cc, the --signoff label:** m10's form `so.corner_name = tw ? "b1_c0_i0" : cb` (the same value as
  v341b's `if (!so_corner.empty()) snprintf(cb, ..., "b1_c0_i0")`; tw is set exactly when --signoff is given) with
  m10's ResidueLog lines.

### 2.2 What git merged, checked
- **REV / REV34 / REV34_A and RESEARCH_PIN*: v341b's**, byte for byte (the region from `REV[]` to `plain_number` differs
  from npnr-v341b's only in one comment line I edited). c100d8aad5 is refused by name; the message now says "npnr-m10
  is the build for c100d8aad5" (was npnr-m9).
- **divack4's refusal kept:** run_so and run_band throw RoundUnsupported on any `<unit>.uhold$LUT5` instance (v341b's
  lines, merged unchanged).
- **line_size.cc:** m10's text (v34b's: no NEXTPNR_SIZER_INPROC / _XRAY knobs, hooks compile-time only) plus v341b's
  carrydi refusal of the in-process xray write (`res.carry4_di_fail > 0`); the header now names m11's revision
  (c2d4f478bc3), c100d8aad5's refusal and the uhold$LUT5 refusal.
- **xray_rc.cc:** v341b's `conn()` / `cellConnBits()` / `allCells()` (the noconn negative control moved into
  `cellConn`, still `#ifdef NPNR_TEST_HOOKS`) beside v34b's `hook_options()` (XRAY_DB_ORDER, test builds only).
- **racehole's R! row** sits after the merge and before the race stage, which is m10's (C++ races always, no =script).
- `grep` of the merged tree: no `NEXTPNR_SIZER_INPROC_RACE=script` path, no `NEXTPNR_SIZER_INPROC` / `NEXTPNR_SIZER_XRAY`
  read (strings, 4.0).

### 2.3 The residue tolerance and v341b's new comparisons
The brief: the flow build's tolerance must cover v341b's new comparisons too, the compat build stay exact, no knob. I
went through every comparison v341b added (`git diff npnr-m9 npnr-v341b`):

| part | comparison | kind | tolerance |
|---|---|---|---|
| P3 write_corner | `stoll(lo) > stoll(hi)`: swap an inverted triple | integers of the SDF text | none possible (integers; and the swap is min / max) |
| P3 SoTwin clamp | MIN > MAX after the parses: MIN := MAX, counted | raw arc weights, `strtoll` parses (no sum) | none needed: equal texts give equal doubles, and the clamp is min(MIN, MAX), continuous |
| P2 rule_i_cross | `v < t_close_rel` over the enables, now at EARLY | a minimum whose value only is used | none needed (continuous); the Ix margin it feeds is the Sizer's, under v34b's tolerance already |
| P4 X row | `miss0 > 0` | a count | none |
| P1 G-sdf / S-cut | unread lines, truncated cones | counts / lists | none |
| racehole | `n == 0 \|\| round >= 3`, AUTO_RACE_Z unset | counts | none |
| carrydi / READ_FIRST / sdf_unescape | xray SDF | DB values min / max, strings | none: both builds write the SDF byte-equal to xray_delay.py |

So no new tolerant comparison was needed; the note is in rulec.h above RESIDUE_PS. m10's tolerant decisions (rule
E's tc test, A / B's check() match and pair minimum, C / Ch / S's best start, check()'s replay bound, A'j's) now act on
v341b's inputs (P3's clamped twin, P2's EARLY close) unchanged. The compat build's `tol()` is 0 (exact), shown by every
compat output equal to v341b's (4.1). No knob: the flow / compat binaries read no hook name (4.0).

### 2.4 A semantic conflict git could not see: hold_fix and sdf_unescape (commit 3e539126)
The first hold-fix check (4.5) on the merge commit's tc/m11 went wrong: mul_example task 152 "before: 2135 hold checks
timed ..., **625 < 0, worst exact slack -inf ps**" (m10: 13 < 0, worst -186 ps), every failure at a Dynamatic DSP48E1 pin
(`$flatten\dut.\muli0.\mul_4_stage_inst...sliceB[0].mul/A0 <- ...`, "capture clock 588.0/inf/inf"); nextpnr then sat
in hold_fix's round 1 for 23 minutes and I stopped it (its log lines: `runs/m11/d_first/hold_fix_partial.txt`).

Cause: v34b's hold_fix (hold3) shares xray_rc_core with the sizer. It models research's dynsta hold check, which runs
xray_delay.py **before v34.1b** (rtree at ec1908c88c + dynsta's xray_delay.patch), and keys the FAST_MAX rows by that
unesc(): every backslash dropped (`fkey()`; addDspReg's row names the same). v341b changed xray_rc_core's `unesc` to
c2d4f478bc3's (`re.sub(r"\\(.)", r"\1")`: an escaped backslash stays one), so the clock rows of cells whose names
carry literal backslashes (Dynamatic's DSP48E1s) were named apart from fkey() and their capture clock read inf. Each
branch was right on its own; the merge joined two users of one function that follow two research revisions.

Fix: `xray_rc::Options::v341b` (default true: c2d4f478bc3's unesc, carrydi's CARRY4 DI lines and their fail-closed
check, READ_FIRST's port B window); false: every backslash dropped, no DI lines, port B at WRITE_FIRST -- xray_delay.py
at c100d8aad5 / ec1908c88c. hold_fix sets it false; the sizer's hook and xray_rc_cli keep the default. It is set only
by code (no environment variable, no knob). xray_rc_cli has `--model v341b|before-v341b` to test it. Check: on all 10
check-1 routes, `xray_rc_cli --model before-v341b` gives **the SDF, arcs.tsv and log stats of research c100d8aad5's
xray_delay.py byte for byte** (0 DI lines; `scratch/m11/chk_legacy.sh`, `runs/m11/chk_legacy.txt`), and the default
model still equals c2d4f478bc3's on the same 10 (check 1, 4.1). So hold_fix in m11 is m10's, exactly: the other
xray_rc changes v341b brought (the DesignView calls carrydi uses, writeLog's always-printed DI count) are not on its
path. Research's own hold check has moved on at c2d4f478bc3: its dynsta_route.sh runs v34.1b's xray_delay.py (DI arcs,
READ_FIRST) on the sanitized netlist (gls/san_*, where the unesc change is moot), and v34.1b also landed a "dynsta clock
band" and dyntool's port-B READ_FIRST. hold_fix follows ec1908c88c's check, as m10 did (the brief's expected 13 -> 0
comes from it); porting c2d4f478bc3's hold check is a separate step (section 6), which would start by setting this
option true.

## 3. Builds and binaries (4.0)
- The standalone drivers (`make -C xilinx/rulec`, -j2, + xray_rc_cli): rc 0, **0 warnings** (`runs/m11/drivers.log`);
  at 3e539126 only xray_rc_core.o and xray_rc_cli rebuild (no other driver links xray_rc_core): 0 warnings
  (`drivers2.log`), and `make` finds the rest up to date (`drivers3.log`).
- build/m11 (flow), build/m11c (`-DRULEC_PY_COMPAT=ON`), build/m11t (`-DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON`): new
  dirs with build/dev's configuration (`scratch/m11/build_m11.sh` = build_m10.sh renamed), -j2 on CPUs 6-7, nice 10:
  rc 0, 484 / 370 / 281 s at ec97119f (beside the offline checks on the same two CPUs), then rebuilt in place at
3e539126 (incremental: 49 / 65 / 67 s; no check was running), worktree clean. Warnings: the
  same 206 as build/m10c, all upstream deprecations (205 `std::iterator` in common/hashlib.h, 1 `Py_SetProgramName`
  in common/pybindings.cc); **0 in any file the patches touch**. Installed as new **tc/m11, tc/m11c, tc/m11t**
  (tc/m10's layout: symlinks to the installed toolchain; our binary and export.sh are files).

| toolchain | sha256 of nextpnr-xilinx |
|---|---|
| tc/m11 (flow) | `3063c85359a5dc7d404d754ef3626a9d5b0a379608f014aac64b29d0507773dc` |
| tc/m11c (compat) | `edcbdc713abc4a3a0fbca675e5f9c16e20a9cebfaaadd63d85479e37b4c4cbac` |
| tc/m11t (compat + test hooks) | `75134eb09599d33d107f386a794c15496d4cfafcd3d08b0367cf4d96d4b45044` |

(At ec97119f they were e57c141f / 6e33218d / 971f32bd; those binaries are gone, replaced in the same folders.)

- `TC=<dir> cells/verify/toolchain.sh` (BD_TOOLCHAIN_LOG in runs/m11), from claude/npnr's tree (repo/) and from
  research's c2d4f478bc3 tree (runs/v341b/res): rc 0, **10 / 10 ok** on each of the three (6 runs,
  `runs/m11/toolchain_*`; the same at ec97119f, `runs/m11/first/`).
- Strings (`scratch/m11/literals_m11.sh`, `runs/m11/literals.txt`): 13 literals; Y = present.

| binary | v34b's 7 | m10's sign-off two | m10's residue line | carrydi "CARRY4 DI arcs incomplete: %zu cell(s) with no IOPATH to put them after" | P4 "X signoff twin: %d arc read(s) with no MIN value" | m11 "npnr-m10 is the build for c100d8aad5" |
|---|---|---|---|---|---|---|
| tc/m11, tc/m11c, tc/m11t | 7 / 7 | Y Y | Y | Y | Y | Y |
| tc/m10, tc/m10c, tc/m10t | 7 / 7 | Y Y | Y | - | - | - |
| tc/v341b, tc/v341bc | 2 / 7 (race, verdict) | Y Y | - | Y | Y | - |
| tc/a21, installed (6460a077) | 0 / 7 | - - | - | - | - | - |

  The v341b literal for the farm: **carrydi's FAIL line** (in m11, absent in tc/m10 and tc/a21); m11's own refusal
  line also tells m11 from v341b. Hook names in the flow / compat strings: only m10's four dead strings (`RULEC_TRACE
  verify %d:%s`, `nojson`, `so_dip_plant`, `so_c_plant`). **NEXTPNR_SIZER_INPROC and NEXTPNR_SIZER_XRAY are in no m11
  binary** (tc/v341b has both: its m9 knobs); tc/m11t holds the test hooks (the same 22 names as tc/m10t).
- The farm's source path (`scratch/m11/srcchk_m11.sh`): upstream bfdeaf7c + the repo's nextpnr patches in np_build's
  order + the m11 patch = `git archive npnr-m11`: diff -r rc 0, 1077 files, **0 lines**.

## 4. Checks

All on the desktop, my processes pinned to CPUs 6-7 under `nice -n 10` (the desktop's load was 1.3-4 throughout),
flow lanes one at a time under `flock scratch/arm.lock`. P# = the prediction in PREDICT.txt (scored in section 5).

**Two passes.** Every check first ran on the merge commit ec97119f (`runs/m11/first/`: logs, pruned lanes). After 2.4's
fix I rebuilt and ran them all again on the final head **3e539126** (`scratch/m11/run2.sh`: drivers, post_build.sh,
c2d4.sh, lanes_m11.sh tm hn ab dv d e prune, after.sh; `runs/m11/run2.log`). The numbers below are the second pass's;
where the first pass differs, it says so. The offline tests (4.7) ran once, on ec97119f's drivers, which 3e539126 does
not change (only xray_rc_cli links xray_rc_core).

### 4.1 At research c2d4f478bc3 (runs/v341b/res, references runs/v341b/ref): `scratch/m11/c2d4.sh`, `runs/m11/c2d4.log`
- **Check 1, xray SDF** (`chk1.sh`: npnr-m11's xray_rc_cli vs xray_delay.py at c2d4f478bc3): **10 / 10 routes** (tm r1-4,
  prime r1-6): SDF byte-equal, arcs.tsv equal (by the md5 v341b recorded in ref/ID/source.txt: the files were
  deleted after v341b's check 1), xray.log stats and summary line equal; CARRY4 DI lines tm 306, prime 2508 per route,
  equal as sets; carry4_di_cells_unmatched_in_sdf 0 (`runs/m11/chk1.txt`; again by hand after the rebuild,
  `chk1_final.txt`). = v341b's chk1. And 2.4's other model: `--model before-v341b` = c100d8aad5's xray_delay.py, 10 / 10
  (`chk_legacy.txt`).
- **Check 2, rows** (`cmp341.sh`: rulec_size --signoff, compat, both corners, against the Python's dumped audit runs;
  `round341.sh`: rulec_round_compat, the whole round, research hash check on), **12 / 12 rounds** (tm 4, prime 6,
  countloop 2): every run matched, 0 DIFFER lines, RESULT SAME at both corners on each; verdict.tsv, sizes,
  negative_sized, merged sizes, dip gate SAME; the in-net split's candidate list the only difference from the Python
  (tm 30 vs 25, ...), as v341b. Each `cmp_*.txt` / `round_*.txt` equals v341b's with timings masked (tm_r1's cmp file
  differs in text only because v341b's was written before its script's sed fix; the signoff.txt files are equal; in the
  second pass the four tm round files differ from v341b's in 4 lines each, the padding of a stage time that fell below
  10 s).
- **The in-process compat round's status:** tm **short 5 / 18 / 15 / 15**, prime **60 / 8 / 7 / 6 / 23 / 5**, countloop
  **38 / 31**, each = the Python's and v341b's; final negative_sized with the R! row SAME bytes on all 12.
- **Every output file against v341b's trees** (`cmp_tree.py`, `classify_trees.py`; `runs/m11/trees_classified.txt`):
  cx 2902 common files, 2803 byte-equal, 51 differ: 27 only in the corner label (v341b's prime / countloop compat runs
  predate its 0951e291: b1_c1_i0.20 vs b1_c0_i0) and 24 only in timings; rnd 648 common, 545 equal, 103 differ: 21 label,
  82 timings (8 of them the padding of a stage time; first pass 543 / 105, 84 timings). **No other difference**
  (`runs/m11/trees_classified_cx.txt`, `_rnd.txt`). So the compat build is exact: m11 = v341b on every compat output.
- **The flow round on the other 10** (`after.sh`, `runs/m11/after.log`): tm_r2-4, pr_r1-6, cl_r4: status, both
  corners' verdict.tsv and negative_sized **= the compat round's on all 10**; rule-own residue decisions: **pr_r1 1**
  (`check(): replayed pair (b) - minimum -1.36e-12 ps`, ucond_br13 -> ucontrol_merge5's arbiter: so_pair_min again),
  the other 9 0. So 2 decisions in 12 flow rounds, both a replayed pair 2^-40-ish ps below the minimum so far.
- **The flow round** (rulec_round, tm_r1 / cl_r1): status short 5 / short 38 = compat; tm_r1 rows, verdict.tsv, merged
  sizes, chains equal to the compat round's; cl_r1 one line's split differs (ulink_n44__0 UACK / SDELAY 1 / 2 vs 2 / 1,
  the same as m10's flow vs compat at c100d8aad5: the canonical vs CPython order). Rule-own residue: **tm_r1 1
  decision** (`check(): replayed pair (b) - minimum -9.09e-13 ps` at ustore2's join -> umem_controller1, the same one m10
  met at c100d8aad5), cl_r1 0.

### 4.2 test_memory_10 s2 lane at c2d4f478bc3, tc/m11c, no environment (`lanes_m11.sh tm`)
- 4 rounds in-process ok (35.7 s in all; first pass 53.8 s under more load), **0 fell back**; short 5 / 1 / 6 / clean 0 (=
  tm_cxx2 and tm_py); **final sdf dbe85ae6, fasm 5c5ebe43** (= v341b's lanes); routed.untrimmed 0a0b49f6 (its creator
  line names 0.9.2-245-g3e539126; first pass bf745d67, at ec97119f), and **abca1247 with tm_cxx2's creator line
  put back** (= tm_cxx2); the same for routed.json. The .bit differs from tm_cxx2's (2083941 vs 2083943 bytes): its
  header holds the frames file's absolute path (runs/m11/tm_m11c/... vs runs/v341b/tm_cxx2/..., 2 characters
  shorter) and the build date and time (xc7frames2bit's c / d fields), so every lane's .bit differs; the fasm is equal.
- cmp_round.py against tm_cxx2 and against tm_py: chains, status, sizes.vh, sizer.log, ca/rule/sizes.vh,
  negative_sized, race / racek / race_pad, specs, race_lines, summary **all equal**; its 8 "differences" are the
  routed.json / arcs.tsv the pruned lanes no longer hold. ca/rule, rule_slow, rule_fast sizes.vh = tm_py's and
  tm_cxx2's as whole files on all 4 rounds (12 / 12). Every file of the sizer tree (`cmp_lanetree.py`,
  `runs/m11/tm_tree_vs_cxx2.txt`): 206 common, 119 byte-equal, 64 equal but the lane's path, 23 equal but timings
  (18 by the script's mask; 5 more by hand: summary.txt's seconds and the 4 inproc.txt, whose stage times changed
  width); 32 only in m11 (the JSON / arcs.tsv tm_cxx2 pruned). By outputs.md5 after pruning (`after.sh`,
  `runs/m11/tm_vs_cxx2_md5.txt`): **32 files same, 7 differ**: the .bit (its header, above), the final routed and
  routed.untrimmed JSON (the creator line; equal with tm_cxx2's put back, above) and the 4 rounds' routed.json (built
  by 0951e291 vs 3e539126: the same creator line; they were pruned before a masked comparison, but the e step's lane,
  4.6, built by tc/m11t, has the same 4 md5s as tm_m11c). Every round's arcs.tsv and the final sdf / fasm: same.
  Residue lines: 0.

### 4.3 horner x8 s2 lane at c2d4f478bc3, tc/m11 (flow), no environment (`lanes_m11.sh hn`)
- **5 rounds in-process ok (244.2 s in all; first pass 243.2 s), 0 fell back**; short 60 / 17 / 22 / 2 / clean 0; final
  sdf 2b433cc1, fasm d8fe3629 (both passes): the same rounds and route as m10's hn_m10 at c100d8aad5 (carrydi changes
  no row on this kernel).
- **Round times**: in-process totals **56.2 / 45.8 / 47.2 / 47.2 / 47.2 s** (the lane's per-round seconds 60.8 / 49.6 /
  50.9 / 50.5 / 50.6), rule stage **55.8 / 45.3 / 45.0 / 44.9 / 44.8 s**, load 1.5-1.9 (first pass: in-process 55.9 / 46.2 / 46.7 / 46.9 / 47.1 s, rule 55.4 / 45.7 / 44.5 / 44.4 /
  44.8 s at load 1.3-3.2); m10 at c100d8aad5: rule 65.1 / 51.4 / 50.9 / 51.5 / 50.1 s under load 6.5-9.6; m9 in-process
  57.1 / 46.2 / 46.0 / 47.2 / 47.7 s. Lane 536 s wall, 764 s user, max RSS 6.5 GB (`runs/m11/hn_rounds.txt`).
- **A/B under one load** (`ab_time.sh`: standalone rulec_size --signoff, flow semantics, cl_r1 at c2d4f478bc3,
  alternated, wall s): slow v341b 11.90 / 12.44, m11 11.93 / 12.21; fast v341b 12.00 / 12.03, m11 12.00 / 12.09 (first
  pass: slow 12.66 / 11.97 vs 12.22 / 11.97, fast 12.08 / 11.82 vs 12.06 / 11.66): **equal within 4 %**; outputs equal
  but report.txt's corner-SDF path and timing.txt. m10's residue code costs nothing measurable here either.
- Residue: **0** Sizer comparisons and **0** rule-own decisions in the 5 rounds (pnr.log, report.txt).

### 4.4 test_divui s1 (the v341b fixture's v20 spec), tc/m11 (`lanes_m11.sh dv`)
- **Every round refuses and falls back, loudly:** 3 x `IN-PROCESS ROUND FAILED (not supported: ack-cut site
  bridge_i.udut.udivui0.uhold$LUT5: research c2d4f478bc3 (v34.1b)'s ACK CUT (divack4, formal A119) is not ported) ...
  FALLING BACK to the step command`; "in-process rounds: 0 ok, 3 fell back"; lane rc 0.
- Rounds short 2 / short 2 / clean 0 = the fixture's; **final sdf 950e98e5, fasm 8c25f20d, frames 48c0e628 = the
  fixture's** (both passes); routed.untrimmed JSON equal with the creator line masked (e7252c8c both); cmp_round.py against the fixture's
  sizer tree: **VERDICT SAME (0 differences)**. runs/v341b/divui only read.

### 4.5 m10's hold-fix checks: mul_example s2, task 152, tc/m11 (`lanes_m11.sh d`; staging `scratch/v34b/stage_m152.sh`)
Staged once (first pass, `stage_m152.out`): runs/holddyn/rtree = a repo worktree at research ec1908c88c with dynsta's
patches, manifest OK after replacing 2 path-only hashes (est.txt, export.log), as m10 did.
- **First pass (ec97119f): the defect.** Hold fix on: "before: 2135 hold checks timed, **625 < 0, worst exact slack -inf
  ps**", every new failure at a Dynamatic DSP48E1 pin with capture clock inf; still in round 1 after 23 minutes, stopped
  by me (pid and lane mine). Cause and fix: 2.4. The "off" run and the e step had not started; the lanes were stopped.
- **Second pass (3e539126), hold fix on** (`NEXTPNR_HOLD_FIX=1`, `NEXTPNR_HOLD_REPORT`): before **13 < 0, worst -186.0 ps**
  at mem_a_1/DIADI8; round 1 detours all 13 (a_dw[24] -> mem_a_1/DIADI8 FAST_MIN 201 -> 399 ps, ...); after round 1
  **0 < 0, worst 0.0 ps**. dynsta: **hold=PASS hold_exact_ps=0.0**, hold_nfail_exact 0 (crpr 45), **fasm 4c9d7a44fa27**,
  npsdf 109ddf327078, 81 s. = m10's.
- **No environment** (`d_off_env.txt`: no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable): hold=FAIL -186.0 ps, 13 fail,
  **fasm e71f3953af2f, npsdf cae4c5558502** = tc/a21's and m10's.
- Against m10's records (`runs/m10/d_keep/`): hold_fix.txt equal on both runs (timings and run names masked); result.txt
  differs only in `nextpnr=` (39739e7a -> 3063c853). Kept: `runs/m11/d_keep/`.

### 4.6 The test build's faults: tc/m11t, test_memory_10 s2, `XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson` (`lanes_m11.sh e`)
- "TEST BUILD (NPNR_TEST_HOOKS): test hooks read from the environment". **Round 1**: "xray in-process: 1 routing
  element(s) did not resolve against prjxray-db ... nothing is written in-process and the step runs it", then
  "IN-PROCESS ROUND FAILED (not supported: no in-process xray SDF for this round ...) FALLING BACK". **Round 3**: "routed
  JSON .../r3/routed.json.absent-for-test missing ... FALLING BACK". Rounds 2 and 4 in-process: "2 ok (18.3 s in all), 2
  fell back"; the fallen-back rounds took 239 / 234 s through Python.
- Rounds short 5 / 1 / 6 / clean 0; **final sdf dbe85ae6, routed.untrimmed 0a0b49f6, fasm 5c5ebe43 = tm_m11c's**;
  cmp_round.py against tm_m11c's sizer tree: **VERDICT SAME (0 differences)**. Residue lines 0. Run on 3e539126 only (the
  first pass was stopped before it).

### 4.7 m10's offline tests (`scratch/m11/tests_m11.sh`: m10's tests_m10.sh with npnr-m11's drivers)
- **fix2's unit tests:** stepcmd 35 PASS, identical to fix2's and m10's. jstate 21 PASS, 0 FAIL, but **12 lines differ**
  from m10's: the rv_t0-2 cases' input is gone -- `runs/fix2/in/rv_t*/routed.json` link to
  `runs/m5/cl_fk/.../r4/routed.json`, and runs/m5 was deleted after m10's run (so arb_fork "raised: no routed netlist with
  a top module" there, and those cases still PASS on the reuse check). The tm_r4 cases (noinject, arb_raise, j_unres,
  j_neg) are identical. So the unit tests ran fully only on tm_r4.
- **negctl** (M5b's, band tree pinband1a at c100d8aad5, NOREV): with the C++ races and with
  `NEXTPNR_SIZER_INPROC_RACE=script` **identical to m10's** (9 rule faults caught; the 3 race-script faults have no target
  since =script is gone, as m10).
- **review:** 5 / 6 PASS; **ackcut now refuses** ("rc 3 UNSUPPORTED: ack-cut site bridge_i.udut.uload0.uhold$LUT5:
  research c2d4f478bc3 (v34.1b)'s ACK CUT (divack4, formal A119) is not ported") where review_m5d.sh, written for v34
  (no ACK CUT), wants rc 0. That is the divack4 refusal the brief keeps (run_band refuses as run_so does); the case's
  expectation is M5d's and now wrong for m11 (M5b's original one, rc 3, holds again). Every other line = m10's.

## 5. The predictions, scored (PREDICT.txt, written before any check result)

| # | p | statement (short) | outcome |
|---|---|---|---|
| P0a | 85 | the three builds compile with no further source fix | **hit** (the later fix, 2.4, is semantic, not a compile fix) |
| P0b | 75 | 0 warnings in each | **miss as written**: 206 each, all upstream deprecations (= build/m10c); 0 in patched files |
| P0c | 90 | toolchain.sh 10 / 10 on all three | hit (both passes) |
| P0d | 95 | the fingerprint literals; v341b's absent in tc/m10, tc/a21 | hit |
| P0e | 85 | no hook name read by flow / compat (only m10's dead strings) | hit |
| P0f | 85 | farm source path = git archive npnr-m11, 0 lines | hit (both heads) |
| P1a | 85 | check 1: 10 / 10 byte-equal | hit |
| P1b | 85 | check 2: every cmp line = v341b's but timings | hit (tm_r1's file differs only by v341b's pre-fix sed) |
| P1c | 85 | compat round files = v341b's but timings; statuses | hit (second pass: tm files differ by a time's padding) |
| P1d | 60 | flow round rows and status = compat; residue 0-2 per round | **partly**: statuses and residue (1 / 0) hit; cl_r1 one UACK / SDELAY split differs from compat (as m10's) |
| P2a | 85 | tm: 4 ok, 0 fell back, 5 / 1 / 6 / 0 | hit |
| P2b | 80 | final sdf dbe85ae6, fasm 5c5ebe43 | hit |
| P2c | 75 | every round file = tm_cxx2's but the creator line | hit (the .bit differs by its header's path and date: not a round file) |
| P3a | 75 | horner: every round ok, 0 fell back | hit (5 / 5) |
| P3b | 65 | round totals 45-70 s | hit (56.2 / 45.8 / 47.2 / 47.2 / 47.2) |
| P3c | 60 / 55 | 0 Sizer residue / 0 rule-own residue | hit / hit |
| P4a | 95 | divui: every round refuses on uhold$LUT5, falls back | hit (3 / 3) |
| P4b | 75 | divui rounds and route = the fixture's | hit (sdf, fasm, frames, JSON) |
| P5a | 85 | hold fix: PASS 0.0, 13 -> 0, fasm 4c9d7a44fa27 | **miss on ec97119f** (625 at -inf: the defect, 2.4); hit on 3e539126 |
| P5b | 85 | no env: fasm e71f3953af2f, npsdf cae4c5558502 | hit (3e539126; not run on ec97119f) |
| P5c | 85 | test-build faults: rounds 1, 3 fall back; route = tm_m11c's | hit (3e539126) |
| P5d | 90 | jstate 21 / stepcmd 35 PASS, identical to fix2's | **miss**: both PASS, but jstate's rv_t cases lost their input (runs/m5 deleted) |
| P5e | 80 / 80 | negctl = m10's; review 6 / 6 | hit / **miss** (5 / 6: ackcut now refuses, as the brief wants) |

Misses: P0b (I wrote 0 warnings where I meant 0 in our files), P5a on the merge commit (the one that mattered: I did
not foresee that hold_fix shares xray_rc_core with the sizer and models an older research revision), P5d (an input
deleted by retention, not a code change), P5e review (the test's expectation, not the code). P1d partly.

## 6. Open items
1. **hold_fix follows research's hold check at ec1908c88c, not c2d4f478bc3's** (2.4). At c2d4f478bc3 research's
   dynsta runs v34.1b's xray_delay.py (DI arcs, READ_FIRST) on the sanitized netlist and adds the "dynsta clock band";
   hold_fix has neither. m11 keeps m10's hold_fix exactly; porting the newer check is a separate step
   (`xray_rc::Options::v341b` true in hold_fix is its first line, then dynsta's clock band).
2. **divack4 is not ported** (the brief): any design with a `<unit>.uhold$LUT5` cell (the divider kernels) is refused
   by the in-process round, and every round falls back to research's Python step (4.4). Correct but slow (divui's
   rounds 53-88 s each through Python).
3. **review_m5d.sh's ackcut case** expects rc 0 (M5d, written for v34 without ACK CUT); m11's rc 3 refusal is the
   intended behaviour. The test's expectation should move back to M5b's rc 3 for m11 and later builds.
4. **jstate's rv_t0-2 cases have no input**: `runs/fix2/in/rv_t*/routed.json` link into runs/m5, which retention
   deleted. They still PASS on the reuse check, but the arb_fork leg reads no netlist. Point them at a kept route
   (e.g. a pruned lane's KEEP copy) to run them fully again.
5. **P1's S-cut row** (a cone cut at the 20000-pin cap) is not exercised: no route here reaches the cap (as v341b).
6. **No literal fingerprints 3e539126 against ec97119f** in the binary: the farm request's checks (the patch sha256
   and the literals) tell them apart only by the patch sha. A hold_fix log line naming its xray model would add one;
   it needs a rebuild and a rerun of 4.5, not done.
7. **The .bit is not comparable across lanes** (its header holds the frames file's absolute path and the date and
   time); compare frames or fasm, as outputs.md5 comparisons here do.

## 7. What is left, and where
- **Not committed** (the caller commits): `repo/npnr/patches/m11/npnr-async-timing.patch` (sha256 above), this README,
  the scripts in `scratch/m11/` (PREDICT.txt, build_m11.sh, builds.sh, post_build.sh, literals_m11.sh,
  srcchk_m11.sh, chk1.sh, chk_legacy.sh, cmp341.sh, round341.sh, c2d4.sh, cmp_tree.py, classify_trees.py,
  cmp_lanetree.py, lane_m11.sh, lanes_m11.sh, ab_time.sh, tests_m11.sh, after.sh, run2.sh) and the farm draft
  `scratch/m11/np_build_m11.sh` (NOT filed).
- nextpnr branch **npnr-m11** (3e539126) in the worktree `runs/m11/npnr`; never pushed (the hook refuses).
- Toolchains tc/m11, tc/m11c, tc/m11t; builds build/m11, build/m11c, build/m11t (incremental-ready).
- Bulk: `runs/m11/` (753 MB at the end, 639 MB of it the npnr worktree; runs/ 16 GB; lanes pruned with prune_lane.sh, outputs.md5 in each), runs/holddyn/ is
  gone (its rtree worktree removed with `git worktree remove --force`, the folder deleted; results kept in
  `runs/m11/d_keep/`, home paths replaced). Deleted after recording: runs/m11's cx, rnd, ab, x1, xl, ut, review,
  negctl_*, pinband1a, srcchk. build/m11* are 677 MB each.
