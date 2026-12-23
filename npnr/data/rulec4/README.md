# rulec M4: corner_audit's sizing and merge_rules in C++

M4 of the C++ port of the delay-line sizing rule ("rulec"). M2 and M3 ported corner_audit's base audit (every rule's
constraint rows). M4 adds the sizing on top: the runs with scaled lines, the sensitivities, the D(m) cost model, the
proposal (pad, greedy shrink, verify with bumps and the pad-stall undo, bisection trim, final verify), the outputs
(lines.tsv, sizes.vh, negative_sized.tsv, report.txt, verify.txt) and merge_rules. Each run is made two ways: whole
(FULL, the reference) and incrementally (INCR: only what reads a changed pin is recomputed).

- **Code.** nextpnr worktree `runs/rulec/npnr`, branch `npnr-rulec` (local, not pushed), directory `xilinx/rulec/`.
  Commit and patch: section 8.
- **Reference.** research `664229dd5e`, `research/tools/corner_audit.py` (CA:line below), `research/tools/auto/
  merge_rules.py`, spec `research/data/speed/rulec/spec/50_sizing.md` (S.1-S.5), compared with research's
  `rulec_cmp.py` (copied unchanged, sha256 a2689c7f...).
- **Data.** The 57 kept countloop rounds (114 band audits, as in M2/M3), each with corner_audit's outputs from the
  flow (CA_JOBS=2), plus horner x8 (sizes.vh made with `size_io.py cur`, corner_audit run here once per band).
- **Configuration.** The flow's: CA_SIZERULE=1, CA_JOINAWARE=1, CA_BENCHCAP=1, CA_PAD_STALL_PS=10, CA_TRIM and
  CA_SIZERULE_MLO / _FLOOR off, PYTHONHASHSEED=1, guards 0.90 / 1.10, slack 0, floor 1, max-iter 30,
  `--inst-rx '\.chain\.g\[\d+\]\.u$:0.20'`, and M3's rule configuration.

## 1. Result

| check | result |
|---|---|
| Port, `--py-round --line-order cpython --set-order cpython` (pass A) | **57 / 57 rounds EXACT**: rulec_cmp OUTCOME=SAME and EXACT=SAME(8) on every round (rule_B/{sizes.vh, negative_sized.tsv, lines.tsv} for both bands and the merged rule/{sizes.vh, negative_sized.tsv}, byte for byte after the run-root substitution: 456 files); the last verify run's rows and every constraint's depends-on list (cmp4.py) the same on 114 / 114 bands |
| horner x8 (corner_audit run here, both bands) | **EXACT (8/8)**, verify rows and dependencies the same |
| INCR vs FULL, rows byte for byte (CHECK) | **4039 runs compared, 0 differences** (every 8th sensitivity run and every verify run of all 114 band audits and horner's 2), plus all 233 runs of cyc4 sel_s1 r1 band 0.20 |
| Full precision (pass C, the default; OUTCOME) | 43 / 57 SAME, 14 TRACE, 0 DIFF; **every TRACE traced** to a value the Python's rounding puts on the other side of a boundary (section 5) |
| Line order (pass B: canonical by name vs find_chains' CPython set order) | **0 / 114 bands change**: sizes, negatives, verify rows, sensitivities identical; only lines.tsv's row order follows the line order (section 4) |
| Negative controls | +1 on one line's final proposal: OUTCOME=TRACE on exactly that line (exit 1); one line's sensitivity run without its zeroing: OUTCOME=DIFF (exit 2), 17 items (section 6) |
| M2 / M3 regression | rulec_cli rows byte-identical to M3's final rows on **114 / 114** band audits (`regress3.sh`) |
| Time per band (countloop, one thread) | Python median **346 s** wall (2 workers); rulec FULL median 272 s cpu (estimated from the CHECK runs); rulec INCR median **30 s** cpu, 33 s wall; 2 threads: 20 s wall (cyc4 sel_s1 r1 0.20, Python 259 s). horner x8: Python 2041 / 2598 s, INCR 183 / 219 s cpu (section 7) |

The flow's `ca/rule/` is merge_rules.py **and then race_pad.py** (auto_size.sh, AUTO_RACE_KAPPA / Z: latch-fed steer
races, M6). On 18 of 57 rounds race_pad changed it, so against the flow's own `rule/` those rounds show DIFF in rule/
only. M4 ports merge_rules alone; the comparisons above use a reference whose rule/ is merge_rules.py re-run on the
flow's own rule_0.20 / rule_0.31 (`recompare4.sh`, `runs/rulec4/ref2/`). The per-band files are compared with the
flow's as they are.

PREDICT.txt (written before any comparison): P1 (EXACT on >= 55 / 57) held, 57 / 57. P2 (full precision SAME on
>= 50) did not: 43, with 14 TRACE, none a port bug. P3 (0-2 rounds moved by the line order) held: 0. P4 (sensitivity
runs 5-15x faster than a full re-audit) held: FULL / INCR 7.7-9.4x per band. P5: Python and INCR held (346 s, 30 s);
FULL was slower than predicted (272 s, predicted 60-200). P6 (a) predicted DIFF, got TRACE (rulec_cmp's class for a
one-element difference not near a boundary); (b) held. P7 (horner): Python 34-43 min per band (predicted 25), FULL
about 30-33 min (predicted 3-8), INCR 3.0-3.6 min (predicted < 1.5): horner's level walks dominate (below).

## 2. Design (map to spec 50 and the Python)

New files in `xilinx/rulec/` (M2/M3's rule files changed only to record reads and to run as units, below):

| file | what | spec | Python |
|---|---|---|---|
| `rulec_engine.cc` | a **run**: every audit (tighten's rules, E, J, A', A'm, A'j) on the corner SDF with some lines' arcs scaled. The arcs of a line are those whose source and destination instances both belong to its base (`link_base`, matched as `match_link`); w' = w f at full precision (default), `std::nearbyint(w f)` under `--py-round` (Python's `int(round(w * f))`, half to even). Modes FULL / INCR / CHECK; a pool of N threads for the sensitivity runs | S.1 | CA:198-220, 223-397 (scale CA:281-287) |
| `rulec_size.{h,cc}` | `Sizer`: chain geometry (find_chains' line order: CPython 3.12's set order under PYTHONHASHSEED, or by name), sizes.vh macros -> chains, per-link costs (c_lo, c_mlo, lut_lo), D(m) / D_new / slope / drop (CA_SIZERULE=1), the sensitivities (one run per measured line, its chains at 0; sens = base margin - run margin when > 2, inf when the constraint vanishes), fix_negative (pad, credit), the greedy shrink (longest D first, stable on ties), verify (bump +1 on the line with the largest drop, else pad; CA_PAD_STALL_PS=10: a pad that bought < 10 ps is undone and the line barred for that constraint), the bisection trim of raised lines, the final verify; outputs lines.tsv, sizes.vh (corner_audit's header text), negative_sized.tsv, report.txt ("every constraint" with its depends-on list), verify.txt (the last verify run's rows), plus sens.tsv; `merge_rules` | S.2-S.5 | CA:1020-1085 (chain_geometry), 1336-1395, 1398-1438, 1440-1635, 1636-1760; merge_rules.py |
| `rulec_state.cc` | the incremental machinery: read sets, states, views (below) | | |
| `rulec_size_cli.cc` | `rulec_size --sdf --json --sizes --band --out [--mode full\|incr\|check] [--threads N] [--py-round] [--line-order cpython\|canonical] [--set-order ...] [--route DIR] [--sens-cache FILE] [--check-every N] [--neg-prop MACRO D] [--neg-skip-zero MACRO]`, `rulec_size --merge OUT DIR...`; writes timing.txt | | |

**FULL** (the straightforward reference): every run is a whole audit from scratch on its own weights; only what does
not depend on weights is computed once and shared (the price functions, which read the unscaled SDF text; rule J's
rows, which read the SDF text; the setup of rules E and A' (sites, decode, select pins); region ids; the level
walks' static data (S order, AND nodes, feed arcs); latch classification).

**INCR**: a run is served from a kept earlier run wherever nothing it reads changed. The kept runs are the base run
(for every sensitivity run) and the last verify run (for the next verify run, with the base behind it). A run's
`View` of a kept state holds `chg[pin]`: the pin has an out-arc whose weight differs between the two runs.

- *Tables* (Timing::walk, {pin: arrival} from a start, per kind / side / region): a table expands only the pins it
  records, and the set it reaches is fixed by topology, so it is clean when none of its pins is changed; clean tables
  are shared (immutable, `shared_ptr`).
- *Level walks* (skew's per-level relaxation): level k depends on its seeds (from level k-1) and the arcs out of its
  entries; the walk is reused whole when no entry pin changed, else resumed from the first level holding a changed
  pin. Walk keys include the select / request pin-set configuration, so caches never need clearing.
- *earliest_disturbance* (rule H): an early-stopping search (stops at the first pop at or after the hit); memo valid
  when the tables read before that pop are clean; `reached` is topology.
- *Rule units*: rule E per check, A' / A'm per site, A'j per site, A per request site, H and I per controller. A unit
  records what it emitted (rows, replayed by key; relabels; counters; starts_reaching truncations; the value it hands
  to the next unit, e.g. A' -> A'j) and **what it read**: arcs (`Timing::w`), single table values (`Table::get`: key,
  pin, value), whole tables, level walks to the deepest level read, earliest_disturbance results. Recording is a
  thread-local pointer set while the unit runs. A unit is replayed when its arcs are unchanged, its walks and
  earliest_disturbance results clean, and every table value it read is the same in this run: a clean table is the same
  by the argument above; a dirty one is made in this run and compared at the pins the unit read (early cutoff: a
  zeroed line changes many tables, but few of the values a unit reads). A unit that hit a combinational cycle is not
  kept.
- What a verify run reuses from the earlier states (tables, walk prefixes, earliest_disturbance results, units) is
  copied into its own state, so the next verify run can use it.

**CHECK**: INCR, and runs also made FULL and their rows compared byte for byte (rule, key, margin, knob, status,
text: everything run_tighten returns); a difference is an exception that stops the run. `--check-every N` compares
every N-th sensitivity run and every verify run (the corpus passes use N = 8; cyc4 sel_s1 r1 band 0.20 was checked
on all 233 runs).

**Threads.** The sensitivity runs are independent given the base state, which is read-only once made: a pool of N
threads takes runs by an atomic index; the JSON document's indexes are built before the threads start; region ids
are interned under a mutex (a region interned by another run is built locally on first use). Each run has its own
Timing / LevelEngine / Ctx. Tested with N = 1 and 2; nothing but memory bounds N (the base state is 107 MB on cyc4 sel_s1 r1; each
run in flight holds its own dirty tables and walks). Verify runs are sequential (each starts from the last).

**Sensitivity cache.** `--sens-cache FILE` writes the sensitivities (per line and constraint, %.17g) after the runs,
or reads them instead of running (guarded by the constraint keys' hash). The sensitivity runs depend on neither the
line order nor the proposal, so the canonical-order pass (section 4) reuses pass A's.

## 3. Results per round

A, B: against corner_audit (merge-only rule/). C: OUTCOME only (at full precision the lines.tsv numbers and verify
margins carry decimals by design); "traced items" are the sizes.vh lines rulec_cmp calls TRACE, each traced in
section 5. Times: Python from its files' mtimes (soak.sdf written -> sizes.vh written; the countloop specs ran
CA_JOBS=2, two sensitivity workers); FULL = the CHECK runs' mean cpu x the band's runs; INCR = pass A's cpu less its
CHECK runs, and pass C's cpu; all rulec figures one thread.

| round | A: py-round, CPython orders | B: canonical order | C: full precision (OUTCOME; traced items) | race_pad in flow's rule/ | runs / verify runs (0.20, 0.31) | Python s (0.20+0.31) | FULL s cpu (est.) | INCR s cpu (A) | INCR s cpu (C) |
|---|---|---|---|---|---|---|---|---|---|
| cyc4_sel2_s1_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(NEAR 4,TRACE 2): 0.31 ULINK_N59__5 6->7 | no | 234/17, 251/34 | 514 | 602 | 73.9 | 73.0 |
| cyc4_sel2_s1_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 307 | 549 | 62.3 | 62.3 |
| cyc4_sel2_s1_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 220/3 | 359 | 526 | 58.2 | 56.4 |
| cyc4_sel2_s1_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 320 | 521 | 58.3 | 54.1 |
| cyc4_sel_s1_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(NEAR 4,TRACE 2): 0.31 ULINK_N59__5 6->7 | no | 234/17, 251/34 | 604 | 633 | 76.0 | 74.8 |
| cyc4_sel_s1_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 375 | 469 | 52.9 | 54.6 |
| cyc4_sel_s1_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 220/3 | 373 | 534 | 59.4 | 59.9 |
| cyc4_sel_s1_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 357 | 483 | 52.7 | 62.3 |
| cyc4_sel_s5_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 UCMPI0 10->9 | no | 236/19, 246/29 | 655 | 600 | 70.7 | 70.9 |
| cyc4_sel_s5_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 406 | 475 | 53.5 | 59.7 |
| cyc4_sel_s5_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 221/4 | 335 | 535 | 59.9 | 55.3 |
| cyc4_sel_s5_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 422 | 550 | 61.4 | 63.5 |
| cyc4_sel_s5_r5 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 302 | 516 | 56.5 | 60.7 |
| cyc_base_ip_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 4): 0.31 ULINK_N_TRUERESULT_38_SDELAY 1->2, 0.31 ULINK_N_TRUERESULT_38_UACK 2->1 | no | 230/13, 240/23 | 586 | 615 | 72.7 | 70.5 |
| cyc_base_ip_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 1502 | 506 | 56.2 | 61.3 |
| cyc_base_ip_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 221/4 | 445 | 505 | 56.4 | 57.3 |
| cyc_base_ip_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 383 | 529 | 59.7 | 50.5 |
| cyc_base_ip_r5 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 1538 | 547 | 60.9 | 58.2 |
| cyc_base_s2_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 236/19, 250/33 | 1598 | 611 | 73.7 | 62.1 |
| cyc_base_s2_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 873 | 559 | 63.6 | 55.1 |
| cyc_base_s2_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 220/3, 221/4 | 1607 | 554 | 62.0 | 50.7 |
| cyc_base_s2_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 489 | 526 | 59.0 | 57.5 |
| cyc_base_s2_r5 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 1377 | 553 | 61.6 | 48.4 |
| cyc_base_s3_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(NEAR 4,TRACE 2): 0.31 UADDI10 11->12 | no | 248/31, 260/43 | 1783 | 629 | 76.3 | 76.6 |
| cyc_base_s3_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 1666 | 557 | 62.7 | 55.7 |
| cyc_base_s3_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 220/3 | 781 | 466 | 52.8 | 61.7 |
| cyc_base_s3_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 641 | 541 | 60.9 | 53.3 |
| cyc_base_s4_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 234/17, 246/29 | 1420 | 603 | 71.8 | 77.0 |
| cyc_base_s4_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 992 | 511 | 57.9 | 63.1 |
| cyc_base_s4_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 615 | 528 | 59.1 | 54.2 |
| cyc_base_s4_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 697 | 523 | 59.1 | 60.5 |
| cyc_base_s5_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 UCMPI0 10->9 | no | 236/19, 246/29 | 1200 | 557 | 66.8 | 63.4 |
| cyc_base_s5_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 880 | 530 | 58.3 | 64.6 |
| cyc_base_s5_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 221/4 | 1027 | 554 | 62.0 | 61.2 |
| cyc_base_s5_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 691 | 538 | 60.1 | 62.1 |
| cyc_base_s5_r5 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 739 | 565 | 63.4 | 56.4 |
| cyc_cw8_ip_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(NEAR 4,TRACE 2): 0.31 ULINK_N59__5 6->7 | no | 234/17, 251/34 | 808 | 627 | 74.9 | 71.4 |
| cyc_cw8_ip_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 541 | 528 | 59.1 | 62.8 |
| cyc_cw8_ip_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 220/3 | 538 | 552 | 61.5 | 54.1 |
| cyc_cw8_ip_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 399 | 499 | 56.4 | 47.3 |
| cyc_cw8_s2_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 2): 0.20 ULINK_N118__2 5->6, 0.20 UMUX12 7->8 | no | 236/19, 256/39 | 1010 | 617 | 74.1 | 68.9 |
| cyc_cw8_s2_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 1043 | 545 | 61.2 | 61.6 |
| cyc_cw8_s2_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 221/4, 224/7 | 835 | 530 | 60.3 | 63.3 |
| cyc_cw8_s2_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 499 | 541 | 61.0 | 62.1 |
| cyc_cw8_s3_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 238/21, 250/33 | 1359 | 557 | 69.8 | 75.4 |
| cyc_cw8_s3_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 ULINK_N118__1 3->2 | no | 220/3, 219/2 | 396 | 533 | 59.8 | 55.4 |
| cyc_cw8_s3_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 UCONTROL_MERGE4 1->2 | yes | 219/2, 219/2 | 981 | 482 | 52.5 | 60.2 |
| cyc_cw8_s3_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 UCONTROL_MERGE4 1->2 | no | 219/2, 219/2 | 754 | 529 | 59.6 | 47.5 |
| cyc_cw8_s4_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 1): 0.20 ULINK_N118__1 5->6 | no | 228/11, 242/25 | 1614 | 575 | 69.0 | 72.6 |
| cyc_cw8_s4_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 1084 | 528 | 58.0 | 40.1 |
| cyc_cw8_s4_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 221/4 | 712 | 546 | 60.6 | 53.1 |
| cyc_cw8_s4_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | yes | 219/2, 219/2 | 903 | 503 | 56.1 | 38.7 |
| cyc_cw8_s4_r5 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 219/2 | 424 | 537 | 60.0 | 59.6 |
| cyc_cw8_s5_r1 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 3): 0.20 UMUX5 6->7, 0.31 ULINK_N102__1 5->6 | no | 229/12, 246/29 | 769 | 410 | 47.4 | 44.4 |
| cyc_cw8_s5_r2 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 497 | 545 | 61.3 | 60.1 |
| cyc_cw8_s5_r3 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | TRACE(TRACE 2): 0.31 ULINK_N102__1 5->6 | yes | 220/3, 222/5 | 985 | 380 | 40.6 | 40.7 |
| cyc_cw8_s5_r4 | EXACT (8/8 files), verify rows + deps same | same sizes / negatives / verify rows; lines.tsv row order only | SAME | no | 219/2, 220/3 | 441 | 511 | 56.7 | 58.6 |

## 4. Line order: measured

find_chains' line order (the CPython 3.12 set iteration of the pin set under PYTHONHASHSEED=1, emulated) orders
`lines`, which orders the greedy shrink on ties of D (`sorted(sized_lines, key=-D)` is stable), pad_target's and
verify's "first max", and lines.tsv. Pass B ran every band with the lines by name (`--line-order canonical`) from
pass A's sensitivities. Ties are everywhere: on every band many measured lines share their D (lines of equal length
and cell: 13290 lines in tie groups over 89 bands counted), yet on all 114 bands the sizes, negatives, verify rows
and sensitivities are identical to the CPython order's and to corner_audit's; lines.tsv differs only in row order
(sorted contents identical, 114 / 114). Tied lines never competed for one budget here. Canonical remains rulec_size's
default; `--line-order cpython` reproduces corner_audit byte for byte.

## 5. Full precision: every TRACE traced

`RULEC_TRACE=1` prints every verify run (lines changed, constraints below slack, the closest above), each greedy
step's binding budget and each pad's need and credit, exactly; `trace4.sh` runs a band at `--py-round` (= corner_audit)
and at full precision from the passes' sensitivity caches, and `trcmp.py` finds the first decision that differs
(`results/traces.txt`). All 17 band items in 14 rounds come from a value within ~4 ps of a boundary:

| round band | line | decided by | py-round (= Python) | full precision |
|---|---|---|---|---|
| cyc4_sel2_s1_r1, cyc4_sel_s1_r1, cyc_cw8_ip_r1 0.31 | ULINK_N59__5 6->7 | verify 13: E ucond_br7.u$LUT5/A5 (the paths then diverge; the trim trial at 6 then fails at full precision on E umux5.uj0/A3, -0.100) | -3.0 | +1.1 |
| cyc4_sel_s5_r1, cyc_base_s5_r1 0.20 | UCMPI0 10->9 | verify 1: E ucond_br7.u$LUT6/A1 (Python pads 10->11 and trims back to 10; full precision keeps the greedy's 9) | -1.0 | +2.2 |
| cyc_base_ip_r1 0.31 | ..._38_SDELAY 1->2, _38_UACK 2->1 | greedy: I trueResult_38 stage[1]'s budget vs SDELAY's drop 608 (the Python's guard is int(0.03 t) = 90, full 90.96) | 608 >= 608: SDELAY shrinks | 607.04 < 608: UACK shrinks instead |
| cyc_base_s3_r1 0.31 | UADDI10 11->12 | verify 17: A'j uaddi10 | 0.0 | -2.7 |
| cyc_cw8_s2_r1 0.20 | UMUX12 7->8 | pad for A'm umux12: need vs credit 130 / element | need 390, credit at 7 = 390 | need 390.79 |
| cyc_cw8_s2_r1 0.20 | ULINK_N118__2 5->6 | trim trial at 5: E umux12.uj0/A3 | passes | -0.200 |
| cyc_cw8_s3_r2 0.20 | ULINK_N118__1 3->2 | verify 1: E umux11.uj0/A2 | -1.0 | +2.757 |
| cyc_cw8_s3_r3, cyc_cw8_s3_r4 0.20 | UCONTROL_MERGE4 1->2 | verify 1: A ucontrol_merge4 | +1.0 | -0.000 (just below) |
| cyc_cw8_s4_r1 0.20 | ULINK_N118__1 5->6 | trim trial at 5: E umux11.uj0/A3 | -0.000 (passes) | -0.959 |
| cyc_cw8_s5_r1 0.20 | UMUX5 6->7 | pad for A'm umux5 | need 260, credit at 6 = 260 | need 260.71 |
| cyc_cw8_s5_r1, cyc_cw8_s5_r3 0.31 | ULINK_N102__1 5->6 | pad for E umux6.uj0/A3 | need 234, credit at 5 = 234 | need 234.70, credit 233.99999999999997 |

The sources: the Python's `int(round(w * f))` per scaled arc (up to 0.5 ps each, and a verify path crosses tens of
scaled arcs), and its int() of margins and guards (E's g, A'm / A'j's m, req_guard's 0.03 t; M3 section 2). With the
Python's rounding a margin or a need lands exactly on the boundary (0, or a whole number of 130 / 117 ps elements) and
takes one side; at full precision it is a fraction away and takes the other. The 16 NEAR items are negatives at full
precision with margins in (-1, 0) that the Python truncated to 0.

## 6. Negative controls (`negctl4.sh`, cyc4 sel_s1 r1, py-round + CPython orders, else EXACT)

- **prop1** (`--neg-prop BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK 1` on band 0.20: the final proposal one element longer
  on a line bound with 28 ps left): rulec_cmp OUTCOME=TRACE(TRACE 1), exactly `rule_0.20/sizes.vh: ULINK_N127_FOLINK
  ref 4 cand 5`, exit 1; EXACT names rule_0.20/sizes.vh, lines.tsv and rule/sizes.vh. Verify rows and dependencies
  unchanged (the perturbation is after the last verify).
- **skip0** (`--neg-skip-zero BD_SZ_BRIDGE_I_UDUT_UCMPI1`, both bands: that line's sensitivity run made without
  zeroing it, so no constraint is measured on it): OUTCOME=DIFF(TRACE 6, DIFF 11), exit 2: UCMPI1 13 -> 1 (0.20) and
  15 -> 1 (0.31) (greedy shrinks a line on no measured constraint to the floor), and four (0.20) / five (0.31) other
  lines come out 1-2 elements longer; verify rows and 14 dependency lists differ per band.

## 7. Time

All on this desktop (8 cores shared with other agents, load 10-12 during the runs), rulec at one thread unless said.

| | per band: median (min-max) | per round (both bands): median |
|---|---|---|
| Python corner_audit, wall (2 workers) | 346 s (150-958) | 697 s |
| rulec FULL, cpu (estimated from 4039 CHECK runs) | 272 s (185-329) | 537 s |
| rulec INCR, cpu, py-round (pass A) | 30.3 s (19.9-40.4) | 60 s |
| rulec INCR, cpu, full precision (pass C) | 30.2 s (18.8-40.7) | 60 s |
| rulec INCR, wall, full precision (pass C) | 32.6 s (18.8-53.2) | |

Speed-up of INCR over the Python: median 11.8x (4.8-35.7) per band against the Python's 2-worker wall time; over
FULL: 8.9x (7.7-9.4). With 2 threads cyc4 sel_s1 r1 band 0.20 takes 20.0 s wall (sensitivities 13.1 s for 216 runs,
verify 4.5 s for 17 runs, read + graph + base 2.4 s), against the Python's 259 s. The round is dominated by the
sensitivity runs (216-232 per band); verify runs are 2-43 per band (median 2).

Per sensitivity run (cyc4 sel_s1 r1 0.20, INCR, mean of 216): 109 ms cpu (FULL: 1.2 s, the CHECK runs). Of it
(wall): tighten's rules 50 ms, rule E 28 ms, A' / A'm 21 ms, A'j 8 ms; level walks 35 ms of these. On the band's
first 30 lines (one thread) tighten's rules split H 20, A 7, I 3, F 4, D 0.6 ms. How the incremental run got there
(those 30 runs): tables, level walks and earliest_disturbance reused 506 ms -> + rule E units 296 ms -> + A' / A'j
units 155 ms -> + A / H / I units 124 ms -> + table reads validated value by value 84 ms.

horner x8 (one thread; Python CA_JOBS=1, measured with /usr/bin/time, 4.0 GB peak):

| band | Python wall (user+sys) | rulec FULL cpu (est.) | rulec INCR cpu | runs / verify runs |
|---|---|---|---|---|
| 0.20 | 2041 s (1647 s) | 1795 s | 183 s | 248 / 15 |
| 0.31 | 2598 s (2049 s) | 1984 s | 219 s | 264 / 31 |

On horner a FULL run costs about as much as the Python's worker (7.2 s vs 8.2 s): its level walks are large, and the
INCR sensitivity run (642-698 ms) still spends half its time in level walks resumed from the first changed level.


## 8. Code, commits, patch

- Branch `npnr-rulec` in `runs/rulec/npnr` (local, not pushed), on M3's 4705d37d: **e7693491** (M4: rulec_size,
  the engine, the incremental machinery, rule units), **aaafde06** and **a3cf0df5** (RULEC_TRACE: stderr only). The
  passes, horner, the negative controls and the regression ran on `runs/rulec4/rulec_size.v3` / `rulec_cli.v3`
  (= e7693491); the CHECK of all 233 runs of cyc4 sel_s1 r1 0.20 ran on the binary just before it (v3 added only the
  sensitivity cache, --check-every and corner_audit's header text); the traces ran on `rulec_size.v4` (= a3cf0df5),
  which reproduces pass A's band byte for byte.
- Patch against `npnr-a21` (M2 + M3 + M4): `repo/npnr/patches/rulec/rulec-m4.patch`, sha256
  f689d807e5042c3db023ce748a148cd5e3f3f9691d8e5b081607431eb5b4bcd6 (22 files, 9982 lines added, none removed;
  M4 alone: 19 files, +3395 -327 against M3).
- Build: `make -C xilinx/rulec -j2` (g++ -O2 -std=c++17 -ffp-contract=off -pthread), targets rulec_cli, rulec_size.
- Scripts here: `corpus4.sh` (a pass over the 57 rounds; PART, SENS, ONLY), `drive4.sh` / `lane2.sh` (the passes as
  run, two lanes of one core), `recompare4.sh` (the merge-only reference), `cmp4.py` (verify rows, dependencies),
  `regress3.sh` (M2/M3 rows), `negctl4.sh`, `trace4.sh` + `trcmp.py`, `analyze4.py`; `rulec_cmp.py` is research's,
  unchanged. `results/`: the passes' per-round lines (passA/B/C.txt), per-band times (analyze.txt), traces,
  negative controls, horner, the regression, the run log.

## 9. What is left

**M5 (rulec inside nextpnr's sizer).** rulec_size still reads what the Python reads: routed.json, the corner SDF
(corner_sdf.py's output; corner_sdf itself is not ported) and sizes.vh, and writes corner_audit's files. M5:
- call Engine / Sizer in-process from nextpnr's in-place sizing (npnr/tools/size_step.sh's loop), with the arcs from
  M1's in-process delay model instead of the SDF text and the netlist from the context instead of routed.json;
- keep state across rounds: round r+1's base run differs from round r's last verify run only where the router or the
  sizes changed arcs, so the same views (chg pins, tables, walks, units) can serve it, given pin ids that survive
  the re-route (or a pin map);
- level walks are now the largest cost of an incremental run (35 of 109 ms on countloop, about half on horner): a
  walk resumes from the first level holding a changed pin, but every later level is redone; per-level early cutoff
  (stop when a level's seeds and labels come out equal to the stored ones) would cut most of it;
- the report rows' text is rulec's own (report.txt / verify.txt are compared by rows and dependencies, not bytes);
  tighten.log / skew.log / arb_fork.log and stdout are not written; CA_TRIM, CA_SIZERULE_MLO and _FLOOR are not
  ported (off in the flow).

**M6 (races).** The flow's `ca/rule/` is merge_rules.py then race_pad.py (race_find.py's latch-fed steer races,
AUTO_RACE_Z / KAPPA): on 18 of these 57 rounds race_pad raised lines and added `R` rows. M4 stops at merge_rules.

## 10. On disk

- `runs/rulec4/` (not backed up; 274 MB): A/, B/, C/ (the passes' outputs per round), horner/ (inputs, corner_audit's
  outputs with their corner SDFs, rulec's), ref/ and ref2/ (reference dirs: symlinks into the rounds + knobs.txt;
  ref2's rule/ is the merge-only reference), sens_py/, sens_fp/ (sensitivity caches), neg/, trace/, regress3/,
  rulec_size.v3 / .v4 and rulec_cli.v3 (the binaries tested), drive.log. Deletable when M4 lands; the scripts here
  rebuild all of it (horner's corner_audit runs take 34-43 min per band). The reference worktree (research
  664229dd5e) is removed; knobs.txt still names its path, which rulec_cmp uses only as text.
- `scratch/rulec4/` (backed up, 0.2 MB): this README, PREDICT.txt, the scripts, results/.
- `repo/npnr/patches/rulec/rulec-m4.patch`: written, not committed.
