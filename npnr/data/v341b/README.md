# v341b: research c2d4f478bc3 (v34.1b) in the C++ sizing round

Helper run of 2026-12-23/24 for afpga-npnr. Research's v34.1b (c2d4f478bc3 on origin/claude/research; rule code
38b998c0e8d1 -> 9e84d69e6af3) ported into nextpnr-xilinx's in-process round (xray_rc_core and rulec/), on local branch
**npnr-v341b** (worktree `runs/v341b/npnr`, from npnr-m9 56bf4b35). Not merged with npnr-v34b or npnr-m10. Nothing
pushed; nothing committed in repo/.

Patch: `repo/npnr/patches/v341b/npnr-async-timing.patch` = `git diff e79c6b16 npnr-v341b` (untracked),
sha256 `c0ba90424d663446db519623fa8e509d50be167cb555ec29aa3fae11ddec8879`. Toolchains (built from npnr-v341b 0951e291): `tc/v341b` (flow) nextpnr sha256 `0acd1f09b96d12274e95cdc75e726e82ba361bae85f5eb319ecaadf71ed1408b`,
`tc/v341bc` (-DRULEC_PY_COMPAT) `9d8dd65fa5b3acc46f4b3c8841e76a8f9a2e76e0bd8315e601a5715fdef446ae`.

## Parts (one commit each, on npnr-v341b)

| part | commit | what |
|---|---|---|
| sdf_unescape | 9fdf5f0c | xray_rc_core `unesc` = Python `re.sub(r"\\(.)", r"\1", s)`: `\c` is `c`, `\\` stays one backslash (was: drop every backslash) |
| READ_FIRST | 8f2120d3 | port B's DIB window follows WRITE_MODE_B: READ_FIRST uses the `_RF_` checks; any other mode than WRITE_FIRST / READ_FIRST fails ("only WRITE_FIRST / READ_FIRST are modelled"), as xray_delay.py |
| carrydi | e3cdc888 | CARRY4 DI -> CO / O arcs in the xray SDF (`carry4Di`, after each IOPATH in both the template path and the Listing path); DesignView gains `cellConnBits` / `allCells`; a CARRY4 whose DI arcs could not be placed fails the in-process xray (line_size refuses the in-process write, fail closed); new standalone driver `xilinx/rulec/xray_rc_cli` (routed.json + nextpnr.sdf -> SDF / arcs.tsv / log) for check 1 |
| racehole | 5f597b4b | the round's tail: with AUTO_RACE_Z unset and (no short row or round >= 3) the `R!` row "the race check did not run" (size_step.sh at c2d4f478bc3, verbatim test); race_find's "request pin not found" line (nofind); race_pad's rev list accepts c2d4f478bc3 |
| P3 | 160c0c4c | write_corner reads every arc as [min, max] (swaps when MIN > MAX, counts them); the twin clamps MIN to MAX; signoff.txt prints both counts |
| P1 | 0b3ba265 | gating rows: `G-sdf` (an SDF arc line the reader dropped: signoff_min.sdf, then soak.sdf) and `S-cut` (a starts_reaching cone cut at the pin cap), after J-unresolved |
| P2 | 91cfd0fe | rule_i_cross reads the close at EARLY (latch_enables / min_out at EARLY), as rule I |
| P4 | 5cae817c | the twin's MIN misses gate: `X signoff twin: N arc read(s) with no MIN value` |
| REV | 8e26b7eb | REV / REV34 = c2d4f478bc3's hashes (size_step, corner_audit, tighten, xray_delay, signoff_size, signoff_audit, auto_size changed); c100d8aad5 (v34.1a) refused by name ("npnr-m9 is the build for c100d8aad5"); **divack4 not ported**: run_so and run_band refuse any `<unit>.uhold$LUT5` instance (the round falls back to research's step) |
| label | 0951e291 | the sign-off's sizes.vh header names the corner `b1_c0_i0` as corner_audit under signoff_size.py (npnr-m9 wrote `b1_c1_i0.20`; m9 lane L4's one byte); found again in check 6, fixed here |

Diff 56bf4b35..npnr-v341b: 18 files, 737+ / 89-. Not ported from the 17 parts of c2d4f478bc3: divack4 + D12 (refused,
above); dynsta clock band, LC_ALL body, ceret_both, V-4 size_step are outside the round's C++ (no counterpart, or the
step only).

## Backslash audit (every unescape site in research's Python at c2d4f478bc3 and its C++ twin)

| Python | change in c2d4f478bc3 | C++ | state |
|---|---|---|---|
| cells/gls/fid/xray_delay.py:1011 `unesc` | replace("\\","") -> re.sub(r"\\(.)", r"\1") | xilinx/xray_rc_core.cc `unesc` | ported (sdf_unescape) |
| research/tools/tighten.py:335 `unescape` | none (replace) | rulec_graph.cc:78 | equal, unchanged |
| research/tools/arb_fork.py:48 `unesc` | none (replace) | rulec_arb.cc:51 | equal, unchanged |
| research/tools/corner_sdf.py:45 `unesc` | none (replace) | rulec_round.cc:820 | equal, unchanged |
| cells/gls/fid/fasm2net.py:1576 (lambda re.sub) | changed | none: the round does not run fasm2net | n/a |
| race_find.py / race_pad.py | read arcs.tsv names | race_*.cc | equal by construction (arcs.tsv is equal, check 1) |

The 92 backslash-named instances on every test_memory_10 route are yosys `$flatten\bridge_i.$ge$...carry4` CARRY4s:
the old unescape lost their DI arcs (check 4).

## Checks (predictions in PREDICT.txt, written before most results)

Routes: tm = test_memory_10 s2 rounds r1-r4 (runs/m5c2/tm_ref), pr = prime s1 x2 rounds r1-r6 (runs/prime/pr2/keep),
cl = countloop r1 / r4 (runs/m5c2/ref1a; no nextpnr.sdf survives, so its c100d8aad5 xray SDF is used on both sides).
References: research's Python at c2d4f478bc3 (my clean checkout runs/v341b/res), `scratch/v341b/ref341.sh`.

**1. xray SDF (xray_rc_cli vs xray_delay.py at c2d4f478bc3): PASS.** tm_r1-r4 and pr_r1-r6 (10 routes): SDF byte-equal, arcs.tsv byte-equal,
xray.log stats equal. CARRY4 DI lines: tm 306 per route, prime 2508 per route, equal as sets; carry4_di_pins_from_O5 tm 97,
prime 630; carry4_di_cells_unmatched_in_sdf 0. countloop: not checked (no nextpnr.sdf). The in-process Listing path:
check 6's lane (every round's arcs.tsv and the final SDF equal to the Python step's).
Files: runs/v341b/chk1_{a,b,c}.txt.

**2. Compat rows at c2d4f478bc3: PASS.** `scratch/v341b/cmp341.sh` (rulec_size --signoff per corner against the
Python's dumped audit runs) and `round341.sh` (rulec_round_compat, the whole round, research hash check on: "research
files of c2d4f478bc3 (v34.1b) checked: yes").
- Every audit run matched (tm 66-78 per corner, prime 70-85), every family (A, B, C, Ch, E, J, S, other) (b) equal and
  how equal, RESULT SAME at both corners on every round.
- verdict.tsv SAME at both corners (tm 42-51 lines, prime 52-84); A'j dip records 0 differences (tm 3 records / 10
  derivations, prime 8 / 34); sizes, negative_sized, merged negative_sized, dip gate (joindip.tsv, gated
  negative_sized, dip.tsv) SAME.
- Round status equal: tm short 5 / 18 / 15 / 15, prime short 60 / 8 / 7 / 6 / 23 / 5; final negative_sized with
  the R! row SAME bytes (R! present at tm r3 / r4 and prime r3+ on both sides, absent at r1 / r2); chains.tsv SAME.
- countloop r1 / r4 (c100d8aad5's xray SDF on both sides, see routes): every run matched (223-242 per corner), RESULT
  SAME, verdict.tsv SAME (154-165 lines), A'j 10 records / 52 derivations 0 differences, 61 Ix rows per corner equal,
  status short 38 / short 31 SAME, final negative_sized SAME bytes (R! at r4 only), chains.tsv SAME (291 lines);
  netsplit candidates 83-93 vs 63-69.
- In all: **12 / 12 rounds** (tm 4, prime 6, countloop 2) equal on everything but the in-net split's candidate list.
- Only difference (as npnr-m9): the in-net split's candidate list (tm 30 vs 25; prime 40 vs 27 SLOW, 41-43 vs 28-30
  FAST) -> netsplit_cands.json / netsplit.json and signoff.txt's pair count. Gate-neutral.
- prime's A'j row before / after v34.1b (c100d8aad5's reference vs c2d4f478bc3's, C++ = Python on both): SLOW ucmpi5
  -1147 -> -1805, ucmpi3 -1480 -> -1638; FAST ucmpi3 -2805 -> -2865, ucmpi5 -590 -> -815; ucmpi4 (-167099 / -74223),
  ucmpi0-2, uaddi0 unchanged. The move comes from the SDF (carrydi + sdf_unescape on CARRY4 cells).
- tm_r1 FAST: 7 arcs read as [min, max] (P3 on a real route), twin clamped 0, twin miss 0.
Files: runs/v341b/cmp_*.txt, round_*.txt, rest.log (pr_r5's first compat round ran while I relinked the driver,
rc 126; re-run equal, noted there). The references keep route/pnr/soak_xray.sdf and the audit dumps, so cmp341 can be
re-run on another build without regenerating them; their corner SDFs were deleted after the compare (md5s in
runs/v341b/ref/corner_sdfs.md5).

**3. Ack-cut route (test_divui s1, v20 spec, tc/v341b in-process): PASS (refusal, as built).** The new
emission puts one `<unit>.uhold$LUT5` / `$LUT6` pair in the route (bridge_i.udut.udivui0; 267 / 13 arcs.tsv rows). The
in-process round refused all 3 rounds ("ack-cut site bridge_i.udut.udivui0.uhold$LUT5: research c2d4f478bc3 (v34.1b)'s
ACK CUT (divack4, formal A119) is not ported") and each fell back to research's step: "0 ok, 3 fell back"; rounds short 2
/ short 2 / clean 0 (217 / 115 / 109 s), lane rc 0, final sdf 950e98e5, fasm 8c25f20d. Kept as the ack-cut fixture
(runs/v341b/divui, KEEP, 343 MB; its checkout removed with `git worktree remove --force`).
ack_cut's decisions on round 1 (`scratch/v341b/ackdec.sh`: research's sign-off re-run with CA_DEBUG_FOREIGN, verdict /
negative_sized equal to the lane's at both corners): **no decision at all**. No `ACKCUT CUT/REFUSED` line, no cut walk:
the uhold half's inputs are driven by `$abc$23218$auto$blifparse.cc:557:parse_blif$23236/O6` (an abc-renamed LUT) and
`udivui0.ujoin...g2.u.u/O6`, neither a link's C node, so ackcut_decisions finds no candidate; A' at udivui0 is refused for
the same foreign cell (16 lines "A' refused at bridge_i.udut.udivui0: foreign $abc$23218... outside starts
['ps7_i/FCLKCLK0']"). So divack4 changes nothing on this kernel at this seed; a route where it cuts is still wanted
before porting it. Files: runs/v341b/x3/ackdec.txt, ackcut_{slow,fast}.log.

**4. sdf_unescape on the backslash cells: PASS.** tm_r1: new C++ = new Python (306 DI lines, check 1). The C++ with
9fdf5f0c reverted = a copy of xray_delay.py with c100d8aad5's `unesc` (replace): SDF, arcs.tsv, stats equal, 190 DI
lines each, carry4_di_cells_unmatched_in_sdf 12 (the backslash-named CARRY4s lose 116 DI lines); new vs old differ.

**5. Negative controls (revert one part, rebuild): PASS, every part breaks a check.**
- sdf_unescape: tm_r1 SDF / arcs DIFFER, DI lines 190 vs 306.
- carrydi: 0 DI lines, SDF DIFFER.
- READ_FIRST: planted READ_FIRST RAMB18 (port B) SDF DIFFER (DIB 737/667 kept vs 241/405); planted NO_CHANGE not
  refused (rc 0 vs Python rc 1).
- racehole: tm_r3 round short 14 vs 15, merged negative_sized DIFFER (no R! row); race_cli on a planted nofind (one IC
  row to ucond_br3.u$LUT6/A1 removed): 11 lines / 0 nofind vs Python 12 / 1 (new C++ = Python).
- P2: tm_r1 13 of 13 Ix rows differ at both corners (rows RESULT SAME).
- P3: tm_r1 FAST one Ix row 3437 -> 3543 and signoff.txt differ.
- P1: planted SDF A (FAST_MIN and FAST_MAX negative on one line) loses the G-sdf row (verdict / negative_sized
  DIFFER); planted B loses it too.
- P4: planted B (FAST_MIN negative only) loses the X row.
- Planted P1 / P4 with the part in: A equal to Python (RESULT, verdict.tsv, negative_sized SAME, G-sdf in both); B:
  rows equal, G-sdf equal, X present on both sides, but its count differs (Python 15 reads, C++ 1 arc; open item).
- Not tested: S-cut (a cone over the 20000-pin cap cannot be planted on these routes), divack4 (refusal only).
Files: runs/v341b/neg_*.txt, plant_sdf.txt, plant_rf_new.txt; revert diffs in runs/v341b/negdiff/.

**6. Lane test_memory_10 s2, Python step vs in-process: PASS.** tm_py: tc/m9 with NEXTPNR_SIZER_INPROC=1, all 4
in-process rounds refused by hash (size_step.sh differs from c100d8aad5's) -> research's step at c2d4f478bc3. tm_cxx:
tc/v341bc (8e26b7eb) in-process, 4 rounds ok, 0 fell back (rule 20.5-21.0 s per round, 86.7 s in all vs the step's
714 / 490 / 534 / 385 s; lane 464 s vs 2588 s, both under other load).
- Same rounds: short 5 / 1 / 6 / clean 0, every round's status, chains.tsv, sizes.vh, sizer.log, per-corner sizes
  (defines), negative_sized, verdict.tsv, joindip SAME; race.txt / racek.txt / race_pad.txt / race_lines.txt SAME.
- Every round's arcs.tsv md5 equal (the Listing path = the template path), twin result.json equal, final SDF dbe85ae6,
  fasm 5c5ebe43, xray.sdf, untrimmed fasm equal; .frames byte-equal (the .bit differs by its header time:
  xc7frames2bit on the same frames twice gives two md5s).
- Differences: in-net split candidates (as check 2); routed.json / routed.untrimmed md5 (nextpnr's creator line;
  not normalised, see open items); ca/rule/sizes.vh header: corner label b1_c1_i0.20 vs b1_c0_i0 -> fixed in 0951e291.
- **tm_cxx2** (tc/v341bc rebuilt at 0951e291): 4 rounds in-process ok, 0 fell back (rule 19.3-25.5 s per
  round, 92.1 s in all; lane 709 s under load); same rounds and statuses as tm_py; **ca/rule/sizes.vh, rule_slow/sizes.vh
  and rule_fast/sizes.vh equal to tm_py's as whole files on all 4 rounds** (the round dir in the header masked);
  cmp_round.py's 8 remaining differences are routed.json / arcs.tsv present only in B (tm_py pruned; its recorded
  arcs.tsv md5s are equal). Against tm_cxx: 32 outputs equal, 7 differ (the .bit header and the routed.json files,
  whose creator line names the build's git version).
Files: runs/v341b/cmp_round_tm.txt, cmp_round_tm2.txt, chain.log, chain2.log, tm_cxx2_vs_tm_{py,cxx}.txt, tm_py/,
tm_cxx/, tm_cxx2/ (pruned: outputs.md5 kept).

**7. Builds: PASS.** build/v341b and build/v341bc built first time from 8e26b7eb; `cells/verify/toolchain.sh` 10 ok / 0
fail on both. After 0951e291 both were rebuilt (incremental) and tc/v341b, tc/v341bc reinstalled from them:
tc/v341b `0acd1f09b96d1227...`, tc/v341bc `9d8dd65fa5b3acc4...` (full sha256 at the top), toolchain.sh 10 ok / 0 fail on
both again (runs/v341b/toolchain2_*.out). The 8e26b7eb builds were f46df6b77836451c (v341b) and e830bcbe05213b00
(v341bc); check 6's tm_cxx and check 3's divui ran on those.

## Predictions scored

Scored against the results above (PREDICT.txt written ~23:25 UTC, before racehole / P1-P4 / REV were ported and before
any check but tm_r1's check 1).

| # | prediction | p | outcome |
|---|---|---|---|
| 1a | xray SDF + arcs.tsv byte-equal on tm r1-r4, prime r1-r6, DI lines on every route (prime > 100) | 85 % | right (10 / 10; prime 2508) |
| 1b | the in-process Listing path equal on the lane's rounds | 75 % | right (every round's arcs.tsv, final SDF) |
| 2a | every row, verdict, jd, sizes, negative_sized, merge, dip gate equal on all 12 rounds | 70 % | right (12 / 12); netsplit candidates the only difference, as said |
| 2b | P2: before P2 every Ix row differs (tm 13 / cl 61 per corner), after equal | 80 % | right on tm (13 / 13 at both corners); cl has 61 Ix rows per corner, its revert not run |
| 2c | prime's A'j row moves with carrydi's DI arcs (both sides equal) | 70 % | right (ucmpi3 / ucmpi5 at both corners) |
| 2d | round status equal with the R! tail on all 12 | 75 % | right (12 / 12) |
| 3a | a `<unit>.uhold$LUT5` / `$LUT6` pair in the routed divui design | 85 % | right (udivui0) |
| 3b | ack_cut CUTs at >= 1 C node | 60 % | **wrong**: no decision at all (no C node drives the uhold half: abc-renamed driver) |
| 3c | without divack4 the round refuses loudly | certain | right (3 / 3 rounds refused, step ran) |
| 4 | new C++ = new Python, old C++ = old Python, new != old on the backslash cells | 85 % | right on all three; the difference is 116 DI lines of 12 CARRY4s, not "every backslash cell line" |
| 5a | racehole revert shows (R! row) | 90 % | right |
| 5b | P2 revert shows (Ix rows) | 85 % | right |
| 5c | P3's revert shows on a real route | 50 % | right (tm_r1 FAST: 7 swapped arcs, one Ix row 3437 -> 3543) |
| 5d | P1 / P4 need planted cases; carrydi revert loses the DI lines | certain | right |
| 6 | lane: same rounds, statuses, final sdf / fasm | 75 % | right; it also found the corner-label byte (fixed in 0951e291) |
| 7a | both builds first time | 80 % | right |
| 7b | toolchain.sh 10 / 10 on both | 90 % | right |

16 of 17 right; the one miss (3b) is the least certain and is about research's code on this kernel, not the port.

## Open items

- **divack4 (ack cut, formal A119 D12) is not ported.** Any route with a `<unit>.uhold$LUT5` cell is refused by the
  in-process round and runs research's Python step (check 3). Porting it means corner_audit's ack_cut / install_ackcut
  (data-walk cuts in rule E and A' / A'm walks, the Ix data leg) in rulec.
- **P4's count:** the X row's number is reads in the Python (CR["miss"], 15 on plant B) and arcs in the C++ (miss0,
  1); signoff.txt's "twin arcs not in the MIN map" likewise. The gate (row present) is equal.
- **S-cut** not exercised (no route reaches the cap).
- **countloop:** no check 1 (no nextpnr.sdf survives).
- **In-net split candidates** differ (as m9): netsplit_cands.json / netsplit.json / signoff.txt's pair count.
- **P1's G-sdf text** names the SDFs by the step's file names (signoff_min.sdf, soak.sdf) also in-process, where the
  lines come from memory; equal to the Python on the planted cases.
- **routed.json** on check 6: tm_py's was pruned before a normalised md5 was taken (md5norm's find had the wrong path,
  fixed afterwards), so step vs in-process routed.json is compared only through what is made from it: fasm, final SDF
  and every round's arcs.tsv are equal. Raw md5s differ between any two builds (the creator line names the build's git
  version); normalised, tm_cxx2's r1 equals runs/m5c2/tm_ref's r1 (a third build).
- **Negative controls not run on countloop** (P2's 61 Ix rows per corner there were predicted to break; only tm was
  reverted).
- **0951e291 duplicates npnr-m10's aa3449b3** (the same label, same line in run_so; rulec_size_cli differs in form):
  a merge of the two branches conflicts there, with the same result either way.
- **Storage:** runs/v341b is 1.5 GB (divui KEEP fixture 343 MB; every other lane pruned; reference corner SDFs deleted).
