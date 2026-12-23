# rulec M3: rules E, J, A', A'm, A'j, the level walks and the prices in C++

M3 of the C++ port of the delay-line sizing rule ("rulec"). M2 ported tighten's base audit (rules A, H, I, F, B, C,
D). M3 adds the rest of corner_audit's base audit: skew.py's level walks and rule E, arb_fork's rule J, corner_audit's
A' / A'm / A'j with its relabelling, and the price functions the sizing reads. Sensitivity, pad / greedy / verify /
trim and the outputs (sizes.vh, negative_sized.tsv, report.txt) are M4.

- **Code.** nextpnr worktree `runs/rulec/npnr`, branch `npnr-rulec` (local, not pushed), directory
  `xilinx/rulec/`; M3 is commits fba81ec7 and 4705d37d on top of M2's 43f3161c. The patch against `npnr-a21`
  (M2 + M3) is `repo/npnr/patches/rulec/rulec-m3.patch`, sha256 c814f211924ed2521f8ef0a44cc5ae9b9b86216e58ed6304bbdcf9c2c520bad8 (17 files,
  6914 lines added, none removed).
- **Reference.** research `664229dd5e` (`cells/verify/skew.py`, `arb_fork.py`, `tighten.py`, `_walkc.c`,
  `research/tools/corner_audit.py`), spec `research/data/speed/rulec/spec/` (parts 10, 30, 40, 41, 60).
- **Data.** The 57 kept countloop rounds at both bands (114 band audits), as in M2, plus three routes run end to end
  here: test_memory_10 (RAM), horner_u8 and iterative_sqrt_u8 (section 5).
- **Configuration.** The flow's (size_step.sh + the corpus's environment): BD_SKEW_MUXN=1, BD_SKEW_STEER_SELF=1,
  BD_SKEW_AND_JOIN=1, BD_SKEW_E_JOIN off, CA_JOINAWARE=1, CA_BENCHCAP=1 (19000 ps, OWNJOIN on), PYTHONHASHSEED=1,
  guards 0.90 / 1.10, req_guard max(0.03 t, 50), BD_PEERS_CELL on, K = 6. CA_FAST's plain semantics (the memo
  changes no result).

## 1. Result

| check | result |
|---|---|
| Corpus, full precision (default) | **114 / 114 SAME**: 471-465 rows per audit, same keys, same knobs, same rule letters; E 93/93, J 10/10, A' 10/10, A'm 16/16, A'j 10/10 per audit; margins within 1 ps (J: within 1.2 ps, section 4) |
| Corpus, `--py-round` | **114 / 114 SAME, every margin equal** (max \|d\| 0) |
| Prices | element cost 114/114, link-cost range and chain count 114/114, rule A's `want` 3420/3420 with `--py-round` (full precision: 5 rows off by one link, each within 1 ps of a boundary) |
| M2 regression | `--no-m3` rows of the final binary byte-identical to the M2 binary's on 114/114 (`scratch/rulec3/m2reg.sh`) |
| S order | the C++ CPython 3.12 set emulation gives `list(tighten.storage_nodes(edges))` exactly (3717 stops, sel2_s1 r1) |
| Tie order | canonical S moves 0 rows on 114 audits and 3 more routes (TSVs byte-identical, 174 M ties on horner x8): canonical is the default, CPython emulation a switch; section 3 |
| Extra routes | test_memory_10 (both bands), horner x8 and iterative_sqrt x8 (0.20): SAME, full and `--py-round`, against corner_audit.worker's own constraint dict; section 5 |
| Negative controls | an arc moved under an E, a J and an A'j row: each flagged DIFFERS by the amount its arithmetic gives, nothing else but the rules that read the same arc; section 6 |
| Time per band | countloop: C++ 2.9-3.1 s wall for every rule, the Python worker 105-117 s (about 33x in CPU); section 7 |

PREDICT.txt (written before any test) said 114/114 on every rule and 0 tie-order moves; both held. It did not
predict rule J's 1-1.2 ps band (section 4), which compare3.py now states as J's tolerance.

## 2. What was added (map to the spec and the Python)

Files in `xilinx/rulec/` (M2's files are unchanged except as listed):

| file | what | spec | Python |
|---|---|---|---|
| `rulec_level.{h,cc}` | the level walks: one FIFO label-correcting relaxation per storage-crossing level, step for step (frontier lists with duplicates, value-keyed `done`, the label read at expansion, strict improvement, seeded pins never relaxed, stops and `term` pins recorded not expanded, feed arcs skipped); crossing seeds in S's order (AND nodes: the latest reached input, first max in binc order; others the best non-feed input, first wins); walk_floor's `floor` and `req_only`; the cap (`len(walked_edges)+1` passes) -> CombinationalCycle; three graphs (every arc; early_edges; req_edges = early less every bd_steer select pin's out-arcs, the key dropped); an LRU cache bounded by entries; back_reach | 30 §1-§3, 41 Aj.2 | skew.py:407-589, 719-801; corner_audit.py:598-672; _walkc.c |
| `rulec_pyset.cc` | CPython 3.12 `str` hash (SipHash-1-3, key from PYTHONHASHSEED's LCG) and set table (linear probes, perturbation, resize, dummies) -> S's iteration order, and set intersection / difference order for rule J's A0 | 10.14 | Objects/setobject.c, Python/pyhash.c |
| `rulec_skew.cc` | rule E: checks from select_consumers (per cell, sorted) then muxn_decode_sites (decode LUTs read off INIT / X_ORIG_PORT); the lap cut; steer-self producers and self_request_floor; launches cand[:4] + the added C nodes; level_at, divergence (longest common prefix of the two pred chains), worst launch on the untruncated g (strict <); MUXN dedupe on (int(g), raw); req_knob; gap rows for orphans, undecoded muxes and an aborted walk | 30 §4 | skew.py:821-1604; tighten.py:1693-1885 |
| `rulec_arb.cc` | rule J: the routed JSON's top module raw, the corner SDF re-read (INTERCONNECT search first, INSTANCE lazy, IOPATH under a truthy instance, last line wins), arbiters, A0 by fanout in CPython set order, shared part off the ROUTING pips, NOT RESOLVED as gap rows, "arb_fork raised" as a gap; `--target` gates a kernel J row below 0 (status "gate", fix "unfixable") | 30 §5, 60.2(c) | arb_fork.py:53-187; corner_audit.py:357-368 |
| `rulec_aprime.cc` | A' and A'm (peers less the request join, upstream links incl. 1-bit links, the common-source gate, foreign sources, the lap term, launches at each link's C nodes); A'j (data cone with select / latch / clocked captures and own-join inputs, the join credit with its path tests, own and credited capture walks, the two guards); the relabelling (tighten A -> a under A'; A' -> a under a sized A'j) | 40 A.2, 41 | corner_audit.py:371-386, 400-545, 675-925 |
| `rulec_price.cc` | measure_delay_element (the SDF text: chain-link wires and LUT arcs, medians, int()), median_hop, chain_link_costs (early_edges), line_links with CPython's float floor division (`7.0 // 0.1 == 69.0`); rule A's row text carries `want N (per, how)` | 10.13 | tighten.py:266-292, 1439-1568, 2047-2062 |
| `rulec_ctx.h` | M2's `Ctx` moved out of rulec_rules.cc so the rule files share it | | |
| `rulec_cli.cc` | `--no-m3`, `--set-order canonical\|cpython` (canonical by default), `--hash-seed N`, `--guard-lo/--guard-hi`, `--target`, `--walk-cache N`, `--dump-stops`; stats lines `levels`, `m3time`, `m3` | | |

Row keys are parse_logs' (`E <req pin>`, `J <arbiter> c<k>`, `A' <parent>`, `A'm <parent>`, `A'j <parent>`); rule letters
are corner_audit's after relabelling (`a`, `A`, `j`). Margins are kept whole by default (no `int()`); `--py-round`
applies the Python's truncations (E's int(g), J's int(c) and int(margin), req_guard's int(0.03 t), A' / A'j int(m)).
A knob is printed for an E row whose g < 1 (the Python's `int(g) <= 0`).

## 3. Tie order: decided with data

Arrivals are order-free; predecessors are not. A tie between two predecessors with equal arrivals is broken by FIFO
order, and the FIFO order starts from the crossing seeds, which follow S's iteration order (spec 30 §7 hazard 1).
Predecessor chains are read by rule E's divergence point (tc), its knob (req_knob), the steer-self floor, and A'j's
path tests (capture event on the request's path, credit paths).

The experiment: the whole corpus with S in canonical (pin name) order (`--set-order canonical`) against CPython
order. Ties do occur (sel2_s1 r1 at 0.20: 3202 relaxation ties and 119 seed ties over 480 walks with CPython order;
3256 / 119 with canonical; over the corpus, 339 394 relaxation ties and 24 900 seed ties in 54 720 level walks), but none sits on a chain any rule reads:

`tieorder.py runs/rulec3/full runs/rulec3/canon` (`runs/rulec3/tieorder.txt`) (rows per family over the 114 audits: total / margin moved > 0 /
> 1 ps / text moved / in one run only):

```
  A      3420     0     0     0     0
  A'     1140     0     0     0     0
  A'j    1140     0     0     0     0
  A'm    1824     0     0     0     0
  D      5130     0     0     0     0
  E     10602     0     0     0     0
  F      3602     0     0     0     0
  H     17100     0     0     0     0
  I      8208     0     0     0     0
  J      1140     0     0     0     0
```

The canonical run's TSVs are byte-identical to the CPython run's on 114/114 (knob column included), and compare3.py
calls all 114 SAME against the reference.

So no E or A'j row moves under canonical order (0 > 1 ps, 0 > 0, texts and knobs identical). The same holds on the
three routes of section 5, byte for byte: test_memory_10 at both bands, iterative_sqrt x8, and horner x8, whose walks
hold 174 M relaxation ties. Research measured the other side (FOR-NPNR, 0d5d53cb3f): PYTHONHASHSEED 2 against 1
moves no proposal, negative or margin on usqrt r1 and fibcall r1.

**Decision: canonical order (S by pin name) is the default** (`Options::set_order = CANONICAL`): deterministic, no
dependence on Python's string hash, and SAME on every audit measured. The hazard size measured is 0 rows of 10 602 E
and 1 140 A'j rows on the corpus (and 0 of 342 E, 32 A'j rows on the three routes). The CPython emulation stays as
`--set-order cpython` (exact: it reproduces `list(storage_nodes(edges))` for all 3717 stops of sel2_s1 r1) for
reproducing a reference where a tie ever does land on a read chain; the corpus was run both ways (runs/rulec3/full is
CPython order, runs/rulec3/canon and runs/rulec3/final canonical). Rule J's A0 choice depends on set order only on a
fanout tie; no route has one ("0 fanout tie(s)"), and rulec emulates CPython's intersection order there either way.

## 4. Corpus results per round

Full precision, canonical S (`runs/rulec3/final/summary.txt`, the committed binary) and CPython S
(`runs/rulec3/full/summary.txt`): every one of the 114 lines SAME, in both. Per band audit 465-471 rows compared
(465 x10, 466 x38, 467 x28, 468 x6, 469 x2, 470 x4, 471 x26); on every audit E 93/93, J 10/10, A' 10/10, A'm 16/16,
A'j 10/10 (the rest are M2's rules); besides them rulec prints 262 A, 1 B, 1 C, 6 H vacuous and 7 H, 85 I gap rows as
in M2 (rows the Python only prints as prose). One line per round and band, with its key counts and times, is in the
summary files; the per-audit detail is in `*.cmp`.

- Rule J: 32 rows over the corpus lie between 1 and 1.06 ps above the reference. The Python truncates twice: the
  shared part `c = int(min(...))`, then `int(margin)`; the margin's derivative in c is GUARD_HI - GUARD_LO = 0.2, so
  the full-precision margin may sit up to 1 + 0.2 x frac(c) < 1.2 ps above. compare3.py allows 1.2 ps for J, 1 ps for the rest.
  With `--py-round` all of them are equal.
- Prices: the element cost equals skew.log's on 114/114 (one value per band, 278-295 ps); the link-cost range and
  chain count equal tighten.log's "link cost" line on 114/114. Rule A's `want`: 30/30 rows on every audit with
  `--py-round`; at full precision 5 audits have one row off by one link (uaddi12 10 vs 11, ushli0 10 vs 11): their
  margin is within 1 ps of a link boundary, and only the truncated margin lands on the reference's side.

`--py-round` (`runs/rulec3/pyround/summary.txt`): 114/114 SAME with every margin equal and `want` 30/30.

Gate kinds the corpus exercises (rule E): bd_mux (umux*), bd_steer (ucond_br*, 58 select pins), bdc_muxn (one
3-input mux, 3 decode LUTs, 6 pairs); steer-self applies at 58 gates and binds at none (no on-disk route binds it);
no orphan gate, no undecoded mux, no aborted walk. Rule J: 5 arbiters (bd_arbiter in ucontrol_merge*), no fanout tie.

## 5. Routes outside the corpus

`extra3.sh`: routed.json + nextpnr's SDF -> xray_delay.py and corner_sdf.py (size_step.sh's arguments, m36) -> the
reference is **corner_audit.worker itself** (`ref3_run.py`, the flow's environment, CA_FAST off), so every row is
compared with the worker's own constraint dict (rule letters after relabelling, knobs as parse_logs and A' / A'j set
them), not with a parse of its logs. horner and iterative_sqrt were run at band 0.20 only: their Python references
take 26 and 9 minutes per band.

| route | band | rows | full precision | `--py-round` | canonical S | Python worker | C++ (process) |
|---|---|---|---|---|---|---|---|
| test_memory_10 (RAM; rules B, C) | 0.20 | 133 | SAME (max \|d\| 1) | SAME (0) | identical | 34.2 s wall, 21.4 s CPU | 1.11 s wall |
| test_memory_10 | 0.31 | 133 | SAME (0.93) | SAME (0) | identical | 32.0 s, 22.1 s | 1.29 s (0.9 s CPU, 152 MB) |
| horner x8 (u8, seed 2, the shipped route) | 0.20 | 495 | SAME (1) | SAME (0) | identical | 1579 s wall, 1435 s CPU, 1.15 GB | 12.1 s wall, 9.4 s CPU, 0.8 GB |
| iterative_sqrt x8 | 0.20 | 558 | SAME (1.05, one J row) | SAME (0) | identical | 522 s, 494 s, 2.0 GB | 11.3 s, 11.2 s, 1.3 GB |

What they add over countloop:
- test_memory_10: rules B and C (RAM), 4 arbiters, 22 select gates (bd_mux, bd_steer), A'j with a "j" row (a
  cell that keeps its A' row).
- horner x8: 174 M relaxation ties in its 531 level walks (178 M with canonical S; countloop: ~3 000 per audit), the tie-heaviest route
  here; same gate kinds as countloop (93 gates incl. one 3-input bdc_muxn).
- iterative_sqrt x8: 156 select gates, 17 arbiters (34 J rows), one 17-input bdc_muxn (umux3) whose sel[0] LUT is
  not one minterm with a single positive literal -- skew's "not checked" note, an E gap row in rulec (no row in the
  Python's dict) -- and the walk cache
  at its 12 M-entry budget (221 walks evicted and recomputed, rows unchanged).
- Gate kinds seen over the four routes: bd_mux, bd_steer, bdc_muxn (decoded on countloop and horner, undecoded on
  iterative_sqrt). Not seen anywhere on disk: a
  binding steer-self floor ("0 latch launch(es) bounded" everywhere), an aborted walk (CombinationalCycle), a J
  fanout tie, a J client NOT RESOLVED. Those paths are implemented from the spec and the code, not tested on data.

## 6. Negative controls

`negctl3.sh` on countloop sel2_s1 r1, band 0.20 (`runs/rulec3/neg/`). Each control moves one arc (rulec's
`--set-arc`, which reaches rule J's SDF reads too) and compares with the untouched reference; compare3.py must say
DIFFERS on exactly the rows the arc feeds, by the amount the rule's arithmetic gives.

| control | arc | expected | compare3.py |
|---|---|---|---|
| none | - | SAME | SAME, 471 rows |
| E | the request's last hop into `umux12.uj0/A5` (rdly g[2] -> A5), 320 -> 820 ps | E umux12.uj0/A5: request +500, guarded +0.9 x 500 = +450 (-480.8 -> -30.8) | DIFFERS: E umux12.uj0/A5 +449.2 vs the reference's int (-480 -> -30.8); also D umux12 +183 (rule D reads the same request pin); E 92/93 |
| J | ucontrol_merge2.uarb1 client 1's A0 into `ua1.u/A3`, 306 -> 606 ps | A0 late +300: guarded -1.1 x 300 = -330, plus 0.2 x the shared part's growth (153 -> 197 ps: +8.8) | DIFFERS: J ucontrol_merge2.uarb1 c1 -320.3 (706 -> 385.7); J 9/10, nothing else |
| A'j | ucmpi4's data into its worst capture, `uz_n172 -> ulink_n127_folink.lat.odd.u/A4`, 300 -> 800 ps | data +500 and guard +0.03 x 500 = 15: margin -515 | DIFFERS: A'j ucmpi4 -515.92 (-405 -> -920.92); also H ulink_n127_folink +500 (the same arc is that link's data); A'j 9/10 |
| guards | `--guard-hi 1.15` | every E and J row moves | DIFFERS: all 93 E and 10 J rows (E by up to -222 ps), 7 E rows newly violated get a knob |

## 7. Time per band

Per band audit, from cold (a new process; the SDF in the page cache), one core, `nice -n 10`, on a desktop whose load
was 8-10 throughout. Countloop sel2_s1 r1 (`runs/rulec3/timing/`):

| | band 0.20 | band 0.31 |
|---|---|---|
| Python: corner_audit.worker (tighten + skew + arb_fork + parse_logs + A' / A'm + A'j), CA_FAST off | 104.8 s wall, 94.9 s CPU | 117.1 s wall, 94.3 s CPU |
| -- tighten.main / skew.main / arb_fork.main / rule_a_from_link / rule_a_joined (CPU / wall s) | 50.8/55.6, 6.5/8.8, 0.8/0.9, 29.6/32.3, 7.1/7.2 | 50.6/67.7, 6.6/8.2, 0.8/0.8, 29.4/32.5, 7.0/8.0 |
| C++ rulec_cli, every rule (process) | 2.90 s wall, 2.87 s CPU, 323 MB | 3.05 s wall, 2.99 s CPU, 324 MB |
| -- JSON / SDF + graph / rules | 0.38 / 0.43 / 1.95 s | 0.38 / 0.43 / 2.08 s |
| -- of the rules: E / J / A' + A'm / A'j | 0.77 / 0.13 / 0.32 / 0.17 s | 0.78 / 0.14 / 0.35 / 0.20 s |

About 33x in CPU on countloop (the Python process peaks at 460 MB). Over the 114 corpus audits the C++ medians are
JSON 0.36 s, graph 0.38 s, rules 1.80 s CPU (2.55 s CPU in all). Rule E's 0.8 s is mostly its 480 level walks
(6.1 M entries, 1.1 s of walking shared with A' / A'j; 566 cache hits, nothing evicted at the default budget of 12 M
entries). test_memory_10: Python worker 32-34 s wall (22 s CPU), C++ 1.0-1.3 s wall (0.9 s CPU).

## 8. L and K

Rules L (spec 20 §20.6) and K (§20.7) are bd_link_dc rules. No countloop round has a bd_link_dc (no `.ctl.ub` /
`.ctl.ult` instance in any kept routed.json), and M2's corpus produced no L / K row; test_memory_10, horner x8 and iterative_sqrt x8 have none either (nor did the other local
routes I sampled), so L and K are not tested by M3. M2's code paths for them (dc_node, latch_enables through ult) are unchanged; A' / A'j read `.ctl.ub/O6` launches when present.

## 9. TARGET (spec 60)

- 60.2(c), rule J gates: precise; implemented behind `--target` (a kernel J row below 0 becomes status "gate",
  fix "unfixable: no delay line sizes rule J (SPEC 60.2c)", and the verdict line says "NOT CLEAN (..., --target
  gates)"). Off by default (TODAY's rule). No corpus J row is below 0, so it changes no row there; forced with
  `--guard-hi 2.5` on sel2_s1 r1, 4 of the 10 J rows go below 0 and all 4 become gate rows, the other 6 stay ok.
- 60.2(b), an audit that did not run: rule E's abort (CombinationalCycle) and arb_fork raising are gap rows (no E /
  J rows then), so they make the round NOT CLEAN. The row format is OPEN in the spec.
- 60.2(e), arb_fork's A0 rise and a station's stale acknowledge: the spec says "OPEN until the Python triage lands";
  not implemented. The gap list stays as today (M4's report).

## 10. Left for M4

- Sensitivity with read sets: each walk's read set (pins whose arcs it relaxed, per level) so a line scale re-runs
  only the walks and rows it touches (ca_fast's walk resume and per-gate memo; spec 30 §6, 50).
- pad / greedy / verify / trim (spec 50): the price functions are here (`line_links`, `link_ps`, `t_elem`, `hop`);
  rules H, B, C, I still need their legacy price inputs (t_exit, chain_ps, best) wired to `line_links`, as rule A has
  now.
- Outputs: sizes.vh, negative_sized.tsv (with 60.2's gap rows), report.txt.
- Corner sign-off (60.3): the level walks take the weight set of their side (EARLY / LATE) already; E's and J's sides
  are OPEN in the spec.

## 11. Reproduce

```
cd ~/dev2/proj/afpga-npnr
git -C repo worktree add --detach runs/rulec3/src 664229dd5e      # the reference checkout (removed at the end)
make -C runs/rulec/npnr/xilinx/rulec -j2
. ~/.venvs/afpga/bin/activate
B=$PWD/runs/rulec/npnr/xilinx/rulec/rulec_cli
scratch/rulec3/corpus3.sh $B runs/rulec3/final                    # 114 audits, compare3.py each (canonical S)
scratch/rulec3/corpus3.sh $B runs/rulec3/pyround --py-round
scratch/rulec3/corpus3.sh $B runs/rulec3/full --set-order cpython   # the reference's S order, emulated
python3 scratch/rulec3/tieorder.py runs/rulec3/full runs/rulec3/final
scratch/rulec3/extra3.sh runs/rc/test_memory_10 runs/rulec3/mem10 $B
scratch/rulec3/negctl3.sh $B runs/rulec3/neg
```

Scripts, in `scratch/rulec3/`: corpus3.sh, recompare3.sh, compare3.py, ref3_run.py (corner_audit.worker itself in the
flow's environment), extra3.sh, negctl3.sh, tieorder.py, m2reg.sh. Bulk output is in `runs/rulec3/` (not backed up; it can be
deleted once M3 is accepted). The reference checkout `runs/rulec3/src` was removed at the end (`git worktree remove
--force`); re-add it as above to re-run.
