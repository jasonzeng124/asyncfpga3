# m15: npnr-m15 = research 6b2bd388111 (v34.1d's rule part as landed, rule code 349d36eebe26), built for the farm

Helper run, 2026-12-25 12:28-15:20 UTC.  nextpnr branch `npnr-m15` (local only, never pushed) = `c082ee83` on m15b's
`06d434c8`; the patch is `repo/npnr/patches/m15/npnr-async-timing.patch` (`git diff e79c6b16 npnr-m15`).  Research tree:
`runs/m15/res2` = a detached worktree of `6b2bd388111` with `build/frontend` copied from `runs/rw/res` (land.sh's
`runs/m15/land/6b2bd388111/tree` links to it).  Bulk in `runs/m15/v2/` and `runs/m15/land/6b2bd388111/`.

**Result.**  npnr-m15 (c082ee83) re-aligns the C++ to research's landed v34.1d rule part: F' gate-only with research's
texts and keys and its unlimited exhaustive `reaches` for F'-nopath, elem_arc on every through-cell hop, polf without the
forced map, WalkLimit, name-order ties.  There is no knob.  REV / REV34 point at 6b2bd388111 (3 hashes move); the farm build
has no test define.  The new refusal names npnr-m14 for m14's tree, and m14's refusals are kept.  Check 1: 15 / 15 rounds
SAME at both corners against research's Python, including prime r5 / r6, where research's Python makes the same
udivui0.udly move (15159 / 6612).  Check 2: every ported research NEG fails where research's fails (nohopmin v1 v3b,
nofprime v2-v5 p6 v3b v7a, excuseall v5, oldunesc v9, unsorted at the row level on cl_r1 / lf_r1); our build passes 40 / 40.
Check 3: if_loop_3 s3 round 1 has the same route as research's (arcs c7141c40), and its proposal matches research's
gate-only (= HEAD) sizes, lines and negative_sized.  tm10 s2 in-process with tc/m15c and with tc/m15 is VERDICT SAME as
research's step.  Check 5: GATE PASS (sdf 27c6fabb, 91.02).  Check 4: no env = a21 (fasm e71f3953af2f, hold -186), HOLD_FIX
PASS, refusals as listed, and the hook faults fall back.  Builds: tc/m15 45dd5ccb, tc/m15c 9e73a73e, tc/m15t f36c09ba, each
with toolchain.sh 10 ok.  Patch sha256 40295190....  NPLIT = `npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all`.

## Do 1: land.sh 6b2bd388111

`scratch/m15pre/land.sh 6b2bd388111` (tree runs/m15/res2) wrote `scratch/m15/land_points.txt` (474 lines; every point read):

* REV 3 of 16 and REV34 3 of 17 move, the same three in both: `research/tools/corner_audit.py` 0xcaa8e91f14c907fa
  (f3c7c7d6) -> **0x93c7ef21497836b1 (1e1c893c)**, `cells/verify/tighten.py` 0xdaf2d6392083be3e (96c1c064) ->
  **0x98c787394c439657 (512f6c28)**, `cells/verify/skew.py` 0x4244eee198dbd8e6 (8fdc7c87) -> **0x8ea1d5d772f68c2f
  (594ac189)**.  corner_sdf.py, arb_fork.py, signoff_size.py, signoff_audit.py, size_io.py, size_step.sh, merge_rules.py:
  SAME as m14's.
* rule code `349d36eebe26` (code_head 6b2bd38811, code_dirty 0).
* file level against m15pre's combined test tree: tighten.py new `audit_fastrise`, `audit_oneside`, changed `audit_fastfall`,
  `find_chains` (comment only), `main`, `shortest_to_pol`; corner_audit.py new `fr`, changed `gap_triage`, `parse_logs`,
  `walk_floor`, `worker`.

## Do 2: the re-align points (research file:line at 6b2bd388111 | C++ file:line in runs/m15/npnr at c082ee83)

| # | point | research | C++ | result |
|---|---|---|---|---|
| 1 | find_chains: bases in name order | tighten.py:1328-1342 (`for b in sorted(links)`, line 1342) | rulec_graph.cc:817-832 (`std::map` links, chain ids in map = name order) | SAME (land.sh) |
| 2 | storage_nodes unsorted at 6 uses; the walk seeds use `stop_order` | tighten.py:1860,1863,2315,2317,2336 (len / membership only), signoff_audit.py:247 (a set); skew.py:330 `stop_order` = `tuple(sorted(stops))`, seeds at skew.py:349,477, corner_audit.py:1793,1827 | rulec_level.cc:120-143 (CANONICAL = `std::sort` by pin name, rulec.h:131 default) | no change needed: the six uses never iterate; every walk seed is in name order on both sides |
| 3 | polf: `shortest_to_pol` | tighten.py:820-875 (no forced map; `WalkLimit` tighten.py:816, raised at :858 after `limit=400000` expansions) | rulec_walk.cc:637-760 (forced map removed from `PolSetup`/`make_polsetup`; limit 400000, `*limited` at :724) ; rulec.h:500 | re-aligned |
| 4 | F' key and rule | corner_audit.py:2355-2358 (`put("F' %s" % base, {"rule": "F'", ...})`), :2313 (section `^([A-Z]'?)\. `), :2317 | rulec_verdict.cc:1267-1270; rulec_ctx.h note_row("F'", base, ...) :1473-1542 | SAME (already m15b's) |
| 5 | F' row text | tighten.py:2838-2867 (`print("F'. a fast-rise line is filled before its input can fall again")`, rows `"%s %d links filled %d reusable %d guard %d margin %d"`) | rulec_ctx.h:1542 (`"%s %d links filled %s reusable %s guard %s margin %s"`, the compat roundings), rulec_rules.cc:146-156 (F' printed right after F) | re-aligned to research's text |
| 6 | F' formula = `audit_oneside(rise=True)` | tighten.py:941-955 (`audit_fastrise`), :956-1050 (`audit_oneside`: t_exit :1023, WalkLimit :1030, `src not in reaches(edges, tail, ())` :1038), `reaches` :1051 | rulec_ctx.h:1455-1545 (`rule_fprime`: t_exit :1523, WalkLimit gap :1531, `!reaches(g, tail, src)` :1535); rulec_walk.cc:613 `reaches` (DFS over every arc, polarity-blind, unlimited); rulec.h:474 | re-aligned: the exhaustive test is now research's unlimited `reaches` (m15b used the polarity-blind walk at its limit) |
| 7 | F' gate-only, sizes nothing | corner_audit.py:194 `SIZED_RULES = set("AEFHIKLBCSW")`, :215 `GATE_ONLY = {"J", "Ch", "F'"}` | rulec_size.cc:169-173 (`sized_rule`: one letter of AEFHIKLBCSW: F' was never sized), :214 (GATE_ONLY incl. F'); rulec_verdict.cc:564 (F' gates like F / W unless F'-nopath) | SAME in effect (already gate-only); comments re-pointed |
| 8 | F' gaps and kinds | corner_audit.py:547 (`"-- not audited"` -> F'-unmeasured), :548 (`no path back to its input \(exhaustive\)` -> F'-nopath), :562 (F'-unmeasured why), :1079-1081 (F'-nopath COVERED why); tighten.py:930 `NO_PATH_BACK` | rulec_ctx.h:1473,1525,1531,1536,1538 (the five gap texts); rulec.h:571 `FPRIME_NOPATH`, :605 `fprime_nopath`; rulec_verdict.cc:590 (why), :1269 (kind), :1520 (COVERED why) | re-aligned: texts byte-equal to research's (unit cases p3, p5, p6, p7, v4, v5, v7a/b) |
| 9 | elem_arc on EVERY through-cell hop | tighten.py:829-871 (`elem_arc(inst, out)` :842 = min of `arc_later` over the output's same-instance in-arcs, memoized per walk in `emin`; charged at :871 whenever `through`) | rulec_walk.cc:679 (`elem_arc` lambda, memo per call) and :751 (`ps_t v = t + (through ? elem_arc(d) : W[k])`) | re-aligned: no LUT set, no forced-polarity condition |
| 10 | elem_arc's in-arc set | tighten.py:844-846 (`back.get(out)` with `pin_split(p)[0] == inst`, arcs `x == out`) | rulec_walk.cc:679-690 (in-arcs of `out` from pins of the same instance) | SAME |
| 11 | sdf_unescape parts 1-2 | tighten.py:342 `unescape`, corner_sdf.py `unesc`, arb_fork.py `unesc` | rulec_graph.cc:78, rulec_round.cc / rulec_arb.cc unesc | SAME (land.sh) |
| 12 | other changed functions | tighten.py `main` (F' print), corner_audit.py `fr` (worker's audit_fastrise), `gap_triage`, `parse_logs`, `walk_floor` (:1790/:1824 stop_order), `worker` | covered by points 2, 4-8; no other C++ twin moves | read |

No knob: `Options::polf / fprime / elem_arc`, `RoundConfig` fields, and the drivers' `--no-polf / --no-fprime /
--no-elem-arc` are gone ("a fix is just fixed"); polf, F' and every-hop elem_arc always run.

## Do 3: REV / REV34, refusals, the literal

* `RESEARCH_PIN` = `RESEARCH_PIN34` = `"6b2bd388111 (v34.1d's rule part, rule code 349d36eebe26)"` (rulec_round.cc:403,
  :435); REV / REV34 re-pointed for the three moved files (rulec_round.cc:415,419,420 and :439,443,444, values as Do 1).
* The farm build has no test define: the `#if RULEC_TEST_TREE_*` blocks and the `check_research_rev_of` override are gone
  from rulec_round.cc (only comments name them: family.cmake:46, rulec_round.cc:401); `build/m15{,c,t}/CMakeCache.txt`
  have `RULEC_ROUND_DEFS:STRING=` empty.
* Refusals (`scratch/m15/drv_m15.sh`, `rulec_round` on land.sh's tm_r1 reference round with `SZ_R` = each tree; out
  `runs/m15/v2/drv/refuse.txt`):

  | SZ_R tree | research | rc | names |
  |---|---|---|---|
  | runs/s11t/res | ea5c9fd7c4c unpatched | 3 | npnr-m13 |
  | runs/rw/res | ea5c9fd7c4c + rw (203da2033c2) | 3 | npnr-m13 |
  | runs/v341b/res | c2d4f478bc3 | 3 | npnr-m12 |
  | runs/m5c2/res1a | c100d8aad54 | 3 | npnr-m10 |
  | runs/m14/res | ea5c9fd7c4c + sdf_unescape_all (v34.1c, m14's tree) | 3 | **npnr-m14** (m15's new refusal) |
  | runs/polf/res2 | ea5c + polf only (no un-escape) | 3 | by hash: corner_audit.py, corner_sdf.py, tighten.py, skew.py, ... differ |
  | runs/m15/res | m15pre's combined test tree | 3 | by hash: corner_audit.py, tighten.py, skew.py differ from 6b2bd388111's |
  | runs/m15/res2 | 6b2bd388111 | 0 | size_step round 1: short 5, 44 lines changed |

  The ea5c / rw / v341b / m5c2 lines are SAME as m14's refuse.txt (paths, times, pin masked).  m15's refusal
  (rulec_round.cc:1213-1219, when the tree's REV34 equals m14's, `check_research_rev_of(cfg.res, 7)`):
  `SZ_R <tree> is research ea5c9fd7c4c + sdf_unescape_all (v34.1c + the un-escape), whose rule F walks blind to the
  transition's polarity, with no rule F' and no elem_arc, and whose find_chains and level-walk seeds order ties by CPython's
  set order: this build follows research 6b2bd388111 (v34.1d's rule part, rule code 349d36eebe26: polf, rule F' gate-only,
  elem_arc on every through-cell hop, name orders); npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all`.
* **The literal (farm fingerprint NPLIT, the 15th):** `npnr-m14 is the build for ea5c9fd7c4c + sdf_unescape_all` -- one
  string literal piece in the source (rulec_round.cc:1219).  `scratch/m15/literals_m15.sh` (out runs/m15/v2/literals.txt):
  **LITERALS PASS**: tc/m15, tc/m15c, tc/m15t carry 15 / 15; tc/m14* 14 / 15 (m15's own absent), tc/m13* 13 / 15, tc/a21
  and the installed binary 0 / 15.  It also shows "this build follows research 6b2bd388111", "no path back to its input
  (exhaustive)" and "this port does not match it" present in tc/m15*, and m15pre's "npnr-m15 pre-build" and the old "npnr-m12
  and npnr-m13 do not match it" absent; hook names in the flow / compat builds unchanged from m14's (RULEC_TRACE, nojson,
  so_dip_plant, so_c_plant).
* Patch: `repo/npnr/patches/m15/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m15`, 34406 lines (68 files, +33576
  / -15), **sha256 40295190315936d3d7f7230a8149a204468b88068917b54bf05bc4a4459aded2**.  `scratch/m15/srcchk_m15.sh`
  (upstream bfdeaf7c + repo/patches/nextpnr-xilinx-*.patch + this patch vs npnr-m15's tree): diff -r rc 0, 1080 files, 0
  diff lines.

## Do 4: builds (scratch/m15/builds_m15.sh, -j4 on CPUs 2-5, nice 10; log runs/m15/v2/builds.log)

| toolchain | build | defines | sha256 of nextpnr-xilinx | toolchain.sh (repo/ and res2) |
|---|---|---|---|---|
| tc/m15 | build/m15 (272 s) | flow (none) | `45dd5ccbebff744a05e43d263ae8ba966267c6741ea9129706b444b1e6578e21` | 10 ok, 10 ok |
| tc/m15c | build/m15c (329 s) | -DRULEC_PY_COMPAT | `9e73a73ec31cd475eaf0cf65147c00683fa0517a7b5fd682fad327d9780b2406` | 10 ok, 10 ok |
| tc/m15t | build/m15t (284 s) | -DRULEC_PY_COMPAT -DNPNR_TEST_HOOKS (as m14t) | `f36c09baebc351163868e110b138d831830f6829bd0831a6762110df3d56d8b3` | 10 ok, 10 ok |

0 warnings in xilinx/ (206 warning lines, all outside xilinx/, as m14's); version string `0.9.2-261-gc082ee83`; build ==
tc.  build/m15pre*, tc/m15pre* deleted.  The standalone drivers (runs/m15/npnr/xilinx/rulec, `make all polf_test
RULEC_DEFS=`) built with 0 warnings.

## Check 1: rows (compat drivers) = research's Python at 6b2bd388111, the 15 rounds

`scratch/m15pre/land.sh 6b2bd388111 --rows runs/m15/npnr/xilinx/rulec` (c082ee83's standalone compat drivers rulec_size
and rulec_round_compat; research's Python through scratch/m15pre/refm15_lf.sh = so_dump.py on runs/m15/res2,
PYTHONHASHSEED=1), split into streams by `scratch/m15/rows_stream.sh` (pipe_v3/v4/v5.sh), tm_r1 re-run C++-side with the
committed drivers by `scratch/m15/cxonly.sh` against its kept reference.  Both corners, every family (E A B J C Ch S W F F'),
polf, F' and every-hop elem_arc on (no knob).  Each round: cmp15.sh (every checked row of every sizer run, verdict.tsv,
sizes.vh, negative_sized, the A'j dip records) and round15.sh (rulec_round_compat's round file against the Python's:
`cur sizes.vh`, per corner sizes.vh / negative_sized, merged sizes.vh, negative_sized before and after the dip gate,
joindip.tsv, dip.tsv, chains.tsv, status.txt, verdict.tsv).  Log runs/m15/land/6b2bd388111/rows.log; table by
`scratch/m15/chk1_table.py`:

| round | ref status | cmp RESULT SAME | F slow / fast | F' slow / fast | W slow / fast | round file (rulec_round_compat) |
|---|---|---|---|---|---|---|
| tm_r1 | short 5 | 2/2, 0 DIFFER lines | 670/670 / 670/670 | 2345/2345 / 2345/2345 | 536/536 / 536/536 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| tm_r2 | short 18 | 2/2, 0 DIFFER lines | 504/504 / 546/546 | 144/144 / 156/156 | 576/576 / 624/624 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| tm_r3 | short 15 | 2/2, 0 DIFFER lines | 483/483 / 504/504 | 138/138 / 144/144 | 552/552 / 576/576 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| tm_r4 | short 15 | 2/2, 0 DIFFER lines | 483/483 / 504/504 | 138/138 / 144/144 | 552/552 / 576/576 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r1 | short 60 | 2/2, 0 DIFFER lines | 1224/1224 / 1224/1224 | 3168/3168 / 3168/3168 | 864/864 / 864/864 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r2 | short 8 | 2/2, 0 DIFFER lines | 1008/1008 / 1008/1008 | 720/720 / 720/720 | 864/864 / 864/864 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r3 | short 7 | 2/2, 0 DIFFER lines | 1008/1008 / 1036/1036 | 720/720 / 740/740 | 864/864 / 888/888 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r4 | short 5 | 2/2, 0 DIFFER lines | 980/980 / 980/980 | 770/770 / 770/770 | 840/840 / 840/840 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r5 | short 23 | 2/2, 0 DIFFER lines | 1078/1078 / 1078/1078 | 847/847 / 847/847 | 924/924 / 924/924 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| pr_r6 | short 5 | 2/2, 0 DIFFER lines | 980/980 / 980/980 | 770/770 / 770/770 | 840/840 / 840/840 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| cl_r1 | short 38 | 2/2, 0 DIFFER lines | 8470/8470 / 8365/8365 | 38236/38236 / 37762/37762 | 9196/9196 / 9082/9082 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| cl_r4 | short 31 | 2/2, 0 DIFFER lines | 6690/6690 / 6750/6750 | 1338/1338 / 1350/1350 | 8474/8474 / 8550/8550 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| if3_r1 | short 29 | 2/2, 0 DIFFER lines | 1740/1740 / 1755/1755 | 5452/5452 / 5499/5499 | 1624/1624 / 1638/1638 | not compared (land.sh skips if3_r1's round, as m15pre) |
| a1_r1 | short 9 | 2/2, 0 DIFFER lines | 4056/4056 / 4056/4056 | 17316/17316 / 17316/17316 | 4368/4368 / 4368/4368 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |
| lf_r1 | short 8 | 2/2, 0 DIFFER lines | 1168/1168 / 1168/1168 | 2774/2774 / 2774/2774 | 876/876 / 876/876 | rc 0, 14 SAME / 8 DIFFER = the in-net candidate list only |

rounds all SAME (rows both corners, round file = the known list only): 15 of 15 run

* **15 / 15 rounds SAME**: every F, F' and W row equal at both corners (e.g. cl_r1 38236 / 37762 F' rows), 0 rows in one run
  only, 0 DIFFER lines; verdict / sizes / negative_sized / merge / dip gate / status SAME; the round file differs only in
  the known in-net candidate list (netsplit_cands.json, netsplit.json, signoff.txt per corner, the C++ subset named since
  m9).
* **Prime r5 / r6 (the question):** research's Python at 6b2bd388111 gives `F bridge_i.udut.udivui0.udly` = **15159 SLOW /
  6612 FAST** on pr_r5 and pr_r6 (base-run dumps ref/pr_r{5,6}/dump_*/_1.json), where m15pre's combined-tree Python gave
  15987 / 6976: the same -828 / -364 move our elem_arc makes (the DSP48E1 and SELMUX2_1 through-hops charged their output's
  smallest same-instance in-arc).  The C++ rows equal the Python's; neither side is wrong -- m15pre's reference charged
  elem_arc only on the polf-forced hop, research's landed rule charges it on every through-cell hop (tighten.py:871).
* F' on these rounds: 0 F'-unmeasured, 0 F' rows below slack; the F'-nopath (COVERED) lines per corner: 1 on tm_r1,
  pr_r1-6, cl_r1, if3_r1, a1_r1; 3 on lf_r1; 0 on tm_r2-4 and cl_r4.
* Statuses equal m15pre's reference on all 15 (tm 5 / 18 / 15 / 15, pr 60 / 8 / 7 / 5 / 23 / 5, cl_r1 38, cl_r4 31, if3_r1 29,
  a1_r1 9, lf_r1 8).
* The Python reference cost (per corner, wall, on a loaded desktop): tm ~300 s, lf 97 s, pr 900-1540 s, cl 870-940 s, a1
  1060 s, if3 1950 s, against m15pre's 230-1330 s.  The references are kept in runs/m15/land/6b2bd388111/ref (426 MB) so
  that the C++ half can be re-run in seconds (`scratch/m15/cxonly.sh ID...`).

## Check 2: research's NEGs against our build

Research's NEG list (research/data/signoff/v341d/LANDING.md:23, REPORT.md:36-44, tests
research/data/signoff/v341d/tests/test_v341d_rule.py) ported to the C++ unit level: `scratch/m15/unit/mkcases_m15.py`
writes small SDF / netlist cases and runs `polf_test` (the standalone driver over rulec_walk.cc / rulec_ctx.h /
rulec_verdict.cc: walk, verdict, `--reach`) on each.  Research's cases -> ours: 1 -> v1 (a through-cell hop charged the
output's smallest live arc, 290 not polf's 330); 2, 3, 3b -> v2, v3, v3b (F' rows (230, 370, +140), (1130, 370, -760),
(350, 330, -20)); 4 -> v4 (exhaustive no-path: NO_PATH_BACK); 5 -> v5 (polarity-only no-path: a gap); 6 -> p6 (past the
walk limit: research's WalkLimit text); 7a -> v7a (the F' row gates, GATE_ONLY); 7b -> v7b (no-path COVERED); 9 -> v9 (an
escaped backslash stays one); 8a / 8b (orders) at the row level below.  Plus m15b's polf / F' / elem_arc cases (c1-c8
= polf's test_rule_f_polarity.py cases 1-8, f9 = its case 9, e1-e5 elem_arc, p1-p7 F' texts and kinds).

* Our build (npnr-m15 c082ee83): **40 / 40 ok, RESULT PASS** (`scratch/m15/unit/out.txt`).
* Each NEG is a mutated copy of the C++ (`scratch/m15/unit/negmut.py`, built -O0 by `scratch/m15/unit/negs.sh` in
  runs/m15/v2/neg/NAME; results runs/m15/v2/negs_cases.txt).  Each fails where research's fails:

  | NEG (research's name) | mutation in our C++ | research's failing cases | ours |
  |---|---|---|---|
  | nohopmin | elem_arc only on the polf-forced hop (polf's walk) | 1, 3b | **v1, v3b** (+ e1-e4) |
  | nofprime | rule_fprime returns at once | 2-6, 3b, 7a | **v2, v3, v4, v5, p6, v3b, v7a** (+ v7b, f9, p1-p7) |
  | excuseall | `reaches()` always false (every None excused) | 5 | **v5** (+ p5) |
  | unsorted | find_chains / walk seeds in CPython's set order | 8a, 8b | row level, below: **DIFFERS** on cl_r1 and lf_r1 |
  | oldunesc | unescape drops every backslash | 9 | **v9** |

  polf's five NEGs: blind (shortest_to, no polarity) fails c1 c4 c6 e1-e4 f9 p5 p7 v1 v3b v5; notap (every one-sided tap
  refused) c2 c3 c5 f9; nobinate (an arc missing from the unate map keeps one polarity) c3 p6; nomin (`v = t + W[k]`, no
  element minimum) c6 e1-e4 v1 v3b; notwin (arcs not read through arc_later) is not portable here: the C++ walk reads the
  array it is given (rule F / F' pass the corner's EARLY array, rulec_ctx.h:1401 / :1529); case c1-7 "every arc at half
  (twin) = 450" passes, and check 1's corner rows cover it.
* unsorted at the row level (`scratch/m15/neg_unsorted.sh`, out runs/m15/v2/neg_unsorted/): npnr-m15's rulec_size with
  CPython 3.12's line / set orders (`ORD=cpython`, the C++'s emulation of HEAD's order) against research's Python at
  6b2bd388111 on the two tie rounds.  cl_r1: SLOW **RESULT DIFFERS**, sizes.vh DIFFER (the shrink probes different lines on
  ties: 242 runs each, 217 matched, 25 only-Python, 25 only-C++; every matched row equal), FAST SAME; merged sizes.vh
  DIFFER.  lf_r1: SLOW RESULT DIFFERS (73 runs, 68 matched, 5 / 5 one-side), sizes.vh DIFFER, FAST SAME; merged DIFFER.  With
  name order (the build) both rounds are SAME 2 / 2 (check 1).

## Check 3: F' gate-only

**3a: if_loop_3 s3 round 1 = research's gate-only rerun, byte for byte.**  `scratch/m15/lanes_v2.sh if3s3`: an
in-process lane, tc/m15c, tree runs/m15/res2, spec research/data/validation/specs/x2/if_loop_3_s3.spec.  Its round-1 route
is research's: **arcs.tsv c7141c40 = research's** (REPORT.md:256-257; routed.json 1f6a478b here vs f2a50ced there, the
creator / path strings).  Round 1's rule_slow proposal against research/data/signoff/v341d/census/r1_sizer/:

* `sizes.vh`: every `define` SAME as `gate_sizes.vh` (931e7a81 = `head_sizes.vh` = HEAD's); the files differ only in the
  header comment's path (ours 5ed60749).  Against `full_sizes.vh` (F' sized, f18fdf88): DIFFER in exactly research's 5
  lines (N13__2, N22__0, N36__0, N42__0 `_FOLINK` 1 there vs 3 here, `UCONTROL_MERGE3_OLINK` 1 vs 2).
* `lines.tsv` SAME as `gate_lines.tsv`; `negative_sized.tsv` SAME as `gate_negative_sized.tsv`.  (`signoff_rows.tsv` is not
  written by the in-process round.)
* The lane: 4 rounds, all in-process (183.8 s), 0 fell back; final round 4 clean 0, sdf ae6b785e, fasm 5177a284, 1010
  elements, bench_clock 84.37; lane 762 s.

**3b: test_memory_10 s2, tc/m15c in-process = research's step at 6b2bd388111, round for round.**  Lane `tm_c` (tc/m15c,
research/data/suite/board/tree/test_memory_10_s2.spec, tree runs/m15/res2): 3 rounds all in-process (76.6 s), 0 fell
back; round 1 short 1 (down 62, removed 150), round 2 short 1, round 3 clean 0; final sdf 5a313643, fasm 441a4c48.  Lane
`tm_s` = the same with tc/m14, which refuses 6b2bd388111 by hash in all 3 rounds (`IN-PROCESS ROUND FAILED (not supported:
SZ_R ...: research/tools/corner_audit.py differs from research ea5c9fd7c4c + sdf_unescape_all ...`), so each round is
research's own size_step.sh (Python) at 6b2bd388111: the same rounds, final sdf 5a313643, fasm 441a4c48.
`scratch/m5b/cmp_round.py tm_s tm_c`: **VERDICT SAME (0 differences)**; every round's chains.tsv, status.txt, sizes.vh,
sizer.log, ca/rule/sizes.vh, ca/rule/negative_sized.tsv, race*.txt, routed.json, arcs.tsv, specs/ equal.  (The final
routed.untrimmed md5 differs, f0cf60a1 vs feaa9eed, only by the json's creator string, the binary's version: both
6787c55c with it masked.)

**The flow build.**  Lane `tm_f` (tc/m15, full precision, canonical orders): 3 rounds in-process (51.1 s), the same
rounds, final sdf 5a313643, fasm 441a4c48; `cmp_round tm_s tm_f`: **VERDICT SAME (0 differences)** -- on this lane the
flow build's full-precision rounding moves nothing.
Lane `if3s3_f` (`scratch/m15/if3f.sh`, 3a's lane with tc/m15): 4 rounds in-process (81.4 s), the same rounds, final sdf
ae6b785e, fasm 5177a284 = tc/m15c's.  Per round (the text files prune_lane keeps): status, chains, sizes.vh, both corners'
sizes.vh and negative_sized equal; round 1's rule_slow lines.tsv differs in 4 lines, only in the slack estimates of
intermediate PAD steps (e.g. `PAD 338->538 for A bridge_i.udut.udivsi0 (-77749 ps)` compat vs `(-77718 ps)` flow; `PAD
406->606 for A'm bridge_i.udut.umux3` -101801 vs -101803): full-precision rounding, no proposal moves.

## Check 5: the farm gate (scratch/farmcopy/gate_local.sh tc/m15 m15, the gate part only; never copy_tc.sh)

`== gate m15: 45dd5ccbebff744a`; toolchain.sh rc 0, 10 ok; binary_search s1, sizer off: **bench clock 91.02**, board_rebuild
**sdf 27c6fabb** (not 49bac850); **GATE PASS m15** (runs/gate/gate_m15.txt, runs/m15/v2/gate_m15.txt).  The gate checkout
was removed through git and runs/gate/m15 deleted.

## Check 4: no environment, hold fix, refusals, hook faults

* **No environment = tc/a21:** `npnr/data/holddyn/run_task.sh m15_m152_off 152 tc/m15` (mul_example s2, x2, staged by
  scratch/v34b/stage_m152.sh; no NEXTPNR_ / RULEC_ / XRAY_RC_ / BD_ variable): status OK, **hold FAIL -186.0 ps** (13
  exact failures), **fasm e71f3953af2f** = tc/a21's; the result line equals m14's (runs/m14/d_keep/off_result.txt) with
  nextpnr= masked.
* **NEXTPNR_HOLD_FIX=1:** **hold PASS** (exact 0.0 ps, 0 exact failures), fasm 4c9d7a44fa27; equals m14's fix result
  (nextpnr= masked).  The staging's manifest check shows the two path-only files (est.txt, export.log) as m14's did, then
  OK.  runs/holddyn (made by this step) and its worktree were removed afterwards; results in runs/m15/v2/d_keep/.
* **Refusals:** as Do 3 (ea5c / rw -> npnr-m13, c2d4 -> npnr-m12, c100 -> npnr-m10, m14's tree -> npnr-m14, polf and
  m15pre's combined tree by hash, 6b2bd388111 rc 0).
* **Test-hook faults (tc/m15t):** lane `tm_t_e4` with `XRAY_RC_NEGCTL=unresolved NEXTPNR_SIZER_INPROC_FAIL=3:nojson`: round
  1's in-process xray refuses (1 routing element did not resolve; "nothing is written in-process") and falls back, round
  3's planted missing JSON falls back, round 2 runs in-process (1 ok, 2 fell back); "TEST BUILD (NPNR_TEST_HOOKS)" logged;
  `cmp_round tm_c tm_t_e4`: **VERDICT SAME (0 differences)**, final sdf 5a313643, fasm 441a4c48.
* **Parallel-arc hook** (drv_m15.sh `pa`, rulec_size on the tm_r1 step's rule_slow with a duplicated INTERCONNECT line into
  bridge_i.udut.udivui0.uhold$LUT5/A4): dup and the planted `RULEC_NEG_ACKCUT=P` both rc 1 with "parallel arc(s) into the
  joined pin ... this port does not match it (the round runs the step)", no verdict.tsv; plain rc 0, verdict.tsv SAME as
  the step's.

## Predictions (scratch/m15/PREDICT.txt, written before any check) scored

| # | prediction (confidence) | outcome |
|---|---|---|
| P0 | REV 3/16, REV34 3/17 move (corner_audit, tighten, skew) | right (seen in land.sh before writing) |
| P1 | F' texts / no-path change only gap rows; 0 F'-unmeasured; the no-path lines stay F'-nopath under unlimited reach (90 %) | right: 0 F'-unmeasured and 0 gating F' rows on every round run; F'-nopath COVERED lines per corner: 1 (tm_r1, pr_r1-6, cl_r1, a1_r1), 3 (lf_r1), 0 (tm_r2-4), 0 (cl_r4), 1 (if3_r1); rows equal to the Python's |
| P2 | F' already gate-only in the port; no sizing change (90 %) | right (sized_rule one letter; 3a's 5 lines kept) |
| C1a | rows SAME on 15/15 (70 %) | right: 15 / 15 (all rounds run, despite the Python's 3-6x cost) |
| C1b | verdict / sizes / negative_sized / merge / dip / status SAME (70 %) | right on every round run |
| C1c | round file: only the in-net candidate list DIFFERS (75 %) | right on every round run (14 SAME / 8 DIFFER, the 8 = netsplit_cands.json, netsplit.json, signoff.txt per corner) |
| C1d | prime r5 / r6: research's Python moves F udivui0.udly by the same -828 / -362 (80 %) | right: 15987 -> 15159 SLOW (-828), 6976 -> 6612 FAST (-364 against m15pre's 6976 reference) in research's Python, rows equal |
| C1e | the Python at 6b2bd388111 differs from m15pre's combined-tree reference only by elem_arc / F' rows; statuses unchanged (75 %) | statuses right: every round run has m15pre's reference status (runs/m15/ref.log: tm 5 / 18 / 15 / 15, pr 60 / 8 / 7 / 5 / 23 / 5, cl_r1 38, a1_r1 9, lf_r1 8, cl_r4 31, if3_r1 29); the rows were not diffed one by one against m15pre's reference (deleted for space after the udivui0 read) -- half scored |
| C2a | our C++ passes the ported cases (70 %) | right: 40 / 40 |
| C2b | each NEG fails exactly research's cases (60 %) | right for nohopmin, nofprime (case 6 = p6), excuseall, oldunesc, unsorted (row level); every NEG also fails some of m15b's extra cases, as expected |
| C3a | if3 s3 round 1 proposal byte-equal to research's gate-only (60 %; feared the route was unavailable) | right: same route (arcs.tsv c7141c40), sizes.vh defines / lines.tsv / negative_sized SAME |
| C3b | one in-process lane = research's step round for round (75 %) | right: tm_c and tm_f VERDICT SAME vs tm_s |
| 5 | gate: sdf 27c6fabb at 91.02 MHz (90 %) | right: GATE PASS |
| 4 | no env = a21, HOLD_FIX PASS, refusals, hook faults (85 %) | right |
| B | builds: 0 warnings in xilinx/, toolchain.sh 10 ok x3 (90 %) | right |

## Open items

* None of check 1's rounds was dropped, but research's Python at 6b2bd388111 is 3-6x slower than m15pre's reference (F' =
  audit_oneside on every FASTRISE line, each a walk of up to 400000 expansions plus `reaches`, and elem_arc on every hop):
  pr rounds took ~16-32 min instead of 5, cl_r1 ~40 min.
* GAP_GATE_WHY's F'-unmeasured text says "rule F', sized" although F' is gate-only at 6b2bd388111
  (corner_audit.py:562); ported as research wrote it (the text is a key the verdict compares).  Worth a word to research.
* notwin (a polf NEG) is not portable to polf_test: the C++ walk reads the corner array its caller passes.
* runs/m15/res (m15pre's combined test tree, a git worktree made before this run) is left in place; it is no longer needed
  by npnr-m15 (refused by hash) -- remove it with `git -C repo worktree remove --force` when nothing reads it.
* runs/m15/res2 (made by this run, research 6b2bd388111 + build/frontend) is kept for the farm request and later lanes.
