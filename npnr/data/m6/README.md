# M6: the race checks in C++ (research f095e385ee)

Branch `npnr-m6` (local, nextpnr-xilinx worktree `runs/m6/npnr`), from `npnr-m5` (f5d7eda6), two commits:
- `685ce2e9` the library and CLI: `xilinx/rulec/race.h`, `race_util.h`, `race_num.cc`, `race_mc.cc`, `race_find.cc`,
  `race_kappa.cc`, `race_pad.cc`, `race_cli.cc`; `Makefile` (race_cli, race_cli_compat); `family.cmake` (the five
  library sources join RULEC_SRCS, so nextpnr builds them with -ffp-contract=off).
- `f59f67fc` the integration: `rulec_round.cc` only (+36 / -4 lines), separate for the merge with npnr-m5b.

Patch: `repo/npnr/patches/m6/npnr-async-timing.patch` = `git diff e79c6b16 npnr-m6` (untracked; 22690 lines, sha256
676afb054bb05dd4d1a98f4f15be7844fdcc0f2ec1a3809087dac0f79c4ed3c0).
Toolchains (`scratch/m6/build_m6.sh`, configured as build/m5, m5c): `tc/m6` (flow build, build/m6) nextpnr sha256
7d48d4daccfbd6c89baad3d419ed9dd47bb8b14d62b67cc8c7649c94d095a16d; `tc/m6c` (-DRULEC_PY_COMPAT=ON, build/m6c)
1ad6b633bdfac8abc06d640210aec0745cbae63af40cf2f2cc0e46113b008394; `cells/verify/toolchain.sh`: all 10 patch
fingerprints ok on both.

## Design

`namespace rulec::race`, no nextpnr dependency (rulec_json.h's JVal for routed.json; boost cpp_int for exact sums).

- **Semantics** (`race::Options::py_compat`, which rulec_round sets from `RULEC_PY_COMPAT`; race_cli is built both
  ways): the compat build decides every threshold on the texts the Python reads back (z = float("%.2f"), kappa =
  float("%.3f"), mean / sd as the "%.0f" integers, the deficit in doubles), so its files are the Python's byte for
  byte.  The flow build decides exactly: a race is short at z iff mean < ZMIN sd (mean and sd from the exact sums
  of the model points, compared as rationals; ZMIN as a decimal rational), the R row's margin is floor(mean - ZMIN sd)
  exactly; kappa short iff (F - S) / (F + S) < T exactly (T = 13/100); need / short by exact ceilings.  In
  race_pad.txt's summary the weakest-kappa race is the exact minimum in the flow build (the first of the smallest
  "%.3f" text in compat); the weakest-z race is the Python's min() over (text z, steer, link, ...) in both builds.
  Every flow decision that differs from what the texts would give is reported as a `DECIDED ...` line (race_cli on
  stderr; in-process in the sizer's log and inproc.txt).
- **The Monte Carlo** is the model's definition and identical in both builds: CPython 3.12.3's `random.Random(12345)`
  (MT19937 by init_by_array([12345]); random() from two 32-bit draws; uniform(); gauss() with its cached second
  value; libm cos / sin / log / sqrt through volatile pointers so no sincos fusion), CPython 3.12's Neumaier `sum()`,
  `statistics.mean` (the exact mean rounded once) and `pstdev` (the exact variance, `_float_sqrt_of_frac`'s
  round-to-odd sqrt), `math.erfc` from libm (checked equal to CPython's on 200 000 values).  No better method was
  needed: one race's 20 000-draw run is 30-60 ms.
- **Gating rows, never silence**: every way the Python skips or fails a race is an R! row as at f095e385ee (unparsed
  race_find lines incl. "skipped (...)" and "race_mc.py: N arcs match ..." lines; race_find / race_kappa failing ->
  "R! <step> failed (the race check did not run to the end)"; a kappa line missing; a short race without a macro;
  race_pad itself failing -> "R!\t-1\tR! race_pad.py failed\tunfixable").  One deliberate addition in both builds: a
  race whose race_mc fails *after* printing its distribution line (sd 0 with no point below 0: the Python's
  ZeroDivisionError in race_mc, which race_find then reports as a passing z = inf race) is an R! row "race_mc failed
  after its distribution line (...)".
- **Unsupported input** throws `race::RaceUnsupported` (the caller runs research's Python instead): non-ASCII text,
  control characters or CR in any input, spec patterns that are not literals, a "chain" spec line, missing arcs.tsv
  columns, AUTO_RACE_Z / AUTO_RACE_KAPPA not a plain decimal, T outside [0, 1).
- `sort -u` of race_lines.txt follows the environment's LC_COLLATE (strcoll_l unless C / POSIX), as the shell's sort.
- Python regexes are matched by hand (each checked for the backtracking cases the Python allows).

### What each Python file became

| research f095e385ee | C++ | notes |
|---|---|---|
| `research/tools/race_mc.py` (232 lines) | `race_mc.cc` (`race::race_mc`, `ArcTable`, `Route`) + `race_num.cc` (`PyRandom`, `py_fsum`, `ExactStat`, `parse_decimal`, `py_float`) | the spec rules, arc matching (error text exact), corners, draw plan (F then S; pips, regions), 20 000-point MC, the model-points and below lines with the erfc tail; ZeroDivisionError reproduced |
| `research/tools/race_find.py` (206 lines) | `race_find.cc` (`race::race_find`) | candidates in arcs.tsv IC order through a '/'-prefix index, dedupe (steer, cpin, rpin), ctl / en / g0 / request-line trace, spec files, race_mc in-process (CA_JOBS workers not needed); failure -> `failed` + text |
| `research/tools/race_kappa.py` (137 lines) | `race_kappa.cc` (`race::race_kappa`) | spec glob (sorted, no dotfiles), chain in / pin regexes, 2 x median with Python's int / float repr, target part both ways (doubles for compat, cpp_int ceilings for the flow) |
| `research/tools/auto/race_pad.py` (153 lines) | `race_pad.cc` (`race::race_pad`) | `define reading, race / kappa line regexes, gaps, padded in insertion order, R / R! rows, summary; exact decisions + `decided` notes |
| `research/tools/inplace/size_step.sh:39-54` (the race lines) | `race_pad.cc` (`race::run_check`, `CheckConfig::from_env`) | the --failed flags, --kappa, the race_pad-failed row, race_lines.txt under AUTO_RACE_KEEP=1 (grep -oE + sort -u emulated); per-stage wall times |
| (command line) | `race_cli.cc` | `find`, `mc`, `kappa`, `pad` (each script's argv), `check DIR` (the whole step, env as the flow), `rev` (hash of SZ_R's race scripts), unit hooks `rng`, `fsum`, `stats`; exit 3 = unsupported |

`race::check_race_rev(SZ_R)` FNV-1a-hashes SZ_R's four race scripts and accepts f095e385ee's or 08a7630309's (the
port's semantics are f095e385ee's.  f095e385ee's race_find / race_mc are 08a7630309's made a module (the route read
once, races in CA_JOBS workers, an index for literal rules) and its race_pad adds the gating rows (--failed, unparsed
race_find / race_kappa lines, no line to pad, a missing kappa line, no race_find output); race_kappa is the same.  On all 93 corpus rounds the round's own race.txt / racek.txt / race_pad.txt, written by
the older scripts the lane ran, equal f095e385ee's re-run byte for byte, so the M5 lanes with SZ_R at 08a7630309 are a
valid check of the port).

## Check

Predictions first: `PREDICT.txt` (05:50 UTC, before the corpus, the controls and the lane).

### Unit checks against CPython 3.12.3 (`unit_py.py`, `race_cli rng|fsum|stats`)
200 000 random() and 200 000 gauss() from Random(12345): bit-identical.  sum(list) / len on 300 000 random lists
(Neumaier): identical.  300 samples (N up to 20 000, incl. ties at z exactly 4.5): mean, pstdev, the exact sign of
mean - 4.5 sd and the exact floor identical to Python's Fractions.

### The corpus: compat build vs the Python, byte for byte (`corpus.py`)
Every round dir with a race.txt in runs/{cyc,cyc4,m5,rcsz}: **93 rounds** (cyc 24, cyc4 12, m5 45, rcsz 12; countloop
66, horner 17, test_memory_10 10; 93 distinct inputs).  Each round's race check re-run three ways on its own inputs
(routed.json, arcs.tsv, sizes.vh; ca/rule rebuilt by f095e385ee's merge_rules.py from the round's band rules;
race_lines.txt rebuilt from the earlier rounds), AUTO_RACE_Z=4.5, AUTO_RACE_KAPPA=0.13, AUTO_RACE_KEEP=1:
py = research's Python at f095e385ee (`race_lines_f095.sh`: size_step.sh:39-54 verbatim), cc = `race_cli_compat
check`, cf = `race_cli check`.  Compared: race.txt, racek.txt, race_pad.txt, specs/*, ca/rule/sizes.vh,
ca/rule/negative_sized.tsv, race_lines.txt.

**Compat: SAME on 93 / 93 rounds** (every file, every round; incl. 17 horner and 10 test_memory_10 rounds).  Run twice:
the first run (`run.log`, `result.tsv`) and again with the final binaries (`--cpp-only`, `run_cpp.log`,
`result_cpp.tsv`, binaries in `runs/m6/bin/final`): the same.  P1 held.

### The flow build vs the Python (`flow_diff.py` -> `runs/m6/corpus/flow_diff.txt`)
SAME on 73 / 93 rounds.  On the other 20:
- **6 decisions at a boundary** (6 rounds; each adds one R row the Python passes; sizes.vh is the same on all 6
  because each line was already padded as far by another race):
  - z, 1 round (cyc fx/base_s3 countloop_3 r3): ucond_br20.u$LUT6 (ulink_n81_folink): exact mean / sd = 4.495613
    (mean 178.012489 ps, sd 39.596934 ps) < 4.5; the text "4.50" passes.  Flow: R row "4.50 sd", 15 R rows vs 14.
  - kappa, 5 rounds (the same horner s2 r3 route in m5 hn_c, hn_f, off_hn_fp and rcsz hn_a, hn_b): ucond_br19.u$LUT6
    (ulink_n112_folink): exact kappa 0.129848 < 0.13; the text "0.130" passes.  Flow: R row "split kappa 0.130 <
    0.13, +1", 16 R rows vs 15.
- **R-row margins, value only** (11 rounds, 29 rows): the flow's floor(mean - 4.5 sd) vs the Python's integer
  arithmetic on the "%.0f" texts: 18 rows 1 lower, 9 rows 2 lower, 1 row 1 higher, 1 row 2 higher.  Row count and
  sizes the same.
- **The summary's "weakest kappa" race** (10 rounds, race_pad.txt only): two races of a link show the same "%.3f"
  kappa; the Python names the first, the flow the exact minimum (e.g. ucond_br33.u$LUT5 vs $LUT6, both 0.195).
- Never: a pad (sizes.vh) difference, a different R! row, a difference in race.txt, racek.txt, specs/ or race_lines.
P2 mostly held: flow SAME on 78 % (predicted 60-80 %); boundary decisions on 1 z race and 1 kappa race (predicted
0-2 each), but the kappa one sits in 5 corpus rounds, so the R-row count ("short N") differs on 6 rounds (predicted
0-2) while no pad differs; margins differ on 11 rounds = 12 % (predicted 20-30 %).

### Negative controls
- research's `data/signoff/tests/race_pad_test.sh` (control + 7 cases: skipped race, race_mc failure, all skipped,
  race_find failed, race_kappa failed, kappa line missing, short race without a macro): **PASS 8 / 8** for the Python,
  `race_cli pad` and `race_cli_compat pad` (`race_pad_test_cli.sh`); every case's NEG, PROP and output byte-identical
  to the Python in both builds (`runs/m6/negctl/pad_{py,cc,cf}`).
- In-memory analogues on a real round (`negctl.py`, m5 cl_c r3: 26 races), each a planted fault in the round's inputs,
  checked for the gating row in all three runs: **PASS 10 / 10** (`runs/m6/negctl/negctl_final.log`, final binaries):

  | case | planted fault | rows py / cc / cf (R!) | gating row |
  |---|---|---|---|
  | control | none | 16 / 16 / 16 (0) | none, as it must |
  | skipped | a second enable pin on n81's latch | 18 / 18 / 18 (14) | "R! unparsed race_find line: ... skipped (enable pins 2, request-line entries 1)" in all three |
  | mc_failed | n81's latch IO arc removed | 32 / 32 / 32 (28) | "R! unparsed race_find line: ... corners \| race_mc.py: 0 arcs match '...'" in all three |
  | all_skipped | every ctl -> rdly g[0] arc removed | 26 / 26 / 26 (26) | "... skipped (enable pins 1, request-line entries 0)" for every race |
  | find_failed | a file where race_find makes specs/ | 8 / 2 / 2 (8 / 2 / 2) | "R! race_find failed (the race check did not run to the end)" in all three (the Python's race.txt is a traceback, 7 unparsed lines; the port's one message line) |
  | kappa_failed | a directory specs/zz.txt | 5 / 5 / 5 (1) | "R! race_kappa failed (...)" in all three (racek.txt: traceback vs message) |
  | kappa_missing | a second request pin: 27 races, 26 specs | 18 / 18 / 18 (1) | "R! race_kappa gave 26 line(s) for 27 race(s)" in all three |
  | no_line | n81's line removed from sizes.vh | 16 / 16 / 16 (12) | "R! ucond_br18.u$LUT5 (... 2.82 sd, below 4.5) has no line BD_SZ_..._N81_FOLINK to pad" in all three |
  | sd0 | every arc of one race at 0 ps | 19 / 21 / 21 (0 / 2 / 2) | "R! race_mc failed after its distribution line (ZeroDivisionError ...)" in cc and cf; **the Python passes it** (z = inf): the hole the port closes |
  | planted | one element more on n81's pad (NEGCTL hook) | 16 / 16 / 16 (0) | caught: race_pad.txt and ca/rule/sizes.vh differ from the Python |

  Apart from find_failed / kappa_failed's failure texts and sd0, compat's files equal the Python's in every case.
- Planted error: `NEXTPNR_SIZER_INPROC_RACE_NEGCTL=BD_SZ_BRIDGE_I_UDUT_ULINK_N81_FOLINK:1` (one element more on a
  race's pad, written into the proposal): caught: the comparison with the Python flags race_pad.txt and
  ca/rule/sizes.vh.

### Time per round (`runs/m6/corpus/timing.txt`)

| kernel | rounds | races | Python wall / CPU (median, range) | C++ compat wall / CPU | C++ flow wall / CPU | CPU speed-up |
|---|---|---|---|---|---|---|
| countloop | 66 | 26 | 42.7 s [21.2-66.2] / 42.6 s | 1.83 s [1.50-3.12] / 1.81 s | 1.80 s [1.50-2.95] / 1.79 s | 24x |
| horner | 17 | 26 | 84.7 s [65.5-100.5] / 83.1 s | 3.45 s [3.16-5.31] / 3.44 s | 3.51 s [3.15-5.06] / 3.49 s | 25x |
| test_memory_10 | 10 | 12 | 15.7 s [13.5-18.5] / 15.1 s | 0.78 s [0.73-0.84] / 0.77 s | 0.78 s [0.73-0.84] / 0.77 s | 20x |
| all 93 | | | 4484 s / 4432 s | 197 s / 195 s | 191 s / 190 s | |

Python at CA_JOBS=1, 3 rounds at a time (desktop load 5-7 of 8); C++ one at a time (load 3-4), parsing routed.json
itself.  Where the C++ time goes (`prof/race_split.cc`, flow objects, load ~5): horner r3 arcs.tsv read 2.31 s (191
MB), routed.json parse 0.31 s, race_find with its 26 Monte Carlo runs 1.61 s; countloop r3 0.35 / 0.25 / 1.60 s;
test_memory_10 r3 0.19 / 0.17 / 0.68 s (12 races).  P4: the Python's countloop step is 42.6 s CPU, not ~20 s (my 18.4 s
was race_find alone, at lower load); horner 83 s (predicted 60-140 s); C++ 1.8 s countloop, 3.5 s horner (predicted
1-2 s, 3-6 s); speed-up 20-25x CPU (predicted 10-40x).  Its in-process guess (< 1 s countloop, < 3 s horner) missed:
1.5-2.1 s countloop in the lane: the Monte Carlo (~60 ms a race under load) and, for horner, the arcs.tsv read
dominate, not the JSON.

## Integration (rulec_round.cc, commit f59f67fc)

The race block of `run_round` (SS:38-53): by default `race::run_check(D, &doc, cfg)` on the round's already-parsed
routed.json (`Options::py_compat = PY_COMPAT`, Z / KAPPA from the round's config, KEEP from the environment); the
race scripts in SZ_R must hash to f095e385ee's or 08a7630309's when the round checks research files (else
RoundUnsupported -> M5's fallback to the step); `RaceUnsupported` -> RoundUnsupported (the fallback);
`NEXTPNR_SIZER_INPROC_RACE=script` keeps M5's bash call of research's Python.  The race stage's figures (races, rows,
R!, failures, stage times, the summary) and every DECIDED line go to the round's log (inproc.txt and the sizer's
log).  Fallback as M5: any exception in the round -> the step runs that round.

### Offline (`data/m5/offline.sh`, rulec_round outside nextpnr; the flow build's rulec_round)
On M5's flow-build lane cl_fk (countloop s1, whose rounds ran research 08a7630309's race scripts by bash and kept
their xray SDFs), rounds 3-4, SZ_R = runs/m5/res:
- default (C++ races, exact decisions): r3 and r4 **every file SAME** as cl_fk's (race.txt, racek.txt, race_pad.txt,
  specs (26), rule and band files, status, chains), race_lines.txt SAME (`runs/m6/off_fk_cc`; the 28 differences
  cmp_round counts are r1-r2's files, not run offline); race stage 1.57 s (r3) and 1.54 s (r4) wall;
- `NEXTPNR_SIZER_INPROC_RACE=script` (M5's bash call kept): the same, every file SAME (`runs/m6/off_fk_sc`); race
  stage 62.2 s (r3) and 89.6 s (r4) wall.

### The lane (countloop s1, compat build tc/m6c, `lane_m6.sh` = data/m5/lane_m5.sh with bulk in runs/m6)
`runs/m6/cl_m6c`, env NEXTPNR_SIZER_INPROC=1, SZ_R = runs/m5/res (research 08a7630309, as M5's cl_c):
- **final sdf 254909f6, fasm e4aa7797 = cl_c**; routed.untrimmed ed42478b vs cl_c's b798fdb7, **without the creator
  line 1ca3114c = cl_c's** (`data/m5/final_md5.sh`; line 2 is the build's version string, 0.9.2-162-gf5d7eda6 vs
  -160-g76ddd9b2).
- `cmp_round.py runs/m5/cl_c/... runs/m6/cl_m6c/... --final`: **VERDICT SAME (0 differences)**: r1-r5 every file
  incl. race.txt / racek.txt / race_pad.txt / specs (26) in r3-r5, race_lines.txt, summary.txt.
- races in-process in r3, r4, r5 ("races in C++ (py-compat decisions; research race scripts 08a7630309)": 26 races,
  16 / 2 / 0 rows, 0 R!); **0 fallbacks** ("5 ok (153.9s in all), 0 fell back").
- Stage times (wall / CPU, s), cl_m6c vs cl_c:

| round | rule | race | round total | cl_c rule | cl_c race | cl_c total |
|---|---|---|---|---|---|---|
| r1 | 35.9 / 68.3 | 0 | 36.2 / 68.6 | 24.4 / 47.4 | 0 | 24.5 / 47.5 |
| r2 | 27.6 / 50.5 | 0 | 27.8 / 50.7 | 28.0 / 52.6 | 0 | 28.1 / 52.7 |
| r3 | 26.2 / 48.2 | **2.14** / 2.14 | 28.5 / 50.4 | 26.6 / 52.1 | **60.7** / 60.7 | 87.5 / 112.9 |
| r4 | 28.7 / 55.6 | **1.61** / 1.61 | 30.4 / 57.4 | 20.8 / 41.5 | **62.7** / 62.7 | 83.7 / 104.3 |
| r5 | 28.7 / 49.8 | **1.99** / 1.99 | 30.8 / 51.9 | 19.7 / 39.2 | **64.6** / 64.6 | 84.4 / 103.9 |

  The race stage: 60.7-64.6 s -> 1.6-2.1 s (race_find 1.47-1.99 s of it; race_kappa 0.01 s, race_pad and race_lines
  < 1 ms).  The lane: 719 s (cl_c 1614 s), with M5b's test_memory_10 lane on the desktop at the same time (load ~7),
  which also explains the slower rule stage in r1.
P5 held.

## What is left
- The race stage in-process is ~2 s countloop / ~3.5 s horner; two exact speed-ups, not done: hand the round's arc
  table to run_check instead of re-reading arcs.tsv (horner: 2.3 s of the 3.5 s), and run the races' Monte Carlo
  runs on threads (each race seeds its own Random(12345), so the result is the same).
- npnr-m5b moves the rule to f095e385ee; on the merge, rulec_round's race block (commit f59f67fc) is the only overlap.
  check_race_rev accepts 08a7630309's race scripts too (M5's res); the corpus Python reference is f095e385ee.  So a
  lane with SZ_R at 08a7630309 gets f095e385ee's gating rows in-process where 08a7630309's own step would let a
  failed race step pass silently: deliberate (never silence), visible only on a round where a race step fails.
- The flow build's lane (tc/m6) was not run (the task asked for the compat lane); the corpus shows where it would
  differ (6 boundary decisions in 93 rounds, none changing a pad).

## On disk
- `runs/m6/npnr` (worktree, branch npnr-m6), `build/m6`, `build/m6c`, `tc/m6`, `tc/m6c`.
- `runs/m6/corpus/<round>/{py,cc,cf}` + `result.tsv`, `result_cpp.tsv`, `run.log`, `run_cpp.log`, `flow_diff.txt`,
  `timing.txt`; `runs/m6/negctl/<case>/{py,cc,cf}`, `pad_{py,cc,cf}`, logs; `runs/m6/cl_m6c` (the lane) +
  `cl_m6c.cmp`; `runs/m6/off_fk_{cc,sc}` (offline rounds); `runs/m6/res_f095`, `res_08a7` (research's scripts);
  `runs/m6/bin/{dev,final}` (race_cli copies); `runs/m6/prof` (timing copies).  All of runs/m6 is rebuildable bulk.
- `scratch/m6`: this README, PREDICT.txt, build_m6.sh, corpus.py, flow_diff.py, negctl.py, race_lines_f095.sh,
  race_pad_test_f095.sh, race_pad_test_cli.sh, unit_py.py, lane_m6.sh, prof/race_split.cc.
