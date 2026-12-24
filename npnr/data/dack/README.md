# dack: research v34.1b's divack4 (formal A119 ACK CUT + D12) in the C++ sizing round

Helper run of 2026-12-24 (UTC) for afpga-npnr. Research's divack4 at c2d4f478bc3 (rule code 9e84d69e6af3) ported into
nextpnr-xilinx's in-process round (`xilinx/rulec/`), on local branch **npnr-dack** (worktree `runs/dack/npnr`, from
npnr-v341b 0951e291). npnr-m11 not touched. Nothing pushed; nothing committed in repo/.

**Result.** The port is complete for everything divack4 needs: ack_cut (S, J, X, R, A, the H worst-row rule), its
decisions and their lines, install_ackcut's walk cut (in the level engine, for every longest walk launched at a cut C
node) and D12; the uhold$LUT5 refusal is gone, and nothing divack4 needs still refuses. Against research's Python
step at c2d4f478bc3, the C++ gives the same verdicts, sizes, negative_sized rows, ACKCUT lines and audit rows on every
round checked: divui (3 rounds, no decision), divmodu (3 rounds, decides, no walk cut), divmods (4 rounds, two
candidates, decides), prime (4 rounds, decides, and the cut changes a size: uori0 151 with the cut, 632 without),
digitdiv round 1 (no decision). In-process lanes with
tc/dackc give the step's rounds and the same final sdf / fasm on divmodu, prime, divmods, digitdiv and test_divui, 0
rounds fell back; digitsum and if_loop_3 (and prime with the flow build tc/dack) also run every round in-process.
Research's own tests: 17 / 18 byte-equal (the 18th differs only in an exception's class name), D12 4 / 4.

Deliverables: the patch `repo/npnr/patches/dack/npnr-async-timing.patch` (`git diff e79c6b16 npnr-dack` at 16eb9da3;
sha256 below), tc/dack and tc/dackc (sha256s in check 6), the scripts in scratch/dack/.

## What was ported (commits on npnr-dack)

| commit | what |
|---|---|
| 71dfd963 | the port. `rulec_ackcut.cc` (new): corner_audit's `ack_cut` / `_ack_cut` (S: the ack's entries from L's own pins only into `<unit>.uhold$LUT5`, its non-own sinks exactly the two halves, same site / same pin from the routed JSON's NEXTPNR_BEL and connections; H: rule H at the link, none or worst < 0 refuses), `_ackcut_checks` (J: one live non-ack input of the LUT5, one non-constant driver, the joined driver enters L's D cone only there; X: every capture of O5's cone a D pin of L's latches -- a pin into a stop, or a dead end that is no SDF input and no SLICE_LUTX; R: `int(round(glo (d6 + L + d0) - ghi d1)) >= 0`, d1 at MAX, d6 / d0 through arc_later, L = shortest_to on the must-be-later side; A: rule A at the unit present and `>= max(0, int(round(ghi (wire + dmax) - glo (dc + den + dg))))`, the D-pin drivers rule A's peers), each failing closed with the Python's own words; `_hrows_from_log` (section H / A rows, a repeated label keeps its **worst** row); `ackcut_decisions` (candidates: C nodes of links whose own pins drive an input of a uhold$LUT5; one decision per candidate per run, after tighten, as worker() calls install_ackcut right after T.main); `install_ackcut` (the level engine walks every LONGEST walk launched at a cut C node without the cut arcs: rule E's select walks, A' / A'm, A'j -- LevelSpec::cut, its own key; earliest walks never cut); **D12**: rule_i_cross's one-edge call walks the data leg from up without the cut arcs (Timing::walk with a cut) and adds "; data leg: the ack cut at <up> (formal A119 D12)"; the decision lines `ACKCUT CUT|REFUSED at <C node>: <why>` (once per (C node, text) per sizing, as `_ACKCUT_SAID` per process) into rulec_size's OUT/ackcut.txt and the round's ca_<corner>.txt. M4: a run state whose decisions differ replays no unit after them (View::ackdec_dirty). **run_so and run_band no longer refuse a `<unit>.uhold$LUT5` cell.** |
| 0d158e05 | `ackcut_cli` (driver: ack_cut / rule_i_cross on a constructed SDF + routed JSON), RULEC_NEG_ACKCUT=E (the A check raises), RULEC_DEBUG_FOREIGN (the C++ twin of CA_DEBUG_FOREIGN: ackcut_decisions' inputs and candidate count, A''s foreign refusals in the Python's words), Ctx::ix_prepare |
| fd001e4a | ackcut_cli `--hrow` (H rows in order, through section_rows) and `--a-frac / --a-min` |
| 88a95598 | RULEC_NEG_ACKCUT=C (no walk cut; test hooks only) and the level engine's cut walks in RULEC_DEBUG_FOREIGN |
| 16eb9da3 | .gitignore: ackcut_cli |

Negative-control hooks (only with NPNR_TEST_HOOKS, i.e. the Makefile drivers and test builds; inert in tc/dack and
tc/dackc): RULEC_NEG_ACKCUT = J / X / R / A (that check off), H (a repeated H label keeps its last row), D (no D12),
C (no walk cut), E (the A check raises).

Nothing refuses any more for divack4: every part of it that the round meets is ported. Documented divergences (none
met by any input here): the S / J checks read the graph's distinct predecessor list where install_ackcut builds a
list with one entry per parallel arc (only a parallel arc into the joined pin could tell; the routes here have none:
0 duplicate (src, dst) pairs in every round's arcs.tsv of prime, divmodu and divui), so this is not a refusal; the A check's message
lists D-pin drivers in name order where the Python iterates a set; an exception's note names std::exception, not the
Python class; the H / A rows are the C++'s own rows (their margins are integral in the sign-off; in the band round
the flow build's full-precision margin could differ from the log's printed integer only at a sub-ps sign boundary);
install_ackcut decides per walked graph, the C++ once per run on the run's graph (I expect these to be the same
graph in the sign-off, where the walkers walk the run's corner graph; not proven, but every row and decision on
prime, where cut walks happen, is equal).

## Check 1. Fixture runs/v341b/divui (test_divui s1, 3 rounds): PASS, and no decision on either side

References: research's Python at c2d4f478bc3 re-run on each round (`scratch/dack/refdack.sh dv_rN`: the round's
xray SDF made again by xray_delay.py, arcs.tsv equal to the lane's; signoff_size.py at SLOW and FAST through
scratch/m5c/so_dump.py, merge_rules.py, --dip-gate, the R! tail). Its verdict.tsv, negative_sized.tsv and
signoff_rows.tsv equal the step's recorded ones at both corners on all 3 rounds (18 / 18 files), so the dumps are
the step's.
- **rulec_size --signoff, compat** (`scratch/dack/cmpdack.sh dv_rN "slow fast" c`), every round, both corners:
  verdict.tsv SAME as the step's (7 / 7 / 6 lines), signoff.txt SAME, sizes.vh SAME (3 defines), negative_sized
  SAME (1 / 1 / 0 rows), merged sizes.vh SAME; every audit run matched (r1 15, r2 4, r3 4 per corner) with every row
  equal (A: 15 / 4 / 4 checked rows (b) equal; other 30 / 8 / 8 equal; families E, A, B, J, C, Ch, S); jd records
  equal. ACKCUT lines: step 0, C++ 0 (OUT/ackcut.txt) at every round and corner.
- **In-process compat round** (`scratch/dack/rounddack.sh dv_rN c`: rulec_round_compat, research hash check on),
  every round: cur sizes.vh, per-corner sizes / negative_sized / netsplit(_cands).json / jd / signoff.txt / verdict.tsv,
  merged sizes.vh, merged negative_sized (with the R! row), joindip.tsv, dip.tsv, chains.tsv (= size_io.py chains on
  the Python's merge) and status.txt all SAME (status short 2 / short 2 / short 1; the step's own r3 is "clean 0"
  because the lane ran the race check, AUTO_RACE_Z=4.5, which neither side runs here: the R! row, as in v341b).
  ACKCUT lines of the round's ca_<corner>.txt: 0 = the step's 0, both corners, every round. 27-33 s wall per round
  against the Python's ~200 s per corner.
- **ack_cut makes no decision, and the C++ agrees why** (`RULEC_DEBUG_FOREIGN`, the C++ twin of corner_audit's
  CA_DEBUG_FOREIGN, on round 1): the C++ logs `ACKCUT-inputs of bridge_i.udut.udivui0.uhold$LUT5: driven by
  ['$PACKER_GND_DRV/Y', '$PACKER_VCC_DRV/Y', '$abc$23218$auto$blifparse.cc:557:parse_blif$23236/O6',
  'bridge_i.udut.udivui0.ujoin.u.genblk1.g2.u.u/O6']` and `ACKCUT-candidates 0` (no link's own pin drives the half:
  the ack arrives through an abc-renamed LUT, the RTL's `out0_ack` port), and its A' refusal line is byte-equal to
  the Python's (v341b's runs/v341b/x3/ackcut_<c>.log): `A' refused at bridge_i.udut.udivui0: foreign
  $abc$23218$auto$blifparse.cc:557:parse_blif$23236/O6 (stop False; outside starts ['ps7_i/FCLKCLK0'])`, the only
  distinct line on each side at both corners (Python 16 lines per corner; C++ 15 over its 16 runs, which log the
  candidate lines 16 times; which run logs no A' line was not examined (likely an M4 replay); distinct lines equal).
Files: runs/dack/cx_dv.txt, runs/dack/rnd_dv.txt, runs/dack/cx/dv_r1/foreign_<c>.log, runs/dack/ref/dv_rN/.

## Check 2. Research's own divack4 tests through the C++: PASS (17 / 18 byte-equal; 4 / 4)

`xilinx/rulec/ackcut_cli` (new driver) runs Ctx::ack_cut / Ctx::rule_i_cross on a design given as an SDF (MAX; MIN
for the twin) and a routed JSON. `scratch/dack/ackcut_tests.py` imports research's ackcut_checks_test.py, writes each
case's own design() as SDF + JSON (twin: a MIN SDF at w // 2, as the test's arc_later / shortest_to), runs the
test's own run() and the C++, and compares the cut (arc set) and the note byte for byte;
`scratch/dack/ixd12_tests.py` does the same for ix_d12_test.py (its design built by the same calls; tighten's own
req_guard 0.2 / 200, SLACK 0).
- ackcut_checks_test.py, 16 cases: **15 byte-equal** (POS, POS-T, NEG-J, NEG-X, NEG-X2, NEG-R, NEG-RT, RT-1SDF, NEG-A0,
  NEG-AN, NEG-AB, NEG-AT, NEG-AP, AT-1SDF, NEG-H: same decision, same arc, same note). NEG-EXC (the A check raises):
  same refusal, note differs only in the exception's name: Python `ack cut check raised RuntimeError: injected`,
  C++ `... raised std::exception: injected` (C++ cannot name the class; the hook is RULEC_NEG_ACKCUT=E).
- Two cases added here (not in research's file): H-DUP / H-DUP2, rule H's label printed twice (-1 and 300, either
  order), the Python reading them with `_hrows_from_log`, the C++ with `--hrow` through Ctx::section_rows("H") as the
  round does: both refuse (`rule H at top.ulink_a: margin -1`), byte-equal.
- ix_d12_test.py, 4 cases: **4 / 4 equal** (margin, guard, close, data, up and note): BRANCH -6590 / 1990 / 5350 / 9950,
  CUT +1030 / 720 / 5350 / 3600 with "; data leg: the ack cut at u.ctl.u.u/O6 (formal A119 D12)", REFUSED and OTHER
  as BRANCH.
Files: runs/dack/t2.txt, runs/dack/t2/, runs/dack/t2ix/.

## Check 3. Routes where ack_cut decides: prime s1 and divmodu s1 decide (byte-equal); digitdiv s1 does not

Lanes at c2d4f478bc3 with research's Python step (`scratch/dack/lane_dack.sh SPEC NAME tc/v341b runs/v341b/res
NEXTPNR_SIZER_INPROC=1`: tc/v341b refuses every round at the uhold$LUT5 cell and falls back to the tree's
size_step.sh; flock arm.lock, CPUs 4-5).
- **digitdiv s1** (`dd_py`, research/data/suite/board/v20/digitdiv_s1.spec): 3 rounds, short 20 / short 2 / clean 0,
  final sdf 317ae861. **No decision**: no ACKCUT line in any round. The divider's z_ack comes from a fork
  (`bridge_i.udut.ufork7...g3.u.u/O6` drives uhold$LUT5/A5; the RTL's n23 goes into a fork), so ackcut_decisions has
  no candidate; the C++ agrees (`ACKCUT-candidates 0`). Round 1 checked as in check 1: rulec_size --signoff compat,
  both corners: verdict.tsv SAME (50 / 55 lines), sizes.vh SAME (76 defines), negative_sized SAME (9 / 11 rows),
  every audit run matched (70 / 75) with every row equal (A 770 / 825, E 1680 / 1800, J 280 / 300, other 6160 / 6600;
  A'j dip records 5, 20 derivations, equal), ACKCUT 0 = 0. In-process round 1 (rulec_round_compat): everything SAME
  but the in-net split's candidate list (Python 24 pairs SLOW / 26 FAST, C++ 19 / 21) -> netsplit(_cands).json and
  signoff.txt's pair count; npnr-v341b's own rulec_size gives the same 19 (checked), so this is v341b's known
  gate-neutral difference (v341b README check 2: "the in-net split's candidate list"), not the port. Rounds 2-3 of
  digitdiv were not compared (their references were stopped to give the CPUs to divmodu; the lane is pruned).
- **divmodu s1** (`du_py`, research/data/suite/board/v20/divmodu_s1.spec; **KEEP**): 3 rounds, short 6 / clean 0 /
  clean 0, final sdf de17aa27, fasm 26f23c3b. The divider's z goes straight into the pipe ulink_n4, whose first stage's
  `uack.chain.g[0].u/O6` drives uhold$LUT5/A4: one candidate, C node
  `bridge_i.udut.ulink_n4.many.stage[0].u.ctl.u.u/O6`. **ack_cut decides, at every round**, each audit run on its own
  rows (the Python prints each (C node, text) once per process; compared as distinct lines):
  - r1: 14 distinct lines per corner, all `REFUSED ... A at bridge_i.udut.udivui0: rule A margin M < max(0, bound B)`
    (the A check: rule A at the divider short, or below the bound, in every run), e.g. `rule A margin 25 < max(0,
    bound 193) (wire 655 + D->Q 58 - tail->C 336 - C->G 142 - G->Q 42)`.
  - r2 and r3: 3 distinct lines per corner, 2 CUT + 1 REFUSED: `CUT at ...stage[0].u.ctl.u.u/O6: cut 1 arc(s) into
    ['bridge_i.udut.udivui0.uhold$LUT5']; bridge_i.udut.udivui0: J ok (bridge_i.udut.udivui0.uhold$LUT5/A4), X ok (32
    captures), R margin 3346 (d1 118 d6 100 L 3243 d0 121), A margin 16462 >= max(0, 48)` (J, X, R and A all
    passing), and the base run's REFUSED at A (rule A margin -163465).
  - **C++ vs the step, every round, both corners** (`cmpdack.sh du_rN "slow fast" c`, references `refdack.sh du_rN`
    equal to the step's verdict / negative_sized / signoff_rows): verdict.tsv SAME (12 / 14, 12 / 12, 12 / 12 lines),
    signoff.txt SAME, sizes.vh SAME (13 defines), negative_sized SAME (3 / 0 / 0 rows), merged sizes.vh SAME,
    **ACKCUT lines byte-equal** (14 / 3 / 3 distinct per corner, each set's md5 equal to the step's ca_<corner>.txt's),
    every audit run matched (r1 30 / 29, r2 10 / 10, r3 10 / 10) with every row equal.
  - In-process compat round (`rounddack.sh du_rN c`), every round: all 24 comparisons SAME -- 22 files (sizes per
    corner and merged, negative_sized with R!, netsplit(_cands).json -- equal here --, joindip, dip, chains, status,
    verdict.tsv, signoff.txt) and the round's ca_<corner>.txt ACKCUT lines at both corners (14 / 3 / 3).
  - **What the decision changes: nothing on this route, on either side.** `scratch/dack/cutwalks.sh du_r2 slow`:
    research's sign-off with CA_DEBUG_FOREIGN logs install_ackcut's walks launched at C nodes -- only
    ulink_n0__0, ulink_n1__0 and ulink_n4.many.stage[1] ("no ack site"), never stage[0] -- because A' at udivui0 is
    refused first (`A' refused at bridge_i.udut.udivui0: foreign
    bridge_i.udut.ulink_n4.many.stage[0].u.uack.chain.g[0].u/O6 (stop False; outside starts
    ['bridge_i.udut.ulink_n4.many.stage[0].u.ctl.u.u/O6'])`, byte-equal in the C++), and no rule E / A'j walk launches
    at stage[0]. The C++ logs no cut walk either. The control RULEC_NEG_ACKCUT=C (decisions made, no walk cut) leaves
    every row of every run equal on r2 and r3, both corners. On divmodu the decision is made but no walk is cut;
    prime (below) is the route where the cut walks are exercised.
- **prime s1** (`pr_py`, research/data/validation/specs/x2/prime_s1.spec with its fixture MLIR; built from my own
  research worktree runs/dack/res at c2d4f478bc3, because runs/v341b/res/build/frontend has no `prime`: lane2.sh copies
  the fixture into build/frontend/prime/comp, which must exist; the frontend copied in, nothing else changed; pruned
  after its rows were written, outputs.md5 kept):
  4 rounds, short 24 / short 2 / short 10 / short 6 (the last round final), final sdf 15760e55, fasm e650e8aa. One
  candidate, `bridge_i.udut.ulink_n38.ctl.u.u/O6` (n38's uack drives uhold$LUT5/A5). **ack_cut decides and the cut
  walks matter**: r1 14 distinct lines per corner (the base run CUT, `... R margin 2903 (d1 119 d6 100 L 2801 d0
  121), A margin 105 >= max(0, -391)`, every other run REFUSED at A), r2-r4 3 per corner (2 CUT + 1 REFUSED). The
  C++ walks without `ulink_n38.uack.chain.g[k].u/O6 -> udivui0.uhold$LUT5/A5` from n38's C node (RULEC_DEBUG_FOREIGN:
  10 cut walks on r1, 44 on each of r2-r4).
  - **C++ vs the step, all 4 rounds, both corners** (rulec_size --signoff compat): verdict.tsv SAME (64 / 64, 51 / 52,
    50 / 51, 50 / 51 lines), signoff.txt SAME, sizes.vh SAME (124 defines), negative_sized SAME (12 / 1 / 0 / 0 rows),
    **ACKCUT lines byte-equal** (14, 3, 3, 3 distinct per corner). Round 1 against the re-run's dumps: every audit
    run matched (95 SLOW, 98 FAST) with every row equal (A 1235 / 1274, E 3135 / 3234, J 760 / 784, other 9880 /
    10192; A'j dip records 6, 26 derivations, equal); rounds 2, 3 and 4 likewise (71 / 71 runs matched per corner,
    A 923, E 2343, J 568, other 7242 rows equal; A'j dip records 6, equal). Merged sizes.vh SAME on r1, r2 and r4; on
    r3 it differs in one define, ULINK_N50_FOLINK 2 vs 1, which is the step's race pad ("race_pad: latch-fed steer
    split kappa below 0.13"; the lane ran the race check on r3, which neither side runs here: as divui r3's R! row).
    In-process compat rounds 1-4: sizes (cur, per corner, merged),
    negative_sized (with R!), joindip, dip, chains (85 lines), status (short 24), verdict.tsv and the ACKCUT lines
    (14 / 3 / 3 / 3) SAME (16 / 24 comparisons); only the in-net split's candidate list differs (r1 34 vs 25 SLOW, 38
    vs 29 FAST; r2 33 / 25, 37 / 29) and with it netsplit.json and signoff.txt's pair count: v341b's known
    gate-neutral difference, as on digitdiv.
  - **Who walks the cut** (`cutwalks.sh pr_r1 slow`, research's sign-off with CA_DEBUG_FOREIGN against the C++'s
    RULEC_DEBUG_FOREIGN): the Python cuts at n38 in A' at uori0 (rule_a_from_link's own ack_cut: 15 runs `ACKCUT
    bridge_i.udut.uori0 at ...ulink_n38.ctl.u.u/O6: cut 1 arc(s) ...`, the rest REFUSED at A with the same 13 texts)
    and in A'j's walk_floor (15 `ACKCUT-walk_floor at ...n38...: cut ...`); its skew.walk wrapper at n38 then sees A''s
    already-cut graph and says `no ack site (through storage only)` (15). The C++ makes the same cuts centrally: 10
    cut walks at n38 in the level engine (logged on a cache miss only, so fewer than the Python's per-call lines), and
    its A' refusal lines are distinct-equal to the Python's (`A' refused at bridge_i.udut.udivui0: foreign
    ...ulink_n38.uack.chain.g[5].u/O6 ...`). The C++ does not print A''s own `ACKCUT <parent> at <c>` debug lines
    (debug output only; the decision lines in ca_<corner>.txt are byte-equal).
  - **The cut is what makes them equal**: RULEC_NEG_ACKCUT=C (decisions, no walk cut) on r1 changes sizes.vh
    (`BD_SZ_BRIDGE_I_UDUT_UORI0` 632 instead of the step's 151: A'j uori0 can no longer be trimmed back) and 4 rows
    by -166973 ps (the runs then diverge: 74 of 95 matched); on r2-r4 it changes verdict.tsv, sizes.vh,
    negative_sized and the ACKCUT lines (r2 SLOW against the re-run: 138 rows 166.4-166.5 ns tighter, 12 runs only
    in the C++). With A off (RULEC_NEG_ACKCUT=A: every run cuts) r1's verdict changes (A'j
    uori0 -112340 no longer gates: 10 sized rows below slack instead of 11), 140 rows +167 ns. J, X, R, H, D off
    change nothing on prime (those checks pass; no duplicated H label; no Ix row at n38).
Files: runs/dack/cx_pr_r{1,2,3,4}.txt, rnd_pr_r{1,2,3,4}.txt, neg_pr.txt, cutwalk/pr_r1_slow.*, cx/pr_rN/; lane
runs/dack/pr_py (pruned, outputs.md5). The KEEP route is divmodu's du_py, the first route where ack_cut decides.
- **divmods s1** (`dm_py`, research/data/suite/board/v20/divmods_s1.spec; pruned, outputs.md5): 4 rounds, short 12 /
  clean 0 / short 2 / clean 0, final sdf b76b51b4, fasm 9bbcf57a. Two candidates (the C nodes of
  `ulink_n2.many.stage[0]` and `ulink_n3.many.stage[0]`); the step decides r1 2 CUT + 26 REFUSED SLOW, 1 CUT + 28
  REFUSED FAST, r2-r4 4 CUT + 2 REFUSED. **C++ vs the step, all 4 rounds, both corners** (`scratch/dack/dm_cmp.sh`:
  cmpdack c0 against the step's own files, no re-run): verdict.tsv SAME (16 / 13 / 14 / 13 lines), signoff.txt SAME,
  sizes.vh SAME (17 defines), negative_sized SAME (6 / 0 / 1 / 0 rows), **ACKCUT lines byte-equal** (28 / 29, 6, 6, 6).
  RULEC_NEG_ACKCUT=C on r1 and r2: nothing changes (as on divmodu, the decision cuts no walk that matters here).
  Files: runs/dack/cx_dm.txt, cx/dm_rN_<c>.c0.txt, neg_dm.txt.
Files: runs/dack/cx_dd_r1.txt, rnd_dd.txt, cx_du_r{1,2,3}.txt, rnd_du_r{1,2,3}.txt, cx/du_rN/foreign_<c>.log,
cutwalk/, neg_du.txt; lanes runs/dack/du_py (KEEP), dd_py (pruned, outputs.md5).

## Check 5. Lanes with the C++ compat build in-process on the deciding kernels: PASS (divmodu, prime)

`du_c` = divmodu s1 at c2d4f478bc3 with tc/dackc (2ed3815a, built from fd001e4a) and NEXTPNR_SIZER_INPROC=1:
**3 rounds in-process, 0 fell back** (rule 20.1 / 18.7 / 18.2 s per round, 59.5 s in all; lane 333 s against du_py's
1655 s). Same rounds as du_py: short 6 / clean 0 / clean 0 with the same up / down / added / removed / elements per
round; `scratch/m5b/cmp_round.py du_py du_c`: chains.tsv, status.txt, sizes.vh, sizer.log, ca/rule/sizes.vh,
ca/rule/negative_sized.tsv, routed.json, arcs.tsv, race.txt, racek.txt, race_pad.txt (r2-r3), race_lines.txt and
summary.txt all equal (rc 0); per corner verdict.tsv, sizes (defines) and negative_sized equal on every round, and
the rounds' ca_<corner>.txt ACKCUT lines equal (r1 14 REFUSED; r2, r3 2 CUT + 1 REFUSED). Final SDF de17aa27, fasm
26f23c3b, .frames 5f79c650: equal. (The pruned du_c keeps outputs.md5.)
Files: runs/dack/cmp_round_du.txt, lane_du_cmp.txt, du_c/.

**Prime, where the cut walks happen**: `pr_c` = prime s1 at c2d4f478bc3 with the final tc/dackc (5adaaa49, 16eb9da3)
and NEXTPNR_SIZER_INPROC=1: **4 rounds in-process, 0 fell back** (stage total 43.0 / 29.1 / 29.3 / 29.2 s; lane 586 s
against pr_py's 2170 s). `cmp_round.py pr_py pr_c --final`: VERDICT SAME, 0 differences (per round chains.tsv,
status.txt, sizes.vh, sizer.log, ca/rule/{sizes.vh, negative_sized.tsv}, routed.json, arcs.tsv, the race files and
specs/ where run, race_lines.txt, summary.txt); per corner verdict.tsv, sizes and negative_sized equal on all 4 rounds
and the ACKCUT lines equal (r1 1 CUT + 13 REFUSED; r2-r4 2 CUT + 1 REFUSED). Final SDF 15760e55, fasm e650e8aa,
.frames c5d9edc2: equal (routed.untrimmed differs on both kernels, as in du_c, which I did not look into: its sdf, fasm
and frames are equal). pr_c is pruned (outputs.md5).
Files: runs/dack/cmp_round_pr.txt, lane_pr_cmp.txt, pr_c/.

**The other divack4 kernels, in-process only** (`scratch/dack/sweep_dack.sh`: lanes at c2d4f478bc3 with the final
tc/dackc, NEXTPNR_SIZER_INPROC=1, no Python reference; each pruned after; runs/dack/sweep.txt):
| kernel | rounds (status) | fell back | ACKCUT decisions (distinct lines per corner) | final sdf / fasm |
|---|---|---|---|---|
| digitsum s1 | 3 (short 20, short 2, clean 0) | 0 / 3 | none (no candidate) | 17221700 / 000e0be3 |
| divmods s1 | 4 (short 12, clean 0, short 2, clean 0) | 0 / 4 | two candidates, `ulink_n2` and `ulink_n3.many.stage[0]`'s C nodes: r1 2 / 1 CUT + 26 / 28 REFUSED, r2-r4 4 CUT + 2 REFUSED | b76b51b4 / 9bbcf57a: **equal to the Python-step lane dm_py**, with every round line (short / up / down / added / removed / elements) equal; the per-round decisions equal the step's (check 3) |
| if_loop_3 s1 | 5 (short 29, 3, 17, 2, clean 0) | 0 / 5 | one candidate, `ulink_n30`'s C node: r1 14 / 15 REFUSED, r2 1 CUT + 1 REFUSED, r3-r5 2 CUT + 1 REFUSED | 0f58f9f2 / 89ca26b0 |
| digitdiv s1 | 3 (short 20, short 2, clean 0) | 0 / 3 | none (no candidate) | 317ae861 / 000e0be3: **equal to the Python-step lane dd_py**, every round line equal |
| test_divui s1 | 3 (short 2, short 2, clean 0) | 0 / 3 | none (no candidate) | 950e98e5 / 8c25f20d: **equal to v341b's Python-step lane runs/v341b/divui**, every round line equal |
| prime s1, **flow build tc/dack** (f764af68) | 4 (short 24, 2, 11, 6) | 0 / 4 | as the compat lane: r1 1 CUT + 13 REFUSED, r2-r4 2 CUT + 1 REFUSED | 14f78569 / 626bdd03 (elements 942 / 833 / 834 / 834 against the step's 943 / 834 / 835 / 835: the flow build's own roundings, by design not the step's) |
expint has no spec at c2d4f478bc3 (none under research/data), so it was not run. Lanes in-process with the port: divmodu
and prime (check 5, against the step), divmods, digitdiv and test_divui (against the step's lanes: same rounds, sdf
and fasm), digitsum and if_loop_3 (no reference), and prime with the flow build: every round in-process, none fell
back; 4 kernels decide (divmodu, divmods, if_loop_3, prime). (digitsum's lane gives the same round lines and the same
fasm as digitdiv's, with another sdf md5; I did not look into why.)

## Check 4. Negative controls (test-hook builds: RULEC_NEG_ACKCUT)

Each control turns one piece off in the C++ only and the comparison of check 2 must change:
| control | what it does | differs on |
|---|---|---|
| J | J check skipped | NEG-J (cut instead of refused) |
| X | X check skipped | NEG-X, NEG-X2 |
| R | R check passes whatever the margin | NEG-R, NEG-RT |
| A | A check skipped | NEG-A0, NEG-AN, NEG-AB, NEG-AT, NEG-AP (cut) and POS, POS-T, RT-1SDF, AT-1SDF (note) |
| H | a repeated H label keeps its LAST row | H-DUP (cut instead of refused) |
| D | no D12 (Ix's data leg uncut) | ix_d12 CUT (-6590 instead of +1030) |
Re-run on the final drivers (16eb9da3): the same cases differ, nothing else (NEG-EXC differs under every control, as
in check 2).

On the real routes (compat rulec_size against the step's files, both corners):
| control | divui (no candidate) | divmodu r1-r3 (decides, no walk cut) | prime r1 (decides, walks cut) | prime r2-r4 |
|---|---|---|---|---|
| J, X, R, H, D | nothing (no decision) | nothing | nothing | -- |
| A | nothing | the ACKCUT lines only | verdict, sizes, negative_sized, ACKCUT; 140 rows +167 ns | -- |
| C (no walk cut) | nothing | nothing (every row equal) | sizes.vh (uori0 632 vs 151); 4 rows -166973 ps | verdict, sizes, negative_sized, ACKCUT |
So the walk cut (C) and the A check are what the real routes test; J, X, R and H pass on every real decision met here
and D12 meets no Ix row at a cut link: those four and D are tested only by research's synthetic cases (check 2).
Files: runs/dack/t2neg.txt, runs/dack/t2ixneg.txt, runs/dack/neg_du.txt, runs/dack/neg_pr.txt.

## Check 6. Builds

`scratch/dack/builds.sh dack dackc` (`build_dack.sh`: cmake with build/dev's configuration into new build dirs,
make -j2 on CPUs 4-5, nice 10; installed as new tc/dack and tc/dackc with tc/v341b's symlink layout, checked equal):
- **Final, at npnr-dack 16eb9da3 (worktree clean)**, rebuilt incrementally in the same dirs and re-installed:
  - build/dack (flow) -> **tc/dack**: nextpnr sha256
    `f764af68a0071a1d3019399ee9b88400544c2d14a3ba33b35fc155037f34741c`
  - build/dackc (compat, NPNR_RULEC_COMPAT) -> **tc/dackc**: nextpnr sha256
    `5adaaa4985359932c0f64fef8106c7ad01597b0e56e180dbe5c106794748d185`
  - `TC=tc/<V> cells/verify/toolchain.sh` with BD_TOOLCHAIN_LOG=runs/dack/toolchain_<V>.log: rc 0, 10 ok / 0 fail on
    both (runs/dack/toolchain_dack.txt, toolchain_dackc.txt; the log keeps both builds' lines).
- First builds, at fd001e4a (used by check 5's du_c and the first runs of checks 1-4): tc/dack e6c6db848670f08a,
  tc/dackc 2ed3815a193f4e84; toolchain.sh 10 ok / 0 fail on both. The code after fd001e4a adds only test hooks
  (inert without NPNR_TEST_HOOKS), debug logging under RULEC_DEBUG_FOREIGN and a .gitignore line.
- The Makefile drivers (rulec_size, rulec_round_compat, ackcut_cli; NPNR_TEST_HOOKS) rebuilt at 16eb9da3, and checks 1
  and 3 (divmodu) re-run on them: divui r1-r3 and divmodu r1-r3, both corners, every standalone comparison SAME (13 /
  13 per round) and every in-process comparison SAME (24 / 24 per round) (runs/dack/final_recheck.txt). Checks 2 and
  4 (synthetic) re-run on the final ackcut_cli: 17 / 18 and 4 / 4 as before, controls as before. Prime was checked
  on the final drivers only.

## Predictions (scratch/dack/PREDICT.txt, written ~03:05 UTC before any port code or check)

| # | prediction | p | outcome |
|---|---|---|---|
| P1 | divui fixture: C++ compat = the step on every round | 0.85 | right (3 / 3 rounds, standalone and in-process) |
| P1b | no candidate on divui; A''s foreign text unchanged | 0.85 | right (candidates 0; the A' line byte-equal) |
| P2 | research's tests: 16 / 16 and 4 / 4 same decision; >= 14 / 16 notes byte-equal | 0.6 | right (16 / 16 and 4 / 4 decisions; 15 / 16 notes, NEG-EXC's class name) |
| P3a | digitdiv has a candidate | 0.7 | **wrong** (its ack comes from a fork; divmodu has one) |
| P3b | ack_cut CUTs on digitdiv round 1 | 0.45 | wrong as stated (no decision on digitdiv); on divmodu it CUTs from round 2 |
| P3c | every checked round: C++ = step, ACKCUT lines equal | 0.55 | right (digitdiv r1; divmodu r1-r3, divmods r1-r4, prime r1-r4: byte-equal ACKCUT lines) |
| P4 | each control makes a comparison differ (synthetic); D12 on real routes p 0.2 | 0.7 | right on the synthetic inputs (J, X, R, A, H, D each differ); on divmodu only A changes anything; on prime A and C (the walk cut) change sizes and rows; D12 not met by a real route (as predicted) |
| P5 | lane in-process: 0 fell back, same rounds and final sdf / fasm | 0.7 | right (divmodu 3 / 3 and prime 4 / 4 in-process, sdf / fasm / frames equal; divmods, digitdiv, test_divui sdf / fasm equal) |
| P6 | builds first time; toolchain.sh 10 ok on both | 0.8 | right (and the incremental rebuild at 16eb9da3) |

## Open

- **Coverage of the 8 kernels**: against the Python step: test_divui (check 1's fixture, built at c2d4f478bc3 by
  v341b: no candidate), digitdiv (round 1 only; no candidate), divmodu (decides, no walk cut), divmods (decides, no
  walk cut) and prime (decides, walks cut). In-process only, no Python reference: digitsum (no candidate) and
  if_loop_3 (decides). expint: no spec at c2d4f478bc3, not run. D12 (rule_i_cross's cut data
  leg) met no real route: it is tested only by research's ix_d12 cases.
- digitdiv rounds 2-3 were not compared (only round 1).
- The in-net split's candidate list differs on digitdiv and prime (C++ fewer pairs) in the in-process round, as in
  npnr-v341b (gate-neutral there, and here: sizes, negative_sized, verdict, status equal); not the port.
- NEG-EXC: the exception's note names std::exception where Python names RuntimeError (a C++ cannot name the class).
- During the check-4 control loop on divmodu I relinked rulec_size once (adding hook C) while the loop was using it,
  against the rule "never relink a tool while a check is using it". That relink only added the C hook; the J / X / R /
  A / H / D results it produced were unchanged, and checks 1 and 3 were re-run afterwards on the final drivers
  (final_recheck.txt) with every comparison SAME.
- routed.untrimmed's md5 differs between the Python-step lane and the in-process lane on both divmodu and prime, with
  sdf, fasm and frames equal; I did not look into it (likely the in-process round's own attributes or paths).

## Patch

`repo/npnr/patches/dack/npnr-async-timing.patch` = `git -C runs/dack/npnr diff e79c6b16 npnr-dack` at 16eb9da3 (63
files, +29493 / -15; not committed: the caller commits). sha256
`f03af5a273889077465fa6aad7cd36f9eaa05dda56f1f6b1ebecdfd419ba1600`. Scrub grep (home path, the user names, the host
name, the cluster path, the temp folder): empty, on the patch and on this README.

## Storage and what is left

- runs/dack at the end: 1.4 GB (runs/ 16 GB): the KEEP lane du_py (divmodu s1, the first route where ack_cut
  decides; 0.93 GB), the npnr worktree (branch npnr-dack: sources plus the drivers rulec_size, rulec_round_compat,
  ackcut_cli, race_cli, race_cli_compat), the small comparison outputs. Every other lane pruned with prune_lane.sh as
  soon as its rows were written (outputs.md5 kept): dd_py, du_c, pr_py, pr_c, dm_py, ds_c, dm_c, il_c, pr_f, dd_c,
  tv_c; the rebuilt SDF copies, the references' SDFs, the unused drivers and all object files deleted.
- New tc folders: tc/dack (flow) and tc/dackc (compat), both at 16eb9da3; no existing tc folder changed.
- The research worktree runs/dack/res (c2d4f478bc3 + build/ copied from runs/v341b/res + prime's fixture frontend)
  was made for the prime lane (and used by every later lane); removed at the end with `git worktree remove --force`.
- Scripts: scratch/dack/{lane_dack.sh, build_dack.sh, builds.sh, refdack.sh, cmpdack.sh, rounddack.sh, xray_du.sh,
  cutwalks.sh, ackcut_tests.py, ixd12_tests.py, sweep_dack.sh, sweep_dack2.sh, sweep2.list, dm_after.sh,
  dm_copysdf.sh, dm_cmp.sh} (their lane scripts name runs/dack/res, now removed: re-add it at c2d4f478bc3 to re-run);
  predictions scratch/dack/PREDICT.txt.
