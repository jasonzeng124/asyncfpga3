# research/data/speed/rulec/SPEC.md -- the sizing rule as math (assembled 2026-12-23T01:18Z from spec/*.md)


<!-- ===== spec/00_overview.md ===== -->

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

<!-- ===== spec/CONVENTIONS.md ===== -->

# Conventions for research/data/speed/rulec/SPEC.md (every part uses these)

Code cited = the tree at /tmp/bot/tmp/rulepar/old (HEAD e1a3615e58; the rule's code is byte-identical at bae54b94a8).
Cite every statement as (file:line), file relative to the repo root, e.g. (cells/verify/tighten.py:992).

Configuration specified = the flow's (size_step.sh / auto_size.sh rule(), flow v30), i.e. env
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= (off) BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10
  BD_PEERS_CELL unset (=1), CA_TRIM unset in the sizer's rounds (=1 in the trim phase and the knife-edge rule: spec it
  as a second mode where the code branches on it), CA_JOBS irrelevant to results.
  argv: corner_audit.py DIR --prefix bridge_i.udut. --band B (B in {0.20, 0.31}) --inst-rx '\.chain\.g\[\d+\]\.u$:0.20'
  --guard-lo 0.90 --guard-hi 1.10 --out OUT   (other defaults from argparse: --a-frac 0.03 --a-min 50 --floor 1 --slack 0 ...)
Other knob branches: one line "not in the flow (KNOB=...)" and no further spec.
CA_FAST (research/tools/ca_fast.py) is an EXACT memo/fork layer: spec the plain (unmemoized) semantics; mention ca_fast
only where it could change a result (it must not) or where it shows what is reused.

Notation
- Pin p: a string "INSTANCE/PORT" (tighten.pin_split splits it). Instance names are hierarchical with '.'.
- Graph G = (V, E): the corner SDF's arcs; E(u) = the ORDERED list [(v, w)] of u's out-arcs, w an int (ps). List order =
  the parse order; say whenever an order or a tie-break reaches an output (first max wins, strict >, sorted(), set
  iteration order -- set/dict order is insertion order for dicts; for sets it is hash order with PYTHONHASHSEED=1, so
  name the set and flag it as an ORDER HAZARD for a port).
- S: the stop / state-node set the walks do not pass through (define where it comes from).
- Walks: say exactly: single-source, shortest or longest, through which arcs, stopping where, confined to which pins,
  relaxation order and tie-break, what table it returns (pin -> arrival, insertion order).
- Arithmetic: name every rounding: int() truncates toward 0; round() is round-half-to-even; // floors; % ; max/min of
  ints; float products. E.g. "g = max(int(0.03 * t), 50) + SLACK".
- Cost: for each computation say whether it is (a) one forward/backward arrival pass per source or corner, O(V+E) or
  O(E log V), (b) needs a per-pair or per-path enumeration (say why, and bound it: max paths, depth limits), (c) a
  topology-only computation (no weight read: reusable across lines/rounds).
- Outputs: the exact text/row each sub-rule contributes (log line formats that corner_audit.parse_logs reads, rows of
  lines.tsv / negative_sized.tsv / report.txt / verify.txt / sizes.vh).
Write plain markdown, terse, math-like. No prose history. Mark anything you are not sure of with "UNSURE:".

<!-- ===== spec/05_round.md ===== -->

# 05 One in-place sizing round: size_step.sh (everything except corner_audit / tighten / skew / arb_fork)

Scope: the round driver and every step it runs, in order, except the body of corner_audit.py (other parts). Code =
/tmp/bot/tmp/rulepar/old. "py3.12" = CPython 3.12 library semantics (this host's /usr/bin/python3 is 3.12.3).
UNSURE: the farm nodes' python3 version. It matters only for §10.2 (statistics, random).

## 0. Protocol with nextpnr (xilinx/line_size.cc, a18 = patches/nextpnr-xilinx-async-timing.patch in this tree)

- Chains: every SLICE_LUTX cell matching `^(bridge_i\.udut\..*)\.chain\.g\[([0-9]+)\]\.u$` is grouped by base into a std::map. A base whose indices are not exactly 0..n-1 is left alone (patches/nextpnr-xilinx-async-timing.patch:2819-2850).
- Rounds r = 1..7 (`rounds = 6` edit rounds + 1 evaluation). Round dir RD = `$NEXTPNR_SIZER_DIR/r<r>`. nextpnr writes
  RD/{routed.json, nextpnr.sdf} and runs `<NEXTPNR_SIZER> RD r > RD/sizer.log 2>&1` (patch:2747-2751, 3199, 3214-3219, 3241-3242).
- It reads the first line of RD/status.txt. Exit rc != 0, an empty status or "none" => round failed, loop breaks, route stays
  as it is (patch:3243-3253).
- It reads RD/chains.tsv as whitespace tokens `base m`, repeated, into std::map (a duplicate base: last wins). A base
  that is not in its chain map is ignored (patch:3171-3179, 3254-3260).
- raise_only = (r > 2). up = #{base: m > n}; down = #{base: m < n} only when !raise_only (patch:3255-3266).
- last = (r == 7) || (up == 0 && down == 0). If !last, every target is applied: under raise_only m := max(m, n), and
  each line with m != n is resized (patch:3156-3170, 3269-3272).
- **status.txt does not decide termination.** "clean" (prefix compare) only selects the CLEAN / NOT CLEAN log text
  (patch:3268, 3285-3287). The loop stops only on no-op proposals or at r = 7.
- Re-place (bench clock < --freq): r[0-9]* and race_lines.txt are moved to `attemptK/`, so the next attempt starts with
  no race_lines.txt (patch:3205-3211).

## 1. Environment (flow)

From research/tools/single_loop/build.sh:22: AUTO_RACE_Z=4.5, AUTO_RACE_KAPPA=0.13, AUTO_RACE_KEEP=1,
AUTO_GUARD_E=0.90,1.10, CA_CELL_BAND=m36, CA_BENCHCAP=1, CA_PAD_STALL_PS=10, CA_JOBS=2. AUTO_RULE_CORNERS is unset, so
it defaults to "0.20 0.31" (research/tools/inplace/size_step.sh:25,32).
GE = `--guard-lo 0.90 --guard-hi 1.10`, split by `%,*` / `#*,` (size_step.sh:24).
Per-corner env forced by size_step (size_step.sh:26-28): BD_SKEW_MUXN=1, BD_SKEW_E_JOIN= (empty), BD_SKEW_E_JOIN_DEPTH=1,
PYTHONHASHSEED=1, CA_FAST=1, BD_RAM_GUARD_PS=400, BD_SKEW_STEER_SELF=1, CA_JOINAWARE=1, BD_SKEW_AND_JOIN=1, CA_SIZERULE=1.
The other knobs are inherited, because build.sh exports them (build.sh:22) and nextpnr's system() passes them on (patch:3241-3242).
Not in the flow: CA_RAM_BAND=m50 (corner_sdf.py:135-144), CA_CHAIN_BAND_REL=D (corner_sdf.py:153-155),
AUTO_RACE_KEEP=0 (size_step.sh:47), AUTO_RACE_Z unset (size_step.sh:38).
The size_io / race steps run without PYTHONHASHSEED. None of them iterates a set into an output (§10, §11). Sets used:
race_find `seen`, race_pad `zmacs`, size_io `raise_set`, all membership-only (race_find.py:62-67; race_pad.py:79,82;
size_io.py:66-77). size_io `cur` iterates `sorted(set(...))` (size_io.py:61). So there is no ORDER HAZARD here.

## 2. Round order (size_step.sh DIR I; DIR = RD, I = r, ST = dirname(DIR) = the sizer dir)

| # | step | reads | writes | cite |
|---|---|---|---|---|
| 1 | xray_delay.py | DIR/routed.json, DIR/nextpnr.sdf | DIR/xray.sdf, DIR/arcs.tsv | size_step.sh:17-19 |
| 2 | size_io.py cur | routed.json, $SZ_START | DIR/sizes.vh (CUR) | size_step.sh:20 |
| 3 | stage | | CA=DIR/ca (rm -rf first); CA/seed1/pnr/{soak_xray.sdf->xray.sdf, soak_routed.json->routed.json, sizes.vh copy} | size_step.sh:21-23 |
| 4 | corner_audit.py x2 in parallel, c in "0.20" "0.31" | CA/seed1 | CA/rule_c/{sizes.vh, negative_sized.tsv}, DIR/ca_c.txt | size_step.sh:25-31 |
| 5 | presence check | | exit 1 if either file is missing | size_step.sh:32-34 |
| 6 | merge_rules.py | CA/rule_0.20, CA/rule_0.31 | CA/rule/{sizes.vh, negative_sized.tsv} | size_step.sh:35 |
| 7 | n = neg() | CA/rule/negative_sized.tsv | | size_step.sh:36-37 |
| 8 | race check, if (n == 0 or I >= 3) and AUTO_RACE_Z != "" | | §10 | size_step.sh:38-53 |
| 9 | size_io.py chains | routed.json, CA/rule/sizes.vh, DIR/sizes.vh, ST/race_lines.txt | DIR/chains.tsv | size_step.sh:54-55 |
| 10 | rm DIR/xray.sdf; status | | DIR/status.txt | size_step.sh:56-57 |

Failure semantics:
- xray_delay rc != 0, size_io rc != 0, a missing corner output and a merge failure all exit 1 before status.txt is
  written, so nextpnr breaks (size_step.sh:19,20,33,35,55; patch:3248).
- The race steps' exit codes are ignored (`set -uo`, no `-e`; size_step.sh:12,39,42,45).
- race_kappa failing => KP = "" (size_step.sh:42-43).
- Step 4 runs in the background with `wait`. The two corners are independent processes (size_step.sh:30-31).

## 3. Input: xray_delay.py (what the rule consumes)

> TARGET (60.1, 60.3): kernel scope only; four prjxray values per arc (FAST_MAX is not written today).

Delay source per arc = a 4-tuple in ns, COLS = (FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX) (cells/gls/fid/xray_delay.py:41-45,125):
- INTERCONNECT (one per routed sink pin, src pin -> dst pin, taken from nextpnr's SDF as the template;
  xray_delay.py:1086-1134). The value is the Elmore RC tree of the route rebuilt from prjxray-db:
  sum of path elements' intrinsic 4-tuples + site-pip `extra` 4-tuple, and then the scalar rc (ns) added to every column
  (xray_delay.py:17-35,895-913,1124-1125).
  Unresolvable arcs keep nextpnr's number in all 4 columns: nocell, nosink, noarrive, const, noroute, $PACKER_ nets
  (xray_delay.py:1097-1121). v4 = (npr/1000,)*4, where npr = the template's FIRST field (xray_delay.py:1091,1117).
- IOPATH (every template IOPATH matching `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)\s*\((\d+):(\d+):(\d+)\)\)`
  of an instance in routed.json): prjxray-db timings/<tiletype>.sdf cell arc by (cell type, site type/bel, pins), else
  nextpnr's number in all 4 (flag kept) (xray_delay.py:974,1144-1164,422-465).
- SETUPHOLD: the template's lines unchanged, with nextpnr's numbers (xray_delay.py:93-96,1165-1166). Exception:
  RAMB18E1 cells with no template arcs get inserted IOPATH CLKARDCLK->DO* and SETUPHOLD (su:su:su) (hd:hd:hd)
  (xray_delay.py:1049-1084,1139-1142).
- Rounding, each column independently: ps(x) = int(round(x * 1000.0)), round = half-even on the float product
  (xray_delay.py:982-983,1128,1132,1159,1162).
- **xray.sdf triple = (ps(FAST_MIN) : ps(SLOW_MIN) : ps(SLOW_MAX)), rise and fall equal** (xray_delay.py:46-56,1128-1130,1159-1160).
- **arcs.tsv** (tab-separated; header xray_delay.py:1170): kind src dst nextpnr_ps fast_min_ps fast_max_ps slow_min_ps
  slow_max_ps rc_ps n_bufpip flag net inpin_smax_ps site_extra_smax_ps n_passtr n_sitepip nextpnr_emulated_ps. kind is
  IC / IO / SH. Row order = template line order (xray_delay.py:1132-1133,1162-1163,1171-1172). src/dst are "INST/PORT"
  with SDF backslashes removed (xray_delay.py:978-979,1090,1137,1162).
- Fields consumed:
  - corner SDF (§6): triple field 1 = lo = FAST_MIN_ps and field 3 = hi = SLOW_MAX_ps; SETUPHOLD field 1.
  - race_mc: fast_min_ps, slow_max_ps (race_mc.py:118).
  - race_kappa: S side fast_max_ps / slow_max_ps, F side fast_min_ps / slow_min_ps (race_kappa.py:107). Element
    estimate: fast_min_ps, slow_min_ps (race_kappa.py:73-74).
  - race_find: kind/src/dst only (race_find.py:31-34).
- A C++ port supplies its own ints (lo, hi, and the 4 columns for the race check). The rest of this part is exact
  given those ints.
- Cost: input. Per net O(route tree) (xray_delay.py:683-708).

## 4. size_io.py cur  ->  DIR/sizes.vh (CUR)

- chains(routed) (size_io.py:23-35), over cells = the FIRST module's cells (size_io.py:24):
  - last[P] = max stage index over cell names matching `^(.*?)\.many\.stage\[(\d+)\]\.u\.` (non-greedy P) (size_io.py:25-29).
  - n_of[B] = max(i)+1 over names matching `^(?P<base>bridge_i\.udut\..+)\.chain\.g\[(?P<i>\d+)\]\.u$` (greedy B).
    The count comes from the index, not from the number of cells (size_io.py:20,30-34).
  - ch[B] = (macro(knob_of_base(B, last)), n_of[B]), in dict insertion order (size_io.py:35).
- knob_of_base(B, last), first match wins (research/tools/corner_audit.py:1192-1215):
  - `^(.*)_uport\.(.*)$` => B := g1+"."+g2, then continue (corner_audit.py:1197-1199).
  - `^(.*)\.udly_s$` => g1+"_short" (corner_audit.py:1200-1202).
  - `^(.*)\.udly$` => g1 (corner_audit.py:1203-1205).
  - `^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$` => g1+".uack" (corner_audit.py:1206-1208).
  - `^(.*)\.many\.stage\[(\d+)\]\.u\.rdly$` => g1 if int(g2) == last.get(g1, -1) else g1+".sdelay". g1 here is greedy,
    last's keys are non-greedy: they are equal unless ".many.stage[" occurs twice. UNSURE whether that occurs
    (corner_audit.py:1209-1211).
  - `^(.*?)(?:\.one\.u)?\.rdly$` => g1 (corner_audit.py:1212-1214).
  - else B (corner_audit.py:1215).
- macro(p) = "BD_SZ_" + re.sub(`[^A-Za-z0-9]`, "_", p).upper() (corner_audit.py:1221-1222).
- by_mac[M] = max k over chains of M (size_io.py:52-54).
- START read: regex `` `define\s+(\S+)\s+(\d+) `` (re.match at line start); vals = last value; order = every hit,
  duplicates included (size_io.py:38-45).
- Output (size_io.py:56-63):
  ```
  // size_io.py: the sizes of the routed design (nextpnr's in-place line sizing)
  `define M <by_mac.get(M, vals[M])>          for M in START order
  `define M <by_mac[M]>                       for M in sorted(by_mac - vals) (codepoint order) with prefix BD_SZ_BRIDGE_I_UDUT_
  ```
- Cost: (c) topology only, O(#cells).

## 5. Corner-SDF bands (corner_audit -> corner_sdf.main, in process)

> TARGET (60.3): replaced by min / max corner sign-off (two corners, MIN for the must-be-later side, MAX for the must-be-earlier side); m36 retires with it.

- corner_audit's argv to corner_sdf: `soak_xray.sdf soak_routed.json OUT/soak.sdf --band str(B) --cell
  CARRY4=1,SELMUX2_1=1,SLICE_FFX=1 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20'`. --cell is argparse's default; size_step
  passes no --cell (corner_audit.py:1265,1313-1320; size_step.sh:29-30).
- B as a double: 0.2 and 0.31. str(B) = "0.2" / "0.31", reparsed by float() (corner_audit.py:1264,1313; corner_sdf.py:54).
- cellband = {CARRY4: 1.0, SELMUX2_1: 1.0, SLICE_FFX: 1.0} (corner_sdf.py:109).
- CA_CELL_BAND=m36 (corner_sdf.py:116-123):
  ```
  s        = (0.314 + 0.686*B) / (0.314 + 0.686*0.2305)
  CARRY4   = round((s*(0.30 + 0.365*0.70) - 0.30)/0.70 + 0.025, 4)
  SELMUX2_1= round((s*(0.296 + 0.32*0.704) - 0.296)/0.704 + 0.025, 4)
  ```
  round(x, 4) = py3.12 correctly rounded decimal, half-even on the exact binary value. Evaluated here:
  B=0.2 -> CARRY4 0.3548, SELMUX2_1 0.3122; B=0.31 -> 0.4817, 0.4305. The source comment's 0.355 / 0.312 / 0.482 / 0.431
  are approximations (corner_sdf.py:113-114). SLICE_FFX stays 1.0.
- ib = {cell: 0.2} for every cell of the FIRST module whose name re.search-matches `\.chain\.g\[\d+\]\.u$`. All cells
  are candidates, not only bridge_i.udut.
  - The spec is split with rpartition(":") (corner_sdf.py:64,71-80).
  - No match => exit; a match without NEXTPNR_BEL => exit (corner_sdf.py:75-79).
- Line pass over xray.sdf, in order (corner_sdf.py:160-197):
  1. `\(CELLTYPE "([^"]*)"\)` sets ct, then falls through (corner_sdf.py:161-163).
  2. `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(`: band = ib[inst(dst)] if inst(dst) in ib else B, where inst(dst) =
     unesc(dst).rpartition("/")[0]. The cell band never applies to a wire (corner_sdf.py:164-173).
  3. `\(INSTANCE\s+(\S*?)\)` sets inst = unesc(g1); the line is copied (corner_sdf.py:174-180).
  4. `\(IOPATH\s+(\S+)\s+(\S+)\s+\(`: band = ib[inst] if inst in ib, elif ct in cellband then cellband[ct], else B
     (corner_sdf.py:181-190).
  5. `\(SETUPHOLD\s`: every triple becomes (a:a:a), with a = its first field as text (corner_sdf.py:191-194).
  6. Any other line with a triple => exit (corner_sdf.py:195-196).
- collapse: each triple `\((-?\d+):(-?\d+):(-?\d+)\)` on the line (rise and fall), lo = int(g1), hi = int(g3):
  **v = int(round(lo + band*(hi - lo)))**, written "(v:v:v)" (corner_sdf.py:42,99-104). The float expression is
  t = band*(double)(hi-lo); x = (double)lo + t; round half-even.
  - Ties are real. At B=0.31, 0.31*50 == 15.5 exactly in binary64 (likewise 150, 250, ...), so 101+15.5 -> 116, not 117.
  - At 0.3548 ties occur for d = 1250 and 3750; at 0.3122 for d = 2500; at 0.4305 for d = 1000 and 3000 (checked over
    d < 5000).
  - band 1.0 gives v = hi exactly.
- Every listed instance must occur as an INSTANCE, else exit (corner_sdf.py:198-201).
- Per-arc band in the flow:

| arc | B=0.20 | B=0.31 |
|---|---|---|
| IOPATH of a `*.chain.g[k].u` cell | 0.2 | 0.2 |
| INTERCONNECT into a `*.chain.g[k].u` cell | 0.2 | 0.2 |
| IOPATH CELLTYPE CARRY4 / SELMUX2_1 / SLICE_FFX | 0.3548 / 0.3122 / 1.0 | 0.4817 / 0.4305 / 1.0 |
| every other IOPATH and INTERCONNECT | 0.2 | 0.31 |
| SETUPHOLD | FAST_MIN (nextpnr's own, or RAM su/hd) | same |

- Cost: one O(#lines) pass per band, per-arc arithmetic. No walk.

## 6. corner_audit (other parts)

Outputs used here: CA/rule_c/sizes.vh and CA/rule_c/negative_sized.tsv, where c is the literal "0.20" / "0.31"; the
directory name becomes the merge tag (size_step.sh:30,33-34).

## 7. merge_rules.py OUT=CA/rule DIRS=(rule_0.20, rule_0.31)

- For each d in DIRS order, each line of d/sizes.vh (research/tools/auto/merge_rules.py:10-21):
  - A `` `define\s+(\S+)\s+(\d+) `` match is (k, v): first sight sets order.append(k), best[k] = (v, d). A later d
    replaces it only if v > best (strict). **Tie -> rule_0.20.**
  - A non-define line starting with "//" is kept as a header, line + "  [<basename d>]".
  - Any other line is dropped.
- sizes.vh out (merge_rules.py:22-27):
  ```
  // merge_rules.py: per line the largest proposal of rule_0.20, rule_0.31
  <headers in DIRS order>
  `define K V   // rule_0.20|rule_0.31            (3 spaces; for k in first-seen order)
  ```
- negative_sized.tsv out: header `rule\tmargin\tkey\tfix\tcorner`, then for d in order every line of d's file that is
  not the "rule\t" header and not blank, plus "\t" + basename(d). Rows are not deduplicated: a line short at both
  corners counts twice (merge_rules.py:28-35).
- neg() = number of non-empty lines after line 1 (`tail -n +2 | grep -c .`) (size_step.sh:36).
- Cost: O(#lines).

## 8-10. Race check (latch-fed steer races), size_step.sh:38-53

> TARGET (60.2 d): every unparsed / skipped / failed race outcome becomes a gating row; the race decision moves to the min / max sign-off.

Gate: `(n == 0 || I >= 3) && AUTO_RACE_Z != ""`. So rounds 3..7 always run it, and rounds 1-2 only on a rule-clean merge
(size_step.sh:38). Inputs: DIR/routed.json and DIR/arcs.tsv (the prjxray 4 columns, not the corner SDF).

### 10.1 race_find.py ROUTED ARCS DIR/specs 20000  ->  DIR/race.txt (stdout+stderr)

Topology only (c). It reads kind/src/dst of arcs.tsv and no delay.
- ic = {dst: [src...]} over IC rows, in file order (race_find.py:23-32). (`io` is built and never used; race_find.py:33-34.)
- Candidate enumeration, all in dict/list order (race_find.py:35-60):
  - for dst in ic matching `^(?P<p>.*\.)(?P<st>ucond_br\d+)\.u\$LUT(?P<h>[56])/(?P<pin>A\d)$`
    - for src in ic[dst] matching `^(?P<L>.+)\.lat\.odd\.u/O6$` (greedy L)
      - steer = inst(dst); opin = O6 if h == 6 else O5
      - for dst2 in ic with dst2.startswith(steer+"/") and dst2 != dst
        - for s2 in ic[dst2], with j = inst(s2), where "_j." must be a substring of j
          - gl = [s3 for d3 in ic if d3.startswith(j+"/") for s3 in ic[d3] if re.match(esc(L)+`\.rdly\.chain\.g\[\d+\]\.u/O6$`, s3)]
          - if gl is non-empty: append (steer, pin, pin(dst2), opin, L, j, glast = gl[0])
- Dedupe on (steer, cpin, rpin): **first wins** (race_find.py:62-67).
- Per race (race_find.py:68-107):
  - ctl = L+".ctl.u.u/O6"; if no IC src equals it, ctl = L+".ctl.u.u$LUT6/O6".
  - en = IC dsts starting with L+".lat.odd.u/" whose srcs contain ctl.
  - g0 = IC dsts matching L`\.rdly\.chain\.g\[0\]\.u/A\d$` with ctl in srcs.
  - If either count != 1 => print "`<steer> <L>: skipped (enable pins a, request-line entries b)`".
  - Request-line trace: k = 0, cur = g0. Loop: emit `F IO cur gk/O6`. If gk/O6 == glast, stop. Else
    nxt = IC dsts starting with `L.rdly.chain.g[k+1].u/` whose srcs contain gk/O6; a count != 1 => skipped "(request line
    not traced)". Otherwise emit `F IC gk/O6 nxt`.
  - jin = IC dsts starting with j+"/" containing glast; a count != 1 => skipped "(join pin not found)". The join's
    output is always j+"/O6".
- Spec file DIR/specs/NAME.txt, all names re.escape'd (race_find.py:77-110):
  ```
  # <steer> condition <cpin> (latch <L>.lat.odd.u) vs request <rpin> (join <j>); generated by race_find.py
  S IC ctl en | S IO en L.lat.odd.u/O6 | S IC L.lat.odd.u/O6 steer/cpin | S IO steer/cpin steer/opin
  F IC ctl g0 | (F IO .. gk/O6 | F IC gk/O6 g[k+1]/Ax)* | F IC glast jin | F IO jin j/O6 | F IC j/O6 steer/rpin | F IO steer/rpin steer/opin
  ```
  - NAME = re.sub(`[^\w]+`, "_", steer.split(".")[-2] + steer[-1] + "_" + cpin), e.g. `ucond_br36_A3` (race_find.py:108).
  - ORDER HAZARD (files): two races with equal NAME (same ucond_brN/half/cpin, different rpin or parent) overwrite each
    other's spec. race.txt still has both because race_mc runs right after the write, but race_kappa (§10.3) sees only
    the last one.
- Runs `race_mc.py ROUTED ARCS spec "20000"` as a subprocess and prints one line per race (race_find.py:111-119):
  `"<steer-sans-prefix> (<opin> cond <cpin>, req <rpin>) link <L-sans-prefix>: corners <c1> / <c2> / <c3> / <c4> | <model-points tail> | <below 0 line>"`.
  "sans-prefix" = str.replace("bridge_i.udut.", "") on all occurrences. Each corner is the text after "= " ("N ps").
  If race_mc failed: the 2nd field = the last 200 chars of its stderr, which contain no "margin" text.
- Cost: Python is O(P*|ic|^2) for the pair scan and O(len*|ic|) per trace. With a pin index it is O(P*deg + len). No
  weights, so cacheable per route topology.

### 10.2 race_mc.py ROUTED ARCS SPEC 20000 (Monte Carlo)

- Spec: lines `S|F KIND SRC_RX DST_RX` and the optional `chain RX`; the default chain RX = `.*\.chain\.g\[\d+\]\.u$`
  (race_mc.py:39-49).
- Each S/F line must fullmatch **exactly one** row of arcs.tsv (IC/IO, same kind), else sys.exit with rc 1
  (race_mc.py:111-115).
- Per arc (race_mc.py:116-121):
  - lo = int(fast_min_ps), hi = int(slow_max_ps).
  - inst = dst instance for IC, src instance for IO. chain = fullmatch(chain RX, inst).
  - pips = branch(dst) for IC, else None. reg = region(inst).
- branch(dst) (race_mc.py:73-102; same walk as cells/gls/gen.py WireModel):
  - Net bit = cell.connections[pin][0]. ROUTING = the first netname in JSON order whose bits[0] is that bit
    (race_mc.py:65-71,79-81). modules["top"] (race_mc.py:65).
  - par = {fl[i]: fl[i+1] for i in 0, 3, .. < len-2}, fl = ROUTING.split(";") (wire -> pip; a duplicate wire: last wins).
  - site, b from NEXTPNR_BEL; pre = "SITEWIRE/<site>/".
  - LUT bel (b ends with "LUT"): sinks = the par keys `pre + b[0] + [1-6]`.
  - Otherwise: sinks = the keys starting with pre+pin. If there are none: the leaf site wires (keys under pre with a
    non-empty pip that no other pip has as its source).
  - If len(sinks) != 1, the arc uses its own factor.
  - Walk: w = sink. While w in par and par[w] != "" and w unseen: append par[w], then w = par[w].split("->")[0].
    The walk therefore stops at the first SITEPIP (its source is not a par key) or at the root.
  - pips = the list from sink toward the source, or None if empty.
- region(inst) = (X//10, Y//10) from NEXTPNR_BEL `^[A-Z0-9_]*?_X(\d+)Y(\d+)/`, else None (race_mc.py:104-109).
- Arc delay at bands (xc, xr): d = lo + b*(hi-lo), with b = xc if chain else xr, as floats with no rounding.
  - Under scatter: f = (sum of pf(p) over pips, left to right from int 0) / len(pips) for an IC arc with pips, else
    af[(side, i)].
  - Then f *= rf(reg) (1.0 if reg is None), d = max(0.0, d*f), and t += d in arc order from 0.0 (race_mc.py:128-141).
- No-scatter corners: for xc in (0.20, 0.31), for xr in (0.20, 0.31), print
  `corner chains %.2f rest %.2f, no scatter: F - S = %.0f ps` (race_mc.py:143-146). Informational only.
- **RNG: random.Random(12345)** (race_mc.py:147). This is CPython's MT19937 seeded by init_by_array([12345]), not
  init_genrand and not std::seed_seq.
  - random() = ((a>>5)*67108864.0 + (b>>6)) / 2^53.
  - uniform(a,b) = a + (b-a)*random(), with (0.31-0.20) = 0.10999999999999999.
  - gauss(0,1) (py3.12 random.py:578-587): if gauss_next is None: x = random()*tau; g = sqrt(-2*log(1.0 - random()));
    return cos(x)*g and keep sin(x)*g in gauss_next. Otherwise return gauss_next and clear it. **gauss_next carries
    across calls and samples.**
- Draw order per sample i < 20000 (race_mc.py:149-165):
  1. xc = uniform(.20,.31), then xr = uniform(.20,.31).
  2. af: for s in "S","F", for i over path[s]: 1 + 0.126*gauss(). This covers every arc, including those that use pips.
  3. margin = total(F) - total(S), F evaluated first.
     - Inside total, per arc in order: for an IC arc with pips, pf(p) = 1 + 0.126*gauss() is drawn the first time
       pip string p appears in this sample (pcache keyed by the pip string, so pips are shared between arcs and sides).
     - Then rf(reg) = 1 + 0.02*gauss() is drawn on the first sight of reg (rcache).
     - Both caches reset per sample.
- Statistics (race_mc.py:166-174):
  - ms sorted ascending.
  - mu = statistics.mean: exact rational sum / n, rounded once to double.
  - sd = statistics.pstdev: exact rational variance, correctly rounded sqrt (py3.12 statistics.py:208-240,425-436,977-990).
  - q(p) = ms[min(n-1, int(p*n))].
  - Line: `model points N: margin F - S mean %.0f ps, sd %.0f ps (mean / sd %.2f); quantiles 1e-4 %.0f, 1e-3 %.0f, 0.01 %.0f, 0.5 %.0f`.
    mean / sd = mu/sd, or inf if sd == 0.
  - For t in (0, 20, 50): `  below %3d ps: k of N (%.2g)` plus, if k == 0, `  (normal tail at mean/sd: %.2g)` =
    0.5*erfc((mu-t)/sd/sqrt 2). sd == 0 with k == 0 raises ZeroDivisionError, so race_mc fails.
- %-formatting is correctly rounded from the binary value, i.e. the same as glibc printf.
- Cost: Monte Carlo, O(N*(A + P)) per race with N = 20000, A = |S|+|F| (2*len + 8), P = pips on the IC arcs. Plus the
  sort O(N log N) and the spec matching O(A*|arcs|).

### 10.3 race_kappa.py ARCS DIR/specs 0.13  ->  DIR/racek.txt (only if AUTO_RACE_KAPPA is set)

- Specs = sorted(glob(DIR/specs/*.txt)), codepoint order of the path (race_kappa.py:83). This includes specs whose
  race_mc failed.
- head = the first "#" line. rules = S/F lines with >= 4 words. head must match
  `# (\S+) condition (\S+) \(latch (\S+)\.lat\.odd\.u\)`, else "not a race_find.py spec" (race_kappa.py:84-95).
- steer and link are the head fields with "bridge_i.udut." removed (race_kappa.py:96-97).
- Each rule needs exactly 1 arc, else `<steer> link <link>: skipped (...)` (race_kappa.py:100-110).
- tot[S,c] += int(c_max_ps) and tot[F,c] += int(c_min_ps), for c in fast, slow (race_kappa.py:106-107).
- k_c = (F_c - S_c)/float(F_c + S_c) if F_c + S_c != 0, else 0.0. kappa = min(k_fast, k_slow) (race_kappa.py:111-115).
- Element estimate e (computed once, lazily) (race_kappa.py:54-75,120-121):
  - io[inst] = IO rows whose src re.search-matches `\.chain\.g\[\d+\]\.u/A\d$`, kept per src instance in file order.
  - For each IC row with src `^(.*\.chain\.g\[)(\d+)(\]\.u)/O6$` and dst `^(.*\.chain\.g\[)(\d+)(\]\.u)/A\d$`, with
    equal group 1 and dst index = src index + 1: b = the first io[inst(dst)] row with src == dst.
  - fast += ic.fast_min + b.fast_min and slow += ic.slow_min + b.slow_min, as ints.
  - All chains in the design count, not only kernel chains.
  - e_c = statistics.median: sorted; odd count -> the middle int; even -> (a+b)/2 float; None if empty.
- Need, for c in (fast, slow) (race_kappa.py:122-130):
  - deficit = S_c*(1+T)/(1-T) - F_c, evaluated as ((S*(1.13))/0.87) - F, where 1+T and 1-T are double ops.
  - If deficit > 0: ec = e_c, or 200 / 480 when e_c is falsy (None or 0); need = max(need, int(ceil(deficit/ec)));
    short = max(short, int(ceil(deficit))).
- Line (race_kappa.py:116-118,131-133):
  `<steer> link <link>: kappa %.3f (fast %.3f: F %d / S %d ps; slow %.3f: F %d / S %d ps) | target %.2f: +<need> (element <e_fast> / <e_slow> ps)[, short <short> ps]`.
  The element values use %s (int, float or None).
- Cost: O(A) per spec after matching, O(|arcs|) once for e.

### 10.4 race_pad.py DIR/race.txt 4.5 DIR/sizes.vh CA/rule/sizes.vh CA/rule/negative_sized.tsv [--kappa DIR/racek.txt 0.13]

- pre = "BD_SZ_BRIDGE_I_UDUT_" (no 6th arg) (research/tools/auto/race_pad.py:38).
- Races = the race.txt lines matching (race_pad.py:40-47):
  `^(\S+) \(\S+ cond \S+, req \S+\) link (\S+): .*margin F - S mean (-?\d+) ps, sd (\d+) ps \(mean / sd (-?[\d.]+|inf)\)`.
  - **z = float(the %.2f text)** (inf -> 1e9), so the comparison is on mu/sd rounded to 2 decimals.
  - mean and sd are the %.0f ints.
  - A race whose race_mc failed has no "margin" text, so it is not a race here.
- No races => print "race: no latch-fed steer race found" and return. **--kappa is then ignored too**, and nothing is
  written (race_pad.py:48-50).
- cur = DIR/sizes.vh; prop = CA/rule/sizes.vh, keeping its raw lines (race_pad.py:17-25,51-52).
- short = races with z < 4.5, in race.txt order (race_pad.py:53). For each: mac = pre + link.upper(). There is no
  `[^A-Za-z0-9]`->_ mapping, so a link containing "." or "[" never matches. If mac is not in cur, skip. Otherwise
  want = max(prop.get(mac, cur[mac]), cur[mac] + 1) and padded[mac] = max(padded.get(mac, 0), want)
  (race_pad.py:55-60).
- kappa lines, in racek.txt order, matching
  `^(\S+) link (\S+): kappa (-?[\d.]+) .*\| target [\d.]+: \+(\d+) .*?(?:, short (\d+) ps)?$` (race_pad.py:62-78):
  - k = float(the %.3f text). kmin is tracked with strict <, first one wins.
  - If k >= 0.13, continue. Otherwise kshort.append((k, steer, link, need, short or 0)); mac as above; if mac is in cur,
    want = max(prop.get(mac, cur[mac]), cur[mac] + max(1, need)) and padded is max-merged.
- **If padded is non-empty** (race_pad.py:84-101):
  - prop is rewritten line by line: every `` `define M .. `` with M in padded becomes
    `` `define M <padded[M]>   // race_pad: <why> `` and all other lines are kept. Macros in padded but not in prop
    are appended in padded insertion order.
  - why = "latch-fed steer below 4.5 sd" (%.1f) if M is the mac of any z-short race (even one skipped for not being in
    cur), else "latch-fed steer split kappa below 0.13" (%.2f) (race_pad.py:79-83).
  - Append to NEG, z rows first and then kappa rows, ALL of short and kshort, including those whose mac was skipped:
    `R\t<mean - int(round(4.5*sd))>\tR <steer> (latch <link>: <mean> +- <sd> ps, <z %.2f> sd)\tline`
    `R\t<-max(1, short)>\tR <steer> (latch <link>: split kappa <k %.3f> < 0.13, +<max(1,need)>)\tline`
    These rows have 4 columns (no corner). round(4.5*sd) is half-even: sd = 1, 3, 5 -> 4, 14, 22.
- **If padded is empty, no R row is written even when short or kshort is non-empty** (race_pad.py:84).
- Summary to race_pad.txt: `race: N latch-fed steer race(s), weakest <steer> (<link>) %.2f sd; below 4.5 sd: K[; split kappa weakest ...][ -> padded M a->b, ...]`.
  - weakest = min over (z, steer, link, mean, sd) tuples.
  - padded is listed sorted by mac. cur[m] raises KeyError for a mac that is not in cur, but such macs never enter
    padded (race_pad.py:102-108).
- Cost: O(lines).

### 10.5 race_lines (AUTO_RACE_KEEP=1), size_step.sh:47-51

ST/race_lines.txt := sort -u( old ST/race_lines.txt ∪ { "BD_SZ_BRIDGE_I_UDUT_" + toupper(X) : race.txt contains
` link X:` with X in `[A-Za-z0-9_]+` } ).
- This takes every race race_find printed, passed or not, including those whose race_mc failed. Skipped lines have no
  " link ".
- It persists across rounds in the sizer dir and is moved aside on a re-place (§0).
- sort order is irrelevant: the reader uses a set.

### 10.6 n := neg() again (size_step.sh:52)

The count includes race_pad's R rows.

## 11. size_io.py chains  ->  DIR/chains.tsv

- pv = CA/rule/sizes.vh, after merge and race_pad, read with the define regex (last value wins).
- cv = DIR/sizes.vh (CUR).
- RAISE = the non-blank stripped lines of ST/race_lines.txt, or the empty set if the file is missing
  (size_io.py:65-73).
- For (B, (M, k)) in sorted(chains(routed).items()), sorted by base string in codepoint order (size_io.py:74-78):
  - t = pv.get(M, cv.get(M, k))
  - if M in RAISE: t = max(t, cv.get(M, k))
  - print "%s %d" % (B, max(1, t)). The separator is ONE space despite the .tsv name. Every chain of one macro gets the
    same t.
- race_lines.txt is updated (§10.5) BEFORE this step, so this round's race links are already never shortened.
- nextpnr adds its own raise-only from r >= 3 (§0).
- Cost: (c) O(#cells).

## 12. status.txt

> TARGET (60.2): NOT CLEAN also on an audit that did not run (rc >= 2), a J row below 0, race rows, gap rows, the C-element return gate; the verdict is an output, not log text.

`clean 0` if n == 0, else `short <n>`. n = the merged negative rows (both corners' rows, each counted) + R rows
(size_step.sh:57). A summary line goes to stdout, i.e. sizer.log (size_step.sh:58). nextpnr uses status only to log
CLEAN vs NOT CLEAN (§0).

## 13. Port divergence hazards (ranked)

1. race_mc reproduction (§10.2). Every one of these must match, because races near z = 4.5 flip:
   - CPython MT19937 init_by_array([12345]), random() 53-bit construction, gauss() pair caching across samples.
   - The exact draw order: xc, xr, af for all S arcs and then all F arcs, then lazy pip and region draws in F-then-S
     arc order.
   - Pip identity and order from the ROUTING strings (walk stops at the first SITEPIP).
   - Exact-rational mean and correctly rounded pstdev; z = the %.2f text compared with < 4.5; mean and sd = %.0f ints.
   - libm cos, sin, log and erfc.
   With nextpnr's own delays (lo, hi) the margins differ anyway. A byte-exact port needs the same ints AND the same
   pip lists.
2. Rounding:
   - corner_sdf v = round-half-even(lo + b*(hi-lo)), with real ties (B = 0.31, hi-lo = 50*(2j+1); m36 bands at
     d = 1000, 1250, 2500); compile with no FMA contraction.
   - The m36 band constants come from round(., 4): 0.3548, 0.3122, 0.4817, 0.4305.
   - xray ps() is half-even.
   - race_pad int(round(4.5*sd)) is half-even.
   - kappa is compared after %.3f, z after %.2f.
   - race_kappa's ceil divides by a possibly .5 median.
3. Silent-drop semantics:
   - race_mc exit (≠1 arc matched) => the race leaves z and kappa padding but still enters race_lines.
   - No margin line at all => --kappa is ignored.
   - R rows exist only if some pad's macro is in CUR.
   - mac = pre + LINK.upper() without the macro() mapping.
   - Spec-name collisions hide races from race_kappa.
   - Merge ties go to rule_0.20; rows are counted per corner.
   - nextpnr ends on up == down == 0, not on "clean".

<!-- ===== spec/10_graph.md ===== -->

# 10. The timing graph and its walks (cells/verify/tighten.py)

All citations are to the tree at /tmp/bot/tmp/rulepar/old. "T" = cells/verify/tighten.py, "CA" = research/tools/corner_audit.py.

## 10.0 How the flow loads T (what is fixed before main runs)

- CA.worker sets `sys.argv = [prog, sdf]` (+ `--osc` pairs; none in the flow) (CA:227), then imports skew, which resets
  `sys.argv = [prog, SDF]` before `import tighten` (cells/verify/skew.py:222-226). So T's import-time argv is `[prog, <corner soak.sdf>]`:
  - `SDF` = the corner SDF path (T:162); `OSC = []` (T:108-109) -- even a spec `osc` never reaches T (skew drops it; CA cuts osc arcs in its parse wrapper instead, CA:306-312);
  - `SLACK = 0` (T:156-159), `EMIT = PADS = None` (T:138-145), `LIST = False` (T:121).
- CA.worker replaces these module globals; T looks every one of them up at call time, so main and T's own helpers use the replacements:
  - `req_guard(p, t) = max(int(a_frac * t), a_min) + SLACK` with a_frac = 0.03, a_min = 50 (CA:271-272; argparse defaults CA:1261-1262). T's own `max(int(0.2*t), 200) + SLACK` (T:1356-1359) is NOT used in the flow.
    `int()` truncates the float product `0.03 * t` (IEEE double). Checked (python3 -c): `int(0.03*t) == (3*t)//100` for every int 0 <= t < 3e6; a port should still compute the double product.
  - `line_links(n, ...)`: T's line_links, but a ZeroDivisionError returns `(n, 1, "line zeroed by corner_audit")` (CA:316-323). Reached through rule_h_links / rule_b_links / rule_c_links too (they call the global `line_links`, T:1553, 1560, 1568).
  - `cell_boundary(...)` = T's result minus `is_const` pins (CA:324-330; `drop_const` true unless `--keep-const-launch`, CA:1330).
  - `parse_sdf(path)` = T's parse, then per-run arc edits (CA:279-314): chain-arc scaling `w = int(round(w*f))` (CA:287; verify runs only; base run has no `scale`), `--cut`, `--drop-inst`, `--osc` (all empty in the flow). Spec: corner_audit part.
  - `audit_fastfall` wrapped only to copy its rows to `f_rows` (CA:331-338).
  - CA_TRIM (trim phase / knife-edge rule only): `false_arcs` wrapped to move a line's entry (CA:251-268): g[k]'s pin from g[k-1] loses its LUT arc, g[e]'s pin gets it back. T has no CA_TRIM branch; it only sees a different dead set (and chain_side_arcs' `fed` test, 10.9, then reads g[k] as the entry). Sizer rounds: unwrapped.
- Env read by T: `BD_RAM_GUARD_PS` (T:195; flow 400), `BD_PEERS_CELL` (T:841; rule A's, flow 1). Nothing else.
- CA_FAST (research/tools/ca_fast.py:564-785) memoizes T's functions (topology functions by graph fingerprint, walks by (graph fp, stops fp, start, longest, confine), ca_fast.py:738-766) and replaces earliest_disturbance by an equivalent Dijkstra (ca_fast.py:889-). Values: exact. Iteration ORDER of returned sets can differ from a plain run: `starts_reaching` returns `set(cached)` on every call (ca_fast.py:258-272, 726-727), and copying a CPython set can reorder it (python3 check: 1414 of 2000 random string sets iterate differently after `set(s)`). See 10.14 for where order reaches text.

## 10.1 Module constants

| name | value | where | used by |
|---|---|---|---|
| T_SU | {ADDRARDADDR: 566, DIADI: 737, WEA: 532} | T:175 | B port A |
| T_SU_B | {ADDRBWRADDR: 566, DIBDI: 737, WEBWE: 532} | T:178 | B port B |
| T_CO | 2454 | T:179 | C |
| T_HOLD | {ADDRARDADDR: 360, DIADI: 667, WEA: 197}; only max = 667 is used | T:184, 2708 | C |
| RAM_GUARD | `int(os.environ.get("BD_RAM_GUARD_PS","0") or 0)`; flow 400 | T:195 | B |
| T_DELAY_RISE_FALLBACK | 274 | T:244 | H, I, D |
| SLACK | 0 in the flow | T:156-159 | every guard |
| CONST_DRV | ("$PACKER_GND_DRV", "$PACKER_VCC_DRV") | T:919 | is_const |
| PEERS_CELL | env BD_PEERS_CELL != "0" (flow: True) | T:841 | rule A |
| walk round limit | 100000 rounds -> RuntimeError | T:668-670 | walk |
| shortest_to limit | 200000 expansions -> None | T:690, 703-704 | F |
| starts_reaching limit | 20000 seen pins (truncates) | T:926-928 | H, I, B, C, D |

## 10.2 Names and regexes

- Pin `p = "INST/PORT"`; `pin_split(p) = p.rpartition("/")` -> (inst, port) (T:322-324). `inst(p)`, `port(p)` below.
- `unescape(s)` deletes every backslash (T:318-319). Applied to every SDF instance / pin name (T:497, 503, 515); never to the routed JSON's names (already plain).
- RE_LINK `^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$` on an unescaped instance (T:315): a delay-line link; `.+` greedy. Line = `base`, stage = `int(i)`.
- RE_CHAIN_LINK `(.+)\.chain\.g\\?\[(\d+)\\?\]\.u$` (T:246): the same on ESCAPED names (measure_delay_element only).
- RE_SPLIT_C `^(?P<c>.*\.ctl\.u\.u)\$LUT(?P<h>[56])$` (T:440): a bd_c2n_split half.
- Others (used in part 20): RE_BD_LATCH (T:1257), RE_ACK_CHAIN (T:1260), RE_PIPE_STAGE (T:1263), RE_DC_B (T:1149), RE_DC_ACK (T:1152), RE_SEL_LINK (T:249), RE_UPSTREAM_BD_LINK / RE_LATCH_STOP (rule A, T:1139-1140, 1180-1181). RE_SEL_LINK_STRUCT (T:263) is unused.

## 10.3 parse_sdf(path) -> (edges, celltype, n_io, n_ic) (T:482-530)

Line by line over `path.read_text().splitlines()` (T:490); the FIRST matching test wins, in this order:
1. `RE_CELLTYPE` `\(CELLTYPE\s+"([^"]*)"\)` -> ct (T:308, 491-494).
2. `RE_INSTANCE` `\(INSTANCE\s+(\S*)\s*\)` -> `inst, half = split_c(unescape(g1))`; if half != "5": `celltype[inst] = ct` (T:307, 495-500). `(INSTANCE )` gives inst "" (the top cell).
   `split_c(x)` = (m.c, m.h) if RE_SPLIT_C matches else (x, None) (T:443-446).
3. `RE_IOPATH` `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):` and inst is not None (T:309, 501-512): `a, z = unescape(g1), unescape(g2)`, `d = int(g3)`.
   - if half: `io[(inst,half)][a] = max(d, io[(inst,half)].get(a, 0))`; if half == "5": skip the arc.
   - else / half "6": append `(inst/z, d)` to `edges[inst/a]`; add inst/a to SDF_IN_PINS, inst/z to SDF_OUT_PINS; n_io += 1.
4. `RE_INTERCON` `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):` (T:314, 513-525): `src, dst = unescape`, `d = int`.
   - if "$LUT" in src or dst: `h5 = split_c(inst(src))[1] == "5"`; `src, dst = split_c_pin(src), split_c_pin(dst)`; drop the arc if either is None; if h5: `held.append((inst(src), dst, d))`, not added now.
     `split_c_pin(p)` (T:449-458): not a split half -> p; `<C>$LUT6/q` -> `<C>/q`; `<C>$LUT5/O5` -> `<C>/O6`; any other `<C>$LUT5/q` -> None (dropped: the O5 half's input pins vanish).
   - append `(dst, d)` to `edges[src]`; n_ic += 1.
5. After the file: for each held `(C, dst, d)` in parse order: `lag = max([io[(C,"5")][a] - io[(C,"6")][a] for a in io[(C,"5")] if a in io[(C,"6")]] + [0])`; append `(dst, d + lag)` to `edges[C/O6]` (T:526-529).

Delay read: the FIRST number of the FIRST triple (rise, min field). The corner SDF writes every triple `v:v:v` and both triples alike (research/tools/corner_sdf.py:1-20, 103), so it is the corner value. A value not matching `\d+:` (negative, or no colon) makes the line not match: the arc is silently absent (none negative in sampled corner SDFs).

Order: `edges` is a defaultdict(list); key order = first `edges[k]` access in this parse (IOPATH: the input pin; INTERCONNECT: the source); each list in file order; held arcs appended at the END of `<C>/O6`'s list. Duplicate (src, dst) arcs stay as separate entries. Every later reader inherits these orders.

`SDF_IN_PINS`, `SDF_OUT_PINS`: module-global sets, only ever added to (T:401-402).

## 10.4 is_output(p) (T:405-425)

`p in SDF_OUT_PINS -> True; elif p in SDF_IN_PINS -> False; else port(p).startswith("O")`. Pins in no IOPATH (PS7 pins, pads, ...) use the name test. S and every "output" test below use this.

## 10.5 canon_routed_cells(cells) (T:461-479)

If no cell name contains "$LUT" and matches RE_SPLIT_C: return `cells` itself. Else a new dict in `cells` order: skip `<C>$LUT5`; `<C>$LUT6` is stored under `<C>`, its `connections` remapped `{p: (qb if bits == hb else bits)}` where `hb` = the $LUT5 twin's O5 bit list, `qb` = this cell's O6 bit list (only when both exist); every other cell unchanged.

## 10.6 false_arcs(edges, sdf=None) -> (dead, jpath) (T:1619-1688)

- `jpath = sdf.with_name(sdf.stem + "_routed.json")` (sdf None -> SDF) (T:1654-1655); missing -> `(set(), jpath)`.
- `top` = first module of `json["modules"]` (T:1658); cells = canon_routed_cells(top["cells"]), JSON order (T:1661).
- Per cell: `init = parameters.INIT` (a 0/1 string, MSB first, length 2^n: "10" LUT1, "1110" LUT2, 32 chars LUT5), `outs = [ports of connections starting with "O"]`; skip if no init or no outs, or len(init) not a power of 2 (T:1662-1670).
- `phys[j] = "A<k>"` for k = 1..6 with attribute `X_ORIG_PORT_A<k> = "I<j>"` (`orig[1:].isdigit()`; a later k overwrites the same j) (T:1673-1677).
- `bit(a) = init[len(init)-1-a]`; logical input j (0 <= j < n) is DEAD iff `bit(a) == bit(a ^ (1<<j))` for every a (T:1679-1682). For a dead j with `phys[j] = A`: add `(name/A, name/o)` for every o in outs (T:1683-1687). No phys record -> nothing.
- Cost: topology only (c); reads the JSON once.

## 10.7 prune_dead, back_map, no_storage, routed_graph

- `prune_dead(edges, dead)`: for every src in key order, `edges[src] = [(d,w) in edges[src] if (src,d) not in dead]` (order kept); returns the number cut (T:1571-1579).
- `back_map(edges)`: `back[dst].add(src)` over keys x list order (T:1582-1588). `back` key order = first appearance of each pin as a destination; values are SETS (order hazard, 10.14).
- `no_storage(edges, S) = {s: lst for s, lst in edges.items() if s not in S}` (T:1591-1593).
- `routed_graph(sdf)` (T:1596-1616; used by CA rule A', not by main): parse_sdf -> false_arcs -> prune -> S -> same two checks as main but raising RuntimeError -> back built inline. Same graph as main's (main prunes only `if dead`, an identity otherwise).

## 10.8 The stop set S and the cycle check

- `S = storage_nodes(edges)` = { src in keys(edges) : is_output(src) and some (dst,_) in edges[src] has inst(dst) == inst(src) and not is_output(dst) } (T:568-583), on the PRUNED graph (main T:1918). Only output pins; a LUT feeding its own input (latches, C-elements; a folded bd_c2n_split via its held arc).
- `state_nodes(g)` = pins on a cycle of g: an SCC of size > 1, or a pin with an arc to itself (iterative Tarjan, T:586-628). Result is a set; any SCC algorithm gives it.
- Main: `left = {p in state_nodes(no_storage(edges, S)) : is_output(p)}` (T:1925-1926); non-empty -> ABORT, rc 2 (20.0).
- Consequence for walks: with S's out-arcs removed, no output pin lies on a cycle, so the graph a walk expands (S as sinks) is acyclic, apart from arcs back into a start that is in S. UNSURE: a cycle through input-classified pins only (an arc between two pins is_output calls inputs, 10.4) would pass this check; none is known.

## 10.9 Delay lines

- `find_chains(edges)` (T:1078-1088): over `pins = set(edges) ∪ {all dsts}` -- SET iteration -- every inst matching RE_LINK gives `links[base][int(i)] = inst`; returns `{base: [links[base][i] for i in sorted]}`. Lists: by stage index (gaps allowed). Dict key order: first base met in SET order -> ORDER HAZARD (10.14).
- `chain_endpoints(edges, back, links)` (T:1091-1096): `head` = first key of `back` (key order) with inst == links[0] and not is_output; `tail` = first key of `edges` (key order) with inst == links[-1] and is_output; each None if absent. (The tail must have out-arcs.)
- `chain_side_arcs(edges)` -> {(src,dst): base}, edges key x list order (T:327-361):
  - `fed` = { inst(dst) : arc src->dst, dst an input pin of link i >= 1 of `base`, inst(src) == f"{base}.chain.g[{i-1}].u", and dst has an out-arc to an output pin of its own instance } (T:337-345). (A trimmed line's entry stage has no live arc from g[i-1]: not fed.)
  - side = every arc into an input pin of a FED link i >= 1 whose src instance is not g[i-1] (T:346-361).
- `is_fastrise_line(base, insts)` = base ends with ".uack" and `base[:-5] + ".ctl.ub"` not in insts; `insts = {inst(p) : p in keys(edges)}` (T:364-375).
- `FF = fastfall_side_arcs(edges)` = {arc in side : not fastrise(base)} (T:378-387); `FR = fastrise_side_arcs(edges)` = {arc in side : fastrise(base)} (T:390-394). Both SETS of arcs, membership-only except audit_fastfall (order-free there).

## 10.10 walk(edges, start, stops, longest, confine=None) -> table (T:636-687)

```
prefixes = None if confine is None else ((confine,) if str else confine)
inside(p) = any(inst(p) == x or inst(p).startswith(x + ".") for x in prefixes)   # cached per walk
best = {start: 0}; done = {}; frontier = [start]; rounds = 0
while frontier:
    rounds += 1; if rounds > 100000: raise RuntimeError
    nxt = []
    for pin in frontier:                         # list order
        t = best[pin]                            # current label, may be newer than when queued
        if done.get(pin) == t: continue          # already expanded at this label
        done[pin] = t
        for dst, d in edges.get(pin, ()):        # arc list order
            if prefixes and not inside(dst): continue     # arc skipped entirely, dst not recorded
            v = t + d
            if dst not in best or (v > best[dst] if longest else v < best[dst]):
                best[dst] = v                    # update keeps dst's dict position
                if dst not in stops: nxt.append(dst)
    frontier = nxt
return best
```
- Semantics: label of p = extremal (max if longest else min) over paths start -> p whose INTERIOR pins are not in `stops`, and (if confined) whose every pin after the start is inside. Stops are recorded, never expanded; the start is expanded even if it is a stop and is never tested against `confine`.
- The start: 0, except a longest walk from a start in S that has a path back to itself: its entry becomes that return length (> 0) and it is not re-expanded. Rule A's check() reads `late(s)[p]` with p == s when a peer is itself a start (a latch output inside the cell: cell_boundary adds inside stops, T:909-910). A port must keep this.
- Tie-break: strict improvement only; first writer of a key fixes its position. Table key order = first-relaxation order. No consumer in T.main iterates a walk table in an order-sensitive way (earliest_disturbance takes minima; 20.3), so only values matter. CA_FAST memo, research/tools/ca_fast.py:764-766: same table object for the same key.
- `_WALKC`: the cited tree has no compiled branch in T.walk (0 occurrences; skew.py:398 loads `_WALKC` for skew.walk only). Later trees add `if _WALKC is not None: r = _WALKC.twalk(...)`; research/data/speed/rule/walk/tools/rw_test.py:1-8 checks the compiled walk against this Python loop on the table's items IN ORDER (keys, values, value types), positive rings giving None (C) vs RuntimeError (Python). T:649-651: the `done` skip changes neither tables, order nor pass count.
- Cost: weights are ints >= 0 (10.3; CA's scaling keeps them >= 0), so one pass per (graph, start, confine) suffices: a topological pass over the reachable sub-DAG for either sense, O(V+E), or Dijkstra for shortest; start-in-S handled as a source copy (0, expanded) plus a sink copy (in-arcs only), entry = max(0, sink) for longest, 0 for shortest. The Python loop is round-synchronous label-correcting (re-expands a pin each time its label improves).

## 10.11 Timing(edges, stops) (T:944-989)

- `early_edges = {src: [arcs of edges[src] with (src,dst) not in FF]}`, `fall_edges` = same without FR, both over edges' keys in order (T:957-962).
- Tables, cached per (start, confine) (confine str vs tuple are different keys; same values):

| method | graph | sense | meaning |
|---|---|---|---|
| late(s, c) | edges | longest | data side (T:965-969) |
| early(s, c) | early_edges (no FASTFALL taps) | shortest | a rising request (T:971-976) |
| early_fall(s, c) | fall_edges (no FASTRISE taps) | shortest | a falling edge (T:978-983) |
| early_any(s, c) | edges | shortest | either polarity (T:985-989) |

- All with `stops = S`. CA_FAST routes each call to the walk memo (ca_fast.py:760-763): same values.

## 10.12 Other traversals and helpers

- `reaches(edges, start, stops)` (T:803-813): DFS; returns `seen` = start + every pin reachable with interior pins not in stops (stops included, not expanded; start expanded). Topology (c).
- `shortest_to(edges, start, target, limit=200000)` (T:690-709): Dijkstra on the FULL graph (through S, cycles allowed), heap of `(t, pin)` (ties pop in pin-string order). Pop: `if pin == target: return t` (before the stale test); skip stale `t > best[pin]`; `n += 1; if n > limit: return None`; relax `dst not in best or t+d < best[dst]`. Returns the exact distance, None if unreachable or > 200000 expansions (the cut-off depends on pop order). One Dijkstra with early exit per call.
- `is_const(p)` = inst(p) in CONST_DRV (T:922-923).
- `starts_reaching(back, pin, stops, limit=20000)` (T:926-941): backward DFS:
  ```
  seen = {pin}; out = set(); work = [pin]
  while work and len(seen) < limit:
      p = work.pop()
      srcs = back.get(p, ())
      if not srcs: out.add(p); continue          # a pin with no driver is a start (pin itself included)
      for s in srcs:                             # SET order
          if is_const(s): continue
          if s in stops: out.add(s)              # stop: a start, not crossed
          elif s not in seen: seen.add(s); work.append(s)
  return {p in out : not is_const(p)}
  ```
  Topology (c). If the cone exceeds 20000 seen pins the result is truncated in an order that depends on `back`'s set order: ORDER HAZARD.
- `cell_boundary(edges, back, stops, parent)` (T:888-911): `prefixes = (parent,)` if str else the tuple; `inside` = pins of keys ∪ dsts whose inst equals or starts with prefix + "."; `starts = {s in back[p] : p in inside, s not in inside} ∪ (inside ∩ stops)`. Flow: minus is_const (CA:330). Topology (c). Used by rule A only.

## 10.13 Prices

> TARGET (60.1): median_hop, measure_delay_element and the chain minima are design-wide today; a kernel-scope port must keep them so or show OUTCOME SAME.

- `measure_delay_element(text)` (T:266-288), on the FILE text (escaped names, NOT CA's scaled arcs, NOT false-arc pruned):
  - `wire` = every INTERCONNECT value (RE_IC, T:310) whose src and dst instances (`rsplit("/",1)[0]`) both match RE_CHAIN_LINK with the same group(1) (link-to-link hops);
  - `lut` = every IOPATH first value (RE_IOPATH_ARC, T:311) inside a CELL block (RE_CELL_BLOCK, T:312-313: `\(CELL\s*\(CELLTYPE "..."\)\s*\(INSTANCE\s+(\S*)\s*\)(.*?)\n\s*\)\n`, re.S, lazy body) whose instance matches RE_CHAIN_LINK (side-tap arcs included);
  - None if either list is empty; else `int(median(lut) + median(wire))`: `statistics.median` = middle element, or `(a+b)/2` (float) for an even count; int() truncates.
- `sdf_delay_element(sdf)` (T:294-305): the above, cached per (path, size, mtime_ns). Main: rules H/I use `sdf_delay_element(SDF) or 274` (T:2112; `or`: 0 also falls back), rule D `274 if None` (T:2723-2725). Constant across CA's verify forks of one corner (file-based).
- `median_hop(edges)` (T:1439-1443): `d = sorted(w for all arcs with w > 0)`; `d[len(d)//2]` (upper median), 1 if empty. On main's pruned (and, in verify runs, scaled) graph. Int.
- `chain_link_costs(edges, chains)` (T:1446-1493), main calls it on `timing.early_edges` (T:2002):
  - `where[inst] = (base, i)` for every chain link;
  - over every src whose inst is a link (base, i): an arc to an OUTPUT pin of the same inst from an input src gives `lut[src] = min(lut[src], w)`; an arc to any pin q of link (base, i+1) gives `hop[(base,i)][q] = min(..., w)`;
  - per chain, for i = 0..n-2: `step_i = min(w + lut[q] for q, w in hop[(base,i)] if q in lut)`; stop at the first i with none;
  - `out[base] = sum(steps)/len(steps)` (float true division) iff all n-1 steps exist (n >= 2). Dict order = chains order (only min/max/get are used: order-free).
- `line_links(n, margin, own_ps, route_ps, legacy_ps, floor=0)` -> (want, per, how) (T:1496-1539):
  - margin < 0: per = own_ps if truthy ("own chain"); else min(route_ps) if route_ps non-empty ("route minimum"); else legacy_ps ("no chain on this route to measure").
  - margin >= 0: per = own_ps ("own chain") / max(route_ps) ("route maximum") / legacy_ps (same message); then if legacy_ps truthy and legacy_ps > per: per = legacy_ps, how = "old price, dearer".
  - want = `max(floor, n - int(margin // per))` if margin >= 0 else `n + math.ceil(-margin / per)`.
  - `per` is usually a float (link costs, legacy spans / n); an int only when the legacy price is `hop` or `t_elem` (then `//` is exact integer floor). Float `margin // per` is PYTHON float floor division, not floor(a/b): CPython `mod = fmod(a,b); div = (a-mod)/b; if mod and (b<0) != (mod<0): div -= 1; fl = floor(div); if div - fl > 0.5: fl += 1` (e.g. `7.0 // 0.1 == 69.0` while floor(7.0/0.1) == 70). A port must use this algorithm. `-margin / per` is IEEE double division, then ceil. per == 0 -> ZeroDivisionError -> CA's `(n, 1, "line zeroed by corner_audit")` (10.0).
  - want > n  <=>  margin < 0, except the ZeroDivision fallback (want = n) and a negative price (only a legacy span, e.g. C's best / n with best < 0).
- `rule_h_links(n, m, own, route, t_exit, t_elem)` = line_links(n, m, own, route, `t_exit / n if (n and t_exit) else t_elem`) (T:1549-1553).
- `rule_b_links(n, m, own, route, chain_ps, hop)` = line_links(..., `chain_ps / n if (n and chain_ps) else hop`) (T:1556-1560).
- `rule_c_links(n, m, own, route, best)` = line_links(..., `best / n`, floor=1) (T:1563-1568).
- `req_guard`: see 10.0. Every rule's guard except B (T_SU + SLACK + RAM_GUARD) and C (T_CO + SLACK).

## 10.14 Order hazards (Python set order under PYTHONHASHSEED=1; dict order = insertion)

Margins in T.main are order-free (minima / maxima of values; `max` of `(t, pin)` tuples) EXCEPT through the structural `chains`-order choices 1(a) (rule A's tail) and 1(b) (rule H's t_exit). Order reaches:
1. `chains` key order (find_chains' SET iteration, T:1083-1088) -> (a) the FIRST base under a `.uor` parent (T:1123, 2058) and the FIRST `usetup`/`usetup_b` base above a RAM (T:2607-2609), ambiguous only if two candidate bases exist: a `.uor` parent has one line in cells/rtl/*.v and bdc/compute.py:71; two (`udly`, `udly_s`) only under BDC_SPEC_INC (bdc/emit.py:6205-6206; not in the flow); (b) `ack_chains[ctl]` overwrite if one controller drives two `.uack` heads (T:2114-2119); (c) the ORDER of rule C rows (T:2629-2632), hence of equal-margin C rows in report.txt / negative_sized.tsv (stable sorts by margin, CA:1653, 1721).
2. `starts_reaching` / `cell_boundary` result sets (and CA_FAST's copies) -> which start wins a margin tie in check / check_bundled (strict `<`, T:1008, 1057, 1071): printed t_e / t_l / guard / start / pin of rule A and B rows, A's `chain_ps` -> legacy price -> A's verdict text; B's `chain_ps` = first start reaching both line ends (T:2614-2618, `break`) -> B's "sized for this route" line. Truncation at 20000 (10.12).
3. `d_pins` and `back[p]` sets -> rule K's printed close / data / latest bit on a margin tie (T:2519-2536); rule H's `ext_src` text on a tie (T:2167-2173).
4. `link_pins`' `output_of[inst]` = the LAST output pin in set order if a link has two (T:717-724; LUT1/LUT2 links have one).

## 10.15 Cost summary

| computation | class |
|---|---|
| parse, false_arcs, prune, back_map, S, state_nodes, find_chains, side arcs, chain_endpoints, reaches, starts_reaching, cell_boundary, measure_delay_element | (c) topology / file: once per route; CA_FAST reuses them across forks with the same topology |
| walk (any sense) | (a) one pass per (graph, start, confine), O(V+E) topological, or O(E log V) Dijkstra for shortest |
| shortest_to | (a) one Dijkstra with early exit per call, full cyclic graph |
| median_hop | O(E log E) sort, per run (weights) |
| chain_link_costs | O(E) per run (weights) |
| earliest_disturbance (20.3) | one early_any table per reachable state node (shared) + one Dijkstra over S per controller |

<!-- ===== spec/20_tighten_rules.md ===== -->

# 20. tighten.main, rule by rule (cells/verify/tighten.py:1888-2862)

"T" = cells/verify/tighten.py, "CA" = research/tools/corner_audit.py, both at /tmp/bot/tmp/rulepar/old. Graph, S, walks,
prices and the flow's patched globals (req_guard = max(int(0.03 t), 50) + 0, line_links' ZeroDivision fallback, cell_boundary
without constants): part 10. `g(t)` below = the flow's req_guard. `inst(p)`, `port(p)` = pin_split (T:322-324).
All printed numbers are Python ints unless marked; `{x:>5}` = right-aligned width 5 (`%5d`), `{s:<40}` = `%-40s`, `{per:.0f}` = `%.0f` of a double.

## 20.0 Preamble (T:1888-1992)

1. SDF missing -> stderr `no routed SDF at {SDF} -- run ./flow.sh first`, rc 2 (T:1889-1891).
2. `edges, celltype, n_io, n_ic = parse_sdf(SDF)` (T:1893; CA's wrapper, part 10.0).
3. `dead, jpath = false_arcs(edges)` (T:1895). If dead: `before = |S(edges)|`, `cut = prune_dead(edges, dead)`, `after = |S(edges)|`; after != before -> stderr `false arcs   ABORT: pruning removed {before - after} feedback loop(s). ...`, rc 2 (T:1896-1910); else stdout `false arcs   {cut} pin-to-output arcs cut -- pins the INIT proves the function ignores ({before} loops, unchanged)` (T:1911-1912). Elif jpath missing: `false arcs   no routed netlist at {jpath} -- NOT pruned, ...` (T:1913-1915).
4. `back = back_map(edges)` (T:1916); `stops = S = storage_nodes(edges)` (T:1918).
5. `left = {p in state_nodes(no_storage(edges, S)) : is_output(p)}` (T:1925-1926).
6. OSC: not in the flow (--osc; T:1936-1958).
7. left non-empty -> stdout `storage      ABORT: {len(left)} pin(s) lie on a cycle that contains no latch or C-element. ...`, then `               {p}` for the first 10 of sorted(left); rc 2 (T:1960-1967).
8. `timing = Timing(edges, S)`, `chains = find_chains(edges)` (T:1968-1969).
9. Info lines, not parsed (T:1975-1989): `toolchain    ...` (from `toolchain.txt` beside the SDF; CA copies it, CA:1326-1327), `routed SDF   {n_io} cell arcs, {n_ic} routed nets`, `state nodes  {|S|} LUT feedback loops -- start and stop points`, `delay lines  {len(chains)}`; `search slack ...` only if SLACK (never in the flow).
10. `problems = 0`, `sized = {}` (T:1991-1992). `sized` feeds only `--emit` (T:2836-2847; not in the flow).

Section order: A, H, I, F (only if it has rows), L, K (only if dc controllers exist), B, C, D. Each section opens with an empty line, `<X>. <title>`, and 78 `-` (e.g. T:1995-1997).

## 20.1 What corner_audit reads from this log (CA:941-1020)

- stdout and stderr of main go to one buffer = `tighten_log` (CA:340-347); rc -> `tighten_rc`.
- A line `^([A-Z])\. ` sets the section (CA:953-956). A row is taken iff section not None and not "F", the line starts with two spaces, and `re.search(r"margin\s+(-?\d+)")` matches (first match) (CA:957-960).
- `label = line.split()[0].rstrip(":")`; `key = "<sec> <label>"`, a repeated key gets ` #2`, ` #3`, ... in log order (CA:945-950, 962, 974); `margin = int(group 1)`; `text = line.strip()`.
- knob: A -> label; H -> `ack_knob(None, label)`; I -> `stage_delay_knob(X + "/O6", label + "/O6")` with X from the NEXT line's `from (\S+), latest bit`, and `text += "  [from X]"`; every other rule None (CA:963-973).
- F rows come from audit_fastfall's return value, not from the log (CA:975-980).
- SIZED_RULES = "AEFHIKLBC" (CA:190): D rows are listed (NEGATIVE, every-constraint list), never sized.
- report.txt: `audits exit: tighten {rc}` (CA:1679); each row's text (CA:1714-1725); every tighten log line containing `not audited`, stripped, under "gaps" (CA:1726). negative_sized.tsv: sized rows sorted by margin, stable on insertion (= log) order (CA:1653-1655).
- So per rule the output is: the margin row's exact text (label, margin), the next line for I, every `not audited` line, the log order of rows, and rc.

## 20.2 A -- how main calls the pairing (T:1994-2106)

- `hop = median_hop(edges)` (T:1998); `sites = request_sites(edges, back, chains)` (T:1999; sorted by `.uor` instance); `link_ps = chain_link_costs(timing.early_edges, chains)` (T:2002); info `link cost    one more link costs {min:.0f}-{max:.0f} ps on this route (LUT + routed hop, {len} chains of 2+ links)` if non-empty (T:2003-2006).
- Per site `(parent, head, tail, links)`, n = len(links), label = parent (T:2009-2012):
  1. `peers = site_peers(edges, S, parent, head, tail, links)`; empty -> `  {label:<22} {n:>2} links   nothing inside {parent} for this request to wait for` (T:2014-2018).
  2. `parent_srcs = cell_boundary(.., parent)`; `upstream_links = upstream_bd_links(parent_srcs)`; `region = (parent,) + upstream_links`; `srcs = cell_boundary(.., region)`; `confine = region if upstream_links else parent` (T:2020-2024).
  3. `res = check(timing, srcs, peers, tail, req_guard, confine)`; pairing "common source"; if None: `res = check_bundled(...same...)`, pairing "bundled channel" (T:2025-2035). Both None -> `  {label:<22} {n:>2} links   nothing outside {parent} reaches its request -- not audited` (gap) (T:2036-2039).
  4. `upstream_lag = upstream_data_lag(timing, back, confine, upstream_links, srcs)` if bundled else 0; `margin, guard, t_e, t_l, pin, s = res[:6]`; `late_src = res[6]` if bundled else s; if upstream_lag: `margin -= upstream_lag; t_l += upstream_lag` (guard NOT recomputed) (T:2041-2048).
  5. `chain_ps = early(s, parent)[tail] - early(s, parent)[head]` if both present, else None (confine = the string parent, a different walk from step 3's) (T:2050-2053).
  6. `base` = first chain in `chains` order with `base.rpartition(".")[0] == parent` if n else None (T:2058-2059); `legacy = chain_ps / n if (chain_ps and n) else hop` (T:2060); `want, per, how = line_links(n, margin, link_ps.get(base), list(link_ps.values()), legacy)` (T:2061-2062).
  7. verdict: want > n -> `PAD to {want} -- VIOLATION`, problems += 1; want == 0 -> `0 links -- the request already trails without help`; want < n -> `tighten to {want}`; else `already exact` (T:2064-2072).
  8. Row (parsed): `  {label:<22} {n:>2} links {shown:>9}   req {t_e:>5}  peak {t_l:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`, shown = `f"{chain_ps} ps"` or `-` (T:2076-2079). Then (not parsed) `  {'':<22} latest peer: {inst(pin)}`; `priced at {per:.0f} ps/link ({how})` if want != n; `upstream link data lag: {upstream_lag} ps` if non-zero; `paired by common source: {s}` or the three bundled lines (`request from {s}`, `data    from {late_src}`); `paired through upstream link(s) {', '.join(upstream_links)} (common source {s | 'not shared'})` if upstream_links (T:2080-2099).
- Then for base in sorted(chains) whose parent was not a site: `  {base:<22} {len:>2} links   not an outgoing request -- see rule {H if base ends .uack else B or C}` (T:2101-2106).
- Cost: per site, an early and a late CONFINED walk per start in srcs (check walks both for every start; check_bundled early for all, late for all once one start reaches the tail), one more early(s, parent), late(ctl, confine) per upstream controller. Topology parts (site_peers, cell_boundary, request_sites) are (c).

## 20.3 H -- the acknowledge is released after every latch bit has closed (T:2108-2212)

Helpers:
- `latch_enables(edges, ctl)` -> list [(pin, arc)] (T:1307-1329): [] if inst(ctl) matches RE_BD_LATCH `\.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$` (search, T:1257); else every arc (dst, d) of ctl (list order) with dst an input pin of a latch instance; plus, if `dc = dc_link_of(ctl)`, for every arc (lt_in, d1) of ctl into an input pin of `dc.ctl.ult`, every (lt_out, d2) in edges[lt_in], every (dst, d3) in edges[lt_out] with dst a latch input: `(dst, d1+d2+d3)` appended (duplicates kept).
- `dc_link_of(p)` = group 1 of `^(.*?)\.ctl\.ub$` on inst(p), else None (T:1149, 1155-1158). `dc_node(edges, link, name)` = first key of edges (key order) with inst == `link.ctl.name` and is_output, else None (T:1161-1165).
- `latch_data_pins(back, insts, en_pins)` = {p in keys(back) : inst(p) in insts, not is_output(p), p not in en_pins, some driver s in back[p] with not is_const(s) and inst(s) != inst(p)} (T:1332-1342). A SET.
- `loop_wire(edges, inst)` = max w over arcs (d, w) out of `inst/O5` and `inst/O6` with d an input pin of inst; 0 if none (T:1345-1353).
- `out_max(p)` = max weight of p's out-arcs, 0 if none; `out_min(p)` likewise min (inline at T:2130, 2265, 2309, 2436, 2442, 2521, 2530).
- `ack_knob(base, ctl_inst)` (T:1266-1277): base -> `RE_ACK_CHAIN.match(base).group(1) + ".uack"` with RE_ACK_CHAIN `^(.*?)(?:\.(?:one|many\.stage\[\d+\])\.u)?\.uack$` (T:1260); else for suffix in (".ctl.u.u", ".ctl.ub"): ctl_inst ends with it -> same on `ctl_inst[:-len(suffix)] + ".uack"`; else None.
- `earliest_disturbance(timing, start, targets, skip, falls)` -> (hit, best) (T:1402-1436):
  ```
  best = {start: 0}; heap = [(0, start)]; hit = None
  while heap:
      t, s = heappop(heap)                       # (t, pin-string) order
      if t > best.get(s, t): continue
      table = (early_fall(s) if falls else early(s)) if s == start else early_any(s)     # unconfined
      for pin, d in table.items():
          at = t + d
          if pin in targets and (hit is None or at < hit): hit = at
          if pin in S and pin != s and not skip(pin) and at < best.get(pin, inf):
              best[pin] = at; heappush(heap, (at, pin))
  ```
  No early exit: every non-skipped state node reachable this way is labelled. `hit` and `best` (as a membership set) are unique whatever the pop/scan order (research/tools/ca_fast.py:889-897, which replaces it under CA_FAST: same values, scans only each table's stop entries and nearest target).

Steps:
1. `t_elem = sdf_delay_element(SDF) or 274` (T:2112) (also rule I's).
2. `ack_chains`: for (base, links) in chains (dict order) with base ending ".uack": `head, tail = chain_endpoints(..)`; for ctl in back.get(head): `ack_chains[ctl] = (base, head, tail)` (later base overwrites) (T:2113-2119).
3. `controllers = sorted(s in S : latch_enables(edges, s) non-empty)` (T:2120; Python str order = code-point = byte order for these ASCII names; every later `sorted` of names likewise); none -> `  no bd_latch in this design` (T:2121-2122).
4. Per ctl (sorted): `enables = latch_enables(edges, ctl)`, `en_pins`, `insts = {inst(p)}`, `label = inst(ctl)` (T:2124-2127);
   `t_en = max(d + out_max(p) for (p, d) in enables)` (T:2130-2131);
   `d_pins = latch_data_pins(back, insts, en_pins)`; empty -> `  {label:<40} {len(insts):>2} latch LUT(s)   no data input that anything drives -- nothing to hold`, next (T:2132-2136);
   `own(p) = inst(p) in insts` (T:2138-2139).
5. Line: dc = dc_link_of(ctl). dc: `base = dc + ".uack"` if in chains else None, `head, tail = chain_endpoints(chains[base])` or (None, None) (T:2141-2146). Muller: `base, head, tail = ack_chains.get(ctl, (None,)*3)` (T:2147-2148). `n = len(chains[base])` if base else 0 (T:2149).
6. `t_exit` = 0 if no tail; dc: `dc_ack_exit(timing, dc, tail, dc)` = `early(b, dc)[a] + early(a, dc)[tail]` with b, a = dc_node(dc, "ub"/"ua"), 0 if any missing (T:1168-1179); Muller: `early_fall(ctl, base[:-5]).get(tail, 0)` (confined to the link prefix) (T:2150-2155).
7. `t_int, reached = earliest_disturbance(timing, ctl, d_pins, own, falls = dc is None)` (T:2159-2160).
8. `t_ext`: for dp in d_pins (SET), for s in starts_reaching(back, dp, S) (SET), skip s in reached or own(s); `at = early(s).get(dp)` (unconfined); keep the first strict minimum of `t_exit + at`, `ext_src = s` (T:2166-2173).
9. `arrivals = [(t_int, "sender"), (t_ext, "outside")]` minus None entries; empty -> `  {label:<40} {len(insts):>2} latch LUT(s)   no path from this node back to its own data -- not audited` (gap), next (T:2174-2179).
10. `t_d, via = min(arrivals)` -- tuple min: on equal t, "outside" < "sender" wins (T:2180).
11. `guard = g(t_en)`; `margin = t_d - t_en - guard` (T:2181-2182). (Guard on the ENABLE time, not on t_d.)
12. `want, per, how = rule_h_links(n, margin, link_ps.get(base), list(link_ps.values()), t_exit, t_elem)` (legacy `t_exit / n` if n and t_exit else t_elem) (T:2187-2188); `knob = ack_knob(base, label)` (T:2189).
13. verdict (T:2190-2203): want > n -> base: `PAD to {want} -- VIOLATION`; no base, knob: `PAD to {want} -- VIOLATION (no DACK line routed; priced at {per:.0f} ps per link)`; neither: `VIOLATION -- no DACK line here to pad`; problems += 1. Else no base -> `ok`; want == 0 -> `0 links -- the sender is slow enough on its own`; want < n -> `tighten to {want}`; else `already exact`.
14. Row (parsed): `  {label:<40} {n:>2} links   enable {t_en:>5}  data {t_d:>5} ({via})  guard {guard:>4}  margin {margin:>6}   {verdict}` (T:2206-2208). Then `  {'':<40} data released at {ext_src}` if via == "outside"; `  {'':<40} priced at {per:.0f} ps/link ({how})` if base and want != n (T:2209-2212).
- Sources: early_fall(ctl) or early(ctl) per controller (unconfined, Dijkstra start); early_any(s) for every state node any controller's Dijkstra labels (cached per run: <= |S| walks); early(s) per external start of a latch data pin; one confined early_fall / two confined early per controller for t_exit.
- Cost: (a) walks as listed; plus per controller one Dijkstra over the state graph whose arcs are the stop entries of the walk tables, O(sum of table sizes scanned) per controller in the Python loop (it scans whole tables). The full-closure labelling is the dominant term; a port can precompute per state node its stop entries once and its nearest target per controller.

## 20.4 I -- the stage closes only after the data it holds has arrived (T:2214-2357)

`stage_delay_knob(up, ctl)` -> (knob, chain base) or None (T:1280-1304): `link_of(x)` = inst(x) minus suffix ".ctl.u.u" or ".ctl.ub", else None. up's link None -> None. `base = link + ".rdly"`. ms = RE_PIPE_STAGE `^(.*)\.many\.stage\[(\d+)\]\.u$` (T:1263) on up's link, mc on ctl's link (or ""): same pipe and mc index == ms index + 1 -> `(pipe + ".sdelay", base)`; ms -> `(pipe, base)`; else `^(.*)\.one\.u$` -> (group 1, base), or (link, base).

Steps:
1. `FF_all = fastfall_side_arcs(edges)` (T:2236). `i_early(up) = early(up)`, `i_lat(up) = {inst(p) : (p,_) in latch_enables(up)}`, cached (speed only, T:2242-2254).
2. Per ctl in controllers (sorted), with enables / en_pins / insts / label / d_pins as in H; skip silently if d_pins empty (T:2256-2263).
3. `t_close_rel = min(d + out_min(p) for (p, d) in enables)` (T:2265-2266).
4. `feeders = ∪_{dp in d_pins} {s in starts_reaching(back, dp, S) : s in S and inst(s) matches RE_BD_LATCH}` (T:2271-2274).
5. `ups = [up in controllers (sorted) : up != ctl, ctl in early(up), some f in feeders with inst(f) in i_lat(up)]` (T:2275-2277). Empty -> `  {label:<40} data enters from outside the design, or from no link stage that also requests -- not audited` (gap), next (T:2278-2281).
6. dc = dc_link_of(ctl). Per up in ups (T:2284-2319):
   - `t_rise = early(up)[ctl]`;
   - dc: `t_close = t_rise + t_close_rel`; Muller: `t_ack = early(ctl).get(up)`, `t_fall = early_fall(up).get(ctl)`, skip up if either None; `t_close = t_rise + t_ack + t_fall + t_close_rel`;
   - `own_lat = {inst(p) : latch_enables(up)}`; `l_up = late(up)`; for f in feeders with inst(f) in own_lat and f in l_up: `l_f = late(f)`; for dp in d_pins with dp in l_f: arrival `(l_up[f] + l_f[dp] + out_max(dp) + loop_wire(inst(dp)), dp)`; none -> skip up;
   - `t_data, dpin = max(arrivals)` (tuple max: ties -> larger pin string; order-free); `guard = g(t_data)`; `margin = t_close - t_data - guard`; keep the first strict minimum over ups (sorted order) as `worst = (margin, guard, t_close, t_data, up, dpin)`.
7. worst None -> `  {label:<40} no upstream node both requests and feeds this latch -- not audited` (gap) (T:2320-2323).
8. `knob = stage_delay_knob(up, ctl)`; `n = len(chains.get(knob[1], ()))` if knob else 0; `fast = knob and any(RE_LINK base of dst == knob[1] for (_, dst) in FF_all)`; `per = (1 if fast else 2) * t_elem` (int); `want = max(0, n - int(margin // per))` if margin >= 0 else `n + ceil(-margin / per)` (int // int floors; `/` true division) (T:2325-2335).
9. `owned = knob and knob[0].endswith(".sdelay")` (T:2340). Verdict (T:2341-2351): margin < 0 -> `PAD to {want} -- VIOLATION` if knob else `VIOLATION -- no request line between them to pad`, problems += 1; elif no knob -> `ok`; elif want < n -> `tighten to {want}` if owned else `{n - want} link(s) of slack on {knob[0]}`; else `already exact`.
10. Row (parsed): `  {label:<40} {n:>2} links   close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; next line (parsed for the knob): `  {'':<40} from {inst(up)}, latest bit {dpin}` (T:2354-2357).
- Sources: early(up), early_fall(up), late(up) per controller; late(f) per feeder latch output (unconfined). Cost: (a) walks + an O(|controllers|^2) pair scan (membership in early tables, topology-like (c)).

## 20.5 F -- a fast-fall line is flushed before its input can rise again (T:2359-2400; audit_fastfall T:728-800)

`link_pins(edges, back)` (T:712-725): over set(edges) ∪ set(back) (SET order): for RE_LINK instances, `output_of[inst] = p` (is_output; last wins), else `inputs_of[inst].append(p)`. `arc_of(a, b) = max(d : (b, d) in edges[a])`, None if none (T:736-737).

audit_fastfall(edges, back, chains, timing) -> rows (T:728-800):
1. `side_by_base[RE_LINK base of dst] += [(src, dst)]` for every FF arc (T:731-735).
2. Per base in sorted(side_by_base): `links = chains.get(base, [])`; `head, tail = chain_endpoints(links)`; `srcs = {src}`; `|srcs| != 1` or head/tail None -> row `(base, len(links), f"side taps from {len(srcs)} nets", None, None, None)` (T:740-747).
3. `src` = the tap net; `late = timing.late(src)` (unconfined); `fall = prev = None`, `t_flush = 0`. For i, inst in enumerate(links) (T:748-785):
   - `ins = inputs_of[inst]`, `out = output_of[inst]`; missing -> fall = None, stop;
   - for ip in ins with `arc = arc_of(ip, out)` not None, for sp in back[ip]: (i > 0 and sp == prev) -> ripple: `r = fall + (arc_of(sp, ip) or 0)`, ripple_in += r, cand += r + arc; elif sp == src -> tap: `w = arc_of(sp, ip) or 0`, tap_in += w, cand += w + arc; elif i == 0 and ip in late -> cand += late[ip] + arc;
   - no cand -> fall = None, stop;
   - if ripple_in and tap_in: `t_flush = max(t_flush, max(ripple_in) - min(tap_in))`;
   - `fall, prev = min(cand), out`; `t_flush = max(t_flush, fall)`.
4. `t_exit = timing.early_fall(src).get(tail)` (unconfined); fall None or t_exit None -> row reason `chain not traceable in the SDF` (T:786-790).
5. `t_back = shortest_to(edges, tail, src)` (full graph, through S); None -> reason `no path from the tail back to its input` (T:791-795).
6. `t_reuse = t_exit + t_back`; `guard = g(t_flush)`; row `(base, len(links), t_flush, t_reuse, guard, t_reuse - t_flush - guard)` (T:796-799). All values order-free (min / max).

main (T:2374-2400): header only if rows. Per row in order: margin None -> `  {base:<40} {reason} -- not audited` (gap), problems += 1; margin < 0 -> `  {base:<40} {n:>2} links   flushed {t_flush:>5}  reusable {t_reuse:>5}  guard {guard:>4}  margin {margin:>6}   VIOLATION`, problems += 1. Then the 3 smallest margins >= 0 (stable sort on margin over row order) with `   ok`; then `  {len(rows)} fast-fall lines audited; worst margin {m or 'n/a'} ps{' (' + base + ')' if any}`, worst = first strict minimum over rows with a margin.
- corner_audit ignores these log lines (section F skipped, CA:957) and takes each row with a margin as key `F {base}`, margin int, knob None, text `"%s %d links flushed %d reusable %d guard %d margin %d" % (base, n, t_flush, t_reuse, guard, margin)` (CA:975-980).
- Sources: per FASTFALL line one late(src), one early_fall(src) (unconfined), one Dijkstra (shortest_to, early exit). Cost (a); the per-stage scan is O(arcs of the line).

## 20.6 L -- the latch has followed its input before it can close again (bd_link_dc only) (T:2402-2455)

1. `dcs = [ctl in controllers (sorted) : dc_link_of(ctl)]`; header if non-empty (T:2412-2416).
2. Per ctl: `link`, `label = inst(ctl)`, `lt = dc_node(link, "ult")`, `ld = dc_node(link, "uld")`, enables, insts. lt or ld None or no enables -> `  {label:<40} controller incomplete in the SDF -- not audited`, problems += 1 (T:2417-2427).
3. `t_ld = early(lt, link).get(ld)`, `t_b = early(ld, link).get(ctl)` (confined to the link); None -> `  {label:<40} lt -> ld -> b path not routed -- not audited`, problems += 1 (T:2428-2433).
4. `t_close = t_ld + t_b + min(d + out_min(p) for (p, d) in enables)` (T:2436-2438).
5. `t_follow = max(late(lt, link).get(p, 0) + out_max(p) + loop_wire(inst(p)) for (p, _) in enables)` (T:2441-2445).
6. `guard = g(t_follow)`; `margin = t_close - t_follow - guard`; verdict `VIOLATION -- add LDN to this link` (problems += 1) if margin < 0 else `ok` (T:2446-2452).
7. Row (parsed): `  {label:<40} {len(insts):>2} latch LUT(s)   reclose {t_close:>5}  follow {t_follow:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}` (T:2453-2455). No knob.
- Sources: early(lt, link), early(ld, link), late(lt, link) per dc controller: 3 confined walks. Cost (a), small.

## 20.7 K -- the latch has captured its input before the request closes it (bd_link_dc only) (T:2457-2552)

1. Header if dcs (T:2472-2475). Per ctl in dcs: link, label, enables, en_pins, insts, d_pins (as H) (T:2476-2482).
2. `d_drivers = {s in back[dp] : dp in d_pins, not is_const(s)}`; `b_inputs = [p in keys(back) : inst(p) == inst(ctl), not is_output(p)]`; `outside = {s in back[p] : p in b_inputs, not is_const(s), not inst(s).startswith(link + ".")}` (T:2483-2488).
3. `shared(a, b)` = number of leading equal "."-separated components (T:2490-2496). `scored = sorted(((max(shared(inst(s), inst(d)) for d in d_drivers, default 0), s) for s in outside if not RE_DC_ACK.search(inst(s))), reverse=True)` with RE_DC_ACK `\.uack\.chain\.g\[\d+\]\.u$|\.ctl\.ua$` (T:1152, 2500-2504); `top = [s : (k, s) in scored, k == scored[0][0], k > 0]` (T:2505).
4. d_pins empty or `len(top) != 1` -> `  {label:<40} cannot tell the request from the acknowledge among b's inputs -- not audited`, problems += 1 (T:2506-2510).
5. `req_src = top[0]`; `t_req = early(req_src).get(ctl)` (unconfined); None -> `  {label:<40} {inst(req_src)} does not reach b -- not audited`, problems += 1 (T:2511-2517).
6. worst = first strict minimum over: (p, d) in enables (list order); `t_close = t_req + d + out_min(p)`; dp in d_pins (SET) with inst(dp) == inst(p); drv in back[dp] (SET), not const: `t_data = dict(edges[drv]).get(dp, 0) + out_max(dp) + loop_wire(inst(p))` (dict(): the LAST arc drv -> dp in list order); `guard = g(t_data)`; `margin = t_close - t_data - guard` (T:2518-2536).
7. None -> `  {label:<40} no data pin paired with the request -- not audited`, problems += 1 (T:2537-2541).
8. verdict: margin < 0 -> `VIOLATION -- the request from {inst(req_src)} needs {-margin} ps more lead`, problems += 1; else `ok` (T:2543-2548).
9. Row (parsed): `  {label:<40} {len(insts):>2} latch LUT(s)   close {t_close:>5}  data {t_data:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; then `  {'':<40} request {inst(req_src)}, latest bit {dpin}` (T:2549-2552). ORDER HAZARD: on a margin tie the printed close / data / bit follow set order (the margin does not).
- Sources: one early(req_src) per dc controller. Cost (a) + direct arc reads.

## 20.8 B -- the RAM boundary, against the vendor's own setup windows (T:2554-2624)

1. `rams = [inst : celltype[inst] contains "RAMB"]` (celltype order = SDF parse order) (T:2555); none -> `  no RAM in this design` (T:2559-2560).
2. `ram_ports = [(ram, "CLKARDCLK", T_SU, "usetup", "") for ram in rams] + [(ram, "CLKBWRCLK", T_SU_B, "usetup_b", " port B") for ram in rams if some non-const driver of ram/CLKBWRCLK in back]` (T:2561-2564). `ram_pins[ram]` = pins of ram among keys(back), back order (T:2566-2572).
3. Per port: `clk = ram/clkpin`; `payload = sorted({p in ram_pins[ram] : port(p) starts with a key of tsu})` (T:2574-2576); clk not in back -> `  {ram}: clock pin not driven?`, next (T:2577-2579).
4. `srcs = starts_reaching(back, clk, S)` (T:2580). `guard_of(p, t) = tsu[k] + SLACK + RAM_GUARD` for the first key k (dict order) with port(p).startswith(k), else `200 + SLACK + RAM_GUARD` (T:2582-2587). Flow: 566 / 737 / 532 + 400 = 966 / 1137 / 932, independent of t.
5. `res = check(timing, srcs, payload, clk, guard_of)` (unconfined) (T:2589): over s in srcs (SET), `t_e = early(s)[clk]` (skip s if absent), p in payload (sorted) with p in late(s): `margin = t_e - late(s)[p] - guard_of(p)`; first strict minimum (T:992-1010).
6. None -> 4 lines starting `  {ram}{tag}: no common source between the clock and the payload` (no margin; not counted) (T:2590-2594).
7. Else `state = ok | VIOLATION` (margin < 0: problems += 1); row (parsed): `  {ram}{tag}: clk {t_e} ps, latest payload {port(pin)} {t_l} ps, t_su {guard} -> margin {margin} ps  {state}` (T:2596-2601). Label = ram for BOTH ports (port B's first token is the ram name), so port B rows get key `B {ram} #2` (all port A rows print first). ORDER HAZARD: on a margin tie, t_e / t_l / guard / port follow `srcs` set order.
8. `  {'':<{len(ram)}}  both measured from {s}` (T:2605).
9. Setup line: first base in `chains` order ending with `setup_sfx` and with `ram.startswith(base.rpartition(".")[0] + ".")` (T:2607-2609). If found: nn = its length; `h, t = chain_endpoints`; `chain_ps = early(st)[t] - early(st)[h]` for the FIRST st in srcs (SET order) reaching both (and nn > 0), else None (T:2613-2618); `want, per, how = rule_b_links(nn, margin, link_ps.get(setup), list(link_ps.values()), chain_ps, hop)`; `  {'':<{len(ram)}}  sized for this route: {want} links (one link is {per:.0f} ps here, {how})` (T:2619-2624). Not parsed.
- Sources: early(s) and late(s) (unconfined) for every start in the clock pin's cone. Cost (a), |cone| walks per port.

## 20.9 C -- clock-to-out: the acknowledge must trail the read data (T:2626-2713)

1. `co = [base in chains (dict order) : base ends ".uco"]` (T:2629); none -> `  no clock-to-out line in this design` (T:2630-2631). Row ORDER follows `chains` order (part 10.14).
2. Per base: `links`, `head, tail = chain_endpoints(links)`; `parent = base.rpartition(".")[0]`; `own = [r in rams : r.startswith(parent + ".")]` (T:2633-2655).
   - len(own) > 1 -> `  {base}: {len(own)} RAMs inside {parent} -- cannot tell which one this line belongs to`, problems += 1 (T:2656-2660).
   - no ram or head None -> `  {base}: cannot pair with a RAM in its own instance ({parent})`, problems += 1 (T:2661-2666).
3. `srcs = starts_reaching(back, head, S)`; `best = min(early(s)[tail] - early(s)[ram/CLKARDCLK] : s in srcs reaching both)` (unconfined; order-free) (T:2667-2674); None -> `  {base}: no path from the RAM clock to the acknowledge` (not counted) (T:2675-2677).
4. `margin = best - T_CO - SLACK` = best - 2454 (no RAM_GUARD) (T:2678); `want, per, how = rule_c_links(len(links), margin, link_ps.get(base), list(link_ps.values()), best)` (legacy best / n, floor 1) (T:2679-2680); margin < 0: problems += 1 (T:2681-2683).
5. Row (parsed): `  {base}: {len(links)} links, ack trails the clock edge by {best} ps, t_co {T_CO} -> margin {margin} ps  {state}`; then `  {'':<{len(base)}}  sized for this route: {want} links (one link is {per:.0f} ps here, {how})` (T:2685-2688).
6. `hold_lb = 2 * best`; `worst_hold = max(T_HOLD.values()) = 667`; `hstate = ok` if hold_lb >= 667 else `TOO SHORT` (problems += 1); `  {'':<{len(base)}}  hold is bounded below by 2x that: {hold_lb} ps vs {worst_hold} ps needed  {hstate}` (no "margin" token: not a constraint) (T:2707-2713).
- Sources: early(s) per start in the uco head's cone. Cost (a).

## 20.10 D -- the select is stable before the request edge that samples it (T:2715-2834)

`orig_ports(cell)` = {"I<j>": "A<k>"} for k = 1..6 whose `X_ORIG_PORT_A<k>` fully matches `I\d+` (later k overwrites) (T:1693-1710).
`select_consumers(jpath)` (T:1713-1779): None if jpath missing; cells = canon_routed_cells(first module's cells); for each cell name (JSON order) matching `^(.*)\.(u(?:\$LUT\d+)?|uack|uj0|uj1)$`, `tag` with `$LUT\d+` stripped, `by_parent[parent][tag].append(name)`. For parent in sorted(by_parent):
- "u" and "uack" present: req = [`cn/ports["I0"]`], sel = [`cn/ports["I1"]`] over cn in tags["u"] (where present); both non-empty -> ("bd_steer", parent, req, sel);
- "uj0" and "uj1": over cn in tags["uj0"] + tags["uj1"]: req from I1, sel from I2 -> ("bd_mux", parent, req, sel).
A parent may yield both (steer first).

Steps:
1. `t_elem = sdf_delay_element(SDF)`; None -> 274 and `  element cost: no bd_delay chain in this design to measure, falling back to {t_elem} ps/link -- ...`; else `  element cost: {t_elem} ps per bd_delay link, measured off this route's own chains (median LUT arc + median hop)` (T:2723-2731). (No `or`: here a 0 stays 0.)
2. `consumers = select_consumers(jpath)` (jpath from step 20.0.3); None -> `  no routed netlist at {jpath} -- ... rule D did not run. This is a gap, not a pass.`; [] -> `  no bd_steer or bd_mux instance in this design` (T:2732-2738).
3. Per (kind, parent, req_pins, sel_pins) (T:2742-2750): best = None; for rp in req_pins (list order): `srcs = starts_reaching(back, rp, S) ∪ ⋃_{sp} starts_reaching(back, sp, S)`; `res = check_bundled(timing, srcs, sel_pins, rp, req_guard)` (unconfined: `t_e = min_s early(s)[rp]`, worst over s, p of `t_e - late(s)[p] - g(late(s)[p])`, T:1054-1073); keep the first strict minimum over rp.
4. `label = f"{parent} ({kind})"`; best None -> `  {label:<32} no source reaches both the select and the request that samples it -- not audited` (gap, not counted) (T:2751-2755).
5. `margin, guard, t_e, t_l, sel_pin, req_src, sel_src = best` (T:2756). t_e is a minimum and, since t + g(t) is strictly increasing, t_l and guard are fixed by the margin: the row's numbers are order-free; sel_pin / req_src / sel_src are not (set order on ties).
6. margin < 0: `need = ceil(-margin / t_elem)`; `pads[link] = max(..)` for `link` = RE_SEL_LINK `(?:^|\.)(ulink_[A-Za-z0-9_]+)\.` on req_src (PADS output only, not in the flow); verdict `PAD by {need} bd_delay element(s) ({t_elem} ps ea) -- VIOLATION`; problems += 1; `worst_pad = max(need)` (T:2770-2782). Else `slack = int(margin // t_elem)`; verdict `{slack} bd_delay element(s) ({t_elem} ps ea) of slack` if slack else `no slack, but not a violation` (T:2783-2786).
7. Row (parsed; label = parent): `  {label:<32} req {t_e:>5}  sel {t_l:>5}  guard {guard:>4}  margin {margin:>6}   {verdict}`; then `latest select pin: {sel_pin}`, `paired as one bundled channel (no common source):`, `  request from {req_src}`, `  select  from {sel_src}`, each prefixed `  {'':<32} ` (T:2787-2795).
8. `--select-pads` file: not in the flow (T:2796-2799). If worst_pad: 7 fixed text lines starting `  worst case would need SELECT_PAD (bdc/emit.py) >= {worst_pad} to clear this SCREEN on this route` (no "margin" token) (T:2800-2829). Nothing goes to `sized` (T:2830-2834).
- Sources: early(s) for every start in each request pin's + select pins' cones, late(s) for every one of them. Cost (a); the start sets are (c).

## 20.11 Tail and exit code (T:2836-2862)

> TARGET (60.2 b): rc >= 2 gates; rc 1 is 1 on every corpus round, clean ones included (D and raw A rows), so it cannot gate as it stands.

`--emit`: not in the flow. Then an empty line and either `{problems} boundary/boundaries do not meet their constraint as routed.` + 2 lines, rc 1, or `Every boundary meets its constraint on this route. ...` (3 lines), rc 0. rc 2 only from 20.0. problems counts: A/H `want > n`; I, B, C, D, F, L, K `margin < 0`; C hold TOO SHORT and unpairable lines; F / L / K `not audited` rows (A, H, I, D `not audited` rows are NOT counted). An exception (e.g. walk's RuntimeError) propagates out of CA.worker (only SystemExit is caught, CA:341-346).

## 20.12 Sources per run (the walks main asks for), by rule

| rule | walks (graph, sense, confine) | sources |
|---|---|---|
| A | early + late, confined to region / parent | every start of every request site's cell boundary (+ upstream link controllers) |
| H | early_fall / early (start), early_any (every labelled state node), early (external starts), confined early_fall / early for t_exit | ≈ all of S once (cached), + controllers, + external data starts |
| I | early, early_fall, late of each controller; late of each feeder latch output | controllers + latch outputs |
| F | late, early_fall from each tap net; one Dijkstra tail -> tap | FASTFALL lines |
| L | early x2 + late, confined to the link | dc controllers |
| K | early | dc controllers |
| B | early + late | every start in each RAM clock pin's cone |
| C | early | every start in each uco head's cone |
| D | early + late | every start in each select consumer's request and select cones |

All tables are cached in Timing per (start, confine) for the whole run, so a start shared between rules is walked once per graph. Every walk is one O(V+E) pass (part 10.10); the only non-walk super-linear pieces are H's per-controller Dijkstra over S (20.3) and I's controller-pair scan (20.4).

<!-- ===== spec/30_skew_arb.md ===== -->

# 30 -- rule E (cells/verify/skew.py) and rule J (cells/verify/arb_fork.py)

Flow configuration (CONVENTIONS): skew is imported by corner_audit's worker with `sys.argv = [prog, SDF]` (no flags;
research/tools/corner_audit.py:227-228), so every argv knob is at its default; env: BD_SKEW_AND_JOIN=1,
BD_SKEW_STEER_SELF=1, BD_SKEW_MUXN=1, BD_SKEW_E_JOIN unset. corner_audit then sets `skew.GUARD_LO, skew.GUARD_HI =
0.90, 1.10` and the same on arb_fork (research/tools/corner_audit.py:273-274), `skew.VERBOSE = True`
(research/tools/corner_audit.py:275), and runs `skew.main()` after `T.main()` in the same process, stdout+stderr captured
into `skew_log` (research/tools/corner_audit.py:348-354), then `arb_fork.main([sdf])` into `arb_log`
(research/tools/corner_audit.py:355-368), then `parse_logs` (research/tools/corner_audit.py:369).

Knobs not in the flow (one line each):
- `--osc` arc exclusion: not in the flow (OSC=[]; skew.py:134-138, 846-860).
- `--slack`: not in the flow (SLACK=0; skew.py:145-149).
- `--own-gate-laps-off-strict`: not in the flow (STRICT_LAPS=False; skew.py:155-157).
- `BD_SKEW_GATE_LAPS_OFF`: unset or "1" passes, anything else exits at import (skew.py:176-178). GATE_LAPS_OFF=True always (skew.py:173).
- `--e-join` / BD_SKEW_E_JOIN: not in the flow (E_JOIN=False; skew.py:199-202); e_join_credit / e_join_chains / ej_* (skew.py:655-716, 1041-1213, 1408-1414) are never called; `jn`, `wjn` stay None.
- `BD_SKEW_E_JOIN_DEBUG`: not in the flow (skew.py:203).
- `--select-pads`: not in the flow (PADS=None; skew.py:213-216, 1622-1625).
- walk() `floor` / `fhit`: E_JOIN only (skew.py:417-421, 576-578); None in the flow.
- walk() `_resume`: CA_FAST only (skew.py:471-477): levels 0..n-1 handed back as computed; exact, no result change.
- `_WALKC` (cells/verify/_walkc.c): the same loop compiled, "same arcs in the same order, so the same tables,
  predecessors and seeds" (skew.py:454-460; cells/verify/_walkc.c:1-16); returns None (then the Python loop runs) when it
  cannot represent the input or exceeds `cap`. Spec = the Python loop. _walkc.c:884-1001 is a usable C reference.
- CA_TRIM: no branch in skew.py / arb_fork.py; it only changes the graph via corner_audit's false_arcs wrapper
  (research/tools/corner_audit.py:248-271).

## 0. Inputs and the graph

- SDF = argv[1] = the corner SDF path (skew.py:217-220, 224). jpath = SDF.with_name(SDF.stem + "_routed.json")
  (cells/verify/tighten.py:1654-1655, returned by false_arcs).
- `edges, celltype, n_io, n_ic = T.parse_sdf(SDF)` (skew.py:826). In the flow T.parse_sdf is corner_audit's wrapper:
  chain arcs scaled `w = int(round(w * f))` (round half-even) per spec['scale'] (research/tools/corner_audit.py:279-314).
  E(u) = edges[u], ordered list of (v, w), w int >= 0 (regexes take `\d+`: cells/verify/tighten.py:309, 314).
  `edges` is a defaultdict(list) (cells/verify/tighten.py:483): key order = first appearance of the src pin in the parse.
- false arcs: `dead, jpath = T.false_arcs(edges)`; if dead: prune in place, keeping each list's order and every key
  (cells/verify/tighten.py:1571-1578); if `|T.storage_nodes(edges)|` changed -> stderr "ABORT: pruning removed a feedback
  loop", return 2 (skew.py:833-840).
- `sites = T.select_consumers(jpath)`; None (no JSON) -> stderr message, return 2 (skew.py:862-866).
- S = `stops = T.storage_nodes(edges)` (skew.py:868): the SET of output pins with an arc to an input pin of their own
  instance (cells/verify/tighten.py:568-580). **ORDER HAZARD**: S's iteration order (CPython 3.12 str-hash set order,
  PYTHONHASHSEED=1, built in edges order) is read by walk() (§1.4).
- AND = AND_NODES = {o in S : RE_CTREE_C.search(o)}, RE_CTREE_C = `\.g[234]\.u\.u/O[56]$` (skew.py:243-245, 869-873).
  Membership only.
- side = `T.fastfall_side_arcs(edges)` (set of (src, dst); cells/verify/tighten.py:378-386, 327-361);
  `early_edges = {src: [(d, w) in E(src) order if (src, d) not in side] for src in edges order}` (skew.py:352-356, 874-875).
- `_incoming(edges, stops)` (skew.py:338-349, 882):
  - binc[d] = list of (s, w), appended iterating edges keys in order, then each E(s) in order (so binc order = parse
    order of the arcs into d). binc is built from the FULL pruned graph, not early_edges.
  - srcs_of[d] = set of s (membership/size only; order never read).
  - feed = {(o, ip) : o in S, (ip, _) in binc[o], o in srcs_of[ip]} -- a storage node's own feedback input. Membership only.
- Request graph (lap cut, skew.py:804-811, 994): sel_pins = {c[4] for c in checks if c[0] == "bd_steer"};
  `req_edges = {p: a for p, a in early_edges.items() if p not in sel_pins}` (key dropped: such a pin is reached, never
  expanded). bd_mux / bdc_muxn select pins keep their arcs.
- `fwd(x, longest, term)` = walk(edges if longest else req_edges, S, binc, feed, x, longest, term) (skew.py:884-889).

## 1. walk(Ew, S, binc, feed, x, longest, term) (skew.py:407-589)

Returns (out, pred_out): lists, one entry per crossing level k = 0..; out[k] = {pin: arrival (int ps rel. to x)},
pred_out[k] = {pin: (k', pin') or None}. better = `>` if longest else `<` (strict) (skew.py:422). K = 6 (skew.py:247).
cap = |keys(Ew)| + 1 (skew.py:461).

1. seeds = [(x, 0, None)] (ordered map pin -> (value, pred)) (skew.py:463).
2. For lvl = 0..K (skew.py:478):
   1. tab, pred := copies of seeds in seeds order; seeded := keys(seeds); frontier := keys(seeds) as a list; done := {}
      (skew.py:482-486).
   2. FIFO label-correcting passes while frontier non-empty (skew.py:487-541):
      - passes += 1; if passes > cap: raise CombinationalCycle(min(frontier) by str order) (skew.py:488-490).
      - nxt := []; for pn in frontier, in order: tv := tab[pn]; if done[pn] == tv: skip; done[pn] := tv
        (skew.py:492-496). For (d, w) in Ew.get(pn, []) in list order (skew.py:498):
        - skip if (pn, d) in feed (skew.py:499-500); skip if d in seeded (skew.py:516-517);
        - v := tv + w; if d not in tab or better(v, tab[d]): tab[d] := v (new keys appended), pred[d] := (lvl, pn);
          and if d not in S and not (term and d.startswith(term)): nxt.append(d) (duplicates allowed)
          (skew.py:518-540).
      - frontier := nxt.
      Note: tv is read at expansion time (Gauss-Seidel within a pass); a pin is appended to nxt on every strict
      improvement; `done` dedups by value. A stop, or a pin under `term`, is RECORDED (tab/pred) but never expanded.
   3. out.append(tab); pred_out.append(pred) (skew.py:542-543).
   4. Crossing seeds for level lvl+1 (skew.py:544-586): seeds := {}. For o in S **in S's iteration order** (the code
      visits only o with some input pin in tab, sorted by S-position: skew.py:327-335, 545-550; identical to visiting all
      of S in order, cells/verify/_walkc.c:963-966):
      - skip if o == x or (term and o.startswith(term)) (skew.py:551-552).
      - I(o) := [(ip, arc) in binc[o] order : (o, ip) not in feed and ip in tab].
      - if not longest and o in AND: if I(o) non-empty: seeds[o] := (max over I(o) of tab[ip] + arc,
        (lvl, the FIRST ip attaining it in binc order)) (strict `>`; skew.py:553-575). (floor: E_JOIN only, skew.py:576-578.)
      - else: seeds[o] := best (min if shortest, max if longest) of tab[ip] + arc over I(o), pred (lvl, first ip in binc
        order attaining it) (strict better; skew.py:580-586).
   5. if seeds empty: break (skew.py:587-588).
3. return (out, pred_out) (skew.py:589).

Properties a port must keep:
- A stop o is in out[lvl] at its in-level arrival (relaxed like any pin: OR, min/max) AND, if seeded, in out[lvl+1] at
  its seed value (AND nodes on the shortest walk: max of reached inputs). level_at reads the first.
- The launch x is never re-seeded (o == x) and never expanded after level 0 (x in S, or x seeded at 0).
- Arrival values are order-independent (unique shortest/longest values over the level DAG). **Predecessors are not**:
  on a tie (two distinct pn giving the same final tab[d]), pred[d] is whichever relaxation reached that value first in
  the FIFO sequence above, which depends on frontier order, hence on seeds order, hence on S's set order
  (**ORDER HAZARD**). Without a tie, pred[d] is the unique argbest in-neighbour (each expandable pin is expanded at its
  final value), so a port may use topological DP per level and fall back to exact FIFO emulation only when a tie occurs
  on a chain that is read (§3, §5).
- Seed tie-break is binc order (deterministic, no hazard).
- Level key sets (which pins appear at which level) are topology-only; values and preds depend on weights.
- Abort: only a positive-weight cycle of non-stop pins reachable inside a level on a longest walk can exceed cap
  (weights >= 0; strict improvement). The exception aborts all of rule E (§4.6).

`CombinationalCycle(Exception)` (skew.py:230-237): carries the min frontier pin; caught in one_check -> ("abort", launch,
pin) (skew.py:1349-1350), or swallowed in the steer-self branch (skew.py:1378-1379).

Index helpers (`_cache`, `_feed_srcs`, `_stop_index`, skew.py:311-335): memo only, no semantics.

## 2. Table readers (skew.py:749-801)

- level_at(levels, pin) = (levels[k][pin], k) for the FIRST k with pin in levels[k], else None (skew.py:749-756). i.e.
  the fewest-crossings level, not the best value over levels.
- level_get(levels, k, pin) = levels[k].get(pin) (skew.py:759-761); level_item = levels[k][pin] (skew.py:764-766).
- path_to(pred_out, k, node) (skew.py:769-801): chain = [(k, node)], follow p = pred_out[k'][n'] until None; if a
  (k', n') repeats -> return None (pointer cycle) (skew.py:794-795); return chain reversed (launch first). Length <=
  sum of table sizes; O(length).

## 3. back_reach(pin, srcs_of, feed, binc, S) (skew.py:719-746) -- topology only

seen := {pin: 0}; cur := {pin}. For k = 0..K: BFS backwards from cur over srcs_of without crossing storage: for each
pn, s in srcs_of[pn]: skip if (s, pn) in feed or s in seen; seen[s] := k; if s not in S continue BFS from s
(skew.py:725-736). Then cur := {ip : o in (this level's visited) ∩ S, (ip, _) in binc[o], (o, ip) not in feed, ip not in
seen}, seen[ip] := k + 1 (skew.py:737-743); stop if cur empty. Result values = minimal crossing count; order-independent.
Cost (c): O(V + E) per pin, no weights; reusable for every corner / line / round of one route (ca_fast memoizes it:
research/tools/ca_fast.py:721-722).

## 4. main() (skew.py:821-1645)

### 4.1 Select gates (checks) -- topology only, from the routed JSON

select_consumers(jpath) (cells/verify/tighten.py:1713-1779): cells = canon_routed_cells(first module's cells)
(cells/verify/tighten.py:1744-1745, 461-479). Group names matching `^(.*)\.(u(?:\$LUT\d+)?|uack|uj0|uj1)$` by parent,
tag with `$LUT\d+` stripped (cells/verify/tighten.py:1747-1756). For parent in sorted order:
- "u" and "uack" present -> ("bd_steer", parent, req = [cn/ports[I0]], sel = [cn/ports[I1]]) over the "u" cells in cells
  order, ports = orig_ports(cell) (X_ORIG_PORT_A<k> = "I<n>" -> "A<k>"; cells/verify/tighten.py:1693-1710).
- "uj0" and "uj1" -> ("bd_mux", parent, req = I1 (ctl_req) pins, sel = I2 (s) pins) over uj0 then uj1 cells.
- kept only if req and sel both non-empty (cells/verify/tighten.py:1758-1779).

checks (skew.py:971-980): per site, by_cell[inst(q)]["req"] = q for q in reqs, ["sel"] for sels (last wins); for cell in
sorted(by_cell): if both: checks.append((kind, parent, cell, req pin rp, sel pin sp)).

MUXN=1 (skew.py:985-991): `muxn_sites, notes = T.muxn_decode_sites(jpath) or ([], [])`
(cells/verify/tighten.py:1782-1885): parents p (sorted) with `p.uj<k>.u` for k = 0..n-1, n >= 3, `p.uor`, all `p.ua<k>.u`;
decode LUT of k = driver of uj<k>'s logical-I1 net; it must be a SLICE_LUTX in p with a recorded permutation whose
function is ONE minterm; req net = the single positive literal of sel[0]; per k: the request pin (exactly one pin on
req_net, positive in the minterm) and the index pins (others it depends on, `sorted()` by pin name) -> site
(p, decode cell, rp, [sp...]); any failure -> a note "<p> (bdc_muxn, n inputs): <why> -- its select decode is not
checked", no site. Each (rp, sp) -> checks.append(("bdc_muxn", p, f"{cell}|{port(sp)}", rp, sp)); muxn_pairs += 1.
checks order = select_consumers rows, then muxn rows (k order, index pins sorted).

### 4.2 (5) steer-self producers (STEER_SELF=1) (skew.py:896-908) -- topology only

ctree_nodes = AND set recomputed (same regex). outs_of[inst(q)] = [q in binc key order if T.is_output(q)].
For (p, head, tail, links) in T.request_sites(edges, srcs_of, T.find_chains(edges)) (cells/verify/tighten.py:1099-1133;
insts sorted): ins = {ip : q in outs_of[p + ".uor"], (ip, _) in binc[q], (q, ip) not in feed}; if |ins| == 1:
ops[p] = tail. UNSURE / **ORDER HAZARD**: request_sites picks a cell's chain by `next(b for b in chains if
b.rpartition(".")[0] == parent)` over find_chains' dict, whose order comes from a set of pins
(cells/verify/tighten.py:1078-1088, 1123); it changes `tail` only if a `.uor` parent owns two chain bases.

steer_self_site(rp, sp) (skew.py:910-934) -> (J, wj, P, via) or None:
- drv = srcs_of[rp] must have exactly 1 element J, J in ctree_nodes; wj = [w : (d, w) in early_edges[J], d == rp];
  srcs_of[sp] must have exactly 1 element, dinst = its instance; wj non-empty.
- P = longest p in ops with dinst.startswith(p + ".") (unique: equal-length prefixes are equal strings).
- P -> (J, min(wj), P, ops[P]); else RE_LATCH_OUT (`^(.*?)\.lat\.`, skew.py:93) matches dinst -> (J, min(wj), None,
  None); else None.

### 4.3 one_check(kind, parent, cell, rp, sp) (skew.py:1219-1428)

1. br = back_reach(rp), bs = back_reach(sp) (skew.py:1221).
2. cand = sorted([(bs[q], br[q], q) for q in both, q in S, not T.is_const(q)]) -- ascending (select crossings, request
   crossings, pin name); T.is_const: instance in {"$PACKER_GND_DRV", "$PACKER_VCC_DRV"} (skew.py:1231-1234;
   cells/verify/tighten.py:919-923). Deterministic.
3. launches = [q of cand[:4]]; names = set of cand pins. (3): k0 = cand[0][0]; for (ks, _, q) in cand while ks == k0:
   m = RE_LATCH_OUT.match(inst(q)); cnode = m.group(1) + ".ctl.u.u/O6"; if m and cnode in names and cnode not in
   launches: append cnode, added.add(m.group(1)) (skew.py:1285-1297). Topology only.
4. ss = steer_self_site(rp, sp) (skew.py:1330); own = parent + "." (skew.py:1333).
5. For launch X in launches order (skew.py:1336-1419):
   - lap = (kind == "bd_steer") (lap_launch with STRICT_LAPS off; skew.py:814-818, 1337-1338).
   - walks: (X, shortest, term = own if lap else None) and (X, longest, None), via an LRU cache (64 entries; memo only)
     keyed (X, longest, term) (skew.py:1006, 1339-1352). Both are computed before anything is read: a
     CombinationalCycle in either -> return ("abort", X, pin).
   - e = level_at(out_f, rp), l = level_at(out_t, sp); if either None: next launch (skew.py:1353-1356).
   - (5) steer-self, if ss and RE_LATCH_OUT matches inst(X) as mx and cn = mx.group(1) + ".ctl.u.u/O6" in S
     (skew.py:1358-1385): (J, wj, P, via) = ss; inside = (mx.group(1) + ".",) + ((P + ".",) if P); joins = {n in
     ctree_nodes : P and inst(n).startswith(P + ".ujoin.")}; walks (cn, shortest, None) on req_edges and (cn, longest,
     None) (cache; CombinationalCycle -> fl = None); fl = self_request_floor(ce_out, ce_pred, cl_out, J, X, ...):
     - lx = level_at(cl_out, X); None or lx[1] != 0 -> None (skew.py:621-623).
     - for (ip, arc) in binc[J] order, (J, ip) not in feed: r = level_at(ce_out, ip) (skip None); chain =
       path_to(ce_pred, r[1], ip) (skip None or len < 2); nodes = chain pins; skip if via and via not in nodes; reject
       if any n in nodes[1:-1] has an instance not starting with some prefix in inside, or n in S and not (n in joins
       and n != J); best := (r[0] + arc, ip, r[1], chain) if best None or r[0] + arc > best[0] (strict: first in binc
       order) (skew.py:627-649).
     - -> (best[0] - lx[0], lx[0], ip, r[1], chain) (skew.py:650-652).
     If fl and fl[0] + wj > e[0] (strict): e := (fl[0] + wj, fl[3] + 1); note := (J, ip, cn, fl[0] + lx0, lx0, chain +
     [(fl[3]+1, J), (fl[3]+1, rp)]) (skew.py:1380-1385). Then tc := -lx0; g := GL*(e0 - tc) - GH*(l0 - tc) (float);
     if worst None or g < worst.g (strict, first wins): worst := (g, e0 - l0, X, e0, e1, l0, l1, tc, note path);
     continue (skew.py:1386-1394). tc is NOT clamped here.
   - otherwise (skew.py:1404-1419): tc := min(divergence(...), e0, l0) where divergence (skew.py:938-959): pr =
     path_to(pred_f, e1, rp), ps = path_to(pred_t, l1, sp); either None -> 0; n = length of the longest common prefix
     of pr and ps as (level, pin) tuples; n == 0 -> 0; else out_f[pr[n-1].level][pr[n-1].pin] (read from the
     SHORTEST walk's table). g := GL*(e0 - tc) - GH*(l0 - tc) (float, not truncated). If worst None or g < worst.g:
     worst := (g, e0 - l0, X, e0, e1, l0, l1, tc, path_to(pred_f, e1, rp) or []).
6. worst None -> ("orphan") (skew.py:1420-1421); else row (raw = e0 - l0, kind, parent, cell, rp, sp, X, t_req = e0,
   k_req = e1, t_sel = l0, k_sel = l1, t_c = tc, req_path) (skew.py:1422-1428); note (if binding) goes to
   floored[(parent, cell)].

GL, GH = GUARD_LO, GUARD_HI = 0.90, 1.10 (float('0.90'), float('1.10')) in the flow; module defaults 0.772/1.155
(skew.py:303-304) are overwritten (research/tools/corner_audit.py:273).

### 4.4 Gate loop and rows (skew.py:1430-1490)

- Gates in checks order; first "abort" -> print the ABORT block and return 2 (no rows printed at all) (skew.py:1435-1450).
  (CA_FAST: `_CHECK_MEMO` memoizes one_check per gate on what it read: skew.py:1431-1432,
  research/tools/ca_fast.py:715-720 -- exact.)
- orphan rows -> orphan list (count printed only).
- gm = guarded(t_req, t_sel, t_c) = **int(GL * (t_req - t_c) - GH * (t_sel - t_c))**, int() truncates toward 0
  (skew.py:1478-1481). Port: IEEE double, two products then one subtraction, no FMA contraction. Note gm of a float in
  (-1, 1) is 0 and counts as violated.
- row tuple R = (gm, raw, kind, parent, cell, rp, sp, launch, t_req, k_req, t_sel, k_sel, t_c, req_path).
- MUXN dedupe (skew.py:1482-1487): for rows of kind "bdc_muxn", per rp keep the row with the smallest (gm, raw), strict
  `<` (ties: first in checks order, i.e. the first index pin in sorted pin order); rows := non-muxn rows + kept muxn rows.
- rows.sort() on the whole tuple (ascending; req_path compared as a list of (int, str)) (skew.py:1488).
- bad = rows with gm <= 0; short = gm <= SLACK (= 0) (skew.py:1489-1490).
- return 1 if bad else 0 (skew.py:1645).

### 4.5 req_knob (skew.py:1527-1551)

last_stage[link] = max stage index i over instances of srcs_of keys matching RE_PIPE_STAGE `^(.*?)\.many\.stage\[(\d+)\]\.u(?:\.|$)`
(skew.py:87, 1527-1531). req_knob(path): for (_, pin) in reversed(path): inst = instance; mk = RE_REQ_SIDE
`^(.*?)(?:\.many\.stage\[(\d+)\]\.u)?\.(?:rdly|ctl)\.` .match(inst) (lazy group 1, greedy optional stage);
if None: return None if T.RE_SEL_LINK `(?:^|\.)(ulink_[A-Za-z0-9_]+)\.` or T.RE_SEL_LINK_STRUCT `^(.*?)\.(?:ctl|one|many)\.`
searches inst (cells/verify/tighten.py:249, 263), else continue; link, stage = groups; if stage and int(stage) !=
last_stage.get(link, int(stage)): None; return link.rpartition(".")[2] if "." in link else link (skew.py:1540-1551).

### 4.6 Printed output (skew_log) and what parse_logs reads

Header (skew.py:827-828, 872-873, 996-997):
```
rule E       {SDF}
             {n_io} cell arcs, {n_ic} routed net delays
             --and-join: {|AND|} positive C-element node(s) wait for their last reached input on the request walk
             lap cut: no request walk leaves the checked gate, nor any of {|sel_pins|} bd_steer select pin(s) by its select -> output arc
```
Summary (skew.py:1501-1519), after all gates: `             {len(checks) - muxn_pairs + len(muxn_sites)} select gates,
{len(rows)} measured, {len(bad)} violated`; `             --muxn: {len(muxn_sites)} bdc_muxnN decode LUT(s) in
{#distinct parents} mux(es), {muxn_pairs} (request, index) pin pair(s); a LUT's row is its worst pair`; each muxn note
indented 13; `             guardband {GL:.3f}*req vs {GH:.3f}*sel, from hw/README.md's five measured rings`;
`             element cost: {elem_src}` (t_elem = T.sdf_delay_element(SDF) of the unscaled file, fallback 274;
skew.py:1492-1500); if orphan: `             {len(orphan)} gate(s) share no launch with their own select within 6
crossings -- not checked`; `             --steer-self: {ss0} gate(s) whose request C-element can carry the select's own
channel request; {ss1} latch launch(es) bounded by it, binding at {ss2} gate(s)` (ss0 = gates with ss, ss1 = floored
launches, ss2 = rows bound by a note; skew.py:1331-1332, 1381, 1422-1424).

Per row, all rows (VERBOSE), in sorted order (skew.py:1553-1614):
```

  {flag} {kind} {parent}                      flag = "VIOLATED" if gm <= 0 else "ok      " (SLACK 0)
           launch {launch}
           divergence point {t_c} ps in (shared, not guarded)
           req  {rp}
                earliest {t_req} ps, {k_req} storage crossing(s)
           sel  {sp}
                latest   {t_sel} ps, {k_sel} storage crossing(s)
           margin {raw:+d} ps raw, {gm:+d} ps guarded[   the request beats its own select   if gm <= 0]
```
With a steer-self note the divergence line is `divergence point {t_c} ps in (the select source's C node, before the
launch: both legs guarded from it)` followed by `           request bound (--steer-self): {J} waits for the select's
own channel request {ip},` and `                {floor + l_cx} ps after {cn}; the launch follows that C node by at most
{l_cx} ps` (skew.py:1572-1578). For gm <= 0: knob = req_knob(req_path); None -> (parent, launch) to unattributed; else
`           fix: {need} more bd_delay element(s) on {knob} ({t_elem} ps ea, derated to {int(t_elem * GL)})`, need =
math.ceil((0 - gm) / (t_elem * GL)) (skew.py:1604-1614; t_elem == 0 would raise ZeroDivisionError -- UNSURE if reachable).
Then per unattributed: `  {parent}: launch {launch}: no link's DELAY is on the measured request path,` /
`    so no knob is attributable -- reported, not padded` (skew.py:1616-1621), and if bad the fixed 3-paragraph text
(skew.py:1627-1644).

parse_logs (research/tools/corner_audit.py:981-1015): a block opens at `^  (VIOLATED|SLACK   |ok      ) (\S+) (\S+)$`
(kind, parent) and closes at the next opener or a blank line; inside, stripped lines starting `launch ` -> launch
(token 2), `divergence point` -> tc = int(token 3), `req ` -> rp, `sel ` -> sp, `earliest` -> tr = int(tok 2), kr =
int(tok 4), `latest` -> ts, ks, `margin ` -> raw, g via `margin ([+-]\d+) ps raw, ([+-]\d+) ps guarded`, `fix:` ->
knob = ` on (\S+) \(`. Emits key "E {rp}" (duplicate keys get " #2", " #3" in print order: corner_audit.py:945-949)
= {rule "E", margin g, raw, knob (None unless a fix line), text "{kind} {parent} req {rp} {tr} ps ({kr} x) sel {sp}
{ts} ps ({ks} x) launch {launch} tc {tc} raw {raw:+d} guarded {g:+d}"}. rp is unique per row (one request pin per
checked cell; muxn rows deduped by rp), so print order does not reach parse_logs' keys.
report.txt "gaps" (base run): skew_log lines containing "not checked" or "no knob", stripped
(research/tools/corner_audit.py:1726-1727). skew.log = skew_log verbatim (research/tools/corner_audit.py:1185-1188).

## 5. Rule J: arb_fork.main([sdf]) (cells/verify/arb_fork.py)

> TARGET (60.2 c): a kernel J row below 0 gates (negative_sized.tsv, fix "unfixable"); sides per corner OPEN (60.3).

Inputs: the corner SDF FILE re-read line by line (not corner_audit's scaled/cut graph) and `<stem>_routed.json` beside
it (arb_fork.py:53-54). Hence J is a per-corner constant; CA_FAST forks copy the base run's rc and log
(research/tools/corner_audit.py:355-358, 1176). Any exception outside the per-client try (no JSON, no top module) ->
corner_audit prints `arb_fork raised {Type}: {msg}`, rc 2, no J rows (research/tools/corner_audit.py:365-367).

- top = modules with truthy attributes.top, cells = top[0]["cells"] RAW (no canon_routed_cells; contrast
  select_consumers' first module) (arb_fork.py:55-57).
- SDF scan per line (arb_fork.py:59-72): if `\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):` -> ic[(unesc src, unesc dst)] =
  int(first number) (dict: LAST occurrence wins); elif `\(INSTANCE\s+(\S*?)\)` -> inst = unesc; elif
  `\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):` and inst non-empty -> io[(inst, in, out)] = int (ports not unescaped; last
  wins). unesc removes every backslash. No split_c folding (contrast cells/verify/tighten.py:490-529).
- routes[bits[0]] = first netname (JSON order) with non-empty bits and a ROUTING attribute (arb_fork.py:74-78).
- driver[b] = (cell, port) for every output-port bit (last writer in cells/port order wins); fanout[b] += 1 for every
  non-output port bit (arb_fork.py:119-126). pins(cn) = {input port: its first bit} (port_directions order;
  arb_fork.py:128-131). out_bit(cn) = first of O6, O5, O that is an output port -> (port, first bit) (arb_fork.py:133-138).
- arbs = sorted(cn[:-len(".ustate$LUT6")] for cells ending ".ustate$LUT6") (arb_fork.py:140).
- Per a, st = a + ".ustate$LUT6", q = out_bit(st) bit; per (k, gcell) in ((1, a.ugrant$LUT5), (2, a.ugrant$LUT6)),
  ua = a.ua{k}.u (arb_fork.py:145-149), inside try (KeyError, StopIteration, ValueError -> print
  `  {a} client {k}: NOT RESOLVED ({Type} {e}) -- a gap, not a pass`, gaps += 1; arb_fork.py:150-174):
  - gport, g = out_bit(gcell); if gcell ends "$LUT5" and "O5" in its connections: ("O5", connections.O5[0]).
  - common = (set(pins(ua).values()) & set(pins(st).values())) - {q, g}; ext = [b in common if driver.get(b, ("",
    ""))[0].startswith(a + ".") is False] (undriven / constant bits included); a0 = min(ext, key=fanout[b])
    (ValueError if empty). **ORDER HAZARD**: on a fanout tie the first in `common`'s CPython set order wins (int bits:
    hash = value; str bits "0"/"1": hash-seed dependent).
  - src = f"{driver[a0][0]}/{driver[a0][1]}"; ua_a0, ua_g, st_a0, g_q = first input port (pins() order) of ua / ua / st
    / gcell whose bit is a0 / g / a0 / q.
  - d_ua = ic[(src, ua/ua_a0)], d_st = ic[(src, st/st_a0)].
  - c = shared_ps (arb_fork.py:106-117): pa, pb = route_path(a0, ua), route_path(a0, st); either falsy -> 0; n = common
    prefix length; hops = max(len - 1, 1) each; shared = max(n - 1, 0); **c = int(min(d_ua * shared / hops_a, d_st *
    shared / hops_b))** (true division, trunc).
    route_path(bit, cn) (arb_fork.py:80-104): r = routes[bit], bel = NEXTPNR_BEL (needs "/"; `site, lut =
    bel.split("/")`, ValueError if 3+ parts); f = r.split(";"); for i in range(0, len(f) - 2, 3): parent[f[i]] =
    f[i+1].split("->")[0] if "->" in f[i+1] else None (dict, first-insertion position, last value); hits = keys
    matching `^SITEWIRE/{re.escape(site)}/{lut[0]}[1-6]$`, need exactly 1; follow parent from it until None or a repeat;
    return reversed. UNSURE whether pip-name prefixes equal wire names on real routes; a port must replicate the string
    ops, not interpret them.
  - late = d_ua + io[(ua, ua_a0, "O6")]; early = d_st + io[(st, st_a0, "O6")] + ic[(st/O6, gcell/g_q)] + io[(gcell,
    g_q, gport)] + ic[(gcell/gport, ua/ua_g)] + io[(ua, ua_g, "O6")] (arb_fork.py:167-170).
  - **margin = int(GL * (early - c) - GH * (late - c))**; ok = margin > 0 (on the truncated int) (arb_fork.py:175-177).
  - row: `  {'ok      ' | 'VIOLATED'} {a} client {k}: A0 late {late} ps, grant early {early} ps, shared {c} ps, raw
    {early - late:+d}, guarded {margin:+d}` (arb_fork.py:178-179).
- Header: `rule J       {sdf}` / `             {len(arbs)} bd_arbiter(s); guardband {GL}*early vs {GH}*late past the
  shared part of A0's route` (repr floats: 0.9, 1.1) (arb_fork.py:141-143). Exit 1 if any violated, else 2 if any gap,
  else 0 (arb_fork.py:180-187).
- parse_logs: `^  (?:ok      |VIOLATED) (\S+) client (\d+):.*guarded ([+-]\d+)` -> key "J {a} c{k}", margin int,
  knob None, text = stripped line (research/tools/corner_audit.py:1016-1019). NOT RESOLVED lines give no constraint.

## 6. COST

Notation: V, E pins / arcs; G = |checks|; L_g = |launches(g)| <= 4 + |added_g| (|added_g| = links with a latch output
at the minimal select level whose C node is also a candidate; skew.py:1286-1297); W = distinct walk keys.

| computation | class | bound |
|---|---|---|
| graph prep: false arcs, S, AND, feed, binc/srcs_of, side arcs, lap cut | (c) topology (weights only copied) | O(V+E) per route |
| select_consumers, muxn_decode_sites, checks, ops, last_stage | (c) JSON / names | once per route |
| back_reach(rp), back_reach(sp) | (c) | 2G BFS, O(V+E) each, <= 7 levels; once per route |
| cand, launches, added; level index e1 / l1; orphan status; steer_self_site except wj | (c) | per route |
| walk per (launch, dir, term) | (a) per corner and per scale variant | <= 7 levels; per level FIFO passes <= arc depth + 1 of the level DAG (cap |keys|+1); O(depth * (V_k + E_k)) worst, ~O(V_k + E_k) typical |
| level_at, divergence, path_to, self_request_floor | per gate per launch | O(K) lookups + O(chain) (<= sum of level sizes); steer-self: <= |binc[J]| (LUT <= 6) chains |
| rows sort, print | | O(G log G) |
| rule J | per corner SDF, constant across lines / rounds | O(SDF lines + JSON) |

No path enumeration in the flow configuration. Rule E's "divergent tails" is ONE longest-common-prefix of two pred
chains per launch; path_to is a pointer chase; self_request_floor checks <= 6 recorded chains. The only enumerations
(e_join_chains' recursion, e_join_credit's Dijkstra over (pin, crossings)) are E_JOIN, off.

W per corner <= sum_g 2 L_g + (bd_steer gates: the shortest walk is keyed by term = own, so one per (launch, steer
parent)) + 2 per distinct steer-self C node cn (cn's shortest walk with term None differs from cn's own launch walk at a
steer). The Python LRU (64) recomputes evicted walks; a port should keep all.

What a C++ port can do once per route / per corner:
- Route: everything in class (c) above, including each walk's per-level reached sets (topology), so the deepest level
  any reader needs is known in advance: max over its users of e1, l1, level_at(c_early, ip) for J's inputs, and 0 for
  lx. A walk may stop after that level PROVIDED no deeper level of it would raise CombinationalCycle (Python computes
  all levels up to K or no seeds, and an abort anywhere voids rule E): check once per corner that no positive cycle of
  non-stop pins exists (SCC on E minus arcs out of S minus feed), else run full walks.
- Corner / scale: one forward walk per distinct key, independent -> parallel. Values can be computed by topological
  DP per level; preds must equal the FIFO's (§1), i.e. a tie among distinct in-neighbours on any chain read
  (divergence, req_path, steer-self chain) requires the exact FIFO with S in CPython set order. ca_fast's walk resume
  (skew.py:471-477) and per-gate memo show what is reusable across line-scale forks: a level is unchanged if no pin it
  expanded had an arc changed.
- Must stay per gate: back_reach-derived launches (cached per route), per-launch e/l/tc/g, worst-of-launches, the
  steer-self floor (weight- and pred-dependent). No single multi-source or backward pass can replace the per-launch
  walks: AND seeds depend on which inputs THIS launch reaches at a level, and tc needs this launch's pred chains.
- Python overhead the port removes: _walkc.c materializes every level's tab and pred as Python dicts
  (cells/verify/_walkc.c:939-961) and path_to builds tuple chains; back_reach and one_check run in Python.

## 7. Divergence hazards for a port (ranked)

1. Pred ties -> tc. tc (hence gm, and the req_path that picks the fix knob) is read off FIFO predecessor chains; on
   equal arrivals the pred is the first relaxation in FIFO order (skew.py:516-522), whose order depends on S's
   CPython set order through the seeds (skew.py:550; cells/verify/_walkc.c:963-966). Emulate the FIFO exactly
   (pass lists with duplicates, value-keyed done, in-pass reads) and take S's order from Python (or emulate str-hash
   set order with PYTHONHASHSEED=1), or prove tie-freeness per read chain.
2. Float guard: worst-of-launches compares the UNTRUNCATED double g with strict `<` (first launch wins on ties) and
   only the stored (t_req, t_sel, t_c) is truncated later with int() (toward 0) (skew.py:1388-1390, 1406, 1415, 1479).
   No FMA, 0.9/1.1 as parsed doubles; |g| < 1 -> gm 0 -> VIOLATED, printed "+0". Same in J (arb_fork.py:175-176) and
   J's c = int(min(true divisions)).
3. Walk semantics that look optional but are not: level_at = FIRST level holding the pin (not best over levels); AND
   seeds (max of inputs reached at that level, shortest walk only, first max in binc order) while the level's own table
   keeps the AND node at its min; seeded pins never relaxed inside their level; stops / `term` pins recorded but not
   expanded; launch never re-seeded; request walks on req_edges (side arcs removed AND every bd_steer select pin's
   out-arcs removed) with term = parent + "." at every bd_steer launch, select walks on the full graph; seeding reads
   binc of the full graph; steer-self rows replace e with (floor + wj, lvl + 1) and use tc = -l(C -> X) (negative,
   unclamped) while ordinary rows clamp tc to min(tc, e0, l0).
Others: the MUXN dedupe key (gm, raw) with first-in-checks ties (skew.py:1485); rule J reading the raw SDF with
last-wins dicts and no split_c folding, and its fanout-tie set order (arb_fork.py:155-158); rows.sort() over the full
tuple including req_path; an abort in any gate's walk erases every E row of that run (skew.py:1435-1450).

<!-- ===== spec/40_ruleA.md ===== -->

# Rule A: the request is the last thing its cell emits (tighten's A, corner_audit's A' and A'm)

Code: cells/verify/tighten.py (T), research/tools/corner_audit.py (CA), tree HEAD e1a3615e58. Flow configuration only
(CONVENTIONS.md). Graph terms (G, E(u), S = stops, back, Timing, walk, reaches, cell_boundary, req_guard, chains,
find_chains, chain_endpoints, is_output, pin_split, routed_graph) are defined in 10_graph.md; skew.walk's level walk in
30_skew_arb.md. This part says what rule A computes from them.

## A.0 Common definitions

- inst(p) = pin_split(p)[0] = p up to its last "/" (T:322). "x under P" := inst(x) startswith P + "." (strictly below
  P: inst(x) == P is NOT under P). For a tuple R of prefixes, "inside R" := inst == r or inst startswith r + "." for
  some r in R (CA:519 lambda `inside`).
- Guard (the flow's, patched by CA.worker, CA:270): g(t) = max(int(0.03 * t), 50) + SLACK, SLACK = 0 (T:156; tighten is
  never passed --slack by corner_audit). int() truncates the double product. CHECKED: int(0.03 * t) == (3 * t) // 100
  for every integer t in [0, 2 000 000] (python3, 12-22), so a port may use integer arithmetic on that range (arrivals
  are ints; negative t does not occur: arrivals are sums of non-negative arc weights -- UNSURE if a corner SDF can carry
  a negative arc; 10_graph.md says).
- Const drivers: is_const(p) := inst(p) in {"$PACKER_GND_DRV", "$PACKER_VCC_DRV"} (T:919-923). In the flow,
  T.cell_boundary is wrapped so its result drops const pins: srcs := {s in cell_boundary(...) : not is_const(s)}
  (CA:328-330, spec["drop_const"] True). The result is a NEW Python set built by iterating the original set.
  ORDER HAZARD: srcs is a set of str; its iteration order (hash order with PYTHONHASHSEED=1 plus insertion history)
  decides ties in check / check_bundled (which source / pin is printed) but never a margin value.
- Request sites (T.request_sites, T:1099-1136), on graph G (tighten: the pruned parse; A': routed_graph):
  for inst in sorted({inst(u) : u in E} U {inst(v) : (v, w) in E(u)}) with inst endswith ".uor":
    parent = inst[:-4]; or_out = first u in E-key order with inst(u) == inst and is_output(u); none -> no site.
    base = first b in chains-key order with b.rpartition(".")[0] == parent (ORDER HAZARD: chains' key order is the
    iteration order of a set of pins in find_chains, T:1078-1088; matters only if a parent has 2+ chains whose base is
    parent + "." + name).
    if base: (head, tail) = chain_endpoints(G, back, chains[base]) (head = first pin of back-key order with inst ==
    links[0] and not output; tail = first pin of E-key order with inst == links[-1] and output, T:1091-1096); if both
    exist -> site (parent, head, tail, links = chains[base]).
    otherwise -> site (parent, head', or_out, []) with head' = the first pin of back-key order whose instance is the
    ".uor" instance itself and that is not an output (an input pin of the OR), else or_out (T:1132-1135).
  Sites come out in sorted(parent + ".uor") order. n = len(links).
- Peers of a site (T.site_peers, T:867-885; CA's A' recomputes the same set inline, CA:458-466, plus the join filter):
    downstream(parent, tail) = D1 U {p in reaches(G, tail, S) : p in S}, where D1 = DFS from tail over E following only
      arcs into pins with inst == parent or under parent, not expanding pins in S (tail itself is in D1)
      (T.downstream_of, T:844-864; BD_PEERS_CELL=1).
    upstream(head) = {p in E-keys : is_output(p) and head in reaches(G, p, S)}    (reaches includes its start pin and
      the stops it touches, expands no stop except the start: T:803-813).
    peers = sorted({p in E-keys : is_output(p), p under parent, inst(p) not in links, p not in downstream,
                    p not in upstream})                                                  (tighten A)
    A' adds: and not (inst(p) startswith parent + ".ujoin.")                             (CA:463-466)
  sorted() = Python str order (code-point lexicographic).
  COST: upstream() as written is one reaches() per output pin of the WHOLE graph per site: O(sites x V x reach). A
  port computes it as ONE backward reachability from head over reversed arcs that does not pass through stops
  (p is upstream iff head is reachable from p without expanding a stop other than p itself): O(V+E) per site, and
  only outputs under parent are ever tested, so restrict to those.

## A.1 tighten's rule A row (section "A." of tighten.log; T:1994-2120)

> TARGET (60.3): under corner sign-off the request (early) walks take MIN weights and the data (late) walks MAX, at each of two corners.

Inputs: G = tighten's graph (corner SDF parse, chain arcs scaled in a forked run, false arcs pruned: 10_graph.md),
back, S = storage_nodes(G), timing = Timing(G, S), chains = find_chains(G).
  hop = median_hop(G) (T:1439: sorted positive arc weights, element [len // 2]; 1 if none).
  link_ps = chain_link_costs(timing.early_edges, chains) (T:1446: {base: float mean of the n-1 cheapest link steps}).
For each site (parent, head, tail, links) in sites order:
 1. peers = site_peers(...) (A.0). If empty: print "nothing inside ... to wait for"; no constraint row.
 2. ups = upstream_bd_links(cell_boundary(G, back, S, parent))  -- sorted tuple of the distinct group(1) of
    RE_UPSTREAM_BD_LINK = ^(.*?)\.(?:ctl\.(?:u\.u|ub|ua|uld|ult)|lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56])$ over
    inst(s) of the boundary pins (T:1139-1191).
    region = (parent,) + ups ; srcs = cell_boundary(G, back, S, region) minus const pins (A.0);
    confine = region if ups else parent.
 3. res = check(timing, srcs, peers, tail, g, confine)                                   (T:992-1010)
      for s in srcs (set order): E_s = timing.early(s, confine); L_s = timing.late(s, confine);
        if tail not in E_s: next s.  t_e = E_s[tail].
        for p in peers (sorted): if p in L_s: t_l = L_s[p]; gg = g(t_l); m = t_e - t_l - gg;
          keep (m, gg, t_e, t_l, p, s) if m < current min (strict: the first minimum in (srcs order, peers order) wins).
    pairing = "common source".
    If res is None: res = check_bundled(...) (T:1013-1075):
      t_e = min over s in srcs (set order) of early(s, confine)[tail] where present; e_src = the FIRST s attaining it
      (strict <). None if no s reaches tail.
      then over s in srcs, p in peers with p in late(s, confine): m = t_e - t_l - g(t_l); strict min ->
      (m, gg, t_e, t_l, p, e_src, s_late).  pairing = "bundled channel".
    If still None: print "nothing outside ... reaches its request -- not audited"; no row.
 4. lag = upstream_data_lag(timing, back, confine, ups, srcs) if bundled else 0 (T:1194-1254):
      for each link in ups (sorted), each latch pin q in srcs (set order) with inst(q) under link and the part after
      the LAST occurrence of link + "." matching RE_LATCH_STOP ^(?:.*\.)?lat\.(?:pair\[\d+\]|odd)\.u\$LUT[56]$:
        controllers(q) = {x in back[i] : i an input pin (not is_output) of inst(q) in G-key order, x in S, inst(x)
          under link, ".lat." not in inst(x)}  U  {b-node of link' : x in back[i], inst(x) endswith ".ctl.ult",
          link' = inst(x)[:-8], b-node = first output pin of instance link' + ".ctl.ub" in G-key order}
        lag = max(lag, timing.late(ctl, confine)[q]) over ctl in controllers(q) that reach q.
      (prints WARNING lines when none: they go into tighten.log text.)
    margin := m - lag ; t_l := t_l + lag (the printed guard stays gg, computed BEFORE the lag: g(t_l) of the raw t_l).
 5. chain_ps = early(s, parent)[tail] - early(s, parent)[head] if both present, else None (s = res[5], i.e. the
    common source or the early source e_src).
 6. Recommendation (printed only; corner_audit never sizes from it): base = first chain b with b.rpartition(".")[0] ==
    parent (if n); legacy = chain_ps / n if chain_ps and n else hop; (want, per, how) = line_links(n, margin,
    link_ps.get(base), list(link_ps.values()), legacy) (T:1496-1546; margin >= 0: want = max(0, n - int(margin // per));
    else want = n + ceil(-margin / per); per is a float, // is float floor division).
    verdict: want > n "PAD to {want} -- VIOLATION" ; want == 0 "0 links -- the request already trails without help";
    want < n "tighten to {want}"; else "already exact".
 7. Printed row (the one corner_audit parses; T:2088-2090):
      f"  {parent:<22} {n:>2} links {shown:>9}   req {t_e:>5}  peak {t_l:>5}  guard {gg:>4}  margin {margin:>6}   {verdict}"
    shown = f"{chain_ps} ps" or "-". Then the lines "latest peer: ...", "priced at {per:.0f} ps/link ({how})" (if
    want != n; .0f rounds half-even on the binary double), "upstream link data lag: ..." (if lag), the pairing lines,
    "paired through upstream link(s) ..." (if ups). Chains not audited get "not an outgoing request" lines (T:2122-2127).
 corner_audit (parse_logs, CA:941-971): in section A, every line starting with two spaces that contains
 "margin\s+(-?\d+)" gives constraint key "A " + first token (= parent; a duplicate key gets " #2", " #3", ...),
 rule "A", margin = that int, knob = parent. Only the row line matches (the continuation lines have no "margin N").

COST (per run): one early() and one late() Timing walk per (source s in srcs, confine) -- confined single-source
shortest / longest walks (10_graph.md; the longest walk re-expands pins, ~8x on horner x8), then |srcs| x |peers|
lookups. No path enumeration. Sources per site = the region's boundary pins (tens to hundreds).
Algorithmic options for the port (margins only; see the caveat):
- check_bundled needs min_s early(s)[tail] and, per peer p, max_s late(s)[p] (margin = t_e - t_l - g(t_l) strictly
  decreases in t_l, so the worst source for p is the one with the largest t_l). Both are ONE multi-source pass each,
  seeded at 0 from every s in srcs, PROVIDED a source that is a stop is expanded only from its own seed (a
  single-source walk from s0 stops at s1 in S; a naive multi-source pass would expand s1 again with s0's label).
- check() (common source) is a min over s of a pair (early(s)[tail], late(s)[p]) from the SAME s: not separable; one
  early + one late pass per source, as today, but each pass can be one backward pass from tail (early) and the late
  tables restricted to the peers.
CAVEAT: the source / pin printed (first strict minimum in srcs SET order, then sorted peers) reaches tighten.log and
verify.txt text (the "latest peer" / "paired by common source" lines), never a margin, key, knob or size. A port that
reproduces the logs byte for byte must reproduce Python's set iteration order of srcs (hash of str with
PYTHONHASHSEED=1 + insertion history); one that reproduces proposals and constraint rows need not.

## A.2 corner_audit's A' and A'm (CA.rule_a_from_link, CA:400-545; added rows "A' parent" / "A'm parent")

Run in every worker run after tighten / skew / arb_fork (spec["rule_a_link"] True, CA:362-374). Graph:
(G', back', S') = T.routed_graph(sdf) (10_graph.md; the same corner SDF, scaled chains, false arcs cut).
BD_SKEW_AND_JOIN=1: skew.AND_NODES := {o in S' : RE_CTREE_C.search(o)} (CA:411-412; 30_skew_arb.md).
timing' = Timing(G', S'); (binc, srcs_of, feed) = incoming arcs per pin in G' order, feed = {(o, i) : o in S', (i, w)
in binc[o], o in srcs_of[i]} (CA:555-566); early_edges = G' minus fastfall_side_arcs(G') (CA:569-575).
W_early(c) = skew.walk(early_edges, S', binc, feed, c, longest=False)[0]; W_late(c, term) = skew.walk(G', S', binc,
feed, c, longest=True, term)[0]: lists of level tables, level k = arrivals after crossing k storage nodes
(30_skew_arb.md). at(levels, p) = (levels[k][p], k) for the SMALLEST k with p in levels[k], else None (CA:441-445).

For each site of request_sites(G', back', find_chains(G')) (A.0), in that order:
 1. peers = sorted A'-peer set (A.0, with the ".ujoin." filter). Empty -> no row.
 2. bnd = cell_boundary(G', back', S', parent) minus consts; ups0 = upstream_bd_links(bnd);
    odd = {m.group(1) : q in bnd, m = re.match(r"^(.*?)\.lat\.odd\.u$", inst(q))}; ups = tuple(sorted(set(ups0) | odd))
    (CA_ODD_LINKS unset). region = (parent,) + ups; srcs = cell_boundary(G', back', S', region) minus consts.
 3. Common-source gate (CA:473-489): the code tests `not ups or check(timing', srcs, peers, tail, g, confine=region)
    is not None` (check is not called when ups is empty).
    If that is TRUE:
       unc = [p in peers (sorted) : NOT exists s in srcs with p in late(s, region) and tail in early(s, region)]
             when ups is non-empty (CA_MUX_PEERS unset); unc = [] when ups is empty.
       unc empty -> no A' row (tighten's A is exact here; in particular a cell with no upstream link never has an A').
       else peers := unc; partial := True (the row will be "A'm").
    If FALSE (ups non-empty and no common source at all): partial = False, peers unchanged (the row will be "A'").
 4. Foreign-source refusal (CA:516-526): inside := inside region (A.0). For s in srcs (set order; any() short-circuits,
    result order-free): s is foreign iff not inside(s) and not is_const(s) and some p in peers is in late(s, region)
    and (s in S' or some x in starts_reaching(back', s, S') is not inside). Any foreign s -> no row.
    starts_reaching(back, pin, S, limit=20000) (T:926-941): DFS backwards from pin over back sets skipping const
    sources; a pin with no sources is a start; a source in S is a start (not expanded); stops when |seen| >= 20000
    (a LIMIT that truncates the search: port it exactly, including the DFS order = back[p] set iteration order and
    list-pop LIFO -- ORDER HAZARD: which pins are seen before the limit depends on set order; only matters on cones
    of > 20000 pins).
 5. lap (BD_PEERS_CELL=1, CA:533-537): if some peer is in reaches(G', tail, S'): lap = base(links[0]) + "." if links
    else inst(tail) + "/" (base(x) = RE_LINK ^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$ group base); else lap = None.
    The late walk W_late(c, lap) does not leave pins whose name starts with lap (skew.walk's term: 30_skew_arb.md).
 6. Launches (CA:538-555): for link in ups (sorted), for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6"), c in S':
      wf = W_early(c); wt = W_late(c, lap); r = at(wf, tail) -> (t_r, k_r) or skip;
      ds = [(at(wt[: k_r + 2], p), p) for p in peers]  (levels 0 .. k_r + 1 only), drop None; empty -> skip;
      ((t_d, k_d), peer) = max(ds)  (Python tuple order: largest t_d, then largest k_d, then largest pin string);
      gg = g(t_d); m = t_r - t_d - gg; keep the strict minimum m over launches (first launch wins ties).
    None kept -> no row.
 7. Row: {"rule": "A", "margin": int(m), "knob": parent, text =
      "%s%s %d links  from %s: req %d (%dx)  data %d (%dx, %s)  guard %d  margin %d" % (parent,
      " [peers no common source reaches: %d]" % len(peers) if partial else "", n, c, t_r, k_r, t_d, k_d, inst(peer), gg, m)}
    Key: "A'm " + parent if partial (an ADDED constraint; tighten's "A parent" row unchanged) else "A' " + parent, and
    then tighten's "A parent" row (if present) gets rule "a" (reported, not sized) (CA:362-370).
COST: per site with an upstream link: up to 2 x |ups| launches, each one early + one late level walk from a C node
(unconfined, crossing storage: the level walks of 30_skew_arb.md), plus the check() of A.1 on G' (region-confined)
and |srcs| late/early lookups for unc and foreign. Level walks from the same C node are shared by every site fed by
that link (memoized by launch in CA_FAST): per corner, one early and one late level walk per upstream-link C node,
then O(|peers|) lookups per site. No path enumeration.

<!-- ===== spec/41_ruleAj.md ===== -->

# Rule A'j: the operator's data at its captures (CA_JOINAWARE=1, CA_BENCHCAP=1), rows "A'j parent" (rule A or j)

Code: research/tools/corner_audit.py (CA) rule_a_joined (CA:675-923) and walk_floor (CA:598-672), HEAD e1a3615e58.
Prerequisite: 40_ruleA.md (A.0 definitions, A' rows). Runs in every worker run after A' (CA:375-385), on
aprime = {parent: margin of row "A' parent"} (keys starting "A' " only: A'm rows are NOT in aprime).

## Aj.1 Inputs (per run)
(G, back, S) = routed_graph(sdf); celltype = parse_sdf(sdf)[1] (instance -> SDF CELLTYPE);
and_nodes = {o in S : skew.RE_CTREE_C.search(o)} (always, independent of BD_SKEW_AND_JOIN; 30_skew_arb.md has the regex);
(binc, srcs_of, feed) as A.2; early_edges = G minus fastfall_side_arcs(G); chains = find_chains(G);
jcells = canon_routed_cells(cells of the routed JSON beside the SDF) (10_graph.md);
en_of[inst] = U over c in S with inst(c) NOT matching RE_BD_LATCH of {dst : (dst, _) in latch_enables(G, c), inst(dst) ==
  inst}  (RE_BD_LATCH = \.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u(?:\$LUT[56])?$, T:1257; latch_enables: 10_graph.md /
  20_tighten_rules.md rule H);
sel_req[q] = (rq, kind + " " + par) for (kind, par, reqs, sels) in T.select_consumers(jpath) (in its order), q in sels,
  rq = [r in reqs : inst(r) == inst(q)] non-empty (a later entry for the same q overwrites);
clk_of[n] = the single CK bit of each SLICE_FFX cell n whose CK net bit is an output bit of a cell of type BUFG*;
req_pin[c] = c_inputs(c)[0] for c in S matching RE_LINK_C = \.ctl\.u\.u/O6$ when that pin exists;
  c_inputs(node) = (inst + "/" + P["I0"], inst + "/" + P["I1"]) with P = T.orig_ports(jcells[inst]) (logical LUT input ->
  physical pin; None where missing) (CA:739-742).
hs_sources(pin) = sorted(s in starts_reaching(back, pin, S) : s in S and inst(s) not matching RE_BD_LATCH) (CA:746-748).
out_arc(pin, worst) = max (worst) / min of {w : (d, w) in E(pin), is_output(d), inst(d) == inst(pin)}, 0 if none.
short(n) = (inst(n) if "/" in n else last space-separated token of n) with everything up to and including the first
  ".udut." removed when present (text only).

## Aj.2 walk_floor (CA:598-672): the level walk used here (C version in _walkc.c gives the same tables)
wk(L, longest, floor=None, ro=True) = walk_floor(G if longest else early_edges, S, binc, feed, L, longest, and_nodes,
floor, req_only = req_pin if ro else None) -> (levels, preds). Python loop (the specification):
  seeds = {L: 0}, seed_pred = {L: None}; for lvl in 0..K (K = skew.K, 30_skew_arb.md):
    tab = copy(seeds); pred = copy(seed_pred); seeded = keys(seeds); frontier = list(seeds) (insertion order)
    repeat while frontier non-empty (at most |G|+1 rounds, else CombinationalCycle):
      nxt = []; for pn in frontier (in order): tv = tab[pn] (value AT PROCESSING TIME);
        for (d, w) in E(pn) (in order): skip if (pn, d) in feed or d in seeded;
          if d not in tab or better(tv + w, tab[d]) (better = > for longest, < for earliest; strict):
            tab[d] = tv + w; pred[d] = (lvl, pn); if d not in S: nxt.append(d)   (duplicates allowed)
      frontier = nxt
    levels.append(tab); preds.append(pred)
    next seeds: for o in S (SET ORDER -- ORDER HAZARD: the order of next level's frontier and dict insertion; it can
    change pred tie-breaks, hence path_to results below, never an arrival value), o != L:
      if not longest and o in and_nodes:  best = the (v, ip) with the LARGEST v = tab[ip] + arc over (ip, arc) in
        binc[o] (binc order, strict >: first max wins) with (o, ip) not in feed and ip in tab; if any:
        seeds[o] = max(v, floor.get(o, v)); seed_pred[o] = (lvl, ip)          [AND node: fires on its LAST input]
      else: over (ip, arc) in binc[o] with (o, ip) not in feed, ip in tab, and (longest or o not in req_only or
        ip == req_only[o]): seeds[o] = better of tab[ip] + arc (first wins ties); seed_pred[o] = (lvl, ip)
    stop when no seeds.
  Arrival VALUES are path optima (label-correcting converges; no cycle without a stop, stops are not expanded).
  at(levels, p, maxl=None) = (levels[k][p], k) for the smallest k (< maxl when given) with p in levels[k].
  path(pred, lvl, pin) = [n for (_, n) in skew.path_to(pred, lvl, pin) or []] (30_skew_arb.md: the predecessor chain).

## Aj.3 Per site: for each request site (A.0, on G) whose parent is in aprime, in request_sites order
1. inside = [p in G-key order : is_output(p), p under parent]; downstream, upstream as A.0 (upstream tested on inside
   only); peers = sorted(p in inside : inst(p) not in links, p not in downstream, p not in upstream, inst(p) not under
   parent + ".ujoin.")  (= A' peers).
2. BD_PEERS_CELL: envd = #{p in peers : p in reaches(G, tail, S)}; envd > 0 -> row "j" (below, text (a)).
3. The data cone (CA:775-808): DFS (stack, LIFO) from peers over G; seen starts = set(peers). For each newly seen d:
   a. d in sel_req -> caps[d] = (rq, "select", label); not expanded.
   b. d an input pin (not is_output) with no out-arc: if inst(d) in clk_of and port(d) in {"D", "CE"} and
      entries(clk_of[inst(d)]) non-empty -> caps[d] = (entries(clk), "clocked", inst(d)); clocked += 1.
      else if celltype[inst(d)] not in {SLICE_LUTX, CARRY4, SELMUX2_1} -> odd += {d}. Not expanded.
      entries(clk) = sorted(q in reaches(G, tail, S) : not is_output(q), clk_of.get(inst(q)) == clk).
   c. d an input pin with an out-arc to a stop: if inst(d) matches RE_BD_LATCH, en_of[inst(d)] non-empty and d not in
      it -> caps[d] = (sorted(en_of[inst(d)]), "latch", inst(d)); elif inst(d) under parent and some (o, _) in E(d)
      with o in S and head in reaches(G, o, S) -> ownjoin += 1 (CA_BENCHCAP_OWNJOIN default on); else odd += {d}.
      Not expanded.
   d. otherwise expanded if d not in S.
   The classification is per pin, so caps / odd do not depend on the DFS order.
4. bnd = cell_boundary(G, back, S, parent) minus consts; ups = set(upstream_bd_links(bnd)) U {odd 1-bit links as A'};
   srcs = [c for link in sorted(ups) for c in (link + ".ctl.u.u/O6", link + ".ctl.ub/O6") if c in S]  (a LIST).
5. reach_tail = reaches(G, tail, S); rs = sorted(reach_tail & S); J = rs[0] if len(rs) == 1 and rs[0] in and_nodes
   else None  (the operator's request reaches exactly one storage node, a C-tree join).
6. For each launch L in srcs (order):
   lo = wk(L, True)[0]; dat = {p: at(lo, p, 3) for p in caps if it is not None}  (data within levels 0..2); empty -> next L.
   Join credit (only if J): (rq, ck) = c_inputs(L); anc = hs_sources(rq) if rq else []; ack = hs_sources(ck) if ck else [].
     floor = {}, ctext = "", l_cred = 0. For (ip, arc) in binc[J] (order), skipping (J, ip) in feed, ip in reach_tail,
     or anc empty or ack empty:
       for L0 in anc + ack (list concatenation; anc first):
         (e2, e2p) = wk(L0, False, None, ro = (L0 in anc)); ri = at(e2, ip); rS = at(wk(L0, True)[0], L);
         pp = path(e2p, ri.level, ip) if ri else []; ps = [n in pp : n in S, n != L0];
         lc = [i : RE_LINK_C.search(pp[i]) and pp[i] != L0];
         INVALID (abandon this ip: no credit from it) if ri is None or rS is None or rS.level != 0 or L in ps or some
           n in ps is neither in and_nodes nor a link C node or len(lc) > 1 or (lc non-empty and (lc[0] == 0 or
           pp[lc[0] - 1] != c_inputs(pp[lc[0]])[0 if L0 in anc else 1])).
         cands += (ri.t - rS.t, L0, ri.level, " > ".join(short(n) for n in ps), rS.t)
       if all valid and cands: c = min(cands) (tuple order); if c[0] + arc > floor.get(J, -inf):
         floor[J] = c[0] + arc; l_cred = c[4]; ctext = "join %s: sibling from %s credited %+d ps (worst of %d launches:
         %s > %s)" % (short(J), ",".join(sorted(short(q) for q in srcs_of[ip])[:2]), c[0], len(cands), short(c[1]), c[3]).
   (ea, eap) = wk(L, False); (ef, efp) = wk(L, False, floor) if floor else (ea, eap).
   For (p, (t_d, k_d)) in sorted(dat.items()):
     (evs, kind, label) = caps[p]; a_d = out_arc(p, worst=True) if kind == "latch" else 0.
     For (tag, tabs, preds) in (("cred", ef, efp), ("own", ea, eap)):
       best = the (r.t + a_e, r.level, e) with the SMALLEST first component over e in evs (in evs order, strict <),
         r = at(tabs, e) not None, a_e = out_arc(e, worst=False) if latch, 19000 (CA_BENCHCAP_PS) if clocked, else 0.
       pe = path(preds, best.level, best.e); if best is None or tail not in pe: p becomes odd (odd += {p}); skip p.
     (t_e, k_e, e), pe = cred result; t_o = own result's time.
     g_o = g(t_d + a_d); gg = g(t_d + a_d + t_e + 2 * l_cred) if t_e > t_o else g_o   (g as A.0)
     m = t_e - (t_d + a_d) - gg ; m_own = t_o - (t_d + a_d) - g_o
     keep the strict minimum m over (L, p) (first wins) with its fields.
7. Row (CA:893-916):
   (a) odd non-empty or no minimum: {"rule": "j", "margin": aprime[parent], "knob": None, sized False, text
       "%s joined: not applied, keeps A': %s%s"} (why: "its data reaches %d input(s) that are not a latch's data or a
       select (%s)" with the first 3 of sorted(short(q) + "/" + port) -- or "no capture of its data from its upstream
       links (%d capture pin(s) in its cone, none reached from %s within 2 crossings)"; the bench suffix when
       clocked or ownjoin > 0). Rule "j" is not sized (SIZED_RULES = "AEFHIKLBC", CA:193).
   (b) else {"rule": "A", "margin": int(m), sized True, "knob": parent if (ctext == "" or m_own == m) else None, text
       "%s %d links joined: %d capture(s); worst %s %s  launch %s: data %d (%dx: %s) at %s  capture %d (%dx: %s) at
       %s%s  guard %d  margin %d  (own-request bound %d)%s"}. Then row "A' parent" becomes rule "a" (CA:383-384).
   Key "A'j " + parent.
NOTE: in 6, a p that fails "tail in pe" is added to odd, so ONE such capture turns the whole site into a "j" row.

COST: per site: one cone DFS O(V+E); per launch L (2 x |ups|, shared across sites fed by the same link): one late and
one early level walk; with a join credit, per sibling input ip: one early + one late level walk per L0 in anc + ack
(shared by L0 across sites) and one predecessor path per L0 (linear in path length); one extra early walk with the
floor per (L, floor) -- not shareable (the floor value is per site). Path work is predecessor-chain following, not
enumeration. A port: precompute per corner the early / late level walks of every link C node and every hs_source
once; only the floored early walks are per site.

<!-- ===== spec/50_sizing.md ===== -->

# The sizing algorithm (corner_audit.main) -- constraints -> sensitivities -> proposal -> verify -> outputs

Code: research/tools/corner_audit.py (CA) main (CA:1256-1790), worker (CA:223-397), chain_geometry (CA:1020-1080),
HEAD e1a3615e58. Flow config (CONVENTIONS.md): CA_SIZERULE=1 (so --band given, --shrink-selects implied: no select
protection), CA_SIZERULE_MLO / CA_SIZERULE_FLOOR unset, CA_TRIM unset in the sizer's rounds (TRIM branches given
below for the trim phase / knife-edge rule), CA_JOINAWARE=1, CA_PAD_STALL_PS=10, CA_PAD_SLOPE unset, --slack 0,
--floor 1, --max-iter 30, --a-frac 0.03, --a-min 50, --guard-lo 0.90, --guard-hi 1.10, no --all-lines, no --no-size.

## S.1 One "run" = the audits on the corner SDF with some line arcs scaled (worker, CA:223-397)

> TARGET (60.2 c, 60.3): J rows below 0 gate (fix "unfixable", not sized); arcs take MIN / MAX by side per corner instead of one band weight.
run(scale, entry=None) := tighten.main, skew.main (VERBOSE), arb_fork.main, then A' and A'j (40/41), on the corner SDF
`soak.sdf` (05_round.md: corner_sdf) where, at parse time (CA:279-290), for every chain base b in `scale` with
factor f: for every pin src of an element of b that has out-arcs (link_srcs: the parse's key order), every arc
(dst, w) of src with link_base(inst(dst)) == b (the element's own LUT arc or the hop into the next element) becomes
  w' = int(round(w * f))      (double product; round() = round-half-to-even; int() of an integral double)
All other arcs are unchanged. link_base(i) = RE_LINK ^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$ group base, else none.
Guards in every run: tighten.req_guard = g(t) = max(int(0.03 t), 50) (40_ruleA.md); skew / arb_fork GUARD_LO 0.90,
GUARD_HI 1.10. Rule J's log in forked runs is the base run's (it reads the unscaled corner SDF only) (CA:350-352).
entry (TRIM verify only): {base: [k, e]} re-cuts false arcs as if the line's entry moved from g[e] to g[k] (CA:240-262).
The run returns constraints = parse_logs(...) (40_ruleA.md A.1 for the "A" rows; 20/30 for the others) plus the A' /
A'm / A'j rows: {key: {rule, margin (int), text, knob}} in insertion order (tighten rows in log order, F rows, E rows,
J rows, then A' rows (with tighten's A row re-labelled rule "a"), then A'j rows). A duplicate key gets " #2", " #3".
SIZED_RULES = {A, E, F, H, I, K, L, B, C} (D is a screen, J has no line, a / j / A'... "a" rows are reported only).

## S.2 Base run and line geometry
base = run({}) with chains = chain_geometry (CA:1020-1080): per chain base b of find_chains(parse of soak.sdf):
  lut[inst][pin] = min arc weight from an input pin of a link element to an output pin of the same element;
  entry[b] = max i with element g[i] of b having INIT "1100" and X_ORIG_TYPE "LUT2" in the routed JSON (0 if none):
  a trimmed line starts at its entry; links = elements[entry:];
  rise-path delay: arr_0 = min over (p, la) in lut[g0], (s, w) in back(p), s not an element of b and not const, of la;
  arr_i = min over (p, la) in lut[g_i], (s, w) in back(p) with inst(s) == g_{i-1} of arr_{i-1} + w + la;
  step_i = min of (w + la) over the same pairs (i >= 1). Missing -> D None, steps [].
  geo[b] = {n = len(links), D = arr_last (int), steps (ints), luts = sorted all LUT arcs of the links}.
  (TRIM: geo[b]["trim"] = _trim_entries(...) when |trim.D[e] - D| <= 1: {N, e, a[k], D[k]}, CA:1095-1160.)
cons = base constraints. sizes, order = the `define NAME VALUE` lines of the route's sizes.vh (regex
`define\s+(\S+)\s+(\d+)), in file order.
last_stage[p] = max k over routed cells named ^(.*?)\.many\.stage\[(\d+)\]\.u\. ; knob_of_base(b) (CA:1199-1226:
  _uport. folding, .udly_s -> _short, .udly, .uack (incl. pipe stages), many.stage[k].u.rdly -> the pipe if k is its
  last stage else pipe + ".sdelay", (.one.u).rdly) ; macro(path) = "BD_SZ_" + upper(path with every
  [^A-Za-z0-9] -> "_"). lines[macro(knob_of_base(b))] += [b] FOR b IN geo ORDER, knob_path[mac] = that knob.
ORDER HAZARD (reaches PROPOSALS): geo's order is find_chains' base order = first appearance of each base while
iterating a Python SET of pin names (T.find_chains, T:1078-1088). `lines` inherits it; so do sized_lines, the greedy
shrink's order among lines of EQUAL d_of, pad_target's and verify's max() ties, and lines.tsv's row order among equal
D. PYTHONHASHSEED=1 pins it (auto_size.sh says so). A byte-exact port must reproduce CPython 3.12's set iteration
order for that set (siphash13 keyed from seed 1, the set's open addressing, probing and resize history, given the
insertion order: set(edges keys) then each arc list's dsts) -- or the reference is changed to a sorted order first
(a flow change: A/B).
MEASURED (controls.txt): PYTHONHASHSEED=2 vs 1 on usqrt_s1_x2_r1 and fibcall_r1, both bands: OUTCOME SAME. The same
sizes, negatives and margins; only lines.tsv row order and one A'j row's printed tie path differ. Two rounds only.
Per-link costs: c_lo = min of all steps of all chains (None if none); lut_lo = min of all luts (0 if none);
means[b] = sum(steps)/len(steps) (double) for chains with steps.
d_of(mac) = max over b in lines[mac] of (D or 0).
d_new(b, m) (n, D = geo[b], D None -> 0): m == n -> D; TRIM with geo[b].trim and m >= 1 -> k = max(0, N - m),
  tr.a[k] + tr.D[k] - tr.a[tr.e] (may be < 0); m > n -> D + (m - n) * c_lo; m == 0 -> 0; else (SIZERULE)
  c_own = means.get(b, D / n if n else D); max(0, D - (n - m) * c_own)  (a DOUBLE from here on).
delta(mac, m) = max over b of (D_b - d_new(b, m)) if m <= sizes[mac] else min over b.

## S.3 Which lines, and their sensitivities (CA:1395-1438)
sized_lines = [mac in lines order : mac in sizes, sizes[mac] > 0, mac startswith MPFX = macro(--prefix) =
  "BD_SZ_BRIDGE_I_UDUT_", (TRIM: every chain of mac has a trim)].
measured_lines = [mac in lines : mac in sizes and sizes[mac] > 0]; sens_macs = sorted(measured_lines).
For mac in sens_macs: r = run(scale = {b: 0.0 for b in lines[mac]}); sens[mac] = {k: inf if k not in r's
constraints, else c.margin - r.margin when that difference is > 2, for k in cons order}.
COST: one full run per measured line (232 on horner x8, 151 on lfsrfind x8). ca_fast makes each a fork that
recomputes only what reads the zeroed line's pins. A port: per line, update only the cones its pins reach.
slope(mac, k) = max(nominal(rule_k), sens/D if D and sens != inf else 0), nominal = 0.90 (guard_lo) for rule E else 1.0.
drop(mac, k, m) = 0 if delta <= 0; TRIM: slope * delta; else min(slope * delta, sens[mac][k]).

## S.4 The proposal (CA:1440-1560)
kernel_con(k) := k.split()[1] startswith "bridge_i.udut." ; sized = [k in cons order : rule in SIZED_RULES, kernel_con].
prop = copy(sizes); why = {}.
pad_target(k, p): cand = [mac in sized_lines : k in sens[mac], not (TRIM and p[mac] >= trim_cap[mac]), mac not in
  stalled_on[k]]; if cons[k].knob: the FIRST cand with knob_path == knob or endswith "." + knob; else
  max(cand, key=(slope(mac, k), sens[mac][k])) (first max wins; None if empty).
credit(k, mac, n0, m) = gk * (m - n0) * c_lo (TRIM: gk * min over b of (d_new(b, m) - d_new(b, n0))),
  gk = nominal(rule_k) if sens == inf else (min(nominal, sens / d_of(mac)) if d_of(mac) else 0).
fix_negative(p, cur): gain = Counter(); for k in sorted(cur, key=cur[k]) (stable: ties in cur's order):
  need = slack - (cur[k] + gain[k]); need <= 0 -> next; mac = pad_target(k, p); None -> why["_unfixable"] += [k];
  m = n0 = p[mac]; while credit(k, mac, n0, m) < need and m < (trim_cap if TRIM else n0 + 200): m += 1;
  if m > n0: last_pad[k] = (mac, n0, cur[k]); p[mac] = m; padded[mac] = True; raised_from.setdefault(mac, n0);
    for k2 in sens[mac] (sens order): gain[k2] += credit(k2, mac, n0, m); why[mac] = (why[mac] + "; " if it starts
    with "PAD" / "verify" else "") + "PAD %d->%d for %s (%+d ps)" % (n0, m, k, -need)   [%+d of a double: int()
    truncation toward 0]; changed = True.  -> (changed, gain)
Step 1: _, gained = fix_negative(prop, {k: cons[k].margin for k in sized if margin < 0}).
Step 2 (greedy shrink): budget = {k: margin_k - 0 + gained[k] for k in sized}; for mac in sorted(sized_lines,
  key=-d_of(mac)) (STABLE: ties keep lines order -- the hazard above): skip padded; on = [k in sens[mac] order with k
  in budget]; empty on: if "A'j " + knob_path[mac] in cons with rule "A" and prop[mac] > 1 -> prop[mac] = 1, why "A'j:
  on no measured constraint ... floor 1"; else why "on no measured constraint: kept"; next.
  best = n = prop[mac]; for m = n-1 down to 1: if all(drop(mac, k, m) <= budget[k] for k in on): best = m else break;
  for k in on: budget[k] -= drop(mac, k, best); prop[mac] = best; bind = min(on, key=budget) (first min);
  why = "floor 1" if best == 1 else "bound by %s (%d ps left)" % (bind, budget[bind])  [%d: truncation].
Step 3 (verify, CA:1615-1650): for it in 0..29: (bad, ver) = verify(prop); stop if bad empty.
  verify(p): scale[b] = d_new(b, p[mac]) / D_b (1.0 if D_b == 0) for every b of every mac in sized_lines with
  p[mac] != sizes[mac] (TRIM: entry[b] = [max(0, N - p[mac]), e] instead); ver = run(scale, entry);
  bad = {k: margin in ver's constraint order : rule in SIZED_RULES, kernel_con, margin < 0}.
  PAD_STALL (10): for k in bad with k in last_pad and bad[k] < last_pad[k].margin + 10: (mac, n_before, m_before) =
    last_pad.pop(k); stalled_on[k] += {mac}; why[mac] += "; STALL: %d->%d bought %+d ps on %s, undone"; prop[mac] =
    n_before; changed.
  for k in bad (order): kk = k if k in cons else None; shr = [mac in sized_lines : prop[mac] < sizes[mac], kk and kk in
    sens[mac]]; if shr: mac = max(shr, key=drop(m, kk, prop[m])) (first max); raised_from.setdefault(mac, prop[mac]);
    prop[mac] += 1; why += "; verify: +1 for k"; elif kk: pad_need[kk] = margin; else why["_new"] += [k].
  if pad_need: changed |= fix_negative(prop, pad_need).changed. Stop if not changed.
Step 4 (trim what was raised, only if bad is empty): for mac in sorted(raised_from, key=-(prop[mac] -
  raised_from[mac])) (stable; raised_from in insertion order): lo, hi = raised_from[mac], prop[mac]; while hi - lo > 1:
  mid = (lo + hi) // 2; trial = prop with mac = mid; (b2, v2) = verify(trial); b2 non-empty -> lo = mid else (hi, ver)
  = (mid, v2). If hi != prop[mac]: why += "; trimmed %d->%d by verify"; prop[mac] = hi.
  Then (bad, ver) = verify(prop) once more. nver counts every verify call.
COST: verify = one full run with every changed line scaled (~6x a sensitivity run); 2 per call typically (the last is
a repeat of the one before when nothing was raised: 120 of 193 local verify.txt files say "iterations 2").

## S.5 Outputs (CA:1655-1790), all in OUT = --out

> TARGET (60.2): negative_sized.tsv also carries J rows below 0, audit-did-not-run rows, race and gap rows (formats OPEN).
- tighten.log, skew.log, arb_fork.log: the BASE run's logs verbatim.
- verify.txt: header line ("verify: corner SDF, every changed line's chain arcs scaled to its predicted delay"), then
  "iterations %d, sized constraints below slack %d after the last" % (nver, len(bad)), blank, then one row per
  constraint of the LAST verify run sorted by margin (stable: ver order): "%-8s %-70s %+6d" % (rule, key[:70], margin),
  blank, then that run's tighten log + "\n" + skew log.
- negative_sized.tsv: "rule\tmargin\tkey\tfix" then, for k in cons sorted by margin (stable), sized-rule kernel
  constraints with margin < 0: "%s\t%d\t%s\t%s" % (rule, margin, key, "unfixable" if k in why["_unfixable"] else "line").
- report.txt: header lines (corner_audit ROUTE, the corner_sdf log, nextpnr stamp, guards, rule A const line, audits
  exit codes, per-link costs "c_lo %s ps ... lut_lo %d ps; chain mean steps %s-%s ps" with int(min/max means), the
  sizing-rule / knob lines, warnings), "NEGATIVE at this corner (%d; ...)" + rows "  %-5s %+6d  %s", "every constraint,
  worst first ..." + per constraint "  %-2s %+6d  %s" and "depends on: " + ", ".join("%s(-%s)" % (mac minus "BD_SZ_",
  "all" if inf else sens)) over sorted(sens) -- sens values are ints (margin differences) --, then "gaps the audits
  report" (base tighten log lines containing "not audited", skew log lines with "not checked" / "no knob").
- lines.tsv: "macro\tsize\tproposed\tD_ps\tD_new_ps\tc_rm_ps\tconstraints\twhy", rows for mac in sorted(lines,
  key = -d_of(mac) if mac in sizes else 0) (stable) with mac in sizes: "%s\t%d\t%d\t%d\t%d\t%d\t%d\t%s" % (mac,
  sizes, prop, d_of, max over b of d_new(b, prop) if sizes else 0 [%d: truncation of the double], c_rm = max over b of
  max(steps) (0), len(sens[mac]), why (or "harness line: measured, kept" for unsized lines, "" when size 0)).
- sizes.vh: header "// corner_audit.py %s: per-line proposal at corner %s, guards lo %.3f hi %.3f, rule-A guard
  max(%.3f*t, %d), slack %d, floor %d; c_lo %s ps. ONE route: ..." + "// CA_SIZERULE=1 (...): c_mlo %s ps, floor file
  none", then for mac in sizes.vh order: "`define %s %d" + ("   // was %d" if changed).
- stdout: report header lines, "negative at this corner: %d" + rows (text[:150]) + "depends on:", "proposal: %d
  line(s) changed, kernel links %d -> %d; verify: %d sized constraint(s) below slack", per changed line "  %-40s %3d
  -> %3d   %s", "STILL SHORT" rows, "wrote OUT/{...}".
The round then merges the two bands (05_round.md: merge_rules.py, per line the LARGEST proposal).

<!-- ===== spec/60_after_fixes.md ===== -->

# 60 -- the rule as it should be after PROGRAM 23:16 items 4 and 5 (target spec; TODAY vs SPEC)

Source: research/PROGRAM.md, "afpga session, 2026-12-22 23:16 UTC", item 4 (timing safety: "CLEAN" can mean "a check did
not run") and item 5 (speed-ups: kernel nets only); the 22:47 section (corner sign-off). Every delta below is marked
"TODAY: <what HEAD e1a3615e58 does> | SPEC: <the target>". The other parts (05-50) describe TODAY; each place they
touch carries a pointer "(60.x)". The corpus and rulec_cmp.py compare against TODAY's Python; when the Python changes
land (a separate helper), the corpus is re-cut with the new tree (gen_round.sh, same rounds.txt). OPEN = the Python
change has not fixed the detail yet; the port should leave it configurable until it does.

## 60.1 Input scope: kernel nets only (item 5)

TODAY: xray_delay.py computes prjxray delays for every net of the whole design each round (05 section 3); corner_sdf
rewrites every arc (05 section 5); tighten / skew / arb_fork parse the whole SDF and audit the whole design (20.0, 30
section 0). Only kernel results reach a proposal or a verdict: sized_lines need the prefix macro "BD_SZ_BRIDGE_I_UDUT_"
(50 S.3), and sized / gating rows need kernel_con(k) = k.split()[1] startswith "bridge_i.udut." (50 S.4).
report.txt also lists non-kernel constraints (no output in the OUTCOME tier depends on them).
SPEC: the port computes delays only for the KERNEL SCOPE.
- Names cannot define the scope. On usqrt s1 x2 r1, the SDF has 8745 instances: 2453 named bridge_i.udut.*, 3525
  abc-mapped `$abc$...` LUTs with no hierarchy (yosys flattens them; their `src` attribute names lut_map.v, not a
  module), 187 other bridge_i.*, 2580 other. Kernel datapath logic sits in the `$abc$` cells.
- Definition: KSCOPE = every arc that some kernel constraint's computation reads. For each kernel constraint:
  - its walk sources: 20.12 (A, H, I, F, L, K, B, C, D), 30 section 6 (E: launches, levels), 40 / 41 (A', A'm, A'j);
  - their forward cones, not expanding S except at the start (10.10);
  - for the level walks, up to the deepest level read (30 section 6).
  This is computable from topology alone (one labelled multi-source BFS). The backward searches that FIND sources
  (cell_boundary, starts_reaching, back_reach, upstream) read topology only, never delays.
- HAZARD, design-wide statistics: four prices are taken over the whole design today.
  - median_hop(edges): the upper median of ALL positive arc weights (10.13).
  - measure_delay_element: medians over every chain link in the SDF file (10.13).
  - c_lo / lut_lo / means: min and mean over every chain of the route (50 S.2).
  Restricted to KSCOPE, these can change.
  - SPEC: compute them over the same set as TODAY (whole design), or show on the corpus that the KSCOPE values give
    OUTCOME SAME; otherwise the restriction is a flow change and needs an A/B.
  - OPEN: which of the two.
- Check: a KSCOPE port is compared with the whole-design reference corpus as it stands; no re-cut is needed for 60.1.

## 60.2 The verdict: CLEAN / NOT CLEAN (item 4)

TODAY:
- A round is "clean 0" iff the merged rule/negative_sized.tsv has no data row after race_pad (05 section 12;
  size_step.sh:35-57). auto_size's test is the same (nneg, auto_size.sh:830-832).
- Rows = kernel constraints of SIZED_RULES = set("AEFHIKLBC") (CA:190) with margin < slack 0, at either band
  (50 S.5), plus race_pad's rows.
- nextpnr's line_size.cc uses status.txt only for its log text; the loop ends on a no-op proposal or at round 7 and
  keeps the last route whatever the status (05 section 0).

SPEC: NOT CLEAN iff any of (a)-(g) below holds, at either corner. The verdict and its rows go with the route.

(a) A negative sized row, as today.

(b) An audit that DID NOT RUN.
- TODAY: the worker records tighten_rc / skew_rc / arb_rc (CA:341-368; arb_fork raising -> rc 2, CA:365-367) and
  report.txt only prints them: "audits exit: tighten %s, skew %s, arb_fork %s" (CA:1679). skew's "Rule E did not
  run. This is a gap, not a pass" exits 2 with zero E rows and reads CLEAN.
- SPEC: rc not in {0, 1} for any audit in the base run, at either band, -> NOT CLEAN, with a row per audit
  (row format OPEN).
- MEASURED, why rc 1 must NOT gate as it stands: tighten exits 1 on EVERY corpus round measured, the rule-clean ones
  included. These five rounds have no merged negative row at either band: branchloop p8, fill, test_memory_10,
  usqrt r4, horner r4. At band 0.20 tighten still reports 18 / 17 / 10 / 7 / 35 problems on them, made of:
  - rule D rows below 0 (14 / 15 / 6 / 4 / 29), a screen that rule E supersedes;
  - tighten's own A rows below 0 (7 / 3 / 4 / 5 / 8), re-labelled "a" and superseded by A' / A'm / A'j.
  Their logs also carry 46 / 57 / 24 / 26 / 100 "not audited" lines; tighten counts the F / L / K kind as problems.
  skew exits 1 on rule-clean routes too: on horner r4 at 0.31, an E row with |guarded margin| < 1 truncates to 0,
  prints "VIOLATED" and "+0" (30_skew_arb.md hazard 2), while corner_audit's test (margin < 0) passes it.
- So "any nonzero exit is NOT CLEAN", read literally, would fail every route. SPEC: rc >= 2 (did not run / raised)
  gates; rc 1 is decided by the rows.
- OPEN: whether superseded rows (D, raw A) and the margin-0 E rows get an explicit "covered by" mark.

(c) Rule J gates.
- TODAY: J rows are parsed (key "J {arbiter} c{k}", 30 section J) but SIZED_RULES leaves J out ("J has no delay
  line", CA:190), so a J row below 0 is reported and never counted.
- SPEC: a kernel J row with margin < 0 -> a row in negative_sized.tsv with fix "unfixable" (no line sizes it) ->
  NOT CLEAN. J stays out of the sizing (no sensitivity, no pad target).
- Measured: no J row below 0 on the 12 rounds checked (both bands).
- Rule D: not named by item 4; stays a screen (OPEN).

(d) Race check rows.
- TODAY (05 sections 8-10; race_pad.py:36-84), all of these read as a pass:
  - race_pad reads only lines matching its two regexes;
  - a short race whose link has no macro in the current sizes is skipped (race_pad.py:57-58, 71-72);
  - a race_kappa that exits nonzero just drops --kappa (size_step.sh:40-43);
  - race_find / race_mc failures are never read;
  - nothing parsed prints "no latch-fed steer race found".
- SPEC: each of these becomes a row (gating): an unparsed race line, a race without a line, race_kappa or race_find
  rc != 0. Row format OPEN.
- Per 22:47, the race decision itself moves to the min / max sign-off (60.3). race_mc and random draws become
  diagnostics.

(e) Gaps as rows.
- TODAY: these are prose or a list in report.txt ("gaps the audits report", CA:1726-1727): "not audited" (tighten),
  "not checked" / "no knob" (skew), rule C's "cannot pair" / "no path", RAM hold (a stated bound), capture-latch
  setup, arb_fork's A0 rise (audit fork 3) and a station's stale acknowledge (fork 4).
- SPEC: each kind is triaged into "covered by rule X, because ..." or a gating row. OPEN until the Python triage
  lands; the port keeps the gap list as today meanwhile.

(f) The C-element return gate.
- TODAY: auto_size.sh:224-330, research/tools/ceret_gate.py (not specced here). A fresh route whose worst internal
  C-element return is below 0 (GUARD_LO x return - GUARD_HI x the cell's own feedback loop, at FAST_MIN) is re-seeded
  up to 2 times, then the last route is KEPT ("kept with a C-element return below 0 guarded").
- SPEC: such a route is NOT CLEAN, and the return is checked at the slow corner too. OPEN: whether the return becomes
  a rule row inside the round (then the port computes it; a later part specs ceret_gate.py).

(g) Shipping.
- TODAY: auto_size ships the last route when no route was clean (auto_size.sh:15: "else the last route, NOT CLEAN";
  AUTO_SHIP_LEAST picks the least short), and in place nextpnr keeps the last round's route.
- SPEC: that route's verdict is NOT CLEAN and the flow counts it as such (never a pass). In the port, the final
  round's verdict and rows are an output of the sizing loop, not only log text.

## 60.3 Corner sign-off (22:47 item 1; 23:16 item 4)

TODAY (05 section 5):
- One weight per arc per band B: w = round-half-even(lo + b (hi - lo)), with lo = FAST_MIN and hi = SLOW_MAX
  (xray.sdf triple FAST_MIN:SLOW_MIN:SLOW_MAX, 05 section 3).
- b by cell class: chain cells and wires into them 0.20 at both bands; CARRY4 / SELMUX2_1 by CA_CELL_BAND=m36;
  SLICE_FFX 1.0; everything else B.
- Both sides of every constraint read the same weight. Guards: GUARD_LO / GUARD_HI 0.90 / 1.10 (E, J);
  req_guard max(int(0.03 t), 50) (A, F, H, I, K, L); T_SU + RAM_GUARD 400 (B).

SPEC:
- Two corners, slow and fast. At each corner, every constraint takes:
  - the path that must be EARLIER (data, select, the line being flushed) at the corner's MAX;
  - the path that must be LATER (request, capture) at the corner's MIN.
  The corners are SLOW_MIN / SLOW_MAX and FAST_MIN / FAST_MAX: four weights per arc.
- Delay lines get no special band. On rule F, and on E rows with a fork-out line on the select side, the line is on
  the must-be-earlier side, so it is taken at MAX (item 4).
- In walk terms:
  - the must-be-later arrival is today's `early` / shortest walk (min over paths), on MIN weights;
  - the must-be-earlier arrival is today's `late` / longest walk (max over paths), on MAX weights.
  So each corner has two weight sets, and Timing's tables are keyed by (start, confine, weight set).
- Per rule, the side of each walk (20.12; 30 section 6; 40 / 41): A, A', A'm, A'j, B, C, D, K, L, I take request
  walks on MIN and data walks on MAX.
- OPEN where a walk's sense and its side may differ; the Python change must state these:
  - F's early_fall from the tap net;
  - H's earliest_disturbance;
  - E's level walks (the request's earliest at MIN, the select's latest at MAX);
  - J's A0-late / grant-early / shared term (30 section J).
- INPUT CHANGE: xray.sdf does not carry FAST_MAX (xray_delay.py holds all four columns, xray_delay.py:41-45, and
  writes three, 05 section 3). The port reads the four prjxray values per arc from nextpnr's delay model (npnr). A
  sign-off corpus needs the inputs regenerated (xray_delay with four values) from each pack's soak_routed.json.
- Guards: OPEN. 22:47 says "the extra 1.155 / 8.5 % guard is then not needed on either side; say in the table what
  replaced it". Whether GUARD_LO / HI, req_guard's 3 % / 50 ps and RAM_GUARD stay under sign-off is the Python
  change's call.
- Retire CA_CELL_BAND=m36 and CA_PAD_STALL_PS with the sign-off. They are set outside corner_audit (size_step.sh /
  auto_size.sh env). Do not drop them by accident before then: the current corpus is m36.
- DIRECTION DECIDED (coordinator, journaled after 23:44 UTC): the WORST case as written above. The must-be-later
  path is taken at the corner's MIN and the must-be-earlier path at its MAX. The 22:47 sentence for ours ("must be
  later ... at MAX") is read as a slip: the same section's Dynamatic sentence and the standard setup check say
  otherwise.
- The OPEN items in 60.2 and 60.3 go to helper "signoff", which makes the Python gate fixes and our side of the
  sign-off and settles them in its REPORT.

## 60.4 What changes for the port and the corpus
- 60.1: the port may start KSCOPE-only now. The comparison stays against the whole-design corpus; the prices hazard
  is the thing to check.
- 60.2 and 60.3 change outputs (new rows, new weights). The port implements TODAY first, checked on the current
  corpus by OUTCOME. Then it implements SPEC behind the same switch the Python change uses, checked on the re-cut
  corpus.
- Until the Python changes land, rulec_cmp.py's OUTCOME compares TODAY's rows only. A SPEC-mode port is compared on
  the re-cut corpus.
