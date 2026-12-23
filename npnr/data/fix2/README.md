# fix2: three C++-only fixes from review2 (its findings 5 and 6, and the runtime test hooks)

The review of the C++ sizing round (`repo/npnr/data/review2/REVIEW.md`) found six things. Four are shared with
research's Python and wait for research. These three are C++ only:
- finding 5: rule J's state;
- finding 6: check_step_command;
- the note "Not findings": the runtime test hooks of the flow build.

Each fix has a test that fails on M5b (fa4b9d09) and passes on fix2. The equality check finds every output of M5b's
rulec drivers unchanged, byte for byte, with the hooks on and off.

## The branch, the builds, the patch

**The branch** is `npnr-fix2`, local only (never pushed). It is made from `npnr-m5b` (fa4b9d09) in the worktree
`runs/fix2/npnr`, with one commit per fix:
- `9aba0ad6` fix 1, rule J's state (finding 5);
- `ca1067f3` fix 2, the step-command check (finding 6);
- `5b43ff53` fix 3, test hooks compile-time only.

**The patch** is `repo/npnr/patches/fix2/npnr-async-timing.patch` (`git diff e79c6b16 npnr-fix2`, 21761 lines,
sha256 `e5f50f729dc2fc5bd937604448aa3b9d0b6eb6852e73a08847c16c7377fdc7e2`). It is untracked, and the scrub grep
on it is empty.

**Builds** (all `nice -n 10`, at most 2 cores):
- **nextpnr build/fix2**, the flow build: hooks off, the default (`scratch/fix2/build_fix2.sh fix2`, build_m5b.sh's cmake
  line, J=1). nextpnr sha256 `c753251e01431afd4ce3732d00322303927731f8e1c959d40fdbe8fee1985be3`.
- **nextpnr build/fix2t**: `-DNPNR_TEST_HOOKS=ON`. nextpnr sha256
  `f8cca0db2a99120fc9887b4dac6f95e64ca8fbb77711a8ac2d4a226b79beaeb5`.
  - build/fix2 was built from de93efb4 and build/fix2t from 5b43ff53. The two trees differ in one line of text in
    `rulec_unit_test.cc`, which nextpnr does not compile. (The three commits were re-made with cherry-pick to correct
    a note that the unit test prints; the code is unchanged.)
  - No tc/ was installed: no test needed a full nextpnr run.
- **No build/fix2c.** The compat build differs from the flow build only in rulec_round.cc's `RULEC_PY_COMPAT`. The
  standalone `rulec_round_compat` compiles that file the same way: hooks off in the no-hooks copy below, hooks on in
  the Makefile's.
- **The rulec drivers:**
  - **after** (`runs/fix2/npnr/xilinx/rulec`, the Makefile, hooks on): rulec_size, rulec_round, rulec_round_compat,
    rulec_round_test, rulec_size_test, rulec_unit_test. These are clean rebuilds, with no warnings.
  - **no-hooks** (`runs/fix2/nohooks_src`, `git archive npnr-fix2`, built with
    `make CXXFLAGS="-O2 -g -std=c++17 -Wall -Wextra -ffp-contract=off"`, so no `-DNPNR_TEST_HOOKS`): what nextpnr's
    flow and compat builds compile of the library.
  - **before** (`runs/fix2/base_src`, `git archive fa4b9d09`): M5b's drivers. The unit test driver is compiled
    against M5b's library objects.

## Fix 1: rule J's state (review2 finding 5; rulec_rules.cc, rulec_ctx.h)

**The finding.**
- `run_tighten`'s branch "no SDF path given" left `j_raised` false, so arb_fork exited 0 and gave no X row.
- The reuse branch (`sh->ready`) restored only `j_rows` / `j_summary`.

**The fix.**
- The no-SDF branch sets `j_raised` (`j_last` "arb_fork did not run: no SDF path given"): arb_fork exits 2, which is
  an X row.
- `Shared` keeps `j_raised`, `j_bad`, `j_gaps`, `j_unres` and `j_last` beside `j_rows`. The first run stores them and
  the reuse branch restores them.

**The test.** `rulec_unit_test jstate --sdf CORNER --json ROUTED` runs two cases. It is built by the Makefile on the
library with the hooks, so `RULEC_INJECT` adds arb_fork's faults.
- **j_nosdf:** a triaged run given no SDF path must have arb_fork exit 2, a last line, and the X row "X arb_fork exit 2".
- **j_reuse:** an untriaged run fills `Shared`, then a triaged run reuses it. That run's exit codes, last lines, gaps,
  S status and rows must equal those of a fresh triaged run.

The inputs are corner SDFs at band 0.20 (m36), made from M5b's kept xray SDFs by `rulec_round --corner`, with their
routed JSON (`runs/fix2/in`):
- tm_r4: test_memory_10, clean;
- rv_t0, rv_t1, rv_t2: review2's inputs on countloop (M5b's `in/rv_t*`, its round 4 route with changed xray SDFs).
  - rv_t0 is the base: the route's own xray SDF, no J state;
  - rv_t1 has J rows below 0 (arb_fork exit 1);
  - rv_t2 has an arbiter whose J client is not resolved (exit 2 and a J-unresolved gate).

Results (`runs/fix2/ut/final2_jstate.txt`, both drivers built from the final source; `ut/jstate.txt` and
`ut/final_jstate.txt`, built before the note text changed, gave the same results):

| input | fresh triaged run (arb_fork exit; triage gates) | before: j_nosdf | before: j_reuse | after |
|---|---|---|---|---|
| tm_r4 | 0; none | FAIL: exit 0, no X | FAIL: last line lost | both PASS |
| tm_r4, RULEC_INJECT=arb_raise | 2; X arb_fork exit 2 | PASS (the injection raises first) | FAIL: exit 0, no X row | both PASS |
| tm_r4, j_unres | 1; G J-unresolved ...injected_merge.uarb1 | FAIL: exit 1 | FAIL: exit 0, the gate lost | both PASS |
| tm_r4, j_neg | 1; none (the J row gates as a row) | FAIL: exit 1 | FAIL: exit 0 | both PASS |
| rv_t0 | 0; none | FAIL: exit 0 | FAIL: last line lost | both PASS |
| rv_t1 | 1; none (its J rows below 0 gate as rows) | FAIL: exit 0 | FAIL: exit 0 | both PASS |
| rv_t2 | 2; X arb_fork exit 2, G J-unresolved ...ucontrol_merge6.uarb2 | FAIL: exit 0 | FAIL: exit 0, X and gate lost | both PASS |

- **Before:** 13 of 14 cases fail.
  - The only pass is j_nosdf under arb_raise, where the injected raise sets `j_raised` before the no-SDF branch.
  - Rows are equal in every case: the reuse branch always copied the J rows. What was lost is the exit state and the
    J-unresolved gates.
- **After:** 14 of 14 pass.
  - j_nosdf on rv_t2 gives "X arb_fork exit 2" only: rule J did not run, so there is no J-unresolved gate. (Under
    RULEC_INJECT=j_unres the injected gate is still there.)
- **In the flow** neither branch is reached, so no flow output changes:
  - the round always passes the SDF path;
  - each Engine's base run is its first run, and that run is the triaged one.
  - The equality check below confirms this.

## Fix 2: check_step_command (review2 finding 6; line_size.cc, new rulec/rulec_stepcmd.h)

**The finding.** The check accepted three kinds of command whose step would fail or behave differently:
- `sh` / `/bin/sh` as the interpreter;
- a symlink to $SZ_R's size_step.sh from another folder, which would run that folder's size_io.py;
- a bare word, which realpath resolves against the working folder while the shell searches PATH.

**The fix.** `check_step_command` asks `rulec::step_command_refusal(cmd, $SZ_R)`, a header-only function, so the unit
test can call it. nextpnr runs the command as `system("<cmd> '<dir>' <round> > ... 2>&1")`, that is `/bin/sh -c` in
nextpnr's working folder with its PATH. The command is accepted only if all of these hold:
- **Words.** It has one word, or one word after bash: `bash` found on PATH, `/bin/bash` or `/usr/bin/bash`, executable,
  with a realpath named bash.
  - Only blanks (space, tab) separate words.
  - A word may contain only `[A-Za-z0-9]` and `/._-+,:@%`. That refuses quotes, `$`, globs, `;`, `=`, `~`, newlines and
    other characters the shell would interpret.
- **Resolution, as the shell resolves the word:**
  - a word with a slash: against the working folder;
  - a bare word run directly: by a PATH search, where an empty entry is the working folder (PATH unset: refused);
  - a bare word after bash: in the working folder only. Bash would search PATH next, but `$0` stays bare, so
    size_step.sh's `H=$(cd "$(dirname "$0")" && pwd)` would be the working folder.
- **The file:**
  - it is a regular file, executable when it is run directly;
  - its realpath is the realpath of `$SZ_R/research/tools/inplace/size_step.sh`;
  - `dirname` of the path as run is, by realpath, `$SZ_R/research/tools/inplace`. This is the folder H the step
    reads size_io.py from;
  - the path has no `..` component. bash's `cd` reads `..` textually and the kernel physically.

A refusal sends the round to the command as given (fail safe). The refusal text names the reason, after the old
prefix "NEXTPNR_SIZER '...' is not $SZ_R's research/tools/inplace/size_step.sh (...)".

**The test.** `rulec_unit_test stepcmd --dir NEW_DIR` builds a fake $SZ_R tree under NEW_DIR: links, PATH folders, a
checkout whose script is not executable, a wrapper, and `lnk` (a link to `tools/sub`). It runs 34 cases: 12 forms that
must be accepted and 22 that must be refused.

- **The "before" side** builds the same driver against fa4b9d09's check, its body moved verbatim into the test's
  header (`runs/fix2/base_src/xilinx/rulec/rulec_stepcmd.h`).
- **Results** (`runs/fix2/ut/final2_stepcmd.txt`, as above): **before, 11 of 34 FAIL; after, 34 of 34 PASS.**
  fa4b9d09's check:
  - **accepts** `sh S` and `/bin/sh S`;
  - **accepts** a link from another folder, run directly and by bash;
  - **accepts** a bare `size_step.sh` (with the working folder $SZ_R's inplace) that PATH resolves to another folder,
    to nothing, or with PATH unset;
  - **accepts** `bash\nS`, a newline-split command, which the shell runs as two commands;
  - **accepts** `lnk/../inplace/size_step.sh`;
  - **accepts** a non-executable script run directly;
  - **refuses** a bare word that PATH resolves to $SZ_R's own folder. That is a false refusal, safe, but not what the
    shell does.
- **Refused by both:** dash, a wrapper script (M5b's tm_cmdR1 case), quotes, a glob, `;`, extra words, `bash -x`, an
  empty command, `bash` alone, and another $SZ_R.

**The model checked against the real shell.** `scratch/fix2/shell_model.sh NEW_DIR` runs each disputed form through
`/bin/sh -c` with a fake size_step.sh that prints `$0`, its H, and whether bash arrays work
(`runs/fix2/ut/shell_model.txt`):
- `sh S` fails: `Syntax error: "(" unexpected`, on the arrays.
- A link from another folder, and a PATH word that resolves there, give H = that folder.
- A PATH word that resolves to a link of $SZ_R's folder gives H = the link, physically $SZ_R's folder (accepted).
- `bash size_step.sh` found through PATH gives `$0`=size_step.sh and H = the working folder.
- A bare word not on PATH gives "not found".
- `lnk/../inplace/size_step.sh` reaches $SZ_R's folder physically. Once a folder `inplace` exists beside `lnk`, it
  gives H = that textual folder instead.

## Fix 3: test hooks compile-time only (NPNR_TEST_HOOKS, as npnr-v34)

**cmake.** `family.cmake` gets `option(NPNR_TEST_HOOKS ... OFF)`, which defines `NPNR_TEST_HOOKS` on the family
targets, as in v34. Without it none of the following is compiled:

| file | test hooks compiled out of the flow build |
|---|---|
| line_size.cc | NEXTPNR_SIZER_XRAY_CHECK / _KEEP / _NEGCTL, with the NEGCTL planting block in SizerXray::write. NEXTPNR_SIZER_INPROC_KEEP / _ANYREV / _THREADS / _FAIL / _NEGCTL, with the forced-failure and planted-error blocks in SizerInproc::run (dead in the flow build: fail_round = neg_round = 0) |
| xray_rc.cc | XRAY_RC_NEGCTL=noconn (v34b's text). M1's development entry xray_rc_test_hook (NEXTPNR_XRAY_SDF, _ARCS, _RAW, _CHECK, _SELECT) |
| xray_rc.h, main.cc | the entry's declaration and its call (v34's text) |
| xray_rc_core.cc | XRAY_RC_NEGCTL=unresolved / pip / fanout (v34b's text) |
| rulec_size.cc | RULEC_TRACE and RULEC_SENS_LIMIT through `test_env` (v34's text) |
| rulec_round.cc | the round's refusal of RULEC_SENS_LIMIT (v34b's text) |

- **Flow knobs that stay:** NEXTPNR_SIZER, NEXTPNR_SIZER_DIR, NEXTPNR_SIZER_INPROC, NEXTPNR_SIZER_XRAY, NEXTPNR_SIZER_SDF,
  NEXTPNR_SIZE_SET and NEXTPNR_XRAY_STAMP. v34 keeps NEXTPNR_SIZE_SET unguarded too.
- **The rulec Makefile** adds `CXXFLAGS += -DNPNR_TEST_HOOKS` (v34's line), so the standalone drivers keep their hooks.
  `RULEC_INJECT` stays under `-DRULEC_TEST_HOOKS` (the `.test.o` objects only).

**The check** (`scratch/fix2/strings_check.sh`: `strings -a`, whole words). It looks for 17 test-hook names and 9 flow
names: the 7 knobs above, plus XRAY_NEGCTL_WRONG_PIP and CA_FAST_SELFCHECK, which the round refuses.

| binary | hook names (whole-word lines) | getenv names as standalone strings | flow names |
|---|---|---|---|
| tc/m5b (fa4b9d09 flow build, 235ee7bf...) | 16 of 17: every name but RULEC_INJECT | 16 | 9 of 9 |
| tc/m5bc (fa4b9d09 compat build) | 16 of 17 | -- | 9 of 9 |
| **build/fix2 (flow, hooks off)** | **1 of 17: `RULEC_TRACE verify %d:%s`** | **0** | 9 of 9 |
| build/fix2t (hooks on, f8cca0db...) | 16 of 17: every name but RULEC_INJECT, as M5b | 16 | 9 of 9 |

- **The check can fail:** M5b's builds hold 16 of the 17 names.
- **The flow build holds none as a string the environment is read with.**
  - The one hit is the format string of a dead `fprintf` in rulec_size.cc. It sits under `if (trace)`, where
    `trace = test_env("RULEC_TRACE") != nullptr`, and `test_env` returns nullptr without reading the environment.
    The compiler kept the format text in the verify lambda.
  - The standalone getenv argument "RULEC_TRACE" is gone (0 of the 16 standalone names remain).
  - This is v34's code, unchanged, so v34's flow build has the same leftover. rulec_size.cc is outside the
    brief's list (line_size.cc, xray_rc*.cc, rulec_round.cc). Every name read in those files is absent.
  - It would go with `constexpr bool trace = false` under `#ifndef NPNR_TEST_HOOKS`, at the price of a conflict
    with v34b on that line. I left it as v34 has it.

**Merging into v34b.** The guards use v34's text where the code is the same. A trial merge of npnr-fix2 into npnr-v34b
(5960a99c), done in a temporary worktree (now removed), gives 14 conflict regions in 5 files:

| file | regions |
|---|---|
| line_size.cc | 9 |
| rulec/Makefile | 2 |
| family.cmake | 1 |
| rulec_size.cc | 1 |
| xray_rc.cc | 1 |

- **None is a disagreement.** v34b changed the neighbouring lines: its header comment, the knobs it removed
  (NEXTPNR_SIZER_INPROC, NEXTPNR_SIZER_XRAY, NEXTPNR_SIZER_XRAY_NEGCTL), residue counting next to RULEC_TRACE, and `hook_options`
  inside the same `#ifdef`.
- **Every region resolves to v34b's side**, except the Makefile's `clean` line, which adds `rulec_unit_test`.
- **What fix2 then adds over v34b** (`runs/fix2/mergetry_resolved.diff`, 7 files, +513 -16) is fixes 1 and 2 and the
  unit test target:
  - rulec_ctx.h, rulec_rules.cc, rulec_stepcmd.h, rulec_unit_test.cc;
  - line_size.cc's include and check_step_command;
  - the Makefile and .gitignore lines.
- **Fix 3 adds nothing over v34b.** main.cc, xray_rc.h, xray_rc_core.cc and rulec_round.cc merge as identical
  changes, and its other hunks resolve to v34b's side.
- The merged tree was not compiled.

## The checks

**Equality** (`scratch/fix2/eq2_fix2.sh`). M5b's drivers (before) are compared with fix2's, hooks on and hooks off, on
M5b's kept inputs (`runs/m5b/in`). All files and links are compared byte for byte, except the drivers' wall-time
files. In the rounds' `ca_<band>.txt` and `inproc.txt`, decimal numbers (the timing lines) are masked and the rest is
compared exactly.
- **The comparison can fail.** In a copy of the outputs, a planted byte in verdict.tsv, a line added to status.txt, or
  a changed integer in ca_0.31.txt is each reported as DIFF. A comparison of no files is reported as DIFF too. (A
  first version of the script, `eq_fix2.sh`, followed links into moved folders and called its merges wrongly, and its
  output dir was relative. Its results are not used.)
- **The inputs** are every route in `runs/m5b/in` whose routed JSON can still be read: tm_r1, tm_r4, tm_r1_dead and
  rv_t0-t3. The rounds need arcs.tsv and a spec, which tm_r1_dead lacks.
- **Missing inputs.** tm_r3_sneg's routed JSON is a link into M5's lane `runs/m5/tm_p`, which the storage sweep
  pruned, so it could not run. Of the 16 references in `runs/m5b/ref`, only one still has a readable routed JSON.

| job | what ran | before vs fix2 (hooks on) | before vs fix2 (hooks off) |
|---|---|---|---|
| size tm_r1 | rulec_size: both bands, then merge (verdict NOT CLEAN, 2 sized rows below slack) | SAME, 16 files | SAME, 16 |
| size tm_r4 | rulec_size (CLEAN) | SAME, 16 | SAME, 16 |
| size tm_r1_dead | rulec_size (NOT CLEAN, 2 sized rows below slack) | SAME, 16 | SAME, 16 |
| size rv_t0 | rulec_size (CLEAN) | SAME, 16 | SAME, 16 |
| size rv_t1 | rulec_size (NOT CLEAN, 2 other gating rows) | SAME, 16 | SAME, 16 |
| size rv_t2 | rulec_size (NOT CLEAN, 2 other gating rows) | SAME, 16 | SAME, 16 |
| size rv_t3 | rulec_size (CLEAN) | SAME, 16 | SAME, 16 |
| round tm_r1 (round 1) | rulec_round_compat and rulec_round: rc 0, status "short 4" | SAME, 30 files and links, each driver | SAME, 30, each |
| round tm_r4 (round 4) | both drivers: rc 0, "clean 0" | SAME, 30, each | SAME, 30, each |
| round rv_t0 (round 4) | both drivers: rc 0, "clean 0" | SAME, 30, each | SAME, 30, each |
| round rv_t1 | both drivers: rc 0, "short 4" | SAME, 30, each | SAME, 30, each |
| round rv_t2 | both drivers: rc 0, "short 4" | SAME, 30, each | SAME, 30, each |
| round rv_t3 | both drivers: rc 0, "clean 0" | SAME, 30, each | SAME, 30, each |

All 38 comparisons are SAME (`runs/fix2/eq_final.txt`; the runs' own lines are in `eq_tm.txt`, `eq_rv.txt`,
`eq_rv2a.txt` and `eq_rv2b.txt`). The drivers' stdout and stderr files (skipped above) differ only in numbers, the
times they print.

- **rulec_size** ran in check 1's compat semantics: `--py-round`, CPython line and set orders, `--mode check
  --check-every 8`, both bands plus `--merge`. Each job has 16 files compared: per band lines.tsv, sizes.vh,
  negative_sized.tsv, report.txt, verify.txt, sens.tsv and verdict.tsv, and the merged negative_sized.tsv and sizes.vh.
- **The rounds** used the spec's environment (SZ_R = `runs/m5b/resR1`, races off, as negctl_m5b.sh's rule faults).
  Each round has 30 files and links: status.txt, chains.tsv, sizes.vh, sizer.log, inproc.txt, ca_<band>.txt, the
  ca/ tree (the per-band rule files, the merged rule, the seed1/pnr inputs), arcs.tsv and routed.json. Only three
  files differ, in timing lines only: ca_0.20.txt, ca_0.31.txt and inproc.txt.

**M5b's negative controls and review cases** were run with fix2's rulec_round_test (the hooks build of the round), as
M5b's final run did (`TEST_R=runs/m5b/in/tm_r4 TEST_ROUND=4`, research resR1):
- `negctl_m5b.sh` (`runs/fix2/negctl.txt`): the three controls are clean 0 and all 12 faults PASS, with the same rows
  and statuses as `runs/m5b/negctlF.txt`. The two files are identical except M5b's appended "negctl rc 0" line.
- `review_m5b.sh` (`runs/fix2/review.txt`, run as `bash review_m5b.sh`: the script is not executable): all 6 cases
  PASS (ok, wrongpip, selfcheck, linkdc, ackcut, noswitch), the same PASS lines as `runs/m5b/reviewF.txt`.

## Predictions (`PREDICT.txt`, written before any result) against the outcomes

- **P1 (j_nosdf fails before, passes after):** as predicted, except one case. Under arb_raise it passes before too:
  the injected raise sets the exit state first.
- **P2 (j_reuse):** as predicted on the cases with J state.
  - On tm_r4 and rv_t0, which have no J state, I said it "passes trivially". It FAILED before instead: the reused run
    lost arb_fork's last line. That line is read only for an X row, so the loss was harmless there, but the test
    compares it.
  - No other state differed: rows and S status were equal in every case.
- **P3 (stepcmd):** as predicted, plus two failures before that I had not listed: a script that is not executable,
  run directly, is accepted; and a bare word that PATH resolves to $SZ_R's own folder is refused (a false refusal).
- **P4 (strings):** M5b's builds hold the names. fix2's flow build holds none as a getenv string, but one format
  string, `RULEC_TRACE verify %d:%s`, is left in dead code. I had not predicted that. fix2t holds the 16 names, as
  M5b. Its log line "TEST BUILD (NPNR_TEST_HOOKS)" is absent from the flow build.
- **P5 (equality):** every job SAME, as predicted. A planted difference shows.
- **P6 (negctl / review):** negctl as predicted. Review as predicted: 6 of 6 PASS.

## On disk

- **scratch/fix2:**
  - PREDICT.txt and this README;
  - build_fix2.sh;
  - eq2_fix2.sh, and eq_fix2.sh (its first version, not used);
  - strings_check.sh;
  - shell_model.sh.
- **runs/fix2** (bulk output, not backed up: delete it when fix2 lands or is dropped):
  - `npnr`: the worktree of npnr-fix2;
  - `base_src`, `nohooks_src`: the before and no-hooks driver builds;
  - `in`: the unit tests' corner SDFs;
  - `ut`: the unit test outputs (final2_* is the record);
  - `eq` and the eq_*.txt files: the equality outputs;
  - `negctl`, `review` and their .txt files;
  - `mergetry.txt` and `mergetry_resolved.diff`: the trial merge into v34b;
  - the build and test logs.
- **Build dirs:**
  - build/fix2 (595 MB) and build/fix2t (596 MB) are both kept: space is not short (239 GB free). build/fix2t can go
    when no test needs the hooks build.
  - No build/fix2c and no tc/ toolchain were made.
- **Nothing of mine is running.**
