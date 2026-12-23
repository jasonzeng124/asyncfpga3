# review2: npnr-m5b (fa4b9d09) and npnr-m5c (ea836074), read and tested

Reviewer: an independent helper, 2026-12-23, 18:32-19:30 UTC. Read and tested only. No code under review was changed.
Nothing was committed or pushed.

**Scope**
- **npnr-m5b** (`runs/m5/npnr`): `git diff c25046da...fa4b9d09 -- xilinx`. This is the C++ round at research
  a3cb05fa07 + R1 1-3, with the verdict block (gap triage, X / J / Ch / U / G / Ix rows) and the refusals.
- **npnr-m5c** (`runs/m5c/npnr`): `git diff f59f67fc...ea836074 -- xilinx`. This is part 1 of the corner sign-off:
  rulec_signoff.{h,cc}, the engine hooks and the `rulec_size --signoff` driver. Where it mattered I also read the trial
  merge `npnr-m5cx` (`runs/m5c/npnrx`).
- **Compared against the Python:** `runs/m5b/resR1` (corner_audit.py, tighten.py, skew.py, arb_fork.py,
  size_step.sh, merge_rules.py) and `runs/m5c/research2` (signoff_audit.py, signoff_size.py).
- **The bar:** PROGRAM 2026-12-22 22:25 and 23:18. Research's rulings: a check that cannot evaluate must gate, and full
  precision is the semantics.
- I did not repeat the findings of `repo/npnr/data/review/REVIEW.md`. Its item 1 (gaps never gate) is closed by M5b.
  Finding 1 below is what is left of it.

## Findings, ranked

| # | Severity | Where | What | Evidence |
|---|---|---|---|---|
| 1 | MED-LOW | m5b rulec_verdict.cc:786-787 (raised at rulec_ctx.h:1540-1548) | An SDF arc line the rule cannot read (`G sdf`), or a starts_reaching cone cut at 20000 pins (`S`), is a note only. The verdict and the status ignore it, and the rows rest on a graph with arcs missing. | **TEST** t_unread (tm_r1): 2 unreadable lines move rule I from -31.96 / -139.26 to +188.46 / +119.27; the status goes from `short 4` to `short 2`, with no gate row |
| 2 | MED-LOW (after the merge) | m5b rulec_verdict.cc:592-595 (the same lines in npnr-m5cx) | rule_i_cross reads the latch close at LATE. The close is a must-be-later term, so under the sign-off it is read at MAX: an optimistic Ix row. Rule S in the same file reads it at EARLY (:220-226). Not on m5c README item 7's list. | code (the Python reads MAX too) |
| 3 | LOW-MED (shared with the Python) | m5c rulec_signoff.cc:82-140, 234-246 | Arcs whose FAST_MIN exceeds FAST_MAX get a MIN twin above the MAX weight. Both legs are optimistic on those arcs (21-53 ps each), credit() goes negative there, and prune_exact's premise (credit >= 0) breaks. | **DATA** 5 arcs on tm_r4, 7 on tm_r1, 0 on countloop. **TEST** fast_swap: 0 of 130 / 133 FAST base rows move on tm, so it is latent |
| 4 | LOW (latent, shared) | m5c rulec_signoff.cc:224-228, 236-238 | A graph arc with no MIN-map entry takes its MAX value on the must-be-later side. It is counted in signoff.txt (miss0) and gates nothing. | code; miss0 = 0 on tm_r4 / tm_r1 FAST |
| 5 | LOW (latent) | m5b rulec_rules.cc:160-166, 175-176 | Rule J's "no SDF path given" branch sets no j_raised, so no X row. The reuse branch (sh->ready) restores j_rows only, not j_raised / j_bad / j_gaps / j_unres / j_last. A triaged run that is not its Engine's first run would lose the X and J-unresolved gate rows. | code; not reachable in the flow today |
| 6 | LOW | m5b line_size.cc:621-637 | check_step_command accepts `sh` / `/bin/sh` (size_step.sh needs bash), a symlink to $SZ_R's size_step.sh in another folder (the script then runs that folder's size_io.py), and a bare word that realpath resolves against the working folder while the shell searches PATH. The in-process round then runs where the step it replaces would fail or differ. | code |

No finding is HIGH. Of the rest of the verdict block, everything I could trigger gates: G, X, U and Ix rows reach
negative_sized.tsv and the status in both bands. The sign-off's (b) computation matches signoff_audit /
signoff_size, except for the items above, which are shared with the Python.

---

### 1. Unreadable SDF lines and truncated cones never gate (MED-LOW, confirmed by test)

**What happens.**
- `Ctx::unchecked()` (rulec_ctx.h:1520-1550) raises gap rows for what tighten cannot see:
  - `G sdf`: "N IOPATH / INTERCONNECT line(s) with no readable delay: their arcs are absent from the graph" (:1540-1543);
  - `S <pin>`: "starts_reaching stopped at 20000 pins ... rows that read it are not exact" (:1545-1548);
  - `H <station>.ucap`: the capture latch (:1536-1538).
- The triage's gap loop drops every row whose kind it does not map: `} else continue; // a rulec-only note`
  (rulec_verdict.cc:786-787).
- These rows therefore never reach verdict.tsv or negative_sized.tsv. They appear only in report.txt's "rulec: every
  gap row" list.
- The Python is silent on the same inputs. Its regex skips the line, and its partial set depends on set order. So the
  C++ equals the Python, but both fail open. The bar says a check that cannot evaluate must gate.
- The M5b README (row 1 of the review table) says "rulec-only 'did not settle' rows are '?' too". It does not say that
  the other rulec-only notes are dropped.

**Test** (`scratch/review2/t_unread.sh`, output in `scratch/review2/t_unread_tm_r1.txt`):
- M5b's `rulec_round` (fa4b9d09), test_memory_10 round 1 (`runs/m5b/in/tm_r1`, a copy in `runs/review2/in/tm_r1`), no
  race step.
- Two INTERCONNECT lines are written as `(-1:-1:-1)`: `ulink_n_trueResult_10 ... stage[1].pair[4] O5 -> stage[2].pair[4]
  LUT5/LUT6 A3`. That is the latest bit of the worst rule I row.

| case | status | rule I, ulink_n_trueResult_10 stage[2] (0.20 / 0.31) | negative_sized.tsv |
|---|---|---|---|
| ok | `short 4` | -31.96 / -139.26 | C x2, I x2 |
| unread | `short 2` | +188.46 / +119.27 | C x2 only |

The only trace is report.txt's `G? sdf: 2 IOPATH / INTERCONNECT line(s) with no readable delay`. verdict.tsv shows no
G row.

**Trigger.** It is latent today:
- No `S?` or `G?` row appears in any report.txt under runs/m5 or runs/m5b (23.5k rulec gap rows in all).
- minmax_scan.py finds no negative delay in the tm or countloop xray SDFs.
- What could produce one: an in-process xray text with a negative or colon-less value (M1's port), or a design whose
  starts_reaching cone passes 20000 pins (a larger kernel).

**Not a problem:**
- `H ...ucap` is checked by research's judge (`caphold.py` in suite_one.sh; FLOW-PARTS.md row 12). It is right to keep
  it out of the round's verdict.
- `D -` "no routed netlist" belongs to a screen (D is superseded).

**Smallest fix.**
- In `Ctx::triage`'s gap loop, map `r.rule == "G" && r.label == "sdf"` and `r.rule == "S"` to kind `"?"` (GATE), as
  the A' "did not settle" rows already are. That is two `else if` branches, and the G row then reaches
  negative_sized.tsv through verdict_rows.
- Tell research. The Python should gate an unread arc line too (tighten's parse could count the lines it skips).
- The upstream-lag notes (rulec_ctx.h:766, 778: "no upstream controller found") are WARNINGs in the Python. They are
  worth the same question: the A row is then measured without the lag.

**Covered by a test?** Not before this review. negctlR1 / gatesR1 inject f_gap, j_unres, c_cannot and ch_nopath, but no
unread line and no truncation.

### 2. rule_i_cross reads the close at LATE (MED-LOW once M5b is merged into the sign-off)

**What happens.** In rulec_verdict.cc:592-595, `t_close_rel` takes `latch_enables(ctl, LATE)` and
`min_out(e.first, LATE)`.
- The close is the must-be-later side of rule I (data must arrive before the latch closes). The request legs of the
  same function use `earliest_disturbance` on `T.early` (EARLY).
- Under the band rule EARLY == LATE, so nothing changes.
- Under the sign-off (npnr-m5cx), LATE is the MAX weight. The close is read at MAX (optimistic, by the enable arc's and
  the latch IOPATH's MAX-MIN, about 15-20 % of 400-600 ps at SLOW), while the rise / ack / fall legs are read at MIN.
- The Ix row then gates on an optimistic margin, so a MEASURED Ix can become COVERED.
- Rule S's close in the same file uses EARLY (`close_rel`, :220-226), as tighten's rule I does in npnr-m5c
  (rulec_ctx.h:1117-1135).

**The Python:** corner_audit.rule_i_cross reads `edges` (the MAX dict) for the close, so it is the same.

**Not documented:** m5c README section 4, item 7 lists tighten's rule I close and aprime.cc:88, but not corner_audit's
rule_i_cross.

**Trigger.** Any Ix MEASURED row under the sign-off once M5b is merged. tm_r1 has 13 Ix MEASURED rows at band 0.20 with margins
of 2790-6258 ps, so none is decided by this today.

**Smallest fix.**
- Use `EARLY` in both calls at :592 and :595. It is exact under the band, because EARLY == LATE.
- Add corner_audit.rule_i_cross to item 7's list for research.

**Covered by a test?** No. m5c's checks ran on the band-equivalent rows, and the npnrx check compared rows, not
verdicts under the twin.

### 3. FAST_MIN > FAST_MAX arcs give an inverted twin (LOW-MED, shared with the Python; data-confirmed, latent on tm)

**What happens.**
- `so_write_corner` takes FAST_MIN for the MIN SDF and the FAST_MAX comment for the MAX SDF, unchanged.
- `SoTwin::wmin_of` (rulec_signoff.cc:234-246) gives an unscaled arc its MIN value, and a scaled arc `w * m / M`, with
  no clamp. signoff_audit's wmin (SO:116-124) is the same.
- Where m > M, the must-be-later walk is longer than the arc's MAX, and the must-be-earlier walk is shorter than its MIN.
  Both legs are optimistic on that arc.
- Shared arcs cancel through the credit (credit() = MAX - MIN goes negative there). Unshared arcs do not.
- prune_exact (`so_check_record`, rulec_ctx.h:599-603) drops pairs with (a) >= m* + bc* + CAP. That is exact only if
  every pair's credit is >= 0. A negative credit can put a dropped pair below b*.

**Data** (`scratch/review2/minmax_scan.py`, output in `scratch/review2/fast_swap_tm.txt`):
- tm_r4: 5 of 53494 arcs have FAST_MIN > FAST_MAX. tm_r1: 7 of 53904. countloop rv_t3: 0 of 96350. SLOW: none
  in these three.
- Examples from tm_r1:

| arc | FAST_MIN | FAST_MAX | over by |
|---|---|---|---|
| `$auto$ff.cc:337:slice$8486/Q -> umem_controller1_uport...$23016/A4` | 446 | 399 | 47 ps |
| `umux0.udly.chain.g[5].u/O6 -> ulink_n11__0...ctl.u.u A5` (a delay line's last arc, so it is scaled: twin = 1.13 x MAX) | 463 | 410 | 53 ps |
| two latch loop wires (`ulink_n28 ... lat.pair[4] O6 -> A1`) | | | |
| `ulink_n_trueResult_10 ... pair[24] O5 -> umux1.udat.pair[24] A2` | 558 | 537 | 21 ps |

**Test** (`scratch/review2/fast_swap.py`):
- m5c's flow `rulec_size --signoff fast --base-only` on the xray SDF as it is, then on a copy where those arcs carry the
  conservative interval [min, max].
- The FAST base rows are identical on both tm routes (0 of 130 and 0 of 133 differ). None of these arcs binds a row
  today.

**Smallest fix.**
- In `so_write_corner` (or SoTwin's sd), give each arc MIN' = min(MIN, MAX) and MAX' = max(MIN, MAX).
- In wmin_of, clamp the ratio m / M to <= 1.
- Count such arcs in signoff.txt.
- Tell research: xray_delay's FAST_MAX is below its FAST_MIN on these wires, which is a data question for the RC
  model.

**Covered by a test?** No.

### 4. A twin arc with no MIN value is read at MAX on the must-be-later side (LOW, latent, shared)

**What happens.**
- In wmin_of (rulec_signoff.cc:236-238), "not in the MIN map" returns `w`. So that arc's must-be-later value is its MAX:
  an upper bound used as a lower bound.
- The count is `miss0` (:224-228), written to signoff.txt and the timing line only. Nothing gates on it.
- The Python does the same (CR["miss"]).

**Trigger.**
- A line whose MIN column cannot be read while its MAX column can, or a pin name the MIN parse maps differently.
- miss0 = 0 on tm_r4 and tm_r1 at FAST. Both SDFs come from the same xray lines, so this is unlikely, but nothing would
  notice it.

**Smallest fix.** Either take 0 (a sound lower bound) as the twin of a missing arc, or emit a gating row (`X signoff
twin: N arcs with no MIN`) when miss0 > 0.

**Covered by a test?** No.

### 5. Rule J's state is not carried to a reused run, and "no SDF path" raises nothing (LOW, latent)

**What happens.**
- In `run_tighten`, the branch `else c.note_row("J", "arb_fork", "gap", "no SDF path given: rule J did not run")`
  (rulec_rules.cc:175-176) leaves `j_raised` false. So exit_codes gives arb_fork rc 0 and no X row. The gap row is then
  dropped by the triage (finding 1's loop).
- The `if (reuse)` branch (:160-166) copies `sh->j_rows` and `sh->j_summary` only. The fresh Ctx's `j_raised`,
  `j_bad`, `j_gaps`, `j_unres` and `j_last` stay empty. A triaged run that reuses (`env->triage && sh->ready`) would
  lose the X row and every J-unresolved gate.

**Trigger.** None in the flow today:
- the round always passes `bd.sdf_path` (rulec_round.cc:958);
- `Sizer::size` runs `eng.base()` first on a fresh Engine, so the triaged run is always the one that fills `Shared`.

It would bite a driver that calls base() twice or late, or a future change to the run order.

**Smallest fix.**
- Set `c.j_raised = true; c.j_last = "no SDF path"` in the no-SDF branch.
- Store the five j_* fields in `Shared` beside j_rows and restore them in the reuse branch. Or throw when
  `env->triage && reuse`.

**Covered by a test?** No.

### 6. The step-command check accepts commands whose Python step would differ (LOW)

**What happens.** In `check_step_command` (line_size.cc:621-637), the command is split on whitespace, a leading
`bash`, `sh`, `/bin/bash`, `/bin/sh` or `/usr/bin/bash` is dropped, and the one remaining word must have the same
realpath as `$SZ_R/research/tools/inplace/size_step.sh`. That accepts three commands whose step would behave
differently:
- **`sh .../size_step.sh`.** size_step.sh uses bash arrays (`dirs=()`, `"${dirs[@]}"`), so under dash the step fails
  at once, while the in-process round runs.
- **A symlink to $SZ_R's size_step.sh in another folder.** size_step.sh sets `H=$(cd "$(dirname "$0")" && pwd)`, the
  logical folder, and runs `$H/size_io.py`. So the step would use that folder's size_io.py, or fail if there is none.
- **A bare relative word.** realpath resolves it against nextpnr's working folder. `system()` runs it through
  `/bin/sh`, which searches PATH for a word without a slash.

**Direction.** None of these weakens a verdict. The in-process round runs research's rule in each case. But the A/B
between the round and the step it replaces is no longer like for like.

**Smallest fix.**
- Accept only `bash` / `/bin/bash` / `/usr/bin/bash` as the prefix.
- Require a word containing `/`.
- Require `lstat` to show it is not a symlink, or compare `realpath(dirname(word))` with
  `realpath($SZ_R/research/tools/inplace)` as well.

**Covered by a test?** tm_cmdR1 covers a wrapper script (refused, correctly). None of the three variants above is
tested.

---

## Checked and found sound

**M5b: the verdict and the refusals**
- **verdict_rows** (rulec_size.cc) matches corner_audit.verdict_rows (CA:223-264) line by line:
  - the exit codes give X for rc outside {0, 1};
  - GATE_ONLY is J / Ch;
  - SUPERSEDED rows are listed only;
  - U is "not placed";
  - G is -1 "unfixable";
  - Ix gates below slack;
  - the prefix filter on gap labels (except "skew") matches;
  - the C++ adds `X rulec no triage` when the triage did not run, which is stricter.
- **The status:** both bands' rows are concatenated by the merge. `count_neg` is `tail -n +2 | grep -c .` (as
  size_step.sh's neg()), so every G / X / U / Ix / R! row counts.
- **Existing outputs:**
  - Ch "hold not checked" rows become `G ? ...uco` (negctlA/ch_nopath, `short`);
  - 13 Ix MEASURED rows on tm_r1 carry their measurement in verdict.tsv;
  - I-capture and J-unresolved gate.
  - `MEASURED` is set only where rule_i_cross returned a value (rulec_verdict.cc:877-918). Otherwise the row falls to
    I-capture GATE, COVERED-by-A, or "?".
- **Exit-code emulation:**
  - tighten's rc-2 cases (false-arc prune abort, combinational loop) throw in rulec, and the round falls back to the
    Python step;
  - skew's aborts set rc 2, which gives X;
  - arb_fork raising sets j_raised, which gives X.
- **bd_link_dc refusal** (`.ctl.ub`): a superset of tighten's L/K trigger (RE_DC_B on stops).
- **Ack-cut refusal** (`.uhold$LUT5`): matches RE_UHOLD5, including the SDF's `\$` escape. review_m5b.sh tests it.
- **from_env:**
  - every CA_ / BD_ / AUTO_ knob the Python files read is refused when it is set off its implemented value, or is
    forced by size_step.sh's own line;
  - values with spaces, signs or junk are refused (`all_digits`, `plain_number`). That is the safe direction even where
    Python's int() would strip them;
  - empty values follow `${X:-default}`.
- **Race step:** RACE_SCRIPT is size_step.sh:38-56 verbatim (R! row on race_pad failure, `--failed` on race_find /
  kappa failure). The condition (`n == 0 || round >= 3`) and the recount match.
- **SizerXray::write** refuses when unresolved > 0 or noconn > 0. Both are counted on every pass, including cached
  nets.

**M5c: the sign-off**
- **Sides:**
  - rule H: t_en at LATE, the disturbance at EARLY;
  - rule I in npnr-m5c: the close at EARLY, the data at LATE;
  - rule E's walks;
  - check(): the early pin on the EARLY table, late pins on the LATE table;
  - hold_delta on T.W[EARLY];
  - the rule C clock from T.late.
  - Rule F's tap is the one documented deviation (flow LATE, which is more conservative than the Python).
- **The driver:**
  - guards 1/1, a_frac 0, a_min 0, RAM guard 0 and T_CO from the corner MAX, as signoff_size.py does;
  - with no RAMB18 CLK->DO arc, T_CO stays 2454 in both (conservative at FAST, 1098 measured on tm). xray_delay gives
    clock-to-out for RAMB18E1 only (its xray.log), so a RAMB36 / FIFO design is that tool's gap, not this port's.
- **Rule J:**
  - captured once per corner from the MIN and MAX SDFs, as signoff_size does at its base run;
  - a client unresolved at either corner gives (b) = -1, a gating row;
  - if rule_j throws in the capture, nothing is captured, so every J row is -1 (fail closed).
- **Failures:** a `--netsplit` failure gives credit 0 (conservative, as the Python). A `--dip` parse error throws, and
  rulec_size exits non-zero.
- **Pair minimum:** the in-net credit is capped at SO_CAP with the FLAG text (as pair_min). Pairs are replayed below
  m* + bc* + CAP (exact while credits >= 0; see finding 3). A failed replay gives the empty record (credit 0).
- **A/B credit:** only when exactly one distinct check() record matches the row's (a) and label. Any other count gives
  credit 0.
- **E credit:** only when the captured prefix's tmin equals the row's tc.
- **C / Ch / S:** (b) = (a), credit 0 (part 2).
- **INCR:**
  - make_view compares the twin weights as well as the MAX weights, and refuses to mix twin and one-weight states;
  - each replayed start pushes its EARLY and LATE table keys into the read set (the pwalks reach what those tables
    reach);
  - the bridge-test memo is keyed on the topology and the storage members of `allow` only, which is exactly what the
    BFS reads;
  - the README's INCR vs FULL check (73 and 83 runs, byte-identical) agrees.

**Not findings, for the record**
- The M5b flow build keeps runtime test hooks: `NEXTPNR_SIZER_INPROC_NEGCTL` / `_FAIL`, `NEXTPNR_SIZER_XRAY_NEGCTL` and
  `XRAY_RC_NEGCTL`, documented as "to be removed at adoption".
  - Each is an explicit opt-in with a log_warning or log_error.
  - NEGCTL plants a real error in the final proposal, so the adoption build should compile them out, as v34's hooks
    were.
- `check_bundled` makes no sign-off record, so its rows get credit 0 (conservative).

## Files

**Scripts and outputs** (in `scratch/review2/`):
- `t_unread.sh`: finding 1's test. `TEST_IN=runs/review2/in` uses the kept copy; it also needs `runs/m5b/resR1` for
  SZ_R and the spec.
- `t_unread_tm_r1.txt`: its output.
- `minmax_scan.py`: the inversion scan.
- `fast_swap.py`: the conservative-interval SDF copy.
- `fast_swap_tm.txt`: finding 3's scan and test output.

**Kept input:** `runs/review2/in/tm_r1`, a 40 MB copy of `runs/m5b/in/tm_r1`, so that finding 1's test survives the
deletion of runs/m5b. It is the only thing left in `runs/review2`. Delete it when M5b lands.
