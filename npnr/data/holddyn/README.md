# holddyn: the hold repair on Dynamatic's routes (local check, hold3, the farm A/B draft)

Research asked (FOR-NPNR 12-23 06:45) for the hold repair to be marked READY with the A/B on Dynamatic's routes. The
population is `research/data/static/dyn_cols_a21.tsv`: 244 routes with status OK on a21, 175 of them hold FAIL at
FAST_MIN with exact CRPR. From a21's per-task hold.txt (claude/cluster results/dynsta_a21{a,b}/N): 143 of the 175 fail
only at flop D pins (the -33 ps family), and 32 fail at RAMB18E1 DIADI pins (573 DIADI checks < 0, the worst -294 ps).

Predictions: `PREDICT.txt`, written before any run. How they came out: see "Predictions against results" below.

## Results: four routes, run the way dynsta_a21 runs a task

"a21" is the farm's dynsta_a21a/b row for the same task. Every run has status OK, which means gls38's gates passed:
fasm2net decoded the bits into a netlist that fasm_equiv found EQUIVALENT to the routed JSON. "GLS" is the sample
row's full gate-level simulation, at the period P and at P/2.

| route (task) | a21 hold: exact / nfail | tc/hold2 fix on | tc/hold3 fix on | sta_so_slow a21 -> hold2 / hold3 | GLS P, P/2 |
|---|---|---|---|---|---|
| mul_example s2 x2 (152) | FAIL -186.0 / 13 (DIADI 12, D 1) | FAIL -186.0 / 2 (DIADI8 -186, DIADI6 -10) | **PASS 0.0 / 0** | 9680.0 -> 9680.0 / 9680.0 | not a sample row |
| digitdiv s1 x2 (52) | FAIL -33.0 / 7 (D 7) | FAIL -26.0 / 2 (D -26, D -26) | **PASS 0.0 / 0** | 14277.0 -> 14277.0 / 14277.0 | PASS, FAIL (all three) |
| countloop s1 x4 (28) | FAIL -33.0 / 3 (D 3) | FAIL -7.0 / 1 (D -7) | **PASS +2.0 / 0** | 17968.0 -> 17968.0 / 17968.0 | not a sample row |
| share_test_2 s1 x2 (174) | PASS +2.0 / 0 | PASS +2.0, nothing to repair, fasm = a21's | PASS +2.0, nothing to repair, fasm = a21's | 15146.0 unchanged | PASS, FAIL (all three) |

The CRPR bound (hold_crpr_ps) is: mul_example -219 -> -219 / -33; digitdiv -74 -> -74 / -48; countloop -33 -> -33 / -33;
share_test_2 -33. sta_meas, sta_rule and sta_so_crpr are unchanged on every route.

**Fix off.** tc/hold2 and tc/hold3 with the fix off give a21's route: mul_example s2 fasm e71f3953af2f and npsdf
cae4c5558502, the same as a21's farm row, with every column equal. The hold code is not entered: nextpnr's log has no
hold_fix line. For countloop s1 in the flow's in-place lane with the fix off, see "Countloop lane" below.

**The repairs.** The table gives each arc's FAST_MIN before -> after, its SLOW_MAX increase, and the pip count.
- hold3 on mul_example: 13 detours on 13 nets, all in round 1, in 1.2 s.
  - 12 are on DIADI arcs, found by the second search. Examples: DIADI8 need 186: FAST_MIN 201 -> 399, SLOW_MAX +467,
    2 -> 5 pips. DIADI13 need 144: 248 -> 395, +322.
  - 1 is on an FF -> LUT arc (the D pin, need 33): 87 -> 203, +331, 1 -> 4 pips.
- hold3 on digitdiv: 7 detours in round 1, in 1.7 s.
  - 2 of them by the second search: the two -26 ps D pins hold2 could not repair, 2 -> 7 and 2 -> 6 pips, FAST_MIN
    +321 / +242, SLOW_MAX +796 / +606.
- hold3 on countloop x4: 3 detours. One of them (the -7 ps D pin) came from the second search: 4 -> 6 pips, +171.
- hold2's failures:
  - The search box was 3 tiles around T. It did not reach the net's tree:
    - for the RAMB18's INT column, which is several tile columns from the driving CLB;
    - for some D pins fed through BYP_ALT / FAN_BOUNCE, where only 1 candidate was found.
  - hold2 then fell back to the earlier arc. It gave up on the endpoint with "no detourable arc left on its path".
- hold3's first search is hold2's, unchanged: every round-1 detour hold2 made, hold3 makes identically (the same "now
  [...]" pips on all three routes). The second search runs only where the first finds nothing. So hold3's routes
  differ from hold2's only by the detours hold2 could not make.

**nextpnr's check = research's check, endpoint by endpoint** (`dsp_cmp.sh`: hold_dump.py on dynsta's own inputs
against NEXTPNR_HOLD_REPORT, names mapped as the sanitized netlist maps them):
- before the repair: mul_example 2135 endpoints and share_test_2 1994. Both sides have the same set, every column is
  equal (max |diff| 0 ps), and the failing sets are the same (13 / 0).
- after the repair, on hold3's repaired routes: mul_example 2135, digitdiv 7855, countloop 4628. All equal, and 0 fail
  on both sides.

**What the check misses without XRAY_DSP_REG** (hold2; share_test_2 has 9 registered DSP48E1):
- hold2 times 1428 checks, against research's 1994. The 566 it misses:
  - 442 DSP input pins (A/B/C/CE..., worst exact slack +579 ps);
  - 124 flop D pins reached only through a DSP's clock-to-out (worst +307 ps).
- None of the 566 fails here, so share_test_2's verdict does not change. But a DSP-related failure would go unseen,
  and on mul_example (12 DSPs) hold2 times 1395 checks against research's 2135.
- hold3 adds the DSP arcs and matches research's count and values exactly.

**Detours unrepaired, with the reason:** none with hold3 on these four routes.

## The changes: nextpnr branch npnr-hold3 (local, never pushed)

The branch has two commits on npnr-hold2 6948f601: c60657e0 and 22b20282. The patch is
`repo/npnr/patches/hold3/npnr-async-timing.patch` (= `git diff e79c6b16 npnr-hold3`), sha256 27c8b876c6a12966.
Desktop `tc/hold3` nextpnr sha256 453097c2c5de0c5e.
- **Registered DSP48E1 arcs in the check** (research's XRAY_DSP_REG). xray_delay.py's dsp_* is ported into
  xray_rc_core (`XrayRc::dspRegistered`, `XrayRc::dspRegBlock`). hold_fix's `addDspReg` inserts the block after each
  registered, arc-less DSP's INSTANCE line. It is on by default; `NEXTPNR_HOLD_DSP_REG=0` turns it off.
- **Every cell found by name.** Research runs xray_delay.py on the sanitized netlist, where every cell is found.
  Dynamatic's DSP cells carry literal backslashes, which xray_delay.py's unesc() drops on raw names, so neither M1 nor
  the clock tree found them. This showed up as -inf slacks on DSP pins.
  - New `Options::name_fallback` in M1, set only by hold_fix: it looks the cell up again by its SDF-unescaped name. It
    is off for the listing and for the sizer's files, so those stay byte-equal to xray_delay.py.
  - The clock tree's FAST_MAX map is keyed the way M1 names its rows.
- **A second detour search.** It runs only when the first finds no detour reaching the need.
  - Depth `NEXTPNR_HOLD_DEPTH2` (10).
  - The box is `NEXTPNR_HOLD_BOX2` (5) tiles around the bounding box of the ripped part's pips. The first search's box
    is 3 tiles around T. Anchoring on the ripped part is what reaches the RAMB18 arcs' branch point.
  - Branches are pruned by a forward distance map from the tree.
  - The failure message now gives both searches' statistics, the longest FAST_MIN found, and the target.
- `NEXTPNR_HOLD_DEBUG=1` logs each detoured arc's chain (wires, pips, tree / T's subtree). It only logs.
- The DSP insertion scans each SDF line alone. The first version searched to the next INSTANCE: 9.4 s a check on
  digitdiv, now 0.6 s. Nothing else changed: on all three repaired routes, nextpnr alone with the final binary gives
  queue4's fasm (4c9d7a44fa27, 313559bf85d5, 2222f30eaa8b).
- Fingerprint literal, logged after the hold fingerprint:
  "hold_fix: hold3: registered DSP48E1 arcs in the check, a wider second detour search".

## Countloop lane, fix off (tc/hold3 453097c2)
`lane_h3.sh repo/npnr/data/cyc/specs/countloop_s1.spec h3_off tc/hold3 runs/hold2/res` (research 08a7630309,
unpatched size_step.sh): rc 0, 1397 s. Final sdf **254909f6**, routed.untrimmed 76e14a0a, fasm e4aa7797: a21's route,
identical to hold2's h2_off. Rounds: short 47, 9, 36, 2, then clean 0, with 509 elements and bench clock 91.15 MHz. Every
round's arcs.tsv equals cl_a's (a21's lane), and nextpnr's log has no hold_fix line.

## The farm request drafts (not filed; not in repo/npnr/cluster/requests/)
- `np_build_hold3.sh`: hold2's farm build with V=hold3 and the hold3 patch, plus a gate for hold3's fingerprint.
  hold3's farm build does not exist yet, so this goes first.
- `np_hold_dyn.sh`: the A/B, one arm over all 247 routes. The farm takes at most 240 tasks per request, so it is two
  requests: `_a` with array=1-124 (this file) and `_b` with the same file and array=125-247.
  - **Tree and patches:** research's tree is checked out at ec1908c88c (dynsta_a21a's commit), fetched and checked
    out as np_self_a.sh does. The 9 dynsta patches are applied as the a21 body applies them.
  - **Environment:** the same as a21's apart from TC=$SHARED/npnr/tc/hold3 (NP_WANT = its sha) and
    NEXTPNR_HOLD_FIX=1, plus NEXTPNR_HOLD_REPORT, which only writes a file.
  - **Gates:** the toolchain's sha (NPW placeholder, to be filled from np_build_hold3's summary), toolchain.sh with
    BD_NPNR_REQUIRE=a21, and both fingerprints in the binary. Per task, the fingerprint line must be in nextpnr's log;
    otherwise status becomes NO-CHECK hfix=absent.
  - **Per task:** hold_fix.txt, hold_np_fail.tsv, and hfix_* fields on result.txt's line.
  - **Header:** the prediction and the scoring. collect_cols.py gives dyn_cols_a21.tsv's columns, so research can
    compare the two directly. `score_hold_dyn.py` does the per-route scoring.
  - **To run it on hold2 instead:** gate on the farm build ba5ba6f7a1e92277 and drop the hold3 fingerprint gate.
- `try_request.sh` runs np_hold_dyn.sh's body locally, as the farm would.
  - Task 28 (countloop x4) gave status OK, hold PASS +2.0, fasm 2222f30eaa8b (= the run_task result), and
    hfix_before=3 hfix_after=0 hfix_detours=3. Its outputs contained no home path.
  - Task 52 (digitdiv s1, a GLS sample row with 3 DSPs) on the final binary gave status OK, hold PASS 0.0, fasm
    313559bf85d5 (= queue4's), GLS PASS at P and FAIL at P/2, patches=b52ce8af1757 (C-locale order, as on the farm),
    and hfix_before=7 hfix_after=0 hfix_detours=7 hfix_pass2=2 hfix_given_up=0 hfix_s=1.8. Its outputs contained no
    home path.

## Predictions against results (PREDICT.txt)
- P0, staging: right for every manifest line except the path-only ones (est.txt's "fixture:" line, and export.log for
  mul_example / countloop). Those were replaced locally.
- P1 (fix off = a21) and P2 (nextpnr's before = a21's figures; share_test_2 with fewer checks): right.
- P3: **wrong** for hold2. It did not repair the FF->FF routes completely: digitdiv kept 2 of 7 and countloop x4 kept 1
  of 3, all D pins whose box-3 search found at most 1 candidate. The detours were also larger than predicted: FAST_MIN
  +60..+320, SLOW_MAX +190..+800. Repair time < 30 s: right (at most 2 s).
- P4: right. hold2 left 2 of 13 on mul_example, the worst at -186.
- P5, P6 (sta_so_slow unchanged everywhere, mul_example included) and P7: right.
- P8: mul_example 0 FAIL and the fix-off route unchanged: right. "Every FF -> FF result unchanged" was **wrong**: hold3's
  first search reproduces hold2's detours, but the second search also repairs the D pins hold2 left.

## How the local runs are made (scripts in this folder)
- `stage.sh` makes the four kernels' staged exports in `runs/holddyn/shared`, using the research tree
  `runs/holddyn/rtree` (ec1908c88c + the 9 dynsta patches, patch-set md5 b52ce8af1757 in C-locale order). The local
  edits there, none of which touches a route:
  - front.sh / front_same.sh pass `--dynamatic`;
  - share_test_2's fixture comes from 364c012d0b, as the farm's staged export did;
  - the manifests' path-only lines hold local hashes.
- `run_task.sh NAME TASK TCDIR [VAR=VALUE...]` runs dynsta_a21's body for one task, locally, with KEEP_BUILD=1 and the
  VAR=VALUE given. NEXTPNR_HOLD_FIX reaches nextpnr through build38.sh, which nextpnr inherits; the log's fingerprint
  line proves it. It runs under scratch/arm.lock at nice 10 and writes hold_fix.txt.
- Queues:
  - `queue1.sh`: hold2, fix on.
  - `queue3.sh`: an early hold3, stopped.
  - `queue4.sh`: final hold3 c60657e0, the four routes plus fix off plus try_request.
  - `queue5.sh`: 22b20282, the equivalence runs plus the countloop lane plus try_request task 52.
- `dbg_np.sh` runs nextpnr alone on a run's synthesized design.
- `dsp_cmp.sh RUN [NP_TSV]` does the endpoint comparison.
- `score_hold_dyn.py` does the scoring.
- `lane_h3.sh` is npnr/data/hold2's lane_h2.sh with its bulk in runs/holddyn/lanes.
- `mk_tc_hold3.sh` makes tc/hold3.

## On disk
- `scratch/holddyn/`: the scripts above, PREDICT.txt, the two request drafts, and this file. Small.
- `runs/holddyn/` (bulk, not backed up; delete when hold3 lands or is dropped):
  - `rtree`, a git worktree of repo at ec1908c88c with local edits. Remove it with
    `git -C repo worktree remove --force runs/holddyn/rtree`.
  - `lanes/h3_off/lane/wt/vb_lane`, the lane's worktree. Remove it the same way.
  - `shared/` (staged exports, and a link npnr/tc/hold3 -> tc/hold3), `tmp/`.
  - The run dirs: m152_off, *_fix (hold2), *_h3 / m152_h3off (hold3), s174_h3_old (an early binary whose DSP names
    were unmatched), dbg/, req/ (request trials).
  - `a21_kinds.tsv`: a21's verdict, worst slack and failing pin kinds per task. `dyn_cols_a21.tsv` is a copy.
- `tc/hold3` (453097c2c5de0c5e). build/dev now holds hold3's binary. tc/hold2 is untouched.
