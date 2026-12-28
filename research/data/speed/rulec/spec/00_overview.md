# SPEC: the in-place sizing round as math (for the C++ port inside nextpnr) -- overview

Owner 2026-12-22 22:20 UTC (research/PROGRAM.md): the whole sizing round moves into nextpnr (npnr writes the C++);
research owns this spec and the frozen corpus (one NAME.tar.xz a round: inputs, knobs, corner_audit's outputs) with its
compare tool rulec_cmp.py. Reference code: HEAD e1a3615e58 (the rule's files are byte-identical at bae54b94a8).
Conventions (citations, notation, rounding words, ORDER HAZARD): CONVENTIONS.md.
Parts 05-50 specify TODAY's rule (what the corpus holds); 60_after_fixes.md is the TARGET after PROGRAM 23:16 items 4
and 5, and "> TARGET (60.x)" lines in 05-50 point to it where they differ.

## The bar this spec serves (owner 22:23 and 22:25 UTC) and how to read the spec's rounding notes
- Compute at full precision; do NOT copy Python's rounding. The spec names every place the Python rounds (per-arc
  w' = int(round(w * f)), int() truncations, %d of a double, guard int(0.03 t)) so a differing proposal can be TRACED:
  to a port bug (fix it) or to the Python's rounding (the C++ value stands: a fix to the old path, not a miss).
- Judge by outcomes: line sizes within one element where the requirement sits within ~1 ps of an element boundary;
  margin differences under ~1 ps are noise; where two paths disagree by real margin, take the longer line.
  rulec_cmp.py's OUTCOME tier encodes this: SAME / NEAR (one element longer where the reference's own lines.tsv says
  "bound by K (X ps left)" with X <= 1; negatives within 1 ps) / TRACE (any other one-element difference: trace it) /
  DIFF (two or more elements, a line or negative row one side lacks). Exit 0 iff SAME or NEAR. EXACT / ROWS / LOGS
  (byte comparison) are reported for information; --exact makes EXACT the criterion.
- TIE-BREAKS ARE NOT ROUNDING. Where the Python breaks a tie by a set's iteration order (find_chains' line order ->
  the greedy shrink among lines of equal D; the level walks' seeds from the set `stops` -> FIFO predecessors -> A'j's
  path test and rule E's divergence point), a port with another order can move a line by whole elements with no
  precision involved. Either the port reproduces CPython 3.12's set order for those sets (str hash = siphash13 keyed
  by PYTHONHASHSEED=1, plus the set's insertion / probing / resize history), or the Python is first changed to a
  canonical order (sorted names) and that goes through an A/B as a flow change; then the port follows the canonical
  order. MEASURED (controls.txt, run from 00:35 UTC 12-23): HEAD with PYTHONHASHSEED=2 instead of 1 (set order only),
  both bands, gives OUTCOME=SAME on usqrt_s1_x2_r1 and fibcall_r1. Sizes, negatives and every margin are identical.
  Only text moves: lines.tsv's row order among equal-D lines, and on fibcall one A'j row's printed path, a tie
  between two equal-delay paths. So a port with its own order should pass OUTCOME. This is two small rounds, not a
  proof: horner x8 (137-176 lines in D-ties) is untested.

## Parts (all written from the code at HEAD e1a3615e58, every statement with file:line; spot-checked, not audited)
| part | what |
|---|---|
| 05_round.md | size_step.sh: the nextpnr protocol, env, xray_delay's delays, size_io, corner_sdf (the corners), merge_rules, race_find / race_mc / race_kappa / race_pad, chains.tsv, status.txt |
| 10_graph.md | the timing graph: SDF parse, false arcs, the stop set S, delay lines, walk (exact pseudo-code), Timing, other traversals, prices (measure_delay_element, median_hop, chain_link_costs, line_links), guards, order hazards, cost |
| 20_tighten_rules.md | tighten.main: preamble, what parse_logs reads, rules A (calls), H, I, F, L, K, B, C, D with row formats, walk sources per rule |
| 30_skew_arb.md | skew.walk (level walks), rule E (select gates, MUXN, STEER_SELF, AND_JOIN, divergence point, margin), arb_fork rule J |
| 40_ruleA.md | rule A: check / check_bundled (tighten's A row), corner_audit's A' and A'm |
| 41_ruleAj.md | rule A'j (JOINAWARE + BENCHCAP), walk_floor, credit |
| 50_sizing.md | corner_audit's sizing: runs and scaling, chain geometry, sensitivities, pad / greedy shrink / verify / trim, every output format |
| 60_after_fixes.md | TARGET after PROGRAM 23:16 items 4 / 5: kernel-scope input, the CLEAN verdict (audits that did not run, J gating, race / gap rows, the C-element return gate, shipping), min / max corner sign-off; every delta "TODAY vs SPEC", OPEN where the Python change has not decided |

## Which sub-rules need path enumeration (owner: "say which truly need it and bound the cost")
| sub-rule | what it reads | enumeration? | per corner |
|---|---|---|---|
| A (check, check_bundled) | min over launch starts of guarded (early req - late data) at each request site | no: single-source walk values; the printed start is the first strict min (set order) | check_bundled: early and late are separable -> one multi-source pass each (a source in S is expanded only from its own seed; 40_ruleA.md A.1); check() (common source): a min over s of a same-s difference, NOT separable -> one early + one late pass per source, as today |
| A', A'm | as A, launches = upstream link controllers / C nodes | no | per launch: one early + one late pass (shared across sites fed by the same link) |
| A'j | level walks (walk_floor) + predecessor chain of the winning arrival (path_to) | no: one predecessor chain, linear | per launch: one late + one early level walk (K+1 levels) |
| H, I, F, L, K, B, C, D | walk tables from controllers / starts (20.12) | no; H: one Dijkstra over S per controller; I: controller-pair scan | Timing caches tables per (start, confine) |
| E (skew) | level walks per launch; divergence point = common prefix of two predecessor chains | no in the flow (the enumerating --e-join is off): one prefix comparison per launch | <= 7 levels per (launch, dir, cut) |
| J (arb_fork) | raw corner SDF + routed JSON | no; independent of line sizes | once per corner (a constant across sensitivity / verify runs) |
| median_hop, chain_link_costs, line_links | sorted arc weights / per-chain steps | no | O(E log E) / O(E) per run |
| sizing (sensitivities, shrink, verify) | per line: the margins with that line zeroed; verify: margins with all changed lines scaled | no; one run per measured line today | incremental: only walks whose table holds a pin of the line change (weight decreases on its arcs) |
Nothing in the flow's configuration enumerates paths. The structure (sites, launches, levels, cones) is topology
only and can be computed once per route; the weights enter through single-source (or labelled multi-source) passes.

## The round, end to end (05_round.md for the details)
nextpnr (patches/nextpnr-xilinx-async-timing.patch, xilinx/line_size.cc) routes, writes RD/{routed.json,
nextpnr.sdf}, runs size_step.sh RD r, reads RD/chains.tsv (base -> elements) and applies it (r > 2: raise only);
rounds r = 1..7, stop when nothing moves.
size_step.sh: xray_delay.py (prjxray SDF) -> size_io cur (sizes.vh from the routed lines) -> corner_audit.py at
B = 0.20 and 0.31 (in parallel; each: corner_sdf at band B -> the audits -> the sizing -> outputs) -> merge_rules (per
line the larger proposal) -> race check (rounds >= 3 or a clean rule: race_find + race_mc Monte Carlo, race_kappa,
race_pad) -> size_io chains -> chains.tsv, status.txt.

## What one corner_audit call computes (40/41/50 + 10/20/30)
1. corner SDF: every arc's delay at band B (05_round.md section 5; round-half-even of a double).
2. A RUN = the audits on that SDF with some delay lines' internal arcs scaled: tighten.main (rules A, H, I, F, L, K,
   B, C, D), skew.main (rule E), arb_fork (rule J), corner_audit's A' / A'm / A'j. Output: constraints {key: rule,
   margin (int ps, guarded), knob, text}.
3. Runs made: 1 base run; 1 per measured line (its chains zeroed: the sensitivity of every constraint to that line);
   then the proposal (pad short constraints, greedy shrink, longest line first) and 1 + more verify runs (every changed
   line scaled to its predicted delay; bump what fails; bisect back what was raised).
4. Outputs: sizes.vh (the proposal), lines.tsv, negative_sized.tsv, report.txt, verify.txt, the base run's logs.

## Where the CPU goes today (measured; CPU = user + sys incl. forks; flow env, CA_JOBS=1)
| route, band | code | CPU s | of which |
|---|---|---|---|
| horner s2 x8 r4, 0.31 | HEAD + held stack (rulefast7_v3 + 8_c + rule_dict) | 464.0 | base run (parent, serial) 100.6; 232 sensitivity runs (forks) 344.3 (sys 84.7: copy-on-write); 2 verify runs 6.3; parent rest 12.8 |
| lfsrfind s4 x8 r1 (u8b task 18), 0.31 | same | 104.2 | base 18.2; 151 sensitivity runs 71.5 (sys 17.4); 4 verify runs 11.4; rest 2.3 |
| usqrt s1 x2 r1, 0.20 / 0.31 | HEAD (corpus) | 71.7 / 79.6 | |
(more rows: the corpus's time_B.txt files; table in corpus/README.md when the corpus is complete.)
So ~75 % of the rule is the per-line sensitivity runs, ~20 % the base run, verify a few %. A sizing round runs the
rule twice (two bands); horner x8 took 929-1378 s of wall a round in the in-place sizer (2 cores).

## Algorithm first: what a port can do instead (owner: "a forward / backward arrival pass per corner, O(V+E)")
- Every constraint is a margin m = (early arrival of a request-side pin from a launch) - (late arrival of a data-side
  pin from a launch) - guard(late arrival), with launches and pins found structurally (topology only: reusable across
  lines and rounds). The arrivals come from single-source walks (tighten.walk: confined, not crossing stops) or level
  walks (skew.walk / walk_floor: one table per storage crossing, K+1 levels). No sub-rule enumerates paths except
  where a part says so (30_skew_arb.md: rule E's divergence point and path comparisons; 41: A'j follows predecessor
  chains -- linear, not enumeration).
- Per corner: the base run is a fixed set of walks (sources = launches of all sites); per line L, the sensitivity
  run differs only in L's internal arcs (zeroed) -- a weight DECREASE on a few hundred arcs -- so only walks whose
  table contains a pin of L change (ca_fast's read sets prove this exactly today), and for those an incremental
  shortest-path update for decreased weights is exact (ca_fast already does it for earliest_disturbance).
- The sizing (50_sizing.md S.4) is cheap arithmetic over {constraint x line} sensitivities; verify runs are full runs
  with many lines scaled (scale factor d_new/D, rounding round-half-even per arc).

## Global port hazards (each part lists its own)
1. SET ITERATION ORDER (a tie-break, not a precision matter: see "The bar") reaches proposals (50_sizing.md S.2): find_chains' pin set fixes the line order, which breaks
   ties in the greedy shrink (lines of equal D: 10-175 sized lines per round sit in such ties on usqrt / fibcall /
   horner), pad_target and verify's max(). The level walks seed each level from `for o in stops` (a set) -> predecessor
   tie-breaks -> path_to -> A'j's "tail in path" and credit validity (41), rule E's paths (30). CPython 3.12, str
   hash = siphash13 keyed from PYTHONHASHSEED=1. Either emulate CPython's set order for these sets in C++ (testable
   against Python on random sets) or canonicalize the reference first (sorted orders: a flow change, A/B).
2. FLOATS (for tracing differences, not to copy): d_new, slopes, credits, budgets are doubles; scale
   w' = int(round(w * f)) with f = d_new / D; corner arcs round-half-even(lo + b (hi - lo)) with real ties. A port that
   wants EXACT agreement for debugging can mimic these (no FMA: -ffp-contract=off, same operation order); the bar
   does not ask for it.
3. FORMATTING: %d of a double truncates toward 0 (lines.tsv D_new_ps, "(%d ps left)", "PAD ... (%+d ps)"); %.0f / %.2f /
   %.3f round half-even on the binary value; z (race) is compared after %.2f, kappa after %.3f (05).
4. Python's random (race_mc: MT19937 seeded 12345, gauss() pair caching) and statistics (exact mean, correctly
   rounded pstdev) (05 section 10.2).
