# rulec M2: tighten's base audit in C++ (graph, topology index, rows of A B C D F H I)

Helper for afpga-npnr, 2026-12-22. Branch `npnr-rulec`, commit 43f3161c (local, not pushed). The patch's sha256
is f3a6755bff39d58b3a9ad70c70177fdcc34cb6975967e99d60f69df50d1ac7de.

- **Code.** On the local nextpnr branch `npnr-rulec` (from `npnr-a21`, 30f037cb), under `xilinx/rulec/`. The patch
  is `repo/npnr/patches/rulec/rulec-m2.patch`.
- **Python reference.** research's tree at 664229dd5e: `cells/verify/tighten.py` (T) and
  `research/tools/corner_audit.py` (CA). research's SPEC (9e92ef4449) cites HEAD e1a3615e58. `git diff
  664229dd5e e1a3615e58` is empty for tighten.py, corner_audit.py, corner_sdf.py, cells/verify/,
  research/tools/inplace/ and xray_delay.py, so both trees are the same reference.
- **Scope in the SPEC.** `research/data/speed/rulec/spec/10_graph.md` (S10) and `20_tighten_rules.md` (S20). The
  section numbers below are theirs.

**Result.**

- **Data.** The 57 kept countloop rounds at both bands (114 audits), plus a RAM route (test_memory_10, both bands)
  for rules B and C.
- **Default build (full precision).** All 116 audits are SAME: every row and knob matches. Every margin is within
  1 ps; each differs from the Python's by d ∈ (−1, 0]. That is the Python's `int(0.03 t)` guard truncation, and
  nothing else.
- **With `--py-round`** (a test switch that emulates the Python's roundings), every margin is equal: max |d| 0.
- **Tie order.** No tie-order note fired.
- **Speed.** The C++ takes about 0.76 s CPU per band from cold, files to rows. Python's tighten.main takes 33–39 s.

## 1. Layout and build

| file | what |
|---|---|
| `rulec.h` | the whole API: Graph, Topo, Timing, WeightConfig, Side, Row/Audit, Options |
| `rulec_json.{h,cc}` | a small JSON DOM that keeps member order |
| `rulec_graph.cc` | SDF reader (with bd_c2n_split's held-arc fold), routed-JSON facts (false arcs, rule D consumers), graph build (CSR, back sets, S, chains, topological order), the arcs.tsv four-value loader, band emulation, `ps_str` |
| `rulec_walk.cc` | Topo (regions, reaches, starts_reaching, cell_boundary, site_peers, downstream_of, latch_data_pins), Timing, shortest_to |
| `rulec_rules.cc` | rules A, H, I, F, B, C, D; check / check_bundled; knobs; the row model with its gap and vacuous rows |
| `rulec_cli.cc` | the standalone driver `rulec_cli` |
| `Makefile` | `make` builds `rulec_cli` (g++ -O2 -std=c++17 -ffp-contract=off). nextpnr's CMake does not see this directory. |

- **Dependencies.** The core has none on nextpnr: only the C++17 standard library.
- **JSON duplicate keys.** Python's `json.load` keeps the last duplicate; the C++ keeps the first. The routed JSON
  has none. If one ever appears, change `JVal::get`.

```
rulec_cli --sdf CORNER.sdf --json routed.json --rows OUT.tsv
          [--a-frac 0.03 --a-min 50 --slack 0 --ram-guard 400 --peers-cell 0|1 --keep-const --guard-shift PS]
          [--drop-arc SRC DST] [--set-arc SRC DST PS] [--repeat N] [--py-round]
          [--arcs arcs.tsv [--emulate-band B [--chain-band 0.20]] [--weights corner|emul|slow|fast]]
```

- **Output.**
  - The rows TSV has one line per row: `key  rule  status  margin  knob  text-or-why`.
  - stderr gets the graph census, the configuration, times, walk statistics, warnings and tie-order notes.
  - stderr ends with `rows N ok, N new, N gap, N vacuous -> evaluated | NOT CLEAN (gaps)`.
- **Defaults.** They are the flow's (CONVENTIONS, S10.0):
  - a_frac 0.03 and a_min 50 (CA:271-272);
  - drop_const on (CA:324-330);
  - BD_RAM_GUARD_PS 400;
  - BD_PEERS_CELL on (T:841: unset means on);
  - SLACK 0.
- **Edits.** An `--drop-arc` or `--set-arc` that matches no arc is an error, so an experiment that edits nothing
  cannot read as a result.

## 2. Design and data structures

### Graph (built once per corner SDF and routed JSON)

- **Pins.** Interned: id → name, port, instance. Instances are interned with their pins and a sorted index, so a
  prefix is a binary-searched range.
- **Pin flags.** `outp` (is_output, S10.4), `stop` (S, S10.8), `cnst`, `live`, `iskey`.
- **Orders.**
  - `ekey`: the pin's position in the Python's `edges` dict.
  - `bkey`: its position in `back`'s dict.
  - `byname` / `name_rank`: the pins in name order.
- **Arcs.** Forward arcs are in CSR, and each source keeps the SDF's order (S10.3). The in-arc lists and the back
  sets are rebuilt in `edges` iteration order, so each "first in dict order" choice (chain_endpoints, dc_node, ...)
  is reproduced.
- **Variants.** `amask` marks FASTFALL side taps (out of early_edges) and FASTRISE taps (out of fall_edges)
  (S10.9, S10.11). The three graphs are one CSR plus a mask.
- **Weights.** `wsets[id].w[arc]`, one vector per weight set (§3). The provenance of each arc (IO, IC or HELD, with
  its raw SDF pins) joins it to arcs.tsv.
- **Chains.** find_chains (RE_LINK) gives each line's base and links, and chain_id / element index per instance.
- **The ABORTs.** Both of S20.0.3 and S20.0.7 are exceptions, and the CLI prints `rulec: ...` and exits 1:
  - S is counted before and after pruning;
  - the topological order is taken over G' (G minus S's out-arcs), and a cycle aborts.

### Topo (ALGO 3.3)

- A parent maps to the pin range over sorted instance names, `["P.", "P/")`.
- Region ids answer `inside(region, pin)`.
- The reachability primitives of S10.12 live here. Each search marks pins with an epoch counter, so a call costs
  only what it visits.
- `starts_reaching` stops at 20 000 seen pins, as the Python does. A cut pin is recorded and becomes an `S` gap row
  (§4).

### Timing (S10.11)

- A lazily filled cache of `Table`s keyed by (kind, start, region, side). Kind is one of late, early, early_fall,
  early_any. Unconfined tables also have a direct start → table index.
- **The walk** (S10.10) is one pass in topological order of G', a min-heap on the topological index. The start is
  expanded first. A stop is never expanded unless it is the start. A longest walk lets a loop back into the start
  raise the start's entry (S10.10 "The start").
  - The Python relaxes until nothing changes. Weights are ≥ 0 and G' is a DAG, so one pass gives the same values
    (S10.10 Cost).
- `shortest_to` (S10.12) is Dijkstra on the full graph. Its heap breaks ties on the pin NAME, as the Python's
  `(t, pin)` heap does, so even the 200 000-expansion cut-off falls where the Python's does.

### Rules (a `Ctx` per audit)

- check / check_bundled (T:992 / 1013).
- max_out / min_out / arc_of / loop_wire / latch_enables, each with a `Side`.
- earliest_disturbance (S20.3): a Dijkstra over stops, with dense labels reset after each call.
- ack_knob and stage_delay_knob.
- Emission order: A, H, I, B, C, D, then F's gaps, then the F rows (corner_audit puts f_rows after the log rows,
  S20.1), then the unchecked stations.

### Row model

`Row{rule, key, status ∈ {ok, new, gap, vacuous}, margin, knob, text, why}`.

- **Keys.** `"<rule> <label>"` with corner_audit's ` #n` dedupe (S20.1).
- **`ok`.** A row the Python also produces; its margin is compared.
- **`new`.** A constraint the Python states only in prose, here with a margin (rule C's hold bound, `Chold`).
- **`gap`.** A constraint that could not be evaluated.
- **`vacuous`.** A constraint that does not apply, with the Python's reason.
- **Verdict.** Any gap makes it **NOT CLEAN (gaps)**. An exception (a cycle, an abort, a malformed input, an edit
  that hits nothing) exits 1 with the cause and writes no rows file, never zero rows.
- **Room for M3.**
  - New rows need a new rule letter, not a new structure: J (A0's rise, a station's stale acknowledge), E, A', A'm,
    A'j, L, K, and the rc rows of S60.2(b).
  - A read set per row, for the sensitivity pass: the (kind, start, region, side) of the tables it read, plus the
    arcs it relaxed. The pin/arc → tables index is the inverse of the Timing cache.

## 3. Precision (SPEC "The bar")

- **Full precision by default.** `ps_t` is a double. The corner SDF's values are integers, so every walk sum is
  exact. The guard is `max(0.03 t, 50) + SLACK` without `int()`.
- **The Python's roundings in M2's scope:**
  - `int(0.03 t)` in req_guard (CA:272; S10.0 notes it equals `(3t)//100` on ints);
  - the band emulation's per-arc round-half-even (corner_sdf.py; an input-side rounding, S60.3 / 05).

  Nothing else in A, B, C, D, F, H, I rounds:
  - every other quantity is an integer sum;
  - the `%d` truncations and `//` of S10.13 (line_links, measure_delay_element) feed only the sizing text, which M2
    does not port.
- **`--py-round`** (a test switch) applies both roundings. Results:
  - **Full precision vs the kept rows:** SAME on all 116 audits. Every difference is in (−1, 0]: the guard's
    truncation, as expected. The Python's guard is ≤ the exact one, so its margins are ≥.
  - **`--py-round` vs the kept rows:** max |d| = 0 on all 116 audits.
  - **The per-arc rounding of the corner SDF is not noise.** With `--weights emul` (the corner weights rebuilt from
    arcs.tsv's FAST_MIN / SLOW_MAX), on cyc4 sel_s1 r1:
    - unrounded: margins move by up to 5.3 ps at band 0.20 and 9.5 ps at 0.31; 152 and 153 rows move by more
      than 1 ps;
    - rounded per arc: identical to the kept rows.

    So a port fed full-precision weights will differ from today's Python by several ps on long paths. Those
    differences trace to corner_sdf's rounding (S60.3, "05_round" side), not to the port.

## 4. Weights: four values per arc, chosen by side and corner

- **The store.** `Graph::wsets`:
  - set 0 is the corner SDF's single value (today's band semantics, already applied by corner_sdf.py);
  - sets 1..4 are FAST_MIN, FAST_MAX, SLOW_MIN and SLOW_MAX from the round's `arcs.tsv` (`load_arcs_tsv`).
    arcs.tsv has all four columns, while xray.sdf lacks FAST_MAX (S60.3 INPUT CHANGE). Arcs are matched by their
    raw SDF key `src\tdst`. A held (folded) arc adds the (O5−O6) half lag per column, as the fold does.
- **Side** (`enum Side`):
  - `EARLY` is the path that must be LATER (a request, a close, a disturbance): today's `early*` / shortest walk.
  - `LATE` is the path that must be EARLIER (data, select, enable, the line being flushed): today's `late` /
    longest walk.
  - `WeightConfig{set[EARLY], set[LATE]}` maps sides to sets. The walk code never names a set.
  - Every Timing getter and every direct arc read (max_out, min_out, arc_of, loop_wire, latch_enables) takes a
    side. It defaults to the walk's sense.
  - A leg whose side differs from its sense passes it explicitly, and the cache keys on the side. The legs S60.3
    leaves OPEN are of this kind: F's early_fall from the tap net (the flushed line is must-be-earlier) and H's
    earliest_disturbance. M3 wires them to the Python change's decision.
- **Configurations:**
  - `corner` (the default): both sides use set 0. This is today's semantics and the one compared.
  - `emul`: `emulate_band(B, chain_band)` rebuilds corner_sdf's banding from FAST_MIN / SLOW_MAX:
    - chain cells at 0.20;
    - CARRY4 and SELMUX2_1 by m36 (corner_sdf's own `round(x, 4)` of the band: a configuration constant);
    - SLICE_FFX at 1.0;
    - everything else at B.

    Rounded per arc, it differs from the corner SDF on **0 of 87 474 arcs** at both bands, and its rows are
    identical. So today's semantics are exactly one configuration of the four-value store.
  - `slow` / `fast`: the corner sign-off in research's worst-case direction (S60.3; research 23:45, FOR-NPNR):
    EARLY = the corner's MIN, LATE = its MAX. This covers the walks whose side equals their sense. Guards,
    delay-line bands and the OPEN legs are the Python change's call.

    | config (cyc4 sel_s1 r1, full precision) | rows with margin < 0 | margin change vs corner 0.31 (332 rows) |
    |---|---|---|
    | corner 0.31 | 39 (A 9, D 29, I 1) | — |
    | slow (SLOW_MIN / SLOW_MAX) | 40 (A 10, D 29, I 1) | −3238 to +1750, median +515 |
    | fast (FAST_MIN / FAST_MAX) | 42 (A 10, D 29, H 1, I 2) | −1534 to +1136, median −521 |

    This is a preview only: the guards, chain pins and pairing are still today's.
- **Arcs without an arcs.tsv row.** 232 graph arcs have none, all of them IOPATHs:
  - CO0-3 of the CARRY4s, O6 of the S LUTs and O5 of the G LUTs of the harness's four comparators;
  - 92 instances named `$flatten\bridge_i.$lt$…` / `$ge$…` / `$gt$…`, none inside `udut`.

  Their yosys names carry a literal backslash. arcs.tsv has no IO row for any instance starting with
  `$flattenbridge_i`, though their IC rows are there, so xray_delay's IOPATH lookup misses these names (probably
  the backslash).
  - They keep the corner SDF's value in every set, and the loader prints the count.
  - Test on r1 at 0.31: I set all 232 to 100000 ps, then to 0 ps. The rows were byte-identical both times, so no
    audited row reads them.
  - For sign-off, xray_delay should still write them.

## 5. No silent passes: cases that are rows here and prose, or nothing, in the Python

| case | Python (T line; S section) | rulec row |
|---|---|---|
| request OR with no output arc | skipped (S20.2) | A gap |
| nothing outside the cell reaches the request | "not audited" prose (T:2036-2039) | A gap |
| upstream data lag: no upstream controller / no controller path reaches a latch pin | "WARNING" prose (T:1233 / 1243); lag 0 for that pin | A gap per pin; the A row stays ok |
| no peers inside the cell | prose (T:2014-2018) | A vacuous |
| not an outgoing request | prose (T:2101-2106) | A vacuous "covered by rule H / B or C" |
| H: no path from the node back to its data | "not audited" (T:2174-2179) | H gap |
| H: no data input anything drives | prose (T:2132-2136) | H vacuous |
| I: data from outside / from no requesting link | "not audited" (T:2278-2281) | I gap |
| I: no upstream node both requests and feeds | "not audited" (T:2320-2323) | I gap |
| F: side taps from several nets / not traceable / no path back | "not audited" rows (S20.5) | F gap |
| B: no RAM / clock not driven / no common source | prose (S20.8 steps 1, 3, 6) | B vacuous / gap / gap |
| C: no uco line / several RAMs / cannot pair / no path | prose (S20.9) | C vacuous / gap / gap / gap |
| C hold: "2x that ... vs 667 ps needed" (RAM hold) | prose, no margin token (T:2707-2713) | **Chold** row, status new, margin 2·best − 667 |
| capture latch (ucap) setup and hold | not checked by tighten (research/tools/caphold.py) | H gap per station |
| dc controllers (rules L, K) | rows in tighten, not ported in M2 | L gap per controller |
| starts_reaching cut at 20 000 pins | silent partial set, order-dependent (S10.12) | S gap per cut pin |
| SDF arc line with an unreadable delay (negative, no colon) | arc silently absent (S10.3) | G gap with the count |
| combinational cycle, pruning changed S, malformed input | rc 2 (S20.0) | exception, exit 1, no rows file |

- report.txt does list each "not audited" line under "gaps" (S20.1, CA:1726). These rows make the same facts
  structured.
- **Per countloop audit:** 92 gap rows (85 I, 7 H) and 270 vacuous rows (264 A, 6 H). Every countloop route reads
  **NOT CLEAN** here, until research triages each kind into "covered by rule X" or a gating row (S60.2(e), OPEN).
  The classification lives in `Ctx::note_row` calls in the rule bodies.

## 6. Map to the Python and the SPEC

| rulec | Python | SPEC |
|---|---|---|
| `build_graph` SDF parse | parse_sdf T:482-530, split_c T:443, split_c_pin T:449, is_output T:405 | S10.3, S10.4 |
| `read_netlist` false arcs | false_arcs T:1619-1688, canon_routed_cells T:461, orig_ports T:1693 | S10.5, S10.6 |
| prune, back | prune_dead T:1571, back_map T:1582 | S10.7 |
| S, cycle abort | storage_nodes T:568, state_nodes T:586, main T:1918-1967 | S10.8, S20.0 |
| chains, masks | find_chains T:1078, chain_endpoints T:1091, chain_side_arcs T:327, is_fastrise_line T:364, fastfall/fastrise_side_arcs T:378/390 | S10.9 |
| `Timing::walk` | walk T:636-687 | S10.10 |
| `Timing` | Timing T:944-989 | S10.11 |
| `Topo` | reaches T:803, downstream_of T:844, site_peers T:867, cell_boundary T:888 (+ CA:324-330), starts_reaching T:926 | S10.12 |
| `shortest_to` | T:690-709 | S10.12 |
| `Ctx::check` / `check_bundled` | T:992 / T:1013 | S20.2, S20.10 |
| guard | req_guard replaced by CA:271-272 | S10.0 |
| rule A | request_sites T:1099, upstream_bd_links T:1184, upstream_data_lag T:1194, main T:1994-2106 | S20.2 |
| rule H | latch_enables T:1307, latch_data_pins T:1332, loop_wire T:1345, earliest_disturbance T:1402, ack_knob T:1266, main T:2108-2212 | S20.3 |
| rule I | stage_delay_knob T:1280, main T:2214-2357 | S20.4 |
| rule F | link_pins T:712, audit_fastfall T:728-800, CA:331-338 | S20.5 |
| rule B / C | main T:2554-2713 | S20.8, S20.9 |
| rule D | select_consumers T:1713, main T:2715-2834 | S20.10 |
| row keys, knobs, F order | parse_logs CA:941-1020 | S20.1 |
| not ported (gap rows) | L T:2402-2455, K T:2457-2552; prices measure_delay_element T:266, median_hop T:1439, chain_link_costs T:1446, line_links T:1496 (sizing text) | S20.6, S20.7, S10.13 |

**Spec against code.** I checked every S10 and S20 statement the port depends on against the code.

- I found no place where the SPEC and the code disagree.
- Three of its statements changed the port:
  - shortest_to's heap ties are pin-string order: the port's ties were pin ids, now names;
  - starts_reaching stops at the limit: the port walked on and only flagged, now it stops like the Python and
    flags;
  - BD_PEERS_CELL is on in the flow: the port already used that, but an earlier README said off.
- None of the three changes a row on the corpus: shortest_to never hits the limit and no cone reaches 20 000.

## 7. Tie orders

- **Chosen: canonical (name) order** where the Python iterates a CPython set. I did not emulate CPython 3.12's set
  order, because in M2's scope set order reaches only:
  - printed text, never a margin (S10.14 item 2: which start wins a margin tie in check / check_bundled, and B's
    "sized for this route" line);
  - three structural choices that fire only when a design has two candidates, and each emits an `order` note when
    it does (see below).

  None fired on the 116 audits, so canonical order reproduces SAME at no cost. The sets where CPython order moves
  proposals (the greedy shrink's equal-D line order, the level walks seeded from `stops`, S00 hazard 1) are M3's.
  There, the M1 helper's CPython set emulation (`npnr-rc:xilinx/xray_rc_core.cc`) is the tool to reuse if
  research does not canonicalize the Python first.
- **Reproduced exactly (dict or list order):**
  - `edges` / `back` key order and arc-list order;
  - chain_endpoints and dc_node ("first in key order");
  - SDF celltype order (rule B's `rams`);
  - shortest_to's (t, name) heap.
- **Name order in place of set order:**
  - check / check_bundled iterate starts by name. The margin does not depend on the order. On a tie, the binding
    (pin, start) in the text is the first by name.
  - Rule I's t_data: max over (value, pin name), as the Python's tuple max.
  - Rule H: "outside" wins equal times (the tuple min).
- **Order notes** (stderr, counted per audit):
  - a `.uor` parent with more than one line under it (S10.14 1(a));
  - one controller driving two `.uack` heads (1(b));
  - a delay-line element with two output pins in rule F (item 4).

  In each case rulec takes the first, or last, by name.
- **Rule C row order** follows `chains` (set) order in the Python (1(c)). Rows are keyed, so the order changes no
  compare.
- **Result: 0 order notes and 0 `S` rows over all 116 audits.** No row differs because of order.

## 8. Results

PREDICT.txt was written after one round had already been seen, and it says so. It assumed 70 rounds; the real
count is 57, because the `r*` glob also matched `race_lines.txt`.

**Corpus.** `scratch/rulec/corpus.sh` runs every kept countloop round under `runs/cyc4/fx/*/sizer/bq_countloop_*/r*`
and `runs/cyc/fx/*/sizer/bq_countloop_*/r*`, at bands 0.20 and 0.31. Each run is compared with the round's kept
`ca/rule_<b>/tighten.log` plus report.txt's F rows, parsed as parse_logs does. The outputs are in
`runs/rulec/corpus_full/` and `runs/rulec/corpus_pyround/`.

| build | audits | SAME | max \|d\| | rows > 0.5 ps | rows > 1 ps | d range | knob diffs | only_ref / only_cpp | order notes | S / G rows |
|---|---|---|---|---|---|---|---|---|---|---|
| full precision (default) | 114 | 114 | 0.99 | 27–46 per audit (4 085 of 37 460) | 0 | [−0.99, −0.01] | 0 | 0 / 0 | 0 | 0 |
| `--py-round` | 114 | 114 | 0 | 0 | 0 | 0 | 0 | 0 / 0 | 0 | 0 |

- Routes:
  - cyc4: sel2_s1 (r1-r4), sel_s1 (r1-r4), sel_s5 (r1-r5);
  - cyc: base_ip, base_s2 and base_s5 (r1-r5); base_s3 and base_s4 (r1-r4); cw8_ip, cw8_s2, cw8_s3 and cw8_s5
    (r1-r4); cw8_s4 (r1-r5).

  The per-audit lines are in `summary.txt`.
- Rows per audit: A 30, D 45, F 29–35, H 150, I 72, so 326–332 ok rows. rulec adds 92 gap and 270 vacuous rows
  (§5).
- Earlier builds (integer ps; before the speed-ups) gave the same 114/114 with max |d| 0:
  `runs/rulec/corpus1/`, `corpus2/` and `corpus3/`.

**RAM route** (rules B and C; the countloop corpus has no RAM).

- **Input.** test_memory_10's routed.json and nextpnr SDF, copied read-only from the M1 helper's `runs/rc/`.
- **Pipeline.** `scratch/rulec/memroute.sh` runs xray_delay.py and corner_sdf.py (size_step.sh's arguments, m36),
  then the fresh Python reference (ref_run.py), then rulec.
- **Result at both bands: SAME, 93/93 rows**: A 10, B 2, C 2, D 11, F 10, H 40, I 18.
  - Full precision: max |d| 0.96 at 0.20 and 0.93 at 0.31, all in (−1, 0].
  - `--py-round`: max |d| 0.
  - Rows: B umem0.uram 825, B umem1.uram 810, C umem0.uco −127 (the Python's VIOLATION too), C umem1.uco 129.
  - New rows: Chold 3987 and 4499.
  - Gap rows: two H rows for the ucap capture latches.
  - Emulated band: 0 differing arcs, identical rows.

**Fresh Python re-runs** (ref_run.py, PYTHONHASHSEED=1, BD_RAM_GUARD_PS=400, the worker's patches) on cyc4 sel_s1
r1 at 0.31, cyc cw8_s3 r2 at 0.20 and cyc4 sel_s5 r4 at 0.20:

- each fresh log is byte-identical to the kept tighten.log;
- rulec's rows, including every F row from f_rows, are SAME.

**Negative controls** (cyc4 sel_s1 r1 at 0.31, full precision, `runs/rulec/neg2/`):

| control | result |
|---|---|
| a. `--guard-shift 100` | DIFFERS: 332 rows > 1 ps, d in [−100.99, −100] |
| a2. `--guard-shift 1` | DIFFERS: 70 rows > 1 ps, d in [−1.99, −1]. With `--py-round`: SAME, d = −1 exactly, the 1 ps tolerance by design |
| b. `--set-arc` on the enable arc `…ulink_n101__1.many.stage[0].u.ctl.u.u/O6 → …lat.pair[0].u$LUT6/A1`, 480 → 630 | DIFFERS: H stage[0] 2293 → 2151, H stage[1] 1511 → 1661 |
| c. `--drop-arc uaddi10.udly.chain.g[0].u/O6 → g[1].u/A6` | DIFFERS: A uaddi10 −452 → −807; I ulink_n92 stage[0] 1230 → 874.62 |
| d. two rows deleted from rulec's tsv | DIFFERS (only_ref 2) |
| e. the Python run without the routed netlist (a broken link on the first RAM attempt) | DIFFERS (only_cpp 11, max 2904) |
| f. an edit naming a pin that does not exist | rulec exits 1 ("no such arc"); before this fix it silently edited nothing |

**Graph census** (r1 at 0.31), equal to ALGO.md 2.3: 66 266 pins (all live), 87 474 arcs, 7 792 false arcs cut,
3 717 stops, 292 chains, 42 489 IOPATH, 52 777 INTERCONNECT, 163 folded.

## 9. Timings

C++: one process per band, cold, nice 10, on the shared desktop (load 4–9).

| part | min | median | max |
|---|---|---|---|
| routed JSON parse | 0.27 s | 0.28 s | 0.40 s |
| SDF + graph | 0.19 s | 0.21 s | 0.32 s |
| rules | 0.24 s | 0.26 s | 0.37 s |
| total CPU | 0.71 s | 0.76 s | 1.04 s |

- These are the integer build's numbers, from corpus2 (load 4–7). corpus_full ran at load 9–10, with a median of
  1.23 s.
- Run back to back on one round at load 10, the integer build and the double build take the same time: about
  1.2 s each (0.41 / 0.34–0.40 / 0.45–0.49 s per part). So the doubles cost nothing measurable; the load does.
- Peak RSS is 165 MB. One audit computes 12 113 tables with 575 400 entries. On test_memory_10 the rules take
  0.045 s.
- Python: tighten.main plus the worker's patches (ref_run.py) took 33.1, 38.7 and 37.2 s CPU on the three countloop
  re-runs (maxrss about 230 MB), and 8.5 s on test_memory_10.

| | ratio |
|---|---|
| end to end (files → rows) | about 45x |
| rules alone | about 130x |

**Profile** (gprof). Rule H's earliest_disturbance loop is half of the rules time. Three changes took the rules from
0.50 to 0.26 s with identical rows:

- per-instance latch flags in place of a regex per pin;
- a direct start → table index;
- epoch marks in place of per-call O(V) vectors.

The JSON parse is now the largest part. In M5, nextpnr's own netlist replaces it.

## 10. Reproduce

```
cd ~/dev2/proj/afpga-npnr
make -C runs/rulec/npnr/xilinx/rulec                       # or the g++ line in its Makefile
bash scratch/rulec/corpus.sh BIN runs/rulec/corpusN [--py-round]     # summary.txt: one SAME/DIFFERS line per audit
python3 scratch/rulec/compare.py SRC REF ROWS.tsv           # REF: a kept ca/rule_<b> dir, or a ref_run.py JSON
python3 scratch/rulec/ref_run.py SRC RULE_DIR OUT.json      # the Python reference, timed (PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400)
bash scratch/rulec/memroute.sh runs/rc/test_memory_10 runs/rulec/mem10   # the RAM route
```

`SRC` is a checkout of claude/research at 664229dd5e or e1a3615e58; the rule files are identical. corpus.sh and
memroute.sh read it from `$RULEC_SRC` (default `runs/rulec/src`). The reference worktree was removed at the end of
M2. To recreate it: `git -C repo worktree add --detach runs/rulec/src 664229dd5e`.

**rulec_cmp.py** (research's OUTCOME tier) needs sizing outputs: sizes.vh, negative_sized.tsv and lines.tsv. M2
produces rows only, so the row compare above is the M2 check. rulec_cmp applies from M3, when the port produces
proposals.

## 11. Left for M3 and later

- **Rules.**
  - E, J (A0's rise and a station's stale acknowledge as rows; J gating per S60.2(c)), A', A'm, A'j, L, K.
  - The prices: median_hop, measure_delay_element, chain_link_costs and line_links. line_links needs CPython's float
    floor division (`7.0 // 0.1 == 69.0`; S10.13 gives the algorithm), or full precision plus a trace.
  - The sizing texts and knobs' link counts.
- **Sensitivity.**
  - Each row records its read set: the tables' (kind, start, region, side) plus the arcs relaxed.
  - The inverse index pin/arc → tables → rows re-evaluates only the rows an arc change touches.
  - The backward form of check: one reverse pass per early pin, in place of a forward walk per start.
- **Sign-off.**
  - Wire the OPEN legs' sides (F's early_fall, H's earliest_disturbance, E's level walks, J) once the Python
    decides.
  - The per-corner pairing at both corners.
  - Retire m36 and the 0.20 chain pin as configurations.
  - xray_delay rows for the 232 harness arcs.
- **Status triage** (S60.2(e)). A waiver status or "covered by" for the accepted gaps, so a clean route can read
  CLEAN.
- **Set order** for the M3 sets (greedy line order, the `stops` seeding of the level walks). Either CPython 3.12
  emulation (reuse `xray_rc_core.cc`), or research canonicalizes the Python first.
- **Performance.** Parallel walks (independent tables; the cache needs shards). A streaming JSON read of only the
  cells and attributes used.
- **Kernel scope** (S60.1). The union of the kernel constraints' walk cones, from topology alone.
- **M5.** Feed the Graph from nextpnr's Context, with no files.
