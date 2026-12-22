# cyc4: the cycle pass ships the better of its two routes (nextpnr npnr-sel, tc/sel)

Helper C, 12-22 (UTC).  Predictions and their results, in the order written: `PREDICT.txt`.

## What it is
- **nextpnr npnr-sel e1068723** (local branch in `nextpnr/`) = npnr-cyc 7a8bcf0b + 3 files, +450 -17:
  `common/cycle_select.h` (new), `common/command.cc`, `xilinx/line_size.cc`.
- **Patch:** `repo/npnr/patches/sel/npnr-async-timing.patch` = `git diff e79c6b16 npnr-sel`, sha256 ca3dc725c59182d8.
- **Toolchain:** `tc/sel`, nextpnr sha256 3b4f26ac478b4c72; `cells/verify/toolchain.sh`: all 10 fingerprints ok.
- **Step:** `repo/npnr/data/cyc/cycle_step.sh` gains a mode, `cycle_step.sh DIR measure`: p_corner worst only, no
  cwnets / nets.txt; prints `cycle_step: K P=<ps> measure (VERDICT: ...) Ts`, exit 0 iff P is a number.  Without the
  second argument it is what it was (cyc's pass 1 is unchanged).
- **No knob:** with NEXTPNR_CYCLE set, the selection always runs.  NEXTPNR_CYCLE unset: cyc's behaviour, which is a21's.

## What happens in one nextpnr process
1. **Pass 1** places, routes and sizes as a21.  At the cycle point (after the sizer's last evaluation, before
   `fixupRouting`), its files `DIR/cyc/{routed.json,nextpnr.sdf,routed.fasm}` are written (DIR = NEXTPNR_SIZER_DIR)
   and `<cmd> DIR/cyc` runs: P1 and nets.txt, as in cyc.  No P1 or no nets: pass 1 ships, no pass 2 (warning).
2. **Fork.**  The copy (the *keeper*) blocks on a pipe, holding pass 1 exactly at its cycle point.  The original
   process (the *runner*) logs one line, moves pass 1's sizer files to `DIR/cyc/pass1` (as cyc did), sends its own log
   to `DIR/cyc/pass2.log`, loads the weights and throws `cycle_request_exception`: **pass 2** = the same attempt on
   the same rng state with the weights (cyc's mechanism, unchanged).
3. **Pass 2's cycle point:** its files go to `DIR/cyc/p2`, `<cmd> DIR/cyc/p2 measure` gives P2.
4. **Selection** (`cycle_select`), one line in pnr.log and in `DIR/cyc/selection.txt`:
   `cycle: selection: pass 1 P=16166 ps, pass 2 P=15359 ps: pass 2 ships`.
   - **P2 < P1:** the runner's log comes back with pass2.log appended (pnr.log then reads as cyc's did), the keeper is
     told to exit, and pass 2 goes on in the runner: fixupRouting, final report, json / sdf / fasm.
   - **Otherwise (tie included):** pass 2's sizer-dir entries (everything DIR did not hold before pass 2) move to
     `DIR/cyc/pass2`, pass 1's come back from `DIR/cyc/pass1`, the keeper is told to go on, and ships pass 1 from its
     cycle point as if nothing had happened; the runner waits and exits with the keeper's status.  pnr.log = pass 1's
     run + 4 cycle lines (pass 2's log stays in `cyc/pass2.log`); its last `Max frequency` line is pass 1's.
   - **Pass 2 fails** (its step fails or gives no P, its write fails, it asks for a re-place -- bench clock below
     --freq or the placer's validity defect --, or it stops on an ERROR): pass 1 ships, the selection line a Warning.
   - **The keeper died** while pass 2 ran (e.g. OOM-killed): pass 2 ships if it is whole (warning), else nonfatal
     error and rc != 0.

## Design: why a fork, and which side keeps pass 1
- **(b), keep pass 1 alive, chosen.**  The keeper *is* pass 1's state at its cycle point, so shipping pass 1 is exact by
  construction: no re-run, no process-wide state to reset, nothing re-measured.  Its cost is memory only (countloop's
  nextpnr is ~370 MB) while pass 2 runs, plus nothing when pass 2 wins.
- **The copy keeps pass 1, the original runs pass 2,** because nextpnr is built with OpenMP (USE_OPENMP, libgomp; the
  HeAP placer's Eigen solver) and libgomp's thread pool does not survive a fork: a forked child that placed again
  would hang in its first parallel region.  After the cycle point pass 1 runs no OpenMP (fixupRouting, the final
  report, the writers), so the copy can finish it.
- **(a), both complete and the winner's files moved,** rejected: pass 1 would have to finish executeMain (which
  finalizes Python; pass 2 would initialize it again in the same process, which Boost.Python, this build's binding,
  does not support), its outputs redirected, and its pnr.log would carry pass 2's lines after pass 1's final report --
  build_bench.sh takes the LAST `Max frequency for clock 'fclk0_bufg'` line as the build's clock, so pass 1's build
  would be judged by pass 2's.  Its one merit, measuring the shipped files themselves, is matched here (below).
- **(c), re-run pass 1 unweighted,** rejected: a full extra pass (~25 min here, 45-60 under load) whenever pass 1 wins
  (about half the pairs), and exact only if every process-wide store resets (the weights, async_timing.cc's caches).
- **The measurement point** is cyc's for both passes: after the sizer, before fixupRouting, the files sizerWrite
  writes (fixupRouting's LUT permutation applied).  On all four routes here (seeds 1 and 5, passes 1 and 2) these
  files' sdf and fasm are byte-identical to that route's final ones, so the P measured is the P of the route shipped.
- **The write runs in a forked copy too** (`cycle_write` in line_size.cc: fork, sizerWrite, _exit).  Found by the bare
  test with the first build (t1): sizerWrite's undo restores each LUT's connections but rebuilds its port map
  (`ports.clear()` + re-insert), which reorders the ports, so a route written once more than a plain run writes it
  ships the same SDF with its IOPATH lines in another order (sorted: identical) and a json with reordered ports.  In
  t1 both ship1 and ship2 had the right fasm and the wrong sdf / json md5.  Written by a copy, the route's own state
  is never touched.

## Tests

### Bare machinery (nextpnr alone, no sizer; `bare.sh`, `fake_step.sh`, results `bare.txt`)
countloop's input netlist (the v29 synthesis; its plain route is cyc2's 0bcf70e0), `--seed 1 --freq 83`,
NEXTPNR_CYCLE = a stand-in step (pass 1: nets = scratch/cyc/cw8.txt, P1 fake; pass 2: P2 fake or a failure).
References (cyc2): plain a21 sdf 0bcf70e0 / fasm 94b64ec0 / json 227caeec; weighted cw8 ee73fff4 / d8c11a1c / babe596b.

| binary | ship1 (P1 < P2) | ship2 (P1 > P2) | fail2 (pass 2's step fails) |
|---|---|---|---|
| t1 (write in process) | d2be3949 / 94b64ec0 / 4ad9b457: **not exact** | 8604a46d / d8c11a1c / 6956bca3: **not exact** | (stopped) |
| t2 (write in a copy) | 0bcf70e0 / 94b64ec0 / 227caeec = plain | ee73fff4 / d8c11a1c / babe596b = cw8 | = plain |
| tc/sel 3b4f26ac | = plain | = cw8 | = plain, Warning line |

### The two flow cases (countloop, v29 spec, nextpnr's in-place sizer, NEXTPNR_CYCLE=cycle_step.sh; `fab.sh`,
### `run_cases.sh`, one at a time under scratch/arm.lock; signatures `sig.sh` -> `sig_*.txt` against `ref_*.txt`)

**seed 1: pass 2 must ship.**  As predicted, every value.
| | predicted | sel_s1 |
|---|---|---|
| pass 1 (= base_ip) | sizer 5 evaluations, 509; cyc/ sdf 254909f6, fasm e4aa7797; P 16166; nets = cw8.txt | same |
| pass 2 (= cw8_ip) | sizer 4 evaluations, 521; cyc/p2 = cw8_ip's final 48dfc394 / 8d96ed07; P 15359 | same |
| selection | pass 2 ships | "pass 1 P=16166 ps, pass 2 P=15359 ps: pass 2 ships" |
| shipped sdf / fasm / json | 48dfc394 / 8d96ed07 / 1079a0ff (cw8_ip's) | same, json even with its creator line |
| pnr.log's last fmax, P, BENCHRES | 91.65, 15359 EQUIVALENT, cw8_ip's | same |
| sizer files (summary w/o seconds, race_lines, chains_final, r1-r4) | cw8_ip's | same; plus the entry cyc/ |

**seed 5: pass 1 must ship, byte for byte as runs/cyc/fx/base_s5.**  As predicted, every value.
| | predicted | sel_s5 |
|---|---|---|
| pass 1 (= base_s5) | sizer 5 evaluations, 504; cyc/ sdf 0d3bacca, fasm fe4f5405; P 15584; nets = cw8_s5.txt (19) | same (so a21 = x34 on this seed) |
| pass 2 (= cw8_s5) | P 15833 | sizer 4 evaluations, 507; cyc/p2 = cw8_s5's final 76474dfa / ef2ff98b; P 15833 |
| selection | pass 1 ships | "pass 1 P=15584 ps, pass 2 P=15833 ps: pass 1 ships" |
| shipped sdf / fasm / json w/o creator | 0d3bacca / fe4f5405 / d5155aa2 (base_s5's) | same; the json's creator line names tc/sel's build (base_s5's: x34's), its only difference |
| pnr.log's last fmax, P, BENCHRES | 92.58, 15584 EQUIVALENT, base_s5's | same |
| sizer files (summary w/o seconds, race_lines, chains_final, r1-r5) | base_s5's | same; plus cyc/ (pass 2's sizer files in cyc/pass2 = cw8_s5's) |
| pnr.log | base_s5's + the cycle lines | base_s5's 5469 lines + 4 cycle lines, apart from times, paths and router2's per-net time profile; pass 2's lines only in cyc/pass2.log |

## Cost (this desktop, load ~4-7; file mtimes)
| | pass 1 (place, route, size) | step | pass 2 | measure | outputs | total vs plain |
|---|---|---|---|---|---|---|
| sel_s1 (pass 2 ships) | 25.0 min | 3.2 | 19.7 | 3.1 | 0.5 | 51.5 vs ~25.5: **+26 min** |
| sel_s5 (pass 1 ships) | 24.9 min | 3.3 | 20.0 | 3.0 | 0.5 | 51.8 vs ~25.4: **+26.3 min** |
- = cyc's cost (step + pass 2) plus the measure (~3 min, p_corner worst on pass 2).  The same whichever pass ships:
  both run to their measure.  Shipping pass 1 costs nothing more (the keeper resumes; no re-run).
- Memory: the keeper holds pass 1 (301 MB RSS on countloop) while the runner runs pass 2 (344 MB).
- Disk: the sizer dir's cyc/ is ~950 MB per build on countloop (cyc's ~570 MB + p2's measurement ~170 MB + the losing
  pass's sizer files); a farm body must delete it as with cyc.

## Not tested
- Pass 2 asking for a re-place (its bench clock below --freq at round 1 or after the rounds, or placer1's validity
  defect) and pass 2 stopping on an ERROR: both go through exec()'s catch to `cycle_select(false, false, ...)`, the same
  code that the measure path's pass-1-ships case runs (tested: ship1, fail2, sel_s5), but these two entries were never
  hit.  When pass 2 re-places, its sizer's set_aside() makes DIR/attempt<k+1>, which goes to cyc/pass2 with the rest.
- The keeper dying while pass 2 runs (pass 2 then ships if whole, warning) and the runner dying (the keeper sees EOF and
  exits; the build fails as any nextpnr crash).  `timeout` (build_bench.sh's PNR_TIMEOUT) kills the whole process
  group, keeper included.
- The cycle pass on a re-placed attempt (k > 0): pass 2 repeats attempt k's seed; with k > 0 its sizer appends to a
  summary.txt that pass 1's set-aside took away (cyc's behaviour, unchanged).
- Pass 1's step giving nets but no P: pass 1 ships, no pass 2 (warning), a change from cyc (which ran pass 2).
- nextpnr's `--log FILE`: both passes' lines go to it (only fds 1/2 are redirected); the flow does not use it.
- Windows: no fork; the cycle pass writes in process (t1's port-order defect) and ships pass 1 without a pass 2
  (by #ifdef; never compiled there).
- Any kernel but countloop, any seed but 1 and 5, the farm.
- cycle_step.sh's measure mode on a route whose p_corner gives no P (exit 1 -> pass 1 ships, by the fail2 path).

## Left on disk
- `runs/cyc4/` 3.7 GB: `fx/sel_s1`, `fx/sel_s5` (1.6 GB each: hw, r, pc_worst, the sizer dir with cyc/; lane worktrees
  removed) and `bare/` (494 MB).  Delete with runs/ at the campaign's end.
- `tc/sel` (symlinks + the binary).  `scratch/cyc4/` (scripts, logs, signatures, this README; 120 KB).
- nextpnr branch `npnr-sel` e1068723 (local).  `build/dev` now holds the npnr-sel build (3b4f26ac478b4c72).

# sel2: the review's fixes (nextpnr npnr-sel2, tc/sel2, patch sel2)

An independent review of npnr-sel (REVIEW.md, findings 1-6) found no hang but six defects.  npnr-sel2 (branched from
npnr-sel e1068723; npnr-sel and tc/sel unchanged) fixes them; npnr/data/cyc/cycle_step.sh is updated in place
(same arguments, same success lines).

| finding | fix |
|---|---|
| 1 HIGH: an uncaught exception in pass 2 (std::terminate) lost pass 1 | exec() catches `const std::exception &` and `...` after its ERROR catch: with a keeper, `cycle_select(false, false, "pass 2 threw an exception (what()): pass 1 ships")`, else (and if the keeper is gone) rethrow, as before |
| 2 MEDIUM: PNR_TIMEOUT kills the keeper with the runner | no pass 2 when 2.2 x the time since the process started exceeds the flow's own PNR_TIMEOUT (timeout(1)'s syntax; unset, 0 or unreadable: no check).  Checked before pass 1's step (then no write and no step: the step takes minutes and waits on the node's compile lock) and again before the fork (the review's place) |
| 3 HIGH: cyc/ ~952 MB / 440 files per build | cycle_step.sh deletes its work dirs hw/ (GLS cache) and pc/ when it exits, whatever the outcome (trap), its frames.log / bit.log now beside pc.txt; nextpnr deletes each write (routed.json, nextpnr.sdf, routed.fasm) once its step has run, pass 1's too (the review named only cyc/p2's: pass 1's is 54 MB, either the losing route or a copy of the shipped one, and a run without the cycle pass writes it again), and after the selection the losing pass's sizer files (cyc/pass1 when pass 2 ships, pass 2's when pass 1 ships), unconditionally |
| 4 MEDIUM: the selection ignored the sizer's state and the verdict | a file-static in line_size.cc (not an Arch member: arch.h would rebuild everything; one Arch per process at a time) holds the sizer's final state: rows short in its last evaluation (0 = CLEAN), a failed sizer last, no sizer as CLEAN.  Pass 2 ships iff short2 < short1, or equal and P2 < P1.  The selection line shows both states.  cycle_step.sh fails (exit 1) in either mode unless p_corner's VERDICT is EQUIVALENT: pass 1's non-EQUIVALENT route gets no weights (no pass 2, it ships), pass 2's no period (pass 1 ships).  nextpnr does not parse the verdict: the step's exit status is the interface |
| 5 LOW: orphan keeper | the keeper calls prctl(PR_SET_PDEATHSIG, SIGKILL) right after the fork and leaves if getppid() is no longer the runner (Linux) |
| 6 minor: a failed move of pass 1's sizer files logged ERROR, then pass 1 shipped (status 0) | it goes through `cycle_select(false, false, ..., warn)`: what moved comes back and pass 1 ships with a Warning; log_error only if the keeper is gone.  The Python sys.stdout flush is not done: duplicate `place_from:` lines only appear when BD_PLACE_FROM is set, are one per pass (each pass runs the pre-place script), and flushing at the fork would move pass 1's line in a pass-1-ships log away from where a plain run prints it |

Not fixed (beyond these): a crash that is not a C++ exception in the runner's main thread (SIGSEGV, an OOM kill, an
exception escaping a worker thread or a noexcept function) still ends the runner; the keeper then sees EOF (or
SIGKILL) and nothing ships, as a crash of a plain run.  The runner must be the parent (it keeps libgomp's pool), so the
keeper cannot outlive it usefully.  And the budget is a projection: a pass 2 or a measure step (compile-lock wait)
much slower than pass 1 still meets PNR_TIMEOUT with both processes.
Adoption note (review): a board-queue rebuild of a route where pass 2 shipped needs the same NEXTPNR_CYCLE (and its
step), or it gets pass 1's route.

## sel2 tests (predictions first: PREDICT.txt "sel2"; results bare.txt, cases.txt, sig_sel2_s1.txt)
tc/sel2 sha256 3a9fabc4ffbf6eaa (npnr-sel2 c113f55a, patch sel2 839ff0f52607c14f); toolchain.sh 10/10 ok
(toolchain_sel2.txt).  Bare = nextpnr alone on countloop s1's netlist, no sizer (bare.sh, bare_chain2.sh):

| case | stand-in | shipped (sdf / fasm / json) | log |
|---|---|---|---|
| ship1 | P1 100, P2 200 | a21 0bcf70e0 / 94b64ec0 / 227caeec | pass 1 ships |
| ship2 | P1 200, P2 100 | cw8 ee73fff4 / d8c11a1c / babe596b | pass 2 ships |
| fail2 | measure fails | a21 | pass 2 not measured (rc 1): pass 1 ships |
| budget | PNR_TIMEOUT=60 | a21 | no second pass (before the step: 107s, x 2.2 = 236s > 60); no cyc/ at all |
| budget2 | PNR_TIMEOUT=400, step sleeps 120 s | a21 | before the step 119s ok; no second pass (before pass 2: 242s, x 2.2 = 532s > 400) |
| crash_sel (tc/sel) | pass 1's step appends `create_clock -period not_a_number` to the run's xdc; pass 2 re-reads it: std::stod throws | nothing, rc 134 | terminate (std::invalid_argument: stod) |
| crash | same | a21, rc 0 | Warning: selection: pass 2 threw an exception (stod): pass 1 ships; 0 errors |
| noneq1 | real cycle_step.sh on pass 1, stand-in p_corner P=100 NOT EQUIVALENT | a21 | step rc 1 "no weights: ... not EQUIVALENT"; no second pass |
| noneq2 | real cycle_step.sh measure, stand-in p_corner P=100 NOT EQUIVALENT | a21 | pass 2 not measured (rc 1: ... not EQUIVALENT): pass 1 ships |

The crash case needs no knob: pass 1's step changes an input nextpnr reads again for pass 2.  In every case the writes
are gone from cyc/ and cyc/p2, and in noneq1/noneq2 hw/ and pc/ too (frames.log, bit.log, pc.txt stay).

Flow: sel2_s1 (countloop s1, v29 spec, ENV PNR_TIMEOUT=21600, the in-place sizer, cycle_step.sh; 51 min): pass 1 =
base_ip (write 254909f6 / e4aa7797, P=16166 EQUIVALENT, nets == cw8.txt), budget 1381 s / 1549 s x 2.2 <= 21600,
pass 2 = cw8_ip (write 48dfc394 / 8d96ed07, P=15359 EQUIVALENT), "pass 1 P=16166 ps (sizer CLEAN), pass 2 P=15359 ps
(sizer CLEAN): pass 2 ships"; every file the flow reads = sel_s1's = cw8_ip's (sig_sel2_s1.txt; only the selection
line's words differ).  cyc/ afterwards: 18 files, 456 KB (sel_s1: 361 files, ~950 MB); the sizer dir 364 MB (1.3 GB).
s5 not run: the pass-1-ships path changed only by the deletions (tested bare: ship1, fail2, crash, noneq2) and the
keeper's prctl.

Not tested in sel2: the selection by the sizer's state with unequal states (no case has them: the bare runs have no
sizer, countloop s1 is CLEAN on both passes); a failed move of the sizer files (finding 6's path) and the keeper's
PDEATHSIG firing (only the normal prctl / getppid path ran); a pass-1-ships flow case with sizer files after the
deletions (s5).
Left on disk after sel2: `runs/cyc4/` 4.4 GB (fx/sel_s1 1.6 GB, fx/sel_s5 1.6 GB, fx/sel2_s1 672 MB, bare/ 495 MB with
the sel2 bare runs; the lane worktree vb_sel2_s1 removed); `tc/sel2`; nextpnr branch `npnr-sel2` c113f55a (local);
`build/dev` now holds the npnr-sel2 build (= tc/sel2's binary).
