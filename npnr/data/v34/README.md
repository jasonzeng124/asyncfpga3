# v34: one nextpnr binary for research's v34 suite refresh (M5/M6 + hold3 + sel2)

Helper, 12-23.  Predictions first: `PREDICT.txt` (written before any v34 binary ran).  M5b (the round following
research f095e385ee / a3cb05fa07, the M5b helper's npnr-m5b) is **not merged**: this branch's round follows research
08a7630309's rule (M5's port) and falls back, loudly, to the step on any other rule revision.

## The branch

nextpnr local branch `npnr-v34` (worktree `runs/v34/npnr`, never pushed), from `npnr-m6` f59f67fc:

| commit | what |
|---|---|
| `08596dd4` | merge `npnr-hold3` 22b20282 (hold, hold2, hold3 on npnr-rcsz; the merge base with m6 is rcsz f1581f16) |
| `584d3196` | merge `npnr-sel2` c113f55a (cyc, sel, sel2 on npnr-a21; the merge base is a21 30f037cb) |
| `c25046da` | the knobs (below) |

Patch: `repo/npnr/patches/v34/npnr-async-timing.patch` = `git diff e79c6b16 npnr-v34` (untracked; 25385 lines, 59 files,
+24609 / -15; sha256 `5b9c49c893746b6be9d0e94b01a5d8bd2e5aa77648d994948e69a34ef6be77d6`; no home path in it).  The
farm's source path, checked locally: upstream bfdeaf7c + `patches/nextpnr-xilinx-*.patch` in the request's order + this
patch = npnr-v34's tree, all 1071 files identical (`diff -r`, `runs/v34/srcchk`).

### The merges and their conflicts

**hold3 into m6** (both on rcsz).  git merged hold_fix.cc, xray_rc*.cc and arch.cc (holdFix() after fixupRouting) by
itself.  Two conflicts, both about nextpnr.sdf in `Arch::sizerWrite`:
- `arch.h`: hold's `holdFix()` declaration beside M5's `sizerWrite(dir, write_xray, after, json_out, sdf_always)`.
- `line_size.cc` `sizerWrite`: hold2 writes nextpnr.sdf every round (its knob NEXTPNR_SIZER_SDF gone); M5 writes it
  unless the round is in-process (`sdf_always = !NEXTPNR_SIZER_INPROC`), its fallback writing it then.  Resolved as
  `if (!xray || sdf_always)` (each part's behaviour: with the step every round nextpnr.sdf is always written, hold2;
  in-process, M5's), NEXTPNR_SIZER_SDF gone, and M5's `else remove_file(nextpnr.sdf)` kept: git had taken hold2's
  removal of that line, but M5's fallback writes nextpnr.sdf only if absent, so a stale one from an earlier process
  in the same round dir would have reached the step.
**sel2 into that** (sel2 on a21).  git merged command.cc, cycle_select.h, place_common.cc, log.h, nextpnr.h and arch.cc
(Arch::route() now runs sizeLines(), cyclePass(), fixupRouting(), holdFix()).  Conflicts:
- `arch.h`: sel's `sizerWrite(dir, bool fasm)` and `cyclePass()` beside M5's signature and holdFix(): M5's signature
  plus `bool fasm = false` at its end.
- `line_size.cc`: the includes (both sets; sel's fcntl.h / sys/wait.h under `#ifndef _WIN32`); `sizerWrite`'s
  definition (M5's parameters + fasm); its body (M5's nextpnr.sdf rule, then sel's `if (fasm) writeFasm(DIR/routed.fasm)`).
  `cycle_write` calls sizerWrite with no xray writer and fasm on, so the cycle step gets routed.json, nextpnr.sdf and
  routed.fasm as in sel2 (written in a forked copy, as sel2).
- The sizer's final state for sel2's selection (`sizer_short`) is read from status.txt after the round, which the
  in-process round writes as the step does: unchanged.
- With NEXTPNR_CYCLE and NEXTPNR_HOLD_FIX both set, the cycle pass measures each route before the hold repair (its
  cycle point is before fixupRouting) and the shipped pass is then repaired (in the keeper, if pass 1 ships: the hold
  code runs no OpenMP region, so the forked keeper can run it).  Not tested; research takes hold for Dynamatic's
  routes, which have no sizer and no cycle pass.

### The knobs (commit c25046da)

| knob | before (m6 / hold3 / sel2) | v34 flow build |
|---|---|---|
| NEXTPNR_SIZER_INPROC=1 | opt-in: the round in-process | **gone**: always in-process, no knob; the loud fallback to the NEXTPNR_SIZER step stays for a round it refuses (rule-file hash, unported knob value, missing input) or fails; xray.sdf + stamp and nextpnr.sdf are written for the step then |
| NEXTPNR_SIZER_XRAY=0 | M1b: off (the step runs xray_delay.py) | **gone** (the xray pass is the round's input; if it fails, nextpnr.sdf is written at once and the round falls back) |
| NEXTPNR_SIZER_SDF=1 | m6: also write nextpnr.sdf | **gone** (hold2 had removed it); nextpnr.sdf only for the step |
| NEXTPNR_SIZER_INPROC_RACE=script | m6: research's Python races by bash | **gone** (races in C++; the bash script and run_bash removed) |
| NEXTPNR_HOLD_FIX / _CHECK / _REPORT | hold | kept (FIX repairs; CHECK and REPORT only report) |
| NEXTPNR_HOLD_DEPTH / BOX / DEPTH2 / BOX2 / MARGIN / ROUNDS | env, defaults 5 / 3 / 10 / 5 / 0 / 8 | constants 5 / 3 / 10 / 5 / 0 / 8 |
| NEXTPNR_HOLD_EXCLUDE | env (no net excluded by default) | gone (no net excluded) |
| NEXTPNR_HOLD_DB_ORDER=0 / NEXTPNR_HOLD_DSP_REG=0 | env, default on | constants on |
| NEXTPNR_HOLD_DEBUG=1 | logs each detour's chain | gone (its logging removed) |
| NEXTPNR_CYCLE=<cmd> | sel2 | kept |
| test hooks: NEXTPNR_SIZER_INPROC_FAIL / _NEGCTL / _KEEP / _ANYREV / _THREADS, NEXTPNR_SIZER_INPROC_RACE_NEGCTL, NEXTPNR_SIZER_XRAY_CHECK / _KEEP, NEXTPNR_HOLD_PLANT_HOLD, NEXTPNR_HOLD_SDF, M1's NEXTPNR_XRAY_SDF hook (+ NEXTPNR_XRAY_ARCS / _RAW / _CHECK / _SELECT, XRAY_DB_ORDER), XRAY_RC_NEGCTL, rulec's RULEC_TRACE / RULEC_SENS_LIMIT | runtime env | compiled only with cmake `-DNPNR_TEST_HOOKS=ON` (family.cmake: a compile definition on the nextpnr target; `build/v34t`, `tc/v34t`).  The flow build reads none of them; `strings` finds none of these names in tc/v34 / tc/v34c (one dead format string "RULEC_TRACE verify %d:%s" stays: no read).  The rulec Makefile's standalone drivers (rulec_round, race_cli, ...: test tools) build with the hooks on |
| NEXTPNR_SIZER_XRAY_NEGCTL=stale:R / skip:R | M1b: plants round R-1's xray files for the step's stamp check | **gone** (it tested the step-every-round path, which no longer exists; in an in-process round it could not reach the step's stamp check) |

Defaults the test build keeps when its hooks are unset: 1 sensitivity thread per band, the revision check on, no
forced failure, no plant.

### Every environment variable the flow build (tc/v34) still reads

Source grep over common/ and xilinx/ (getenv, env_on, env_num, RoundConfig's `get`, the knob lists it loops over),
with `#ifdef NPNR_TEST_HOOKS` regions taken out.

The flow's interface to this binary's parts:
- `NEXTPNR_SIZER=<cmd>`: the in-place sizer on (each round in-process); the command is the step the fallback runs (a21+).
- `NEXTPNR_SIZER_DIR`: the sizer's round dirs (default ./sizer); the cycle pass's cyc/ goes there too (a21+).
- `NEXTPNR_SIZE_SET=<file>`: one pass of line edits, no rule (a21's test of the edits; the flow does not set it).
- `NEXTPNR_CYCLE=<cmd>`: the selecting cycle pass and its step (sel2); it carries a command, so it stays.
- `PNR_TIMEOUT`: the flow's own timeout, read by the cycle pass for its pass-2 budget (sel2).
- `NEXTPNR_HOLD_FIX=1`: the post-route hold repair (hold3).  `NEXTPNR_HOLD_CHECK=1`: the check only, logged.
  `NEXTPNR_HOLD_REPORT=<f>`: every endpoint's slacks to a file.  The last two only report.
The step's own environment, read by the in-process round exactly as size_step.sh / corner_audit.py / race_pad read it
(a value the port does not implement is refused: the round falls back to the step, loudly):
- `SZ_R` (research's checkout: the revision check, the race scripts' hash), `SZ_START` (the round-1 sizes).
- `AUTO_RULE_CORNERS`, `AUTO_GUARD_E`, `AUTO_RACE_Z`, `AUTO_RACE_KAPPA`, `AUTO_RACE_KEEP`: the step's own knobs.
- `BD_SKEW_MUXN`, `BD_SKEW_E_JOIN`, `BD_SKEW_STEER_SELF`, `BD_SKEW_GATE_LAPS_OFF`, `BD_RAM_GUARD_PS`, `BD_PEERS_CELL`,
  `CA_JOINAWARE`, `CA_BENCHCAP`, `CA_BENCHCAP_PS`, `CA_BENCHCAP_OWNJOIN`, `CA_PAD_STALL_PS`, `CA_PAD_SLOPE`,
  `CA_CELL_BAND`, `CA_TRIM`, `CA_SIZERULE_MLO`, `CA_ALLCONS`, `CA_JOIN_PEERS`, `CA_MUX_PEERS`, `CA_ODD_LINKS`,
  `CA_SIZERULE_FLOOR`, `CA_DEBUG_FOREIGN`, `CA_CHAIN_BAND_REL`, `CA_RAM_BAND`: the rule's knobs (RoundConfig::from_env:
  the ported values are taken, any other refused).
- `LC_ALL`, `LC_COLLATE`, `LANG`: race_lines.txt's `sort -u` collation, as the step's shell sort reads them.
- (`PYTHONHASHSEED`: read only by the compat build, for CPython's set order; dead code in the flow build.)
The delay model's data (M1):
- `XRAY_DB` (prjxray-db; the flow's environment already sets it), `XRAY_PART` (default xc7z010clg400-1),
  `XRAY_RC_CACHE` / `TMPDIR` (where the RC model's cache file goes).
Set by nextpnr, not read: `NEXTPNR_XRAY_STAMP` (for the fallback's step).

Not this task's, unchanged from what the farm runs now (tc/a21), listed for completeness:
- a21 and earlier asyncfpga3 npnr knobs: `NEXTPNR_ASYNC_GRAPH` (the event-graph template: the timing-driven placement's
  input), `NEXTPNR_ASYNC_PREDICT=0` (the placers' native delay estimate instead of the judge's), `NEXTPNR_ASYNC_ARCDUMP`
  and `NEXTPNR_ASYNC_DPATH_LOG` (debug dumps / logs), `NEXTPNR_PLACER` (heap|sa over the command line's),
  `NEXTPNR_HEAP_CRIT_EXP` / `NEXTPNR_HEAP_TIMING_WEIGHT` (HeAP's timing weight), `NEXTPNR_REFINE_TEMP` /
  `_LAMBDA` / `_CRIT_EXP` (the SA refinement), `NEXTPNR_DIRECT_MOVES`, `NEXTPNR_ROUTER_CRITW` (router2's criticality
  weight), `NEXTPNR_R2_BINDLOG` (debug), `NEXTPNR_NO_LUT5`; `NEXTPNR_CONST_REPAIR_TEST` (e79c6b16's patches, test only).
- sel2 brought in npnr-cw's `NEXTPNR_NET_WEIGHTS=<file>` (place_common.cc: weight the named nets from the start; cw
  was a what-if, "not for adoption"); the cycle pass itself loads its weights by a direct call, not through it.  A
  candidate for removal or for the test hooks; left as it is (not in this task's list).
- upstream bfdeaf7c's own: `DBG_BIND`, `DBG_CARRYFF`, `DBG_CARRYO`, `DBG_DIFEED`, `DBG_SFEED`,
  `NEXTPNR_ALLOW_CO_5FF_CONTENTION`, `NEXTPNR_ARC_MAX_VISIT`, `NEXTPNR_BUFG_CONST_DISCONNECT`,
  `NEXTPNR_CARRY_COUNTER_FIX`, `NEXTPNR_CARRY_OMIT_GND_DI`, `NEXTPNR_DBG_CONSTR`, `NEXTPNR_DBG_LUTGATE`,
  `NEXTPNR_DBG_SHORTROUTE`, `NEXTPNR_DUMP_INVALID_TILE`, `NEXTPNR_EXCLUDE_STAMPED_BBOX`, `NEXTPNR_FIXEDROUTES_HOOK`,
  `NEXTPNR_FRESH_REGION_MARGIN`, `NEXTPNR_GND_HOLDOUT_FILE`, `NEXTPNR_GND_NO_RIPUP`, `NEXTPNR_GT_CLK_BODGE`,
  `NEXTPNR_LOG_CONST_HOLDOUTS`, `NEXTPNR_NO_CARRY_COUNTER_FIX`, `NEXTPNR_NO_CARRY_O_RELOC`, `NEXTPNR_NO_LONGLINES`,
  `NEXTPNR_PIP_BLACKLIST`, `NEXTPNR_PIP_BLACKLIST_TILE`, `NEXTPNR_PLACER_ALPHA`, `NEXTPNR_PLACER_BETA`,
  `NEXTPNR_ROUTER2_MAX_ITER`, `NEXTPNR_ROUTER2_MAX_STALL`, `NEXTPNR_RX_PLAIN_LVCMOS`, `NEXTPNR_SKIP_FAILED_ARCS`,
  `NEXTPNR_SPREAD_SCALE_X`, `NEXTPNR_SPREAD_SCALE_Y`, `NPNR_ROUTER1_RECHECK`, `XC7_LEGACY_CARRY4_SPLIT`.

## Builds and toolchains

`scratch/v34/build_v34.sh v34|v34c|v34t` (data/m6/build_m6.sh's cmake line, -j3, nice 10), from the tree committed as
c25046da:

| toolchain | build dir | cmake | nextpnr sha256 | toolchain.sh |
|---|---|---|---|---|
| `tc/v34` | `build/v34` | flow (RULEC_PY_COMPAT=OFF, NPNR_TEST_HOOKS=OFF) | `271b1f679c753ccf00e4562e674c650968455f7f48ae169d65bef8b36d2b7f5c` | 10 ok, rc 0 |
| `tc/v34c` | `build/v34c` | -DRULEC_PY_COMPAT=ON | `c1b2854e846a423799fb0dfa2ee7e7a25bf8d5aa9edd9843f8845060cccbc03d` | 10 ok, rc 0 |
| `tc/v34t` | `build/v34t` | -DRULEC_PY_COMPAT=ON -DNPNR_TEST_HOOKS=ON | `96ac7499a02e117e0558919bb035748f06f3549de3064e6a0a9a1942e6252fcc` | 10 ok, rc 0 |

## The checks (predictions in PREDICT.txt, written first; all came true)

Countloop s1 lanes: `scratch/v34/lane_v34.sh` (data/cyc/rebuild_variant_ip.sh with research 08a7630309 = runs/m5/res,
the in-place sizer, the flow's spec), run by `scratch/v34/queue.sh` (log `runs/v34/queue.log`), one at a time under
scratch/arm.lock, nice 10.  "cmp" = data/m5/cmp_round.py over every round's files and the final route.

| check | toolchain, env | result | md5s (sdf / fasm / routed.untrimmed without creator) | reference |
|---|---|---|---|---|
| (a) | tc/v34c, none | **same route**; rounds short 47 / 9 / 36 / 2 / clean 0, 509 elements, 91.15 MHz; "in-process rounds: 5 ok (142.3s in all), 0 fell back" | 254909f6 / e4aa7797 / 1ca3114c | cmp vs M6's cl_m6c and M5's cl_c: SAME, 0 differences each |
| (b) | tc/v34 (flow), none | **= cl_f**; short 47 / 9 / 15 / clean 0, 505 elements; "4 ok (107.8s), 0 fell back"; no DECIDED line (the exact race decisions agree with the Python's on r3, r4) | acb61192 / f0381de0 / b57cfe4e | cmp vs M5's cl_f: SAME, 0 differences |
| (c) | tc/v34c, NEXTPNR_CYCLE=data/cyc/cycle_step.sh, CYC_R=wt/v29 | "cycle: selection: pass 1 P=16166 ps (sizer CLEAN), pass 2 P=15359 ps (sizer CLEAN): pass 2 ships" = sel2's desktop result; nets.txt = scratch/cyc/cw8.txt; pass 1 "5 ok, 0 fell back", pass 2 "4 ok (93.2s), 0 fell back", 521 elements | shipped 48dfc394 / 8d96ed07 / 54bfe9bc (cw8_ip's) | cmp vs runs/cyc4/fx/sel2_s1 (pass 2's rounds + shipped route): SAME; sig.sh vs sig_sel2_s1.txt: only routed.json's creator line and pc_worst.txt (sel2_s1 ran the P measurement afterwards; this lane did not) |
| (d) fix | tc/v34, NEXTPNR_HOLD_FIX=1 (+ REPORT), mul_example s2 x2 (task 152), data/holddyn/run_task.sh | hold=PASS exact 0.0 ps, 0 failing (crpr -33 / 45, as hold3); "13 failing endpoints before, 0 after; 13 detours on 13 nets", bench clock 121.91 -> 121.91; the 13 detours' lines = m152_h3's word for word | fasm 4c9d7a44fa27, npsdf 109ddf327078; sta_so_slow 9680.0 | = hold3's m152_h3 |
| (d) off | tc/v34, no env | hold=FAIL exact -186.0 ps, 13 failing | fasm e71f3953af2f, npsdf cae4c5558502 | = a21's m152_off |
| (d) agreement | data/holddyn/dsp_cmp.sh | before (fix run's NEXTPNR_HOLD_REPORT vs hold_fast.py on the off route): 2135 / 2135 endpoints, every column equal (max diff 0 ps), failing 13 = 13, same set.  After (the repaired route): 2135 / 2135, all equal, 0 / 0 failing.  As data/holddyn | runs/v34/d_cmp_before_mapped.txt, d_cmp_after.txt | |
| (e1) | tc/v34t, NEXTPNR_SIZER_INPROC_FAIL=2:rule | "Warning: sizer: round 2: IN-PROCESS ROUND FAILED (error: test hook: forced failure at stage rule) after 0.2s; FALLING BACK to the step command (NEXTPNR_SIZER) for this round"; round 2 by size_step.sh 187.1 s (xray.sdf + stamp + nextpnr.sdf written for it); "4 ok, 1 fell back" | 254909f6 / e4aa7797 / 1ca3114c (= (a)) | cmp vs M5's cl_fb and vs (a): SAME, SAME |
| (e2) | tc/v34t, NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1 | caught in round 1 where planted: "NEGATIVE CONTROL ... +1 element(s) on ...N127_FOLINK's final proposal at band 0.20" (rule_0.20 sizes.vh N127 3, (a) 2); the route differs from then on (66 differences vs (a)) | 8affae35 / ff07dc59 / e1ca17b8 | = M5's cl_neg (cmp SAME) |
| (e3) | tc/v34t, NEXTPNR_SIZER_INPROC_RACE_NEGCTL=BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1 | r1, r2 equal to (a); caught in round 3: race_pad pads N81 2->5 where (a) pads 2->4 (chains.tsv, ca/rule/sizes.vh); different route after (37 differences) | 3920205b / 96a04c77 / d011f5e5 | vs (a): DIFFERS from r3 on, as planted |
| (f) | cells/verify/toolchain.sh | tc/v34, tc/v34c, tc/v34t: 10 ok, 0 missing, rc 0 (runs/v34/toolchain_*.txt).  Literals: the hold and hold3 fingerprints in all three; "sizer: in-process rounds: %d ok", "races in C++ (%s; research race scripts %s)", "cycle: selection: %s" in all three; none of the five in tc/a21 (10a41c44) or the installed binary.  The flow build's strings: no test-hook name | | |

Timing, (a) against the same lane on M6 and M5 (lane wall from time.txt; the desktop's load differed, 5-8):

| lane | lane wall | per round (s) | in-process total |
|---|---|---|---|
| (a) cl_v34c | 381.5 s | 31.6 / 26.7 / 31.2 / 30.0 / 32.2 | 142.3 s (rule 24-29 s, races 1.8-2.1 s in r3-r5) |
| M6 cl_m6c | 422.7 s | 40.0 / 30.2 / 30.0 / 32.4 / 32.2 | 153.9 s |
| M5 cl_c | 488.2 s | 26.8 / 29.8 / 89.1 / 85.2 / 85.9 | 308.6 s (races by research's Python, 61-65 s a round) |

(b) cl_v34 369.1 s wall against cl_f's 355.6 s.  (c) 882.7 s lane wall for both passes, the step and the measure; sel2's
sel2_s1 took 51 min with the step-every-round sizer and its P measurement afterwards (not the same work).

Things that went wrong in my queue and were redone by hand (results above are from the redone steps):
- queue.sh called repo scripts (holddyn/run_task.sh, dsp_cmp.sh, m5/final_md5.sh) directly; they are not executable
  in the checkout.  `queue.fixed.sh` (the same with `bash`) ran d; final md5s above are by `bash final_md5.sh`.
- dsp_cmp.sh needs the venv (prjxray's db.py imports simplejson): rerun with the venv.  The "before" comparison crosses
  two runs (the fix run's report, the off run's route), and yosys puts the run directory into some generated names
  (`$mul$..._v34_m152_off_dyn38_...`): with that one part mapped (fix -> off) all 2135 match; unmapped, 612 names
  differ on each side only by the run directory (d_cmp_before.txt).

## The farm request draft (not filed)

`scratch/v34/np_build_v34.sh` (from np_build_hold3.sh): V=v34, the v34 patch, the toolchain.sh gate, the five literals
(hold, hold3, the in-process round's summary, the race check's line, sel2's selection line; each absent in tc/a21), and
the same binary_search gate (flow v14's binary_search s1, sizer off, = a18's route: sdf 27c6fabb, 91.02 MHz).  Its
header says it is a draft: M5b is not merged; file it only after M5b is merged and the patch, shas and checks are
redone.  The patch it names, `npnr/patches/v34/npnr-async-timing.patch`, is untracked in repo/ (not committed).

## On disk

- nextpnr worktree `runs/v34/npnr` (branch npnr-v34 at c25046da; local, never pushed); build dirs `build/v34`,
  `build/v34c`, `build/v34t` (626 MB each); toolchains `tc/v34`, `tc/v34c`, `tc/v34t` (160 MB each, a copy of the
  binary in each).
- `runs/v34/` 4.7 GB: the six lanes (each about 0.8 GB, each with a repo worktree `LANE/lane/wt/vb_lane` at 08a7630309
  registered in repo's worktree list), the comparisons (`*.cmp`), queue.log, the toolchain.sh outputs, the build logs.
  `runs/holddyn/v34_m152_fix`, `v34_m152_off` (87 MB each).  Delete with the campaign: first
  `git -C repo worktree remove --force runs/v34/LANE/lane/wt/vb_lane` for each of the six (a plain rm leaves stale
  worktree entries), then `rm -rf runs/v34/cl_* runs/v34/cy_* runs/v34/*_v34t runs/holddyn/v34_m152_*`.
- `scratch/v34/`: this README, PREDICT.txt, build_v34.sh, lane_v34.sh, queue.sh, queue.fixed.sh, np_build_v34.sh.
- `repo/npnr/patches/v34/npnr-async-timing.patch` (untracked).
