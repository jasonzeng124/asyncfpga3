# polf: the C++ port of research's v34.1d rule parts (polf, F', elem_arc) and the compat orders by name (helper, 12-24/25)

Branch **`npnr-polf`** (local only, never pushed) = `npnr-m13` (6eaaa187) + one commit **2fd9eb3b**, in worktree
`runs/polf/npnr`. Patch: `repo/npnr/patches/polf/npnr-async-timing.patch` = `git diff e79c6b16 npnr-polf`, **sha256
9a4a1cb575ae088a9353bb994a6c558f82da18297550f64f97ea0a0b90edaa1e** (34258 lines). Builds: `build/polf` -> `tc/polf`
(flow, nextpnr sha256 a1cabc6f930538fa) and `build/polfc` -> `tc/polfc` (RULEC_PY_COMPAT=ON, ce88428c7610be2c). Both are
TEST builds; see "Not for the farm" below. Plan: `PLAN.md`. Predictions: `PREDICT.txt` (written before any result; scored
at the end). Result logs, with paths scrubbed: `results/`.

## 1. What was ported (commit 2fd9eb3b, 16 files, +598 / -15, all in xilinx/)

| part | source it follows | where | status |
|---|---|---|---|
| **polf**: rule F's t_back by transition polarity | research `polf_spec_cxx.patch` (md5 34889e2f) = Python `polf_rule_f_polarity.patch` (b4472d82) | `make_polsetup`, `shortest_to_pol` (rulec_walk.cc), `Ctx::rule_f` (rulec_ctx.h) | **ported, equal to the Python** (section 2) |
| **rule F'**: FASTRISE line filled before its input falls | formal A124 condition 1 + research's diagnostic `tools/frdiag.py` (P3). No research row text exists yet. | `Ctx::rule_fprime` (rulec_ctx.h), rows after F (rulec_rules.cc), GATE_ONLY (rulec_size.cc), verdict / triage (rulec_verdict.cc) | **PROVISIONAL**: equal to frdiag.py on every line; row text, row key and placement are mine |
| **elem_arc on LUT hops** | formal A124 condition 2 (no research code yet) | `shortest_to_pol(..., lut_min)` | **PROVISIONAL**: unit-tested only |
| **compat orders by name** (v34.1d part 1) | research's stated edit `{b: ... for b in sorted(links)}` + `sorted(storage_nodes())` (FOR-NPNR 11:12, 21:32) | rulec_round.cc `COMPAT_CPYTHON_ORDER` (default 0 = name order), `RoundConfig::order` | **ported**: equal to an emulated name-order Python on both tie rounds found (section 4) |
| **REV stays m13's**; test-tree hashes come from a build-time define | the task | `RULEC_TEST_TREE_TIGHTEN` / `_CA` (rulec_round.cc), cmake `RULEC_ROUND_DEFS`, make `RULEC_DEFS` | done |
| test switches | | `--no-polf --no-fprime --no-elem-arc` (rulec_size, rulec_cli, rulec_round); `--order cpython\|name` (rulec_round) | done |
| unit driver | | `xilinx/rulec/polf_test.cc` (Makefile target; not in nextpnr) | 21 checks PASS |

Details:
- **polf** follows SPEC §10.12 one for one:
  - `arc_unateness` is computed over `Netlist::ccells` (binary INIT of length 2^n; `X_ORIG_PORT_A<k>` == "I<j>"; binate
    or dead pins get no entry).
  - `forced` comes from the arc masks: a FASTFALL tap forces RISE, then a FASTRISE tap forces FALL, which wins.
  - The heap orders by (t, pin name rank, rise), the Python's tuple. The target test comes before the stale test. The
    limit is 400000. A rise skips FASTFALL taps and a fall skips FASTRISE taps.
  - A forced element's forced polarity is charged `elem_arc`: the smallest of the output's in-arcs from its own instance.
  - The walk is made once per sizing (`Shared::polsetup`). `--no-polf` restores npnr-m13's blind `shortest_to`, which
    gives the negative control from the same binary.
- **F'** is F's loop over the FASTRISE lines with the polarities swapped:
  - t_fill = the rise through the line, F's code with rise in place of fall.
  - t_exit = `T.early(src)[tail]`.
  - t_back = `shortest_to_pol(tail RISE -> src FALL)`.
  - margin = t_exit + t_back - t_fill - guard (guard 0 at sign-off).
  - Row: `F' <base> margin` with text "N links filled (FASTRISE, rise) T reusable (its input's fall) R guard G margin M".
  - **It gates (A124):** rule `F'` is GATE_ONLY, so it is never sized. A negative row is a problem in the exit code, as
    F's is.
  - **It fails closed:** taps from several nets, a chain not traceable in the SDF, and the walk's limit each give an
    `F'?` gap of kind `F'-unmeasured`. Only an exhaustive no-path gives a vacuous row ("no rule F walk crosses this
    line").
- **elem_arc**: in `shortest_to_pol`, every hop through a LUT (routed-netlist type SLICE_LUTX) is charged elem_arc, as
  A124 states. It uses research's own elem_arc function: the minimum over `back[out]` from the same instance.

## 2. polf equality: C++ against research's polf Python on 13 rounds

- **Python reference:** test tree `runs/polf/res` = research ea5c9fd7c4c + `polf_rule_f_polarity.patch` (tighten.py
  fnv1a64 0xe9e18409866fe63e; research's own `test_rule_f_polarity.py` PASS 9/9 there).
  - References are `runs/polf/ref/ID` (`refpolf.sh`: rw's refrw.sh at that tree, every audit run dumped).
- **Rounds:** tm_r1-4 (runs/m5c2/tm_ref), pr_r1-6 (runs/prime/pr2/keep), cl_r1 / cl_r4 (runs/m5c2/ref1a), and
  **if3_r1**: research's evidence route, if_loop_3 x2 s1 round 1 (tar md5 94cd308e, routed.json 8cec4e36, xray.sdf
  14e12a9b). Its sizes.vh = `size_io.py cur` from the s1 start file.
- **C++ runs** (`chkpolf.sh` -> `cmppolf.sh` / `roundpolf.sh`, CPUs 6-7):
  - **p1** = `rulec_size --signoff` compat (`--no-fprime --no-elem-arc`, CPython orders), both corners.
  - **m13** = npnr-m13's own rulec_size, the negative control.
  - **np** = npnr-polf with `--no-polf`.
  - **full** = F' and elem_arc on.
  - **round** = `rulec_round_compat` at the test tree, hash check on, `--order cpython --no-fprime --no-elem-arc`.

| round | Python status (rw's v34.1c) | p1: RESULT / F rows equal (slow; fast) | m13 control: F rows equal (slow; fast) | np = m13 | round vs Python | round file vs rw's |
|---|---|---|---|---|---|---|
| tm_r1 | short 5 (5) | SAME 2/2, 0 DIFFER lines; 670/670; 670/670 | 279/670; 279/670 | yes | status / sizes / negative_sized / verdict SAME | SAME |
| tm_r2 | short 18 (18) | SAME 2/2; 504/504; 546/546 | 362/504; 391/546 | yes | SAME | SAME |
| tm_r3 | short 15 (15) | SAME 2/2; 483/483; 504/504 | 347/483; 361/504 | yes | SAME | SAME |
| tm_r4 | short 15 (15) | SAME 2/2; 483/483; 504/504 | 347/483; 361/504 | yes | SAME | SAME |
| pr_r1 | short 60 (60) | SAME 2/2; 1224/1224; 1224/1224 | 605/1224; 605/1224 | yes | SAME | SAME |
| pr_r2 | short 8 (8) | SAME 2/2; 1008/1008; 1008/1008 | 865/1008; 865/1008 | yes | SAME | SAME |
| pr_r3 | short 7 (7) | SAME 2/2; 1008/1008; 1036/1036 | 865/1008; 889/1036 | yes | SAME | SAME |
| pr_r4 | **short 5 (6)** | SAME 2/2; 980/980; 980/980 | 761/966; 761/966; **sizes, verdict, negative_sized DIFFER** | yes | SAME | DIFFER (8 lines: polf's own status 5 vs 6, kernel links) |
| pr_r5 | short 23 (23) | SAME 2/2; 1078/1078; 1078/1078 | 761/966; 761/966; **sizes DIFFER** | yes | SAME | DIFFER (2 lines: header kernel links) |
| pr_r6 | short 5 (5) | SAME 2/2; 980/980; 980/980 | 761/966; 761/966; **sizes DIFFER** | yes | SAME | DIFFER (2 lines: header kernel links) |
| cl_r1 | short 38 (38) | SAME 2/2; 8470/8470; 8365/8365 | 2908/8470; 2610/8365 | yes | SAME | SAME |
| cl_r4 | short 31 (31) | SAME 2/2; 6690/6690; 6750/6750 | 6467/6690; 6749/6750 | yes | SAME | SAME |
| if3_r1 | short 29 (-) | SAME 2/2; 1740/1740; 1755/1755 | 694/1740; 729/1755 | yes | (not run: no lane round dir) | - |

- **polf p1 = the polf Python on every row of every run at both corners, on all 13 rounds.** Every family is equal, and
  so are verdict.tsv, sizes.vh, negative_sized, the merged sizes, the dip gate and joindip.
- **The round:** on all 12 lane rounds, status, sizes, negative_sized, verdict and chains equal the Python's.
  - Its file list equals rw's round file, masked for times and paths, on 9 of the 12.
  - On pr_r4-6 the differences are only polf's own effect on the reference: the header's kernel-link counts, and pr_r4's
    status short 5 under polf against short 6 under v34.1c.
  - The 8 DIFFER entries in every round file are the named m9-era difference (rw README 4: the C++ in-net split
    candidate list is a superset the Python prunes, tm_r1 30 vs 25 pairs). They are byte-identical to rw's and m13's
    round files.
- **The negative control differs where research says:**
  - npnr-m13's blind walk differs on F rows in every round of every design.
  - It changes outcomes on prime r4-r6: pr_r4's sizes, verdict and negative_sized (status 6 vs 5); pr_r5 and pr_r6's
    sizes.
  - `--no-polf` reproduces m13's F lines exactly, so the difference is the walk alone.
  - **if3_r1 against research's own table** (`if3cmp.sh`, base run, sign-off, guard 0;
    `evidence/if3_r1/f_{slow,fast}.tsv`):
    - My polf rows equal research's `margin_pol` on **15/15 F rows per corner**.
    - My blind rows equal `margin_head` on **15/15**.
    - The two differ on 10/15 per corner: ucmpi1, ucmpi2, control_merge0/2/3, udivsi0 and the 4 uco rows.
    - Example: udivsi0 at SLOW is 6485 blind and 6486 polf, as research's table has it.
  - **N30_UACK** (research: 1293 -> 26 elements over the s1 lane) does not move at round 1. Both walks size it 2 -> 1
    there, so its effect needs later rounds of a lane (not run here).

## 3. Rule F' and elem_arc (PROVISIONAL: research's v34.1d code is not out)

- **What I looked for:** at origin/claude/research c414926b98c (12-25 ~00:00Z) there is no v341d / F' / elem_arc file,
  so both parts follow A124's statement.
- **F' against research's frdiag.py** (`frcmp.sh`; frdiag at the polf tree, C++ `--base-only --no-elem-arc` because
  frdiag has no elem_arc), every FASTRISE line, both corners:

| route | FASTRISE lines | C++ F' rows = frdiag margin_pol | frdiag NA (no path back, even blind) | C++ min margin slow / fast |
|---|---|---|---|---|
| tm_r1 | 36 | 35/35 | 1 (ulink_n_arg1.uack) -> C++ vacuous, no row (checked with polf_test rows on this route and on cl_r1) | 1651 / 752 |
| tm_r2, r3, r4 | 2 each | 2/2 each | 0 | 2255 / 972 |
| pr_r1 | 45 | 44/44 | 1 (ulink_n1__0.uack) | 1642 / 731 |
| pr_r2, r3 | 11 each | 10/10 each | 1 | 1429 / 647 |
| pr_r4, r5, r6 | 12 each | 11/11 each | 1 | 1429 / 647 |
| cl_r1 | 159 | 158/158 (margin_pol != margin_blind on 4 lines: polarity binds there) | 1 (ulink_n1__1.uack) | 1494 / 649 |
| cl_r4 | 6 | 6/6 | 0 | 1630 / 743 |
| if3_r1 | 48 | 47/47 | 1 (ulink_n1__1.uack) | 1588 / 686 |

- **Coverage:** 0 lines differ, 0 frdiag-only, 0 C++-only.
- **The full runs (F' and elem_arc on):** no F' row is below 0 and there are no F' gaps on any route at either corner.
  F' adds 2-158 gated rows per base run. Verdicts are unchanged: 0 file DIFFERs against the polf Python apart from the
  rows themselves.
- **elem_arc on if3_r1** (base run, F rows): it moves 3/15 rows at SLOW and 11/15 at FAST, all downward, with no sign
  change.
  - SLOW: ucmpi0 -28, control_merge2 -3, control_merge3 -29.
  - FAST: control_merge0/2/3 -4/-2/-6 and the 8 uco / usetup rows of mem_controller2/3 -4 / -5.
  - In the full runs (every audit run, scaled lines too) it moves 0-74 % of F rows per round and corner (chk.log
    "full": e.g. tm_r2 FAST 0/546, pr_r2 72/1008, if3_r1 FAST 1287/1755).
- **Unit cases** (`unit/mkcases.py`, constructed SDF + routed JSON, expected values summed by hand; `unit/out.txt`):
  **21/21 PASS**.
  - Research's polf cases 1-8 as SDF: case 1 polarity walk 900 against blind 370; case 2 370; case 3 binate 370;
    case 4 FASTFALL crossed on a rise 750; case 5 370; case 6 forced element at its min arc 880; case 7 twin 450;
    case 8 arc_unateness on permuted pins / majority / XOR / shared pin.
  - Rule F end to end: polf margin +280, blind -30.
  - **F' (A124 condition 1):** a line filled in time gives +140. A FASTRISE line whose input falls before the fill
    (chain wires 1000) gives **-760, a failing gated row**. An exhaustive no-path is vacuous with no row. Taps from 2
    nets give a gap.
  - **elem_arc (A124 condition 2):** an O5 hop at its smaller in-arc gives 300 against 330; a non-LUT cell keeps its
    own arc (330).
- **Still provisional, waiting for research's v34.1d code and spec delta:**
  - F''s row text, key (`F' <line base>`) and section placement (after F).
  - Whether research dumps vacuous F' lines.
  - Gating: GATE_ONLY in my port; it never sizes.
  - elem_arc's LUT set (routed-netlist SLICE_LUTX instances).
  - elem_arc's minimum over every in-arc in the graph, research's own elem_arc function, which is not a "driven inputs
    only" minimum.

## 4. Compat orders by name (v34.1d part 1)

- **The probe:** the round compat driver with `--order name` against `--order cpython`, on the 12 lane rounds
  (`results/ord_fixed.log`).
  - Same sizes, negative_sized and status on 11.
  - **cl_r1 differs at SLOW:** a second tie, besides lfsrfind's known one.
- **The name-order Python** is an emulation: `runs/polf/res2` = res + find_chains returning
  `{b: [...] for b in sorted(links)}`, with tighten.py fnv1a64 **0xa5e2934498a437c8**. storage_nodes() is left as a set:
  research's exact bytes are not out, and the second set order was measured harmless.
- **lfsrfind x2 s1 round 1** (runs/lfsr/k/sizer/r1, npnr/data/lfsr case 1; `ordlf.sh`, `results/ord_lf.txt`):
  - The Python orders differ exactly at the known tie. At SLOW, CPython order sizes TRUERESULT_24_UACK 1 / SDELAY 2;
    name order sizes UACK 2 / SDELAY 1. FAST is the same in both, and the status is short 8 in both.
  - C++ CPython orders against the CPython-order Python: RESULT SAME 2/2, sizes SAME, merged SAME (89 defines).
  - C++ `--line-order canonical` against the name-order Python: **RESULT SAME 2/2, sizes SAME, merged SAME**. It is also
    SAME with `--set-order canonical` added.
  - Negative control, C++ name order against the CPython-order Python: SLOW RESULT DIFFERS, sizes and merged DIFFER.
  - Rounds: `--order cpython` against the CPython-order Python is SAME (status, slow / fast / merged sizes). `--order
    name` against the name-order Python is **SAME**. `--order name` against the CPython-order Python is DIFFER (rule_slow
    and merged sizes).
- **cl_r1, the second tie** (`ordcl.sh`, `results/ord_cl.txt`; name-order reference `runs/polf/ref2/cl_r1` at res2):
  - The Python orders differ only at SLOW, on the same shape as lfsrfind's: CPython order sizes ULINK_N44__0_UACK 1 /
    SDELAY 2, name order sizes UACK 2 / SDELAY 1. The status is short 38 in both.
  - C++ name orders (`--line-order canonical`, with or without `--set-order canonical`) against the name-order Python:
    **RESULT SAME 2/2, sizes SAME, merged SAME (282 defines), dip gate equal**.
  - The round with `--order name` against the name-order Python (`--no-rev-check`): status, slow / fast / merged sizes,
    negative_sized and verdict SAME. Its only DIFFERs are the named netsplit-candidate superset (87 vs 64), as in rw's
    round_cl_r1.txt.
- **So the compat build's name orders reproduce a name-ordered Python on both ties found.** The remaining uncertainty is
  research's exact bytes: the emulation is their stated edit, with storage_nodes() left unsorted.

## 5. Builds

- `build_polf.sh`: build_m13.sh's configuration, -j2 on CPUs 6-7, nice 10.
- Both builds carry `RULEC_ROUND_DEFS=RULEC_TEST_TREE_TIGHTEN=0xa5e2934498a437c8ull`, the res2 tree's tighten.py.
- **206 warnings each, 0 in xilinx/** (all in common/hashlib.h and pybindings.cc, the same 206 as build/m13).
- `TC=<dir> cells/verify/toolchain.sh`: **10/10 ok** for tc/polf and tc/polfc, from repo/ and from runs/polf/res.
- **Hash checks:**
  - The test define turns away the landed v34.1c tree (runs/rw/res) with `rulec_round: UNSUPPORTED ... tighten.py
    differs` (rc 3, which falls back to the Python step).
  - It also turns away any tree whose tighten.py is not the named one: a res2 check against the res-hash driver was
    refused the same way.
  - It accepts its own tree (the round checks above ran with the hash check on).

## 6. Not for the farm (transitional hazards)

- **tc/polf / tc/polfc are test builds:** they accept only res2's tighten.py and turn every real research tree away.
- **A build of npnr-polf without the define is unsafe.**
  - REV is still m13's, so it accepts the landed v34.1c tree (ea5c9fd7c4c) while computing v34.1d rows (polf F, F',
    elem_arc), which disagree with that tree's Python.
  - Its compat build also takes name orders against a CPython-order tree, which differs on tie rounds (cl_r1, lfsrfind).
  - **REV must be re-pointed to research's landed v34.1d files** in the same build (m15), together with F' and
    elem_arc adjusted to research's final code.
- The error text reads "differs from research a TEST tree: ..." (RESEARCH_PIN's wording in a test build). It is cosmetic
  and left as it is.

## 7. Predictions (PREDICT.txt, written before any result)

| | prediction | P | result |
|---|---|---|---|
| P1 | polf equality on all 13 rounds | 0.75 | **HIT**: 13/13 SAME 2/2 |
| P2 | polf statuses equal rw's on 12/12 | 0.8 | **MISS**: 11/12 (pr_r4 short 5 vs 6: polf changes an outcome) |
| P3 | if3_r1: polf = margin_pol 15/15, blind = margin_head 15/15, differ on 10/15 (the rows named) | 0.85 | **HIT**: exactly, with the same 10 rows |
| P4 | m13 against the polf refs differs on >= 1 F row in each design | 0.7 | **HIT**: every round |
| P5 | F' = frdiag margin_pol on every line; NA <-> gap / vacuous | 0.7 | **HIT**: 0 differ on 13 routes x 2 corners; every NA is a vacuous no-path (no gaps) |
| P6 | no F' row < 0, 0 limit gaps | 0.9 | **HIT** |
| P7 | elem_arc on if3_r1 moves only O5-crossing rows; the 4 uco rows by 1-38 ps; no sign change | 0.6 | **MISS** on the specifics: SLOW moves ucmpi0 / control_merge2 / 3, not the uco rows; FAST moves 11 rows including uco / usetup by 4-5 ps. No sign change. Not checked that each moved walk crosses an O5. |
| P8 | 0 warnings in xilinx/, toolchain 10/10 | 0.9 | **HIT** |
| P9 | the round's status / sizes / negative_sized / verdict SAME on every round run | 0.75 | **HIT**: 12/12 |

## 8. Files, retention, open items

- **Scripts (scratch/polf):**
  - Checks: refpolf.sh / refpolf2.sh, cmppolf.sh, cmp_runs_p.py, roundpolf.sh / roundpolf2.sh, chkpolf.sh, frcmp.sh,
    if3cmp.sh, ordlf.sh, ordcl.sh, pipe.sh.
  - Build: build_polf.sh.
  - Research's files I read: `ref/`. frdiag.py as run: `tools/frdiag.py`.
- **runs/polf** (not backed up; 1.7 GB at 00:45Z 12-25 after pruning the per-check outputs; runs/ 18 GB) holds:
  - npnr: the worktree of npnr-polf.
  - res and res2: worktrees of asyncfpga3 at ea5c9fd7c4c, detached. res = + polf patch; res2 = + polf patch +
    find_chains by name.
  - ref and ref2: the Python references.
  - if3r1: research's evidence route.
  - The summary logs. The bulk per-check outputs (cx, rnd, fr, if3cmp, unit) are deleted; their summaries are in
    `results/` (if3cmp's row tables in `results/if3cmp/`).
  - Delete them when m15 lands. Remove the worktrees with `git worktree remove --force <abs path>` (res and res2 from
    repo/, npnr from nextpnr/).
- **Open:**
  1. F' and elem_arc against research's v34.1d Python and spec delta, when they land; then re-point REV (m15) and merge
     with m14's un-escape port.
  2. A sorted `storage_nodes()` was not emulated in res2: it is the C++'s canonical set order, already measured
     harmless.
  3. Not run: an in-process flow lane with tc/polfc (a nextpnr lane on if_loop_3), and later lane rounds where polf's
     N30_UACK effect shows.
  4. Not checked: elem_arc's moved F rows against an O5-crossing walk.
