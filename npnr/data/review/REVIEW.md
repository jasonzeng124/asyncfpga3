# Review of npnr-v34 (c25046da): the C++ sizing round, races, hold repair, cycle selection

Reviewer helper, 2026-12-23, read-and-test.  Code under review: `git diff e79c6b16 npnr-v34` in the worktree
`runs/v34/npnr` (unchanged).  The bar: PROGRAM.md 12-22 23:18 UTC ("the port carries the rule's intent, not its silent
passes"), plus research's two rulings: full precision is the semantics, and a check that cannot evaluate must gate.
All paths below are relative to the afpga-npnr folder (`~/dev2/proj/afpga-npnr`) unless they start with `xilinx/` or
`common/` (the nextpnr tree).

Tests: `scratch/review/round_r4.sh` runs v34's own `rulec_round` (built from `xilinx/rulec` at c25046da into
`runs/review/rulec`, the Makefile's flags, -j2) on M5's kept countloop s1 round 4 (`runs/m5/cl_fk`, the same route as
v34's flow lane `runs/v34/cl_v34` r4) with the flow's environment (the countloop spec's ENV, CA_CELL_BAND=m36,
CA_PAD_STALL_PS=10, SZ_R = research 08a7630309).  Outputs in `runs/review/t*`.  Baseline `t0_base`: status
`clean 0`, the same proposal as the lane.

## Findings, by severity

| # | sev | where | what | test |
|---|---|---|---|---|
| 1 | HIGH | xilinx/rulec/rulec_engine.cc:146, rulec_size.cc:1105, 1209-1218, rulec_round.cc:975/1026 | every "gap" row (an audit that did not run, "not audited", NOT RESOLVED, rule E abort, rules L/K) is left out of negative_sized.tsv; the round reads CLEAN | CONFIRMED (flow lanes + t2) |
| 2 | HIGH | rulec_round.cc:900-906, rulec_size.cc:161-165, rulec_arb.cc:526-535 | rule J never gates; switching on its existing gate (`Options::target`) makes the violated J rows vanish; A0's rise and stale-ack rows do not exist | CONFIRMED (t1, t5) |
| 3 | HIGH | xilinx/line_size.cc:382-437 (SizerXray::write); hold_fix.cc:863-865 | unresolved routing elements: xray_delay.py exits 2 and the Python step fails the round; in-process the round goes on with nextpnr's numbers for those arcs and can read CLEAN | code only |
| 4 | MED | rulec_round.cc:405-409, 417-423, 1036-1046 | CA_CELL_BAND=m36 and CA_PAD_STALL_PS are carried and noted only in each round's inproc.txt; pnr.log and status say nothing | CONFIRMED (cl_v34 r4) |
| 5 | MED | rulec_round.cc:618-619, 890, 915 | corners by cell class: chains pinned at band 0.20 at both rule corners (no side-of-constraint corner) | code (documented as not done) |
| 6 | MED (latent) | rulec_ctx.h:1406-1414 | rules L/K are not ported: a bd_link_dc design gets a gap row, so CLEAN, where the Python (tighten.py:2415, 2474; SIZED_RULES has K, L) gives sized L/K rows | code only |
| 7 | MED | rulec/race_find.cc:130-166 (`if (!g0) continue` at 161) | a latch-fed steer whose request pin the patterns do not find is dropped at discovery: no race, no row (race_find.py:44-70 does the same) | code only |
| 8 | MED | rulec_round.cc:823 (check_research_rev), line_size.cc:932 | the revision check hashes `$SZ_R`'s size_step.sh, never the NEXTPNR_SIZER command the round replaces; a refusal hands the round to 08a7630309's Python, which has all of the above holes; at research HEAD every round refuses | code + hashes |
| 9 | LOW-MED | hold_fix.cc:889-892, 614-626, 1493-1495, 1535; arch.cc:3124-3131 | hold: residual failures, "nothing checked" (no PS7 FCLKCLK root) and unchecked endpoint classes are warnings or Info counts, never a verdict; NEXTPNR_SIZER + NEXTPNR_HOLD_FIX can detour kernel nets after the sizer's last evaluation | code only |
| 10 | LOW | rulec_round.cc:339-437 (RoundConfig::from_env) | XRAY_NEGCTL_WRONG_PIP=1 and CA_FAST_SELFCHECK=1 are ignored, not refused: the step's own negative control cannot fire | code only |
| 11 | LOW | rulec_ctx.h:921-926 (and B / C / D vacuous rows) | "vacuous" decided by SDF arcs alone ("no bd_latch in this design" when no controller has an enable arc) | code only |
| 12 | LOW | rulec_round.cc:980 | AUTO_RACE_Z unset: the race check is skipped every round and the status can be clean (as size_step.sh) | code only |
| 13 | LOW | line_size.cc:841, 969, 628; rulec_round.cc:944-951 | small robustness items (target parse stops silently, "clean" prefix match, unchecked restore, thread-start failure aborts) | code only |

### 1. Gap rows never make the in-process round NOT CLEAN (HIGH, confirmed)

**What happens.**
- The Engine keeps only rows of status "ok" as constraints (`rulec_engine.cc:146`).
- `Sizer::write` writes negative_sized.tsv from those rows only: sized rule, kernel key, margin < slack
  (`rulec_size.cc:1105`).  Gap rows go only into report.txt, under "gaps the audits report (not measured, not a pass)"
  (`rulec_size.cc:1209-1218`).
- `run_round` takes the status from the line count of negative_sized.tsv (`rulec_round.cc:975`, `1010`, `1026`), and
  the sizer ships on that status.

So every place the port turns "could not evaluate" into a gap row is a silent pass in the flow:
- E abort, "rule E did not run" (`rulec_skew.cc:835`); E orphans "not checked" (909); undecoded mux notes (913);
- arb_fork raised / no top module, "rule J did not run" (`rulec_arb.cc:130`, `344`); a client NOT RESOLVED
  (481, 506, 510); no SDF path (`rulec_rules.cc:157`);
- A' / A'm / A'j "the walk did not settle" (`rulec_aprime.cc:335`, `764`);
- every A / H / I / F / B / C / D "not audited" kind (`rulec_ctx.h:629`, 696, 766, 778, 1002, 1079, 1140, 1173,
  1228, 1233, 1298, 1310, 1334, 1339, 1351, 1371, 1395);
- rules L/K not ported (1413), memory capture latches never checked (1425), SDF lines with no readable delay (1428),
  starts_reaching cut at 20 000 pins (1433).

The docs say the opposite: `rulec.h:393-395` ("gap: ... the route is NOT CLEAN"), `rulec_ctx.h:1409` ("a dc
controller makes the route NOT CLEAN here"), and data/rulec3/README.md section 9 ("so they make the round NOT CLEAN").
That holds for `rulec_cli`'s verdict line, not for the round nextpnr runs.  The m5 and v34 READMEs do say the round
follows 08a7630309 and that research's sign-off gates (61d6c3a6bd) are not merged (M5b).

**Evidence.**
- v34 flow build, countloop s1 (`runs/v34/cl_v34`): pnr.log line 4383 "sizer: CLEAN after 4 evaluation(s)"; r4 status
  `clean 0`; each band's report.txt lists 92 gaps (7 `H?` "no path from this node back to its own data -- not audited",
  85 `I?`).
- The same code on M5's lanes: horner x8 r5 `clean 0` with 100 gaps; test_memory_10 r4 `clean 0` with 26 gaps.
- Test t2 (`runs/review/t2_jgap`): one arc removed, A0 -> uarb2.ua2/A4 of ucontrol_merge6.
  - report.txt: `J? bridge_i.udut.ucontrol_merge6.uarb2 c2: client NOT RESOLVED (KeyError ...) -- a gap, not a pass`.
  - Yet status is `clean 0`, negative_sized.tsv has 0 rows, and chains.tsv is byte-identical to the baseline.

**Trigger.** Any route.  Today every kernel has H?/I? gaps, so every CLEAN route carries them.

**Fix (smallest).** Port research HEAD's verdict, which is M5b's job: corner_audit.py's "THE VERDICT" block, with its
X (audit did not run), G (gap not covered by `gap_triage()`) and U (unknown rule below slack, fail closed) rows, all
"unfixable".  As a stopgap inside v34, `Sizer::write` can append one "unfixable" row per kernel gap row to
negative_sized.tsv, skipping only the kinds research's triage has marked covered (H-nodata, I-noup, I-notime, ...).
This makes every route NOT CLEAN until that triage is ported.  The owner's words allow exactly that: "rows or explicit
NOT CLEAN".

### 2. Rule J never gates, and its gate switch would hide the violation (HIGH, confirmed)

**What happens.**
- J is not in SIZED_RULES (`rulec_size.cc:161-165`).
- `run_round` never sets `Options::target` (`rulec_round.cc:900-906`), so a kernel J row below 0 stays an "ok" row
  that negative_sized.tsv skips.
- With `target` on, the row becomes status "gate" (`rulec_arb.cc:526-535`).  "gate" is not "ok", so finding 1's
  filter drops it as well: from negative_sized.tsv, from report.txt's NEGATIVE list and from the constraint list.
- A0's rise and a station's stale acknowledge (audit T258, forks 3 and 4) have no rows at all (rulec3 README
  section 9: 60.2(e) not implemented).

**Evidence.**
- t1 (`runs/review/t1_j`): +1500 ps on the two arcs from ucontrol_merge6_f's A0 to uarb2.ua1/ua2.
  - Only J moves: `J -1043 client 2: A0 ... late 1873 ps, grant early 1130 ps` at 0.20; -934 for client 1; -960 /
    -823 at 0.31.
  - report.txt lists 2 J rows under NEGATIVE at each band, yet status is `clean 0` with 0 negative_sized rows.
- t5 (`runs/review/t5_jtarget`): the same input with a test-only copy of rulec_round.cc that sets
  `opt.target = true` (`runs/review/rulec_target`).
  - Status is still `clean 0`.
  - The two J rows are gone from report.txt entirely: 0 matches for the A0, against 4 in t1.

**Fix.**
- `Sizer::write`: write rows of status "gate" (and kernel J rows below slack) into negative_sized.tsv as
  "unfixable", and list them in report.txt's NEGATIVE section.
- Then set `opt.target = true` in run_band.
- Add A0-rise and stale-ack rows per research's spec when it lands.

### 3. Unresolved routing elements fail the Python round and pass in-process (HIGH by the bar; code)

**What happens.**
- xray_delay.py exits 2 when a routing element does not resolve against prjxray-db ("those arcs kept nextpnr's
  number", xray_delay.py:1183-1187).
- size_step.sh then stops: `size_step: xray_delay FAILED; exit 1` (size_step.sh:19).  The sizer marks the round
  failed (`sizer_short = -1`).
- In-process, `SizerXray::write` (`line_size.cc:382-437`) never reads `res.unresolved`.  Only xray.log gets the FAIL
  line (`xray_rc_core.cc:3254`), and nothing reads xray.log.  The round runs on nextpnr's numbers for those arcs and
  can write `clean 0`.
- The same kind of case: where xray_delay.py crashes on a lone disconnected cell port, the C++ reads "no net"
  (data/rc/README.md, "Where xray_delay.py crashes").
- The hold check warns and goes on (`hold_fix.cc:863-865`).  Unresolved clock-tree elements make the capture clock
  early, which is the optimistic side for hold.

**Trigger.** A route through a pip or wire the prjxray-db has no timing for.  Not seen on the lanes; xray.log is
clean there.

**Fix.**
- In `SizerXray::write`, when `res.unresolved > 0`: log_warning and `return false`.  The round then falls back, and the
  step fails exactly as the Python does.
- In hold_fix, treat `unresolved > 0` as "not checked, FAIL".

### 4. CA_CELL_BAND=m36 and CA_PAD_STALL_PS carried silently (MED, confirmed)

`RoundConfig::from_env` implements both (`rulec_round.cc:405-409`, `417-423`).  They are recorded only as "config:"
lines in each round's inproc.txt (`1036-1046`).  `rr.log` does not carry them (nothing in pnr.log), and neither does
status.txt or sizer.log.

Evidence: `runs/v34/cl_v34` r4 inproc.txt shows `config: CA_CELL_BAND m36` and `CA_PAD_STALL_PS 10`; pnr.log has no
match for "m36" or "PAD_STALL".

The owner: "do not carry them over silently; they retire with the sign-off".

Fix: refuse them in from_env (the step then runs, loudly), or at least log_warning both in pnr.log every round and add
them to the sizer's summary line until research retires them.

### 5. Corners by cell class, not by the side of the constraint (MED, documented as not done)

`corner_sdf_text` pins every chain element at band 0.2 (`rulec_round.cc:619`) at both rule corners (890, 915), as
corner_sdf.py does.  So "chain fast, rest slow" is never evaluated, and the band guards stay.  This is an unmet bar
item; the READMEs place the sign-off with research / M5b.

Fix: port research's 22:47 corner sign-off (late at MAX against early at MIN) once its spec lands.

### 6. Rules L / K not ported: an undocumented verdict difference (MED, latent)

`unchecked()` emits one gap row per bd_link_dc controller (`rulec_ctx.h:1406-1414`).  Finding 1 makes that CLEAN.
The Python at 08a7630309 computes L and K rows (tighten.py:2415, 2474), both in SIZED_RULES (corner_audit.py:190), so
a violated L/K row makes the step `short`.

data/rulec/README.md section 8 reads as if the paths were present ("M2's code paths for them ... are unchanged").

Trigger: any netlist built with `define BD_LINK_DC` (cells/rtl/bd_link.v:230).  The flow does not set it today.

Fix: throw RoundUnsupported when a dc controller is present, so the Python, which has L/K, runs until they are ported.

### 7. Race candidates dropped at discovery (MED; the Python does the same)

race_find keeps a latch-fed steer only if one of the steer's other inputs comes from a `_j.` join that reads L's
rdly chain (`race_find.cc:143-163`; race_find.py:44-70, `if not gl: continue` at 68).  The steer must also match
`ucond_br\d+.u$LUT[56]/A\d`.

Otherwise the race never reaches race_pad, so the R! row for skipped races never fires.  The owner asks that skipped
races become rows; only skips after discovery do today.

Fix: for every IC arc `<L>.lat.odd.u/O6 -> <steer>/A*` with no request pin found, emit a "skipped (request pin not
found)" entry.  race_pad already turns that into R!.  research must make the same change in race_find.py.

### 8. Revision check and fallback (MED)

- The check hashes the 11 rule files under `$SZ_R` (`rulec_round.cc:271-283`, `320-334`), not the NEXTPNR_SIZER
  command the round replaces (`line_size.cc:932`).  SizerInproc never sees the command.
  - A flow that points NEXTPNR_SIZER at a newer size_step.sh (HEAD's `--failed` / verdict lines, other knobs) while
    SZ_R stays at 08a7630309 silently gets 08a7630309's semantics in-process.
  - Fix: refuse unless realpath(NEXTPNR_SIZER) is `$SZ_R/research/tools/inplace/size_step.sh` (or hash the command's
    file and its sibling size_io.py).
- A refused or failed round runs 08a7630309's Python.  That Python has findings 1-2 and also drops unparsed race lines
  silently (no `--failed`).  So every RaceUnsupported, revision or knob refusal also gives up the port's R! gates.
  This is inherent to the design; worth saying in the README.
- At research HEAD the check refuses every round:
  - size_step.sh 7a3c4ff0 against fec178b0, corner_audit.py 9341875f against 7f53e8cd, tighten.py and race_find.py
    differ too.
  - The fallback then runs HEAD's Python, which already gates X / G / U / J.
  - So the weaker in-process semantics apply only at the old revision.
- Needless refusals: any byte change in a guarded file refuses (whole-file hash).  That errs on the safe side.

### 9. Hold repair (LOW-MED; code)

- **Residual failures are not a verdict.**
  - "no detourable arc left on its path" (`hold_fix.cc:1494`) and "no detour reaches" (1328) are log_warnings.
  - The end is an Info line "N failing endpoints before, M after" (1535), and nextpnr exits 0.
  - The route's "hold FAIL" comes only from research's own checker (FOR-NPNR: "A route still failing hold after repair
    stays in the table with 'hold FAIL'").
- **Nothing checked reads as "nothing to repair".** With no PS7 FCLKCLK clock root, the check returns no endpoints
  (889-892) and run() logs "nothing to repair" (1437-1441).
- **Skipped endpoint classes are counts, not failures.**
  - Endpoints without a capture-clock arrival (a second clock, a clock through a non-BUFGCTRL buffer) and endpoints no
    same-clock launch reaches: counted in the Info line only (614-626).
  - Pins with no SETUPHOLD in nextpnr's SDF never appear: LUT-RAM / SRL write pins (SLICE_LUTX ports other than A*/O*
    are TMG_IGNORE, `arch.cc:3124-3131`) and IO registers.  Not present in the mul_example route checked here.
  - FF SR pins get upstream's default 100 ps hold, not prjxray's (`arch.cc` getPortClockingInfo: only D and CE are
    looked up).
  - hold_fast.py reads the same SDF, so the downstream judge shares these blind spots.
- **Side effects of a detour.**
  - Sound: a detour rips only the arc's private INT segment between T and the branch point (1097-1120), so the net's
    other sinks keep their routes, and their SLOW_MAX change is logged.
  - The bench clock is re-timed and logged (benchFmax) but not refused if it drops below --freq.
  - With NEXTPNR_SIZER also set, a kernel (bridge_i.udut) net can be detoured after the sizer's last evaluation.
    NEXTPNR_HOLD_EXCLUDE is gone, and the v34 README says the combination is untested; research: "Not for ours".
- **Fix.**
  - End run() with one log_warning "hold_fix: hold FAIL: N endpoints after repair, K not checked (no capture clock),
    U unreached, R unresolved" whenever any count is nonzero, and make a missing clock root a FAIL line.
  - Refuse NEXTPNR_HOLD_FIX together with NEXTPNR_SIZER, or skip bridge_i.udut nets, until an A/B against the
    sign-off says otherwise.

### 10-13. Low

- **10.** XRAY_NEGCTL_WRONG_PIP=1 (xray_delay.py:130; data/rc/README.md: "not ported") and CA_FAST_SELFCHECK=1
  (ca_fast.py:901) are read by the step's Python but neither refused nor implemented.  A negative control set in the
  environment silently does nothing in-process.  Fix: refuse both in from_env.
- **11.** Vacuous rows are decided from SDF arcs (`rulec_ctx.h:921-926`: no controller has a latch-enable arc, so "no
  bd_latch in this design").  A lost arc class reads as "nothing to check" instead of a gap; the Python does the same.
  Fix: compare with the netlist's bd_latch / RAMB / steer cells and make a mismatch a gap (gated per finding 1).
- **12.** With AUTO_RACE_Z unset or empty, no round runs the race check (`rulec_round.cc:980`, as size_step.sh), and the
  only trace is "races not run" in inproc.txt.  Fix: log_warning it, or refuse in the flow build.
- **13.** Small robustness items:
  - `read_targets` stops at the first malformed chains.tsv line without a word (`line_size.cc:841`).
  - The status is matched by prefix: "clean..." counts as clean (969).
  - The race_lines.txt restore ignores write_file's result (628).
  - In run_round, if the second band's std::thread fails to start, the first is still joinable when the vector is
    destroyed, so std::terminate: a crash instead of the fallback (944-951).

## Checked and found sound

- **Fallback cleanup.**
  - The failure branch removes status.txt, chains.tsv, sizer.log, the race files, inproc.txt, ca_*.txt, ca/ and specs/,
    and restores race_lines.txt (`line_size.cc:615-635`).
  - sizes.vh, arcs.tsv and xray.log are rewritten by the step before anything reads them.
  - nextpnr.sdf: removed when the xray pass worked, written only for a fallback, from the design as written (inside
    sizerWrite's `after`).
  - The stamp nonce is per round and per attempt.
  - The sizer reads status.txt after the step; a missing or empty one is "sizer failed" (`sizer_short = -1`).
  - ca/ is removed at the start of each round.
  - No stale file reaches the step or the sizer.
- **Environment refusals** against each Python truthiness test, at 08a7630309:
  - BD_SKEW_MUXN, _E_JOIN, _STEER_SELF, _GATE_LAPS_OFF, BD_RAM_GUARD_PS, BD_PEERS_CELL;
  - CA_SIZERULE_FLOOR / _MLO, CA_TRIM, CA_JOINAWARE, CA_PAD_SLOPE, CA_BENCHCAP / _PS / _OWNJOIN, CA_JOIN_PEERS,
    CA_ODD_LINKS, CA_MUX_PEERS, CA_DEBUG_FOREIGN, CA_ALLCONS, CA_CELL_BAND, CA_RAM_BAND, CA_CHAIN_BAND_REL;
  - AUTO_RULE_CORNERS, AUTO_GUARD_E (`%,*` / `#*,` split), AUTO_RACE_KEEP.
  - Every value the Python would read differently is refused (a refusal is safe).  Exceptions: finding 10;
    CA_FAST=0 (the Python's slow path, same rows); BD_SKEW_E_JOIN_DEPTH (only with E_JOIN, which is refused).
- **Hash coverage.**
  - Every Python file the step's rule imports or reads at 08a7630309 is in the list.
  - bdc/emit.py (select_path_macros) is never reached: CA_SIZERULE=1 forces --shrink-selects.
  - Whole-file FNV-1a 64: cannot pass a file that differs.
- **Race port.** R! for:
  - a failed race_find or race_kappa, a race_pad failure, an unparsed race_find or race_kappa line, no race_find
    output;
  - a kappa line count unlike the race count;
  - a short race with no line.
  - sd = 0 with mean >= 0 is R! through race_mc's ZeroDivisionError path (`race_mc.cc:569-572`); sd = 0 with mean < 0
    is a short R row.
  - RaceUnsupported is thrown before any file is written.
  - The port applies f095e385ee's gating rows even when SZ_R's race scripts are 08a7630309's: stricter.
- **Sizing glue against the Python.**
  - size_io cur / chains (`rulec_round.cc:745-803` against size_io.py), merge_rules (`rulec_size.cc:1285-1374`), and
    count_neg (`tail -n +2 | grep -c .`) agree.
  - negative_sized.tsv = corner_audit's: as built, sized kernel rows, margin < slack, printed truncated.
- **Threads.**
  - Each band has its own Graph / Netlist / Engine / Sizer.  The JSON is fully indexed before the threads start.  The
    in-memory input registry is under a mutex.  Band and sensitivity-worker exceptions are carried back through
    exception_ptr.  The flow pins one sensitivity thread.  The global `g_tsv` is used only by rulec_cli.
  - Test t7 (`runs/review/t7_thr`): `rulec_size --mode incr` at 1 against 2 threads on the round's 0.31 band gives
    byte-identical sizes.vh, negative_sized.tsv, lines.tsv, sens.tsv, report.txt and verify.txt.
- **RC-tree reuse.** Keyed by the net's full wire->pip map, always keyed (`xray_rc.cc:145-153`,
  `xray_rc_core.cc:2116-2147`).  A changed route always rebuilds.
- **Rule E's steer-self floor.** Swallowing CombinationalCycle (`rulec_skew.cc:705`) only drops a credit: the safe
  direction.
- **Cycle selection** (`line_size.cc:1327-1340`, `common/command.cc:535-740`).
  - A failed sizer ranks last (`short_rank`).
  - A step rc != 0 or no `P=` ships pass 1.
  - An ERROR, a re-place or an exception in pass 2 ships pass 1.
  - Both passes failed: decided by P, which is unavoidable and what a run without the cycle pass ships anyway.
  - A missing status.txt makes `sizer_short = -1`, never CLEAN.
- **Hold check, fail-closed paths.**
  - A missing FAST_MAX row gives INF capture arrival, so -inf slack (FAIL).
  - Not exactly one BUFGCTRL, or a missing clock path, gives credit 0 (conservative).
  - SDF fields that do not parse are counted and warned.

## Not covered

- Full equivalence of rulec's rule logic (~10k lines) to tighten / skew / arb_fork / corner_audit: I relied on the
  documented corpus comparisons.
- The RC model's numerics and race_mc's Monte Carlo.
- The cycle pass at run time (code read only).
- The detour search beyond its rip scope.
- No nextpnr run was made: findings 3, 6-13 are from the code.

## Files

- `scratch/review/round_r4.sh`: the round test driver (`BIN=` picks another binary).
- `runs/review/rulec/`: rulec_round, rulec_cli, race_cli and rulec_size built from c25046da's xilinx/rulec.
- `runs/review/rulec_target/`: the test-only copy with `opt.target = true`.
- `runs/review/t0_base`, `t1_j`, `t2_jgap`, `t3_ecycle`, `t4_nom36`, `t4_nostall`, `t5_jtarget`, `t6_keep`, `t7_thr`:
  the runs.
  - t3: a planted LUT self-loop on a mux select changed nothing (taken as latch feedback).
  - t4: on this raise-only round, m36 / pad-stall on or off gives the same proposal.
- `runs/review/py08`, `runs/review/pyf0`: research's Python at 08a7630309 and f095e385ee, for reference.
