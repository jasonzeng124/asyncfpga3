# m15pre: npnr-m14 + npnr-polf merged, pre-built and checked at the combined test tree (helper, 12-25 00:41-~03:30 UTC)

The landing-day work for research's v34.1d, done ahead of it. Research's v34.1d rule part is expected about 12:00Z 12-25
(research/FOR-NPNR.md 12-24 21:32 on origin/claude/research). It carries the find_chains tie, sorted(storage_nodes()),
polf, F', elem_arc and our un-escape parts 1-2. Predictions are in `PREDICT.txt`, written after the merge commit and
before any build or check result; they are scored in section 9. Bulk outputs are in `runs/m15/`, which is not backed up.
Scrubbed logs are in `results/`.

STATUS: **done; nothing of mine runs.**
- **The merge:** npnr-m15 is local commit **19df1e51**, a merge of polf 2fd9eb3b into m14 1a630fab. It was never pushed.
- **Builds:** three pre-builds, all with the test define on. They are never for the farm.
- **Check 1:** the C++ equals the combined tree's Python on all 15 rounds.
- **Check 2:** all three negative controls differ where they must.
- **Check 3:** the compat lane equals the step's lane, round for round. An extra if_loop_3 lane pair reproduces
  research's polf numbers for N30_UACK (2, 1, 26, 26, 26 against blind 2, 1, 26, 1293, 1293; 1125 elements against 2391).
- **Check 4:** no environment gives tc/a21's route, the hold fix PASSes, and the refusals hold.
- **Check 5:** `land.sh` is written and was tested at research's head.

## 1. The merge (branch npnr-m15, worktree runs/m15/npnr)

`git -C nextpnr worktree add -b npnr-m15 <abs>/runs/m15/npnr npnr-m14`, then `git merge --no-ff npnr-polf`. One commit,
**19df1e51**, with parents 1a630fab (m14) and 2fd9eb3b (polf).

- **Merged by itself:** every file but rulec_round.cc. That is polf's whole port: rulec_walk.cc, rulec_ctx.h,
  rulec_rules.cc, rulec_size.cc, rulec_verdict.cc, rulec_round_cli.cc, rulec.h, family.cmake, the Makefile,
  polf_test.cc and the rest. m14's twins came through unchanged: rulec_graph.cc `unescape`, rulec_round.cc `unesc` and
  rulec_arb.cc `unesc`.
- **The one conflict:** rulec_round.cc, in the RESEARCH_PIN and RESEARCH_PIN34 hunks. It was resolved as follows.
  - Without the define, the pins are m14's: "ea5c9fd7c4c + sdf_unescape_all (rule W, rule code a95eb1adeb50)".
  - With `RULEC_TEST_TREE_*`, the pin reads "a TEST tree: ea5c9fd7c4c + sdf_unescape_all with tighten.py /
    corner_audit.py named at build time (RULEC_TEST_TREE_*; npnr-m15 pre-build)".
  - REV and REV34 stay m14's.
- **Kept from m14:** the refusals by name. Unpatched ea5c9fd7c4c names npnr-m13 (REV34_C), c2d4f478bc3 names npnr-m12
  and c100d8aad5 names npnr-m10.
- **New: REV34_D (check_research_rev_of 7)** holds m14's REV34. It refuses npnr-m14's own tree (ea5c9fd7c4c +
  sdf_unescape_all, no polf) by name. The message reads: "... whose rule F walks blind to the transition's polarity,
  with no rule F' and no elem_arc, and whose find_chains orders ties by CPython's set order: this build follows ... ;
  npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all".
  - While REV is m14's, it can fire only in a test build (as in every pre-build here) and after the landing.
  - It is the landing's refusal, prepared now.
- **The parallel-arc message** (rulec_ackcut.cc) now names no build. "npnr-m12 and npnr-m13 do not match it" became "this
  port does not match it (the round runs the step)". m12's literal "parallel arc(s) into the joined pin %s from %s" is
  unchanged.
- **Comments:** rulec_round.cc's header and REV note, rulec_round.h's `which` list, and line_size.cc's refusal paragraph.
- **The diff against npnr-m14:** 18 files, +643 / -19: polf's port plus my edits in rulec_round.cc, rulec_round.h,
  line_size.cc (a comment) and rulec_ackcut.cc (the wording).
- **The diff against npnr-polf:** 6 files: m14's twins (rulec_graph.cc, rulec_arb.cc, rulec_round.cc) and the same
  edits (rulec_round.cc, rulec_round.h, line_size.cc, rulec_ackcut.cc).

**Patch:** `repo/npnr/patches/m15pre/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m15`. It has 68 files,
+33531 / -15, 34361 lines.
- sha256 **`7b651af949280032418e54608a223684cd6e45e0a4343aee5485f466defa6812`**. It is untracked: the caller commits.
- srcchk (`srcchk_m15.sh`): upstream bfdeaf7c + repo/patches + this patch = `git archive npnr-m15`, 1080 files,
  **0 diff lines**.

## 2. The combined test tree (runs/m15/res)

The tree is a repo worktree, detached, at **ea5c9fd7c4c**, with these applied in order. Every `git apply --check` was
clean.
1. `npnr/data/s11t/sdf_unescape_all.patch` (md5 b97ee4f4).
2. `kwin_start.patch` (6d94778d).
3. Research's `research/data/signoff/polf/patches/polf_rule_f_polarity.patch` (b4472d82, copied to
   `runs/m15/patches/` from origin/claude/research).
4. polf's find_chains line from runs/polf/res2 (`{b: [...] for b in sorted(links)}`, the emulated v34.1d part 1).
   storage_nodes() is left a set, as res2 had it.

build/frontend is copied from runs/rw/res. Checks on the tree:
- tighten.py = res2's tighten.py + sdf_unescape_all's tighten.py hunk, byte for byte (checked by applying the hunk to a
  copy).
- The REV34 files (`results/revhash.txt`): 16 of 17 are m14's REV values. **Only cells/verify/tighten.py moves**, to
  fnv1a64 **0x96f2554cb1c5a4ab** (md5 34010412).
- So the pre-builds carry `RULEC_ROUND_DEFS=RULEC_TEST_TREE_TIGHTEN=0x96f2554cb1c5a4abull`, and so do the standalone
  drivers (`make RULEC_DEFS=...`).
- The checks ran in-process with the hash check ON, at this tree.
- Its rule code is 7972c8901ab9 (dirty; m14's tree was a95eb1adeb50).

## 3. Builds (build_m15pre.sh: -j2 on CPUs 4-5, nice 10; new build/ and tc/ folders)

| toolchain | build dir | configuration | nextpnr-xilinx sha256 | toolchain.sh repo/ | runs/m15/res |
|---|---|---|---|---|---|
| tc/m15pre  | build/m15pre  | flow + define | **`b1e4912275ce22ee8621d7950778a05a3aff5b36d36bbf527e9ea26681248ca8`** | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m15prec | build/m15prec | `-DRULEC_PY_COMPAT=ON` + define | **`0bbc1f8c6941ef33a21e1357dc7c9227538950fafa3ba00c4cce5117ad3faf55`** | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |
| tc/m15pret | build/m15pret | compat + `-DNPNR_TEST_HOOKS=ON` + define | **`96189a5a1cc5afa57e873526c9aba73fd0c93b8f575d3bc8066c8aca5c9c7660`** | rc 0, 10 / 10 ok | rc 0, 10 / 10 ok |

- **Timing and warnings:** 283-286 s each. Version 0.9.2-258-g19df1e51. 206 warning lines each, all upstream (205
  hashlib.h, 1 pybindings.cc); **0 in xilinx/**. The standalone drivers took 95 s with 0 warnings.
- **polf's unit cases** (`scratch/polf/unit/mkcases.py` with m15's polf_test): output byte-identical to polf's
  unit/out.txt, RESULT PASS (`results/unit_out.txt`).
- **Literals** (`literals_m15.sh`, `results/literals.txt`):
  - m14's 16 columns are in all three builds.
  - "npnr-m15 pre-build" and "this port does not match it" are in all three.
  - The old "npnr-m12 and npnr-m13 do not match it" is in none of the three; tc/m14* and tc/polf* still have it.
  - The hook-name lines in the flow and compat builds are exactly tc/m14's / tc/m14c's (m10's dead strings).
  - **m15's own refusal is split** in the binary: it is a `std::string +` chain, so the binary holds "...; npnr-m14 is
    the build for " and the pin as two strings.
    - That fragment is in tc/m15pre* only (0 in tc/m14*, tc/polf*, tc/a21).
    - As a farm fingerprint, make it one literal at the landing (section 11).

## 4. Check 1: the rows against the combined tree's Python (compat; F' and elem_arc off for equality)

Per round (`chk1_15.sh`), these steps run against research's Python at runs/m15/res. The Python reference is made by
`refm15.sh`: so_dump.py at SLOW and FAST with every audit run dumped, merge_rules.py, the join dip gate, the R! tail and
status.
- **p1:** `cmp15.sh` runs m15's rulec_size --signoff compat with name orders (`--line-order canonical --set-order
  canonical`, the m15 compat build's default) and `--no-fprime --no-elem-arc`. It compares at both corners:
  - every audit run's rows with the how text, families E A B J C Ch S W F;
  - verdict.tsv, signoff.txt, sizes and negative_sized;
  - the merge and the dip gate.
- **round:** `round15.sh` runs rulec_round_compat on the whole round, with the hash check ON and the build's orders.
- **vs:** the reference against polf's reference (polf + CPython order, no un-escape). For a1_r1 it is m14's instead (no
  polf). It compares status, the per-corner and merged files, and every audit run's dump.

**Rounds:** tm r1-4, prime r1-6, countloop r1 / r4 and if_loop_3 r1 (research's evidence route, runs/polf/if3r1). Also
the backslash fixture A1 (varshift abc9 s1, runs/m14/a1/r1, s11t's KEEP route as m14 used it) and lfsrfind r1 (the
second tie round, for check 2).

| round | Python status | vs prior ref | p1: RESULT, F rows eq (slow; fast), W rows eq | round (compat) | in-net cands Py / C++ (slow; fast) |
|---|---|---|---|---|---|
| tm_r1 | short 5  | polf: all SAME, dumps SAME | SAME 2/2; F 670/670; 670/670; W 536 / 536 | status, sizes, negative_sized, verdict, chains SAME | 30/25; 30/25 |
| tm_r2 | short 18 | polf: SAME | SAME 2/2; F 504; 546; W 576 / 624 | SAME | 30/25; 30/25 |
| tm_r3 | short 15 | polf: SAME | SAME 2/2; F 483; 504; W 552 / 576 | SAME | 30/25; 30/25 |
| tm_r4 | short 15 | polf: SAME | SAME 2/2; F 483; 504; W 552 / 576 | SAME | 30/25; 30/25 |
| pr_r1 | short 60 | polf: SAME | SAME 2/2; F 1224; 1224; W 864 / 864 | SAME | 40/27; 41/28 |
| pr_r2 | short 8  | polf: SAME | SAME 2/2; F 1008; 1008; W 864 / 864 | SAME | 40/27; 43/30 |
| pr_r3 | short 7  | polf: SAME | SAME 2/2; F 1008; 1036; W 864 / 888 | SAME | 40/27; 43/30 |
| pr_r4 | short 5  | polf: SAME | SAME 2/2; F 980; 980; W 840 / 840 | SAME | 40/27; 43/30 |
| pr_r5 | short 23 | polf: SAME | SAME 2/2; F 1078; 1078; W 924 / 924 | SAME | 40/27; 43/30 |
| pr_r6 | short 5  | polf: SAME | SAME 2/2; F 980; 980; W 840 / 840 | SAME | 40/27; 43/30 |
| cl_r1 | short 38 | polf: SLOW sizes / merged / SLOW dumps DIFFER (the tie), FAST SAME; **polf's name-order ref2: all SAME** | SAME 2/2; F 8470; 8365; W 9196 / 9082 | SAME | 87/64; 93/69 |
| cl_r4 | short 31 | polf: SAME | SAME 2/2; F 6690; 6750; W 8474 / 8550 | SAME | 83/63; 90/69 |
| if3_r1 | short 29 | polf: SAME | SAME 2/2; F 1740; 1755; W 1624 / 1638 | (no arcs.tsv: not run) | - |
| a1_r1 | short 9 | m14: status, negative_sized, dip, joindip SAME; sizes DIFFER (polf); **umux11's 6 W rows = m14's** | SAME 2/2; F 4056; 4056; **W 4368 / 4368** | SAME | 66/46; 69/49 |
| lf_r1 | short 8 | polf: SLOW DIFFER (the tie), FAST SAME; **ref2: all SAME** | SAME 2/2; F 1168; 1168; W 876 / 876 | SAME | 27/18; 31/22 |

**What the table shows:**
- **p1 has 0 DIFFER lines on any round.** verdict.tsv, signoff.txt, sizes, negative_sized, the merged sizes and
  negative_sized, joindip.tsv and dip.tsv are SAME on all 15.
- **The rounds:** status, cur / per-corner / merged sizes, negative_sized (with R!), verdict at both corners and chains.tsv
  are SAME on all 14 that ran.
- **The round's only DIFFERs are the known in-net candidate list**, named since m9: the C++ list is a subset of the
  Python's. That is 8 items per round (netsplit_cands.json, netsplit.json and signoff.txt's pair count at both corners).
  The counts equal polf's and m14's (e.g. tm 30 vs 25, prime 40 vs 27, countloop 87 vs 64, A1 66 vs 46).
- **The flow round** (rulec_round) on tm_r1, cl_r1 and a1_r1 gives the same status (short 5 / 38 / 9) and verdict.tsv
  as compat at both corners.
- **The combined Python is polf's Python everywhere but the two ties,** where it is polf's name-order emulation
  (ref2) exactly. On A1 it keeps m14's un-escape result:
  - umux11's 6 W rows at SLOW: 14972 / 14845 / 14991 / 14825 / 14773 / 14734 ps;
  - at FAST: 6801 / 6744 / 6803 / 6738 / 6725 / 6717 ps;
  - status short 9.
  - polf moves A1's F rows and sizes (sizes.vh DIFFER against m14's) but not its outcome.

**F' and elem_arc on** (the `full` run, defaults on; families + F'). Base run per corner, from `frsum.py`:

| round | F' rows (base run) | min F' margin slow / fast | F' < 0 / F' gaps | elem_arc: F rows moved slow / fast (range, ps) | verdict / sizes / negative_sized vs p1 |
|---|---|---|---|---|---|
| tm_r1 | 35 | 1651 / 752 | 0 / 0 | 5 (-53..-29) / 2 (-6..-3) | SAME |
| tm_r2-4 | 2 each | 2255 / 972 | 0 / 0 | 4 (-53) / 0 | SAME |
| pr_r1 | 44 | 1642 / 731 | 0 / 0 | 1 (-25) / 2 (-4) | SAME |
| pr_r2, r3 | 10 each | 1429 / 647 | 0 / 0 | 1 (-25) / 1 (-4) | SAME |
| pr_r4-6 | 11 each | 1429 / 647 | 0 / 0 | 1 (-25) / 1-2 (-4..-2) | SAME |
| cl_r1 | 158 | 1494 / 649 | 0 / 0 | 6 (-29..-26) / 11 (-9..-1) | SAME |
| cl_r4 | 6 | 1630 / 743 | 0 / 0 | 5 (-28..-26) / 8 (-9..-1) | SAME |
| if3_r1 | 47 | 1588 / 686 | 0 / 0 | 3 (-29..-3) / 11 (-6..-2) | SAME |
| a1_r1 | 111 | 1964 / 800 | 0 / 0 | 2 (-27..-3) / 8 (-6..-1) | SAME |
| lf_r1 | 38 | 1703 / 773 | 0 / 0 | 2 (-28..-27) / 4 (-5..-1) | SAME |

- **F' rows** equal polf's counts per route (polf's frcmp: tm_r1 35, pr_r1 44, pr_r2-3 10, pr_r4-6 11, cl_r1 158, cl_r4 6,
  if3 47). There is no F' row below 0, no F'-unmeasured gap, and no F' line in any verdict.
  Their min margins equal polf's too (polf README section 3, frcmp table).
- **elem_arc** moves only downward, with no sign change and no upward move; no F row appears in one run only. Over all
  audit runs, the F rows it moves by more than 1 ps are 0 % (tm_r2-4 FAST) to 73 % (if3_r1 FAST, 1287 / 1755) per round
  and corner. On if3_r1's base run it moves 3 / 15 rows at SLOW and 11 / 15 at FAST, as polf recorded.
- **The files:** verdict, sizes and negative_sized at both corners are unchanged against p1 on every round.

## 5. Check 2: negative controls

1. **m14's drivers (no polf) against the combined references** (name orders, like p1): RESULT DIFFERS 0 / 2 on all 15.
   - F rows differ on every round: tm_r1 279 / 670 equal, pr_r1 605 / 1224, cl_r1 2908 / 8470, if3 694 / 1740,
     lf_r1 402 / 1168, A1 1380 / 3952, ...
   - The outcome differs on **pr_r4** (sizes, verdict, negative_sized), on pr_r5 / pr_r6 (sizes) and on A1 (sizes).
   - W rows are equal everywhere (m14 has the un-escape).
2. **polf's drivers (no un-escape) on A1** (`--no-fprime --no-elem-arc`): RESULT DIFFERS at both corners.
   - W: 3344 equal and **912 in one run only** per corner (umux11's 6 rows x 152 runs). E: 456 in one run only (its 3
     backslash E rows).
   - verdict.tsv gains `GATE G -1 G W-unmeasured bridge_i.udut.umux11 ...` at both corners.
   - F rows are all equal (3952 / 3952): polf is in both.
3. **Name order against CPython order on the two tie rounds.**
   - **The C++:** m15's rulec_size with `ORD=cpython` against the combined (name-order) Python gives SLOW RESULT DIFFERS
     with sizes.vh DIFFER, FAST RESULT SAME, and merged sizes DIFFER. This holds on **cl_r1 and lf_r1** both.
     rulec_round_compat with `--order cpython` gives rule_slow sizes DIFFER and merged sizes DIFFER, with status SAME
     (short 38 / short 8).
   - **The Python:** the combined Python differs from polf's CPython-order reference at SLOW only, and equals the
     name-order ref2.

## 6. Check 5: land.sh (landing-day re-align script)

`land.sh RESEARCH_COMMIT` (with `land_diff.py` and `rev_lines.py`) never builds and never edits a branch.
1. It makes `runs/m15/land/<commit11>/tree`, a repo worktree at that commit. Remove it with `git -C repo worktree remove
   --force <abs path>`.
2. It prints the REV / REV34 files there against what npnr-m15's rulec_round.cc compiles in: each entry same / MOVES,
   with the C++ lines to paste.
3. It prints research's rule code, and the files changed since ea5c9fd7c4c among the rule files and under
   research/data/signoff/ (the v34.1d part and its C++ spec delta, with their first lines).
4. It prints the numbered **points to re-align**, each SAME / DIFFERS / NOT FOUND / CHECK with function-level diffs (ast):
   1. find_chains in sorted base-name order;
   2. sorted(storage_nodes()) at every use, listed;
   3. polf's three functions against the ported patch;
   4. F' row key, text, formula, gating (SIZED_RULES / GATE_ONLY lines) and gaps / vacuous lines (polf README section 3's
      provisional list);
   5. elem_arc's LUT charge and minimum;
   6. the un-escape parts;
   7. every other changed function of the rule files.

`land.sh RESEARCH_COMMIT --rows RULEC_DIR [ID...]` is phase 2. It runs once the caller has:
- re-pointed REV;
- re-aligned F' / elem_arc;
- built the drivers without the define.

It then runs research's Python at that tree on the 15 rounds (`refm15_lf.sh`, RES=the tree). After that it runs
rulec_size with **F' and elem_arc ON** (families + F') and rulec_round_compat with the hash check ON. Rows go to
`runs/m15/land/<commit11>/rows.log`.

**Tested at research's head a29e52262d6** (`land_test_head.txt`; the worktree was removed after). It does what it
should on a tree without v34.1d:
- REV34: 3 of 17 move (corner_sdf.py, tighten.py, arb_fork.py back to ea5c9fd7c4c's: no un-escape).
- The rule code is f21ecea3e632 (= v34.1c's). No rule file and nothing under signoff/ changed since ea5c9fd7c4c.
- Points 1-3: find_chains DIFFERS, storage_nodes DIFFERS (6 unsorted uses), polf DIFFERS (arc_unateness,
  shortest_to_pol and elem_arc absent).
- F' points: NOT FOUND (keep the port's choice).
- Un-escape: DIFFERS. Other changed functions: tighten.py main.
- Self-test at the combined tree against itself: every point SAME, except storage_nodes (the emulation's known gap) and
  "F' NOT FOUND".

Phase 2 was not run: research's v34.1d is not out.

## 7. Check 4: no environment, the hold fix, the refusals, the hooks

- **No environment** (mul_example task 152, tc/m15pre; `lanes_m15.sh d` with stage_m152.sh and run_task.sh; "no
  NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable"):
  - status=OK, **fasm e71f3953af2f, npsdf cae4c5558502** = tc/a21 and m14. hold=FAIL -186.0 ps (13 failing), as
    without the fix.
  - **NEXTPNR_HOLD_FIX=1: hold=PASS**, 0.0 ps, 0 failing, fasm 4c9d7a44fa27.
  - Both result lines equal m14's with the nextpnr sha masked.
  - The staging's manifest reports est.txt and export.log not matching (path-only lines), as m12-m14 recorded.
  - runs/holddyn was staged and removed by the step; its rtree went with `git worktree remove --force`.
- **Refusals** (`drv15.sh`, m15's rulec_round flow driver on m15's tm_r1 round; `results/refuse.txt`):

  | SZ_R | rc | message |
  |---|---|---|
  | runs/s11t/res (ea5c9fd7c4c unpatched) | 3 | "... is research ea5c9fd7c4c (v34.1c), whose rule tools ... drop every backslash ...; npnr-m13 is the build for ea5c9fd7c4c" |
  | runs/rw/res (its REV34 files = ea5c9fd7c4c's) | 3 | the same |
  | runs/v341b/res (c2d4f478bc3) | 3 | "... which has no rule W ...: npnr-m12 is the build for c2d4f478bc3" |
  | runs/m5c2/res1a (c100d8aad5) | 3 | "... npnr-m10 is the build for c100d8aad5" |
  | runs/m14/res (m14's tree) | 3 | **"... is research ea5c9fd7c4c + sdf_unescape_all (v34.1c + the un-escape), whose rule F walks blind ...; npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all"** |
  | runs/polf/res2 (polf, no un-escape) | 3 | by hash: corner_sdf.py, tighten.py, arb_fork.py differ |
  | runs/m15/res (combined) | 0 | short 5 |

  The ea5c / rw / v341b / m5c2 lines equal m14's refuse.txt with paths, times and the pin masked.
- **Parallel-arc control** (divmodu r2, m13's xray SDF):
  - The doubled INTERCONNECT into `udivui0.uhold$LUT5/A4` gives rc 1, "... 2 parallel arc(s) into the joined pin ...
    from ...: ... **this port does not match it (the round runs the step)**", and no verdict.tsv.
  - Hook P on the unedited SDF gives rc 1 with the same refusal "(one planted: RULEC_NEG_ACKCUT=P)".
  - Plain gives rc 0. Its verdict.tsv equals the step's, both with polf on and with `--no-polf --no-fprime
    --no-elem-arc`.
- **Test-hook faults** (`lanes_m15.sh e`): tc/m15pret with `XRAY_RC_NEGCTL=unresolved` +
  `NEXTPNR_SIZER_INPROC_FAIL=3:nojson`, test_memory_10 s2 at the combined tree.
  - The log names the TEST BUILD.
  - Round 1 falls back (1 routing element did not resolve, so there is no in-process xray SDF). Round 3 falls back
    (routed JSON absent-for-test). Round 2 runs in-process (1 ok, 8.5 s).
  - The final route is 5a313643 / 441a4c48. cmp_round.py against tm_m15c: VERDICT SAME, every file == in rounds 1-3.

## 8. Check 3: one in-process lane at the combined tree (test_memory_10 s2)

| lane | toolchain | in-process | rounds (elements) | final sdf / fasm | against the step lane (cmp_round.py) |
|---|---|---|---|---|---|
| tm_m14s = **the step** | tc/m14 (refuses the tree by hash: "cells/verify/tighten.py differs from research ea5c9fd7c4c + sdf_unescape_all", 3 / 3) | 0 / 3 (178-198 s a round) | short 1 (209) / short 1 (196) / clean (196) | 5a313643 / 441a4c48 | - |
| tm_m15c | tc/m15prec | **3 / 3** (28.6 s in all) | the same | **5a313643 / 441a4c48** | **VERDICT SAME, 0 differences; every file == in rounds 1-3** (chains, status, sizes, sizer.log, rule sizes / negative_sized, race / racek / race_pad, routed.json, arcs.tsv, specs/) |
| tm_m15f | tc/m15pre (flow) | 3 / 3 (26.3 s) | the same | 5a313643 / 441a4c48 | VERDICT SAME, every file == |

- **Same rounds, same route.** This design's lane is the one m14's lanes gave at ea5c9fd7c4c (tm_m14c 5a313643 /
  441a4c48): polf, F' and elem_arc change no outcome here.
- routed.untrimmed's bytes differ between the step lane and the in-process lanes (feaa9eed against 97334358 for
  m15c, m15f and e). m14 and m13 recorded the same for their step / in-process pairs (m14's tm: f4759bf6 / feaa9eed).
  routed.json is == round for round (cmp_round).
- W and F' rows in the rounds' verdicts: 0 (none gates).

### 8b. Extra: polf's area effect in an in-process lane (if_loop_3 x2 s1; `lanes_if3.sh`)

This is the open item polf left (repo/npnr/data/polf/README.md 8.3). Research's polf evidence
(research/data/signoff/polf/README.md, on their m11 route) has `BD_SZ_..._ULINK_N30_UACK` per round r1 -> r5 at 2, 1,
26, 1293, 1293 under the blind walk and 2, 1, 26, 26, 26 under polf. There were two lanes, both in-process all the way:

| lane | toolchain, tree | rounds (status, elements) | N30_UACK at each round's start r1-r5 | r3's proposal slow / fast / merged | final sdf / fasm | time |
|---|---|---|---|---|---|---|
| if3_m15c | tc/m15prec, runs/m15/res (polf + F' + elem_arc + name orders) | short 29 (1835) / short 3 (1119) / short 15 (1123) / short 2 (1125) / clean (1125) | **2, 1, 26, 26, 26** | 17 / 21 / 21 | 05fb6f45 / 029ff299 | 5 / 5 in-process (84.8 s), lane 338 s |
| if3_m14c (control) | tc/m14c, runs/m14/res (blind walk) | short 29 (1835) / short 3 (1119) / short 17 (2390) / short 2 (2391) / clean (2391) | **2, 1, 26, 1293, 1293** | 451 / 1293 / 1293 | 0f58f9f2 / 89ca26b0 | 5 / 5 in-process (82.2 s), lane 340 s |

- **Both sequences equal research's exactly.** The C++ reproduces research's polf finding in a real lane, at the
  combined tree, on our own route.
- **The design converges in 5 rounds either way,** at the same bench_clock (85.3461; round 1 at 81.2348 is below fmin
  83). Rounds 1-2 are identical.
- **The difference starts at round 3:** the blind walk adds 1271 elements (2390 against 1123), and the final route has
  **1125 routing elements under polf against 2391 blind** (-53 %).
- F' rows in the rounds' verdicts: 0 in both. Both lanes are pruned (outputs.md5 kept).

## 9. Predictions scored (PREDICT.txt)

| id | prediction (short) | conf. | outcome |
|---|---|---|---|
| P0a | 3 builds compile, 0 warnings in xilinx/ | 90 % | held |
| P0b | toolchain.sh 10 / 10, all three, from repo/ and res | 90 % | held |
| P0c | m14's 16 columns; m15's own literal in m15pre* only; old parallel-arc words absent | 90 % | **half**: columns and words held; m15's refusal is two strings in the binary (a `+` chain), so the whole phrase is not one literal (its fragment is in m15pre* only) |
| P0d | srcchk 0 diff lines | 90 % | held (1080 files) |
| P1a | combined Python = polf's refs, = ref2 at the cl_r1 tie | 80 % | held, and the same on lf_r1 |
| P1b | rulec_size compat = the Python on all 14 (+lf) | 75 % | held: 15 / 15 RESULT SAME, 0 DIFFER lines |
| P1c | round compat SAME but the in-net list | 75 % | held: 14 / 14 |
| P1d | A1: umux11's W rows = m14's, short 9 | 60 % | held |
| P1e | F' >= 0, no gaps, counts = polf's; elem_arc down only | 75 % | held |
| P2a | m14 differs on F rows everywhere, pr_r4 outcome (status 6 vs 5) | 85 % | held: F rows differ on all 15; pr_r4's sizes, verdict and negative_sized differ (also pr_r5 / r6 / A1 sizes). Status was not measured: the control runs rulec_size, not a round |
| P2b | polf differs on A1: 912 W one-run, W-unmeasured umux11 | 85 % | held (and 456 E) |
| P2c | CPython order differs at SLOW on cl_r1 / lf_r1, name SAME | 80 % | held |
| P3a | tm s2 compat lane = the step lane | 75 % | held (the flow lane too) |
| P4a | no env = a21 fasm / npsdf; hold fix PASS 4c9d7a44fa27 | 90 % | held |
| P4b | refusals: m13 / m12 / m10 / m14 by name, res2 by hash, m15 rc 0 | 85 % | held |
| P4c | m15pret faults r1, r3 fall back, r2 in-process; pa refuses with the new words | 85 % | held |

15 of 16 held and one half. The half is the literal's form; the behaviour is as predicted.

## 10. Footprint, what runs, what is left

- **Made and left for the caller:**
  - the nextpnr worktree runs/m15/npnr (branch npnr-m15, local commit 19df1e51, never pushed; the standalone drivers
    built in xilinx/rulec);
  - the repo worktree runs/m15/res (the combined tree, detached at ea5c9fd7c4c with the four changes);
  - build/m15pre, build/m15prec, build/m15pret; tc/m15pre, tc/m15prec, tc/m15pret;
  - the untracked patch repo/npnr/patches/m15pre/npnr-async-timing.patch;
  - this folder.
- **runs/m15: 1.6 GB (runs/ 19 GB).** References 137 MB, with their xray SDFs made symlinks to their sources after a byte compare (cmp) (rw's
  refs, m14's A1, polf's if3r1, lfsr k). Every lane is pruned by prune_lane.sh (outputs.md5 kept).
- **Made and removed by my scripts:** runs/m15/land/a29e52262d6/tree (the land.sh test), every lane's build checkout,
  and runs/holddyn with its rtree.
- **Nothing of mine runs**, checked at the end.

## 11. The landing's edit list (what is left, in order)

1. `land.sh <v34.1d commit>`, then read its points.
2. **REV / REV34:** paste rev_lines.py's lines. RESEARCH_PIN / RESEARCH_PIN34 become the landed commit.
   - Leave REV34_D at m14's values: it refuses m14's tree from then on with no define.
   - REV34_C and the c2d4 / c100 refusals stay as they are.
3. **F' / elem_arc / storage_nodes:** re-align rulec_ctx.h (`Ctx::rule_fprime`), rulec_rules.cc / rulec_verdict.cc /
   rulec_size.cc (F' key, text, gating) and rulec_walk.cc (`shortest_to_pol`'s LUT charge) to each CHECK / DIFFERS
   point. If research sorts storage_nodes(), the compat set order is already canonical; if not, see point 2's list.
4. **Make m15's refusal one literal**, as the farm fingerprint ("npnr-m14 is the build for ea5c9fd7c4c +
   sdf_unescape_all"). Write it as adjacent string literals, not a `std::string +` chain.
5. **Build without `RULEC_TEST_TREE_*`** (build_m15pre.sh with DEFS empty, new names), the drivers likewise. Then run
   `land.sh <commit> --rows runs/m15/npnr/xilinx/rulec`, toolchain.sh, literals and srcchk.
6. **A tc/m14 lane at the landed tree is the step's lane** (refused by hash). Compare tc/m15c against it as in check 3.

## 12. Files (scratch/m15pre)

- **Scripts:** build_m15pre.sh, builds.sh, run_a.sh, refm15.sh, refm15_lf.sh, cmp15.sh, round15.sh, frsum.py,
  chk1_15.sh, post_build15.sh, literals_m15.sh, srcchk_m15.sh, drv15.sh, lane_m15.sh, lanes_m15.sh, lanes_if3.sh,
  pipe_p.sh, pipe_q.sh, land.sh, land_diff.py, rev_lines.py.
- **Records:** PREDICT.txt, README.md, land_test_head.txt, results/ (chk1.log, drv.log, refuse.txt, pa_route.txt,
  literals.txt, post_build.log, srcchk.txt, revhash.txt, ref.log, refB.log, unit_out.txt, lanes.log).
- **Bulk (runs/m15, not backed up):**
  - ref/ (the 15 references), cx/, cx14/, cxpf/ (the C++ outputs, base rows kept), rnd/ (the rounds);
  - the pruned lanes, d_keep/, drv/;
  - the logs: chk1.log, lanes.log, builds.log, post_build.log, literals.txt, srcchk.txt.
