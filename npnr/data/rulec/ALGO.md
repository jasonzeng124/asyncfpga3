# The sizing round as an algorithm: what the C++ port (M2-M4) must compute, and how

afpga-npnr rulemap helper, 2026-12-22. Read-only analysis of the rule code at research's HEAD **664229dd5e**
(origin/claude/research): research/tools/inplace/size_step.sh, research/tools/corner_audit.py (CA), research/tools/ca_fast.py,
cells/verify/tighten.py (T), cells/verify/skew.py (S), cells/verify/_walkc.c, cells/verify/arb_fork.py,
research/tools/corner_sdf.py, research/tools/auto/merge_rules.py, research/tools/inplace/size_io.py,
research/tools/race_find.py / race_mc.py / race_kappa.py, research/tools/auto/race_pad.py. File:line references are to
that commit. Nothing was changed in any repo. Measurements: one kept in-place sizer round on this desktop (countloop,
`runs/cyc4/fx/sel_s1/sizer/bq_countloop_1/r1`, routed 12-21 by npnr's own sizer, band 0.31), re-run with the HEAD rule;
the scripts and raw outputs are in `~/dev2/proj/afpga-npnr/runs/rulemap/` (not kept). Research's own profiles
(research/data/speed/rule/{README.md,prof,inc,walk,dict}) are quoted for horner x8, which has no kept round here.

**The bar (owner 22:25 UTC, relayed): outcomes, not bytes.** The port must give the same proposals (line sizes,
negatives, row verdicts) up to sub-ps noise; a line may come out one element shorter only where its requirement sat
within ~1 ps of an element boundary; with real margin at stake take the longer. A deliberately different algorithm with
different but sound proposals is a flow change (A/B). Sections 3, 6 and 7 are written against that bar: each
re-formulation says whether it is equal in exact arithmetic, and the hazards are ranked by outcome risk.

---------------------------------------------------------------------------------------------------------------------

## 0. Findings in one page

* **A round = 2 corners x (1 base audit + one audit per measured line with that line's arcs at 0 + a serial verify
  loop of full audits) + merge + (round >= 3 or clean) the race checks.** On countloop r1 at 0.31: 471 constraints,
  216 measured lines (216 sensitivity audits; 292 chain bases), 34 verify audits. Every audit is the same
  ~10 rule families over one timing graph (66 k pins, 87 k arcs, 3 717 storage nodes on countloop; ~80 k pins and
  ~97 k arcs per graph on horner x8, research/data/speed/rule/dict/README.md).
* **Where the Python time goes is NOT where the C++ time will go.** The base audit on countloop costs 89.5 s of Python
  CPU (instrumented, CA_FAST off); ~60 s of it are O(V)-per-call topology scans that an index makes O(local):
  `reaches()` called 800 k times (every output pin of the design, per request site, to ask "does it reach the chain
  head", T:876-877 / CA:450), `cell_boundary()` scanning all pins per call (130 calls, 20 s, T:888), `latch_data_pins()`
  scanning all of `back` per controller (326 calls, 7.9 s, T:1332). The arithmetic walks are ~14 s (tighten.walk
  21.9 k small tables 2.3 s; skew level walks 440 calls, 2.2 s in C; rule H's Dijkstra 9.5 s). On horner x8 the
  arithmetic share is larger (288 confined LONGEST walks of ~2 830 pins, 65 of 89.5 s of its walk CPU, 226 ms each against 28 ms for
  their shortest twins: research/data/speed/rule/inc/README.md:47-49).
* **Every walk except four consumers is an arrival-time quantity** (max / min path length from a source, per storage
  crossing level) and is exactly an O(V+E) DAG pass per level in C++; the per-(source, peer) checks collapse to two
  backward passes per site (exact, sec. 3.2). The four that are NOT pure arrival quantities all read the walks'
  **predecessor pointers**, i.e. *which* of several equal-length paths the Python loop happened to record:
  rule E's divergence point t_c and its pad knob (S:938, S:1533), rule E's steer-self chain test (S:592), and A'j's
  "the capture event's path runs through this cell's request tail" test and join-credit path tests (CA:829-850, 877).
  The rest of the true enumerations are small and bounded (sec. 3.11).
* **The predecessor tie-break is hash-seed dependent**, not just order dependent: the level walk orders each level's
  crossing seeds by the iteration order of the Python *set* `stops` (S:327-336 `_stop_index` pos, S:550; CA:648 `for o in
  stops`; _walkc.c the same), and that order fixes which equal-length predecessor is kept. PYTHONHASHSEED=1 is pinned
  (size_step.sh:27), so the Python is reproducible, but no C++ can reproduce CPython's set order of 3 717 pin strings
  robustly. Likewise the order of delay lines (T:1078 `find_chains` iterates a set of pins) decides the greedy shrink's
  order among equal-length lines: on countloop r1, 134 of 216 kernel lines sit in 39 groups of equal D.
  **Measured (sec. 6.0): PYTHONHASHSEED 1 -> 2 on the kept countloop r1 round changes no row, margin, knob or proposal**
  (sizes.vh, negative_sized.tsv, report.txt and verify.txt identical; lines.tsv only reorders tied rows), and no two
  equal-D lines share a row there. The order hazards are latent, not active; canonicalizing the orders in the
  reference first (cheap) would make them moot for the port.
* **The re-run reproduces the kept round exactly** (HEAD rule, kept inputs: sizes.vh, negative_sized.tsv, lines.tsv
  identical), so the kept in-place rounds are usable as the port's reference corpus.
* **Sensitivity** (one audit per line, arcs at 0) is the O(lines x design) part. Its exact incremental form is
  "recompute what read a changed pin" (ca_fast's read sets, made per-pin and in-process); on countloop each line's
  zeroing touches a median 57 of 171 late and 45 of 269 early level walks (sum over the 292 chain bases: 8.9e8 table entries per
  corner), but almost nothing of the tighten.walk tables. Two exact savings apply on top: (a) compute a level walk's
  levels lazily, only up to the deepest level a consumer reads (exact: level k depends only on levels < k), and
  (b) resume a re-walk at the first level holding a changed pin (exact; ca_fast already does it). An arrival / required
  time closed form (sec. 5.1) is exact for the shortest-path sides of A, B, C, D, H, I but not for longest sides, nor
  for E / A' / A'j.
* **Where a Python round goes today** (kept countloop rounds, sec. 7.4): per band a 32 s base audit, ~145 s of
  sensitivity forks at 2 jobs, ~5 s per verify (2-34 of them), and from round 3 a 66-69 s serial race Monte-Carlo;
  rounds of 205-360 s. The base audit is 8 % of the rule's CPU in r1 (measured, sec. 7.4) and ~17 % of its wall in
  rounds 2-4; the per-line sensitivity runs (45 % in r1, ~85 % later) and the verifies (46 % in r1) are the rest.
* **Expected C++ cost per round** (sec. 7.4, an estimate from operation counts): base audit 0.1-0.4 s, sensitivity
  1-27 s single-threaded depending on how incremental (threads divide it), verifies 0.05-0.5 s each, races < 1 s:
  ~2-10 s of rule time a countloop round against 190-360 s, and ~10-60 s against 929-1378 s on horner x8. The volume
  that decides it is the level walks re-made per line (<= 8.9e8 entries a band on countloop).

---------------------------------------------------------------------------------------------------------------------

## 1. The round as size_step.sh runs it, and the live configuration

### 1.1 Data flow (size_step.sh at 664229dd5e)

nextpnr's sizer (`NEXTPNR_SIZER`, npnr xilinx/line_size.cc) writes DIR/{routed.json, nextpnr.sdf} and calls
`size_step.sh DIR I` (I = round index). Env: SZ_R (research checkout), SZ_START (the sizes the design was synthesised
with), TC.

| step | size_step.sh | what | outputs |
|---|---|---|---|
| 1 | :17 | cells/gls/fid/xray_delay.py: prjxray Elmore delays per routed arc, a (lo:mid:hi) triple per arc (corner_sdf reads lo = FAST_MIN and hi = SLOW_MAX) | xray.sdf, arcs.tsv (M1, the other helper) |
| 2 | :20 | size_io.py cur: the sizes the route has (sec. 5.6) | sizes.vh |
| 3 | :25-31 | corner_audit.py at each band of AUTO_RULE_CORNERS (default "0.20 0.31", not overridden by the flow), the two in parallel | ca/rule_B/{soak.sdf, report.txt, lines.tsv, sizes.vh, verify.txt, negative_sized.tsv, tighten.log, skew.log, arb_fork.log} |
| 4 | :35 | merge_rules.py: per macro the max over bands; negative rows concatenated | ca/rule/{sizes.vh, negative_sized.tsv} |
| 5 | :36-53 | if (no negative rows or I >= 3) and AUTO_RACE_Z: race_find.py (20 000 model points), race_kappa.py (if AUTO_RACE_KAPPA), race_pad.py (raises lines in ca/rule/sizes.vh and appends R rows to ca/rule/negative_sized.tsv); AUTO_RACE_KEEP=1 appends the raced links to DIR/../race_lines.txt | race.txt, racek.txt, race_pad.txt, specs/ |
| 6 | :54 | size_io.py chains: per kernel chain base its proposed element count | chains.tsv (what nextpnr applies) |
| 7 | :57 | status: "clean 0" or "short N", N = rows of merged negative_sized.tsv (after race_pad) | status.txt |

Inside corner_audit.py, per band (CA:main 1256-1788):

1. corner_sdf.main (CA:1312-1320): the xray SDF collapsed to one corner (sec. 2.2) -> rule_B/soak.sdf.
2. Base audit `run_worker(chains=True, keep_logs=True)` (CA:1333): `worker()` (CA:223-397) = tighten.main (rules
   A, H, I, F, L, K, B, C, D), skew.main (rule E), arb_fork.main (rule J), rule_a_from_link (A', A'm),
   rule_a_joined (A'j, CA_JOINAWARE), chain_geometry. Logs are parsed back into constraint rows (parse_logs, CA:941).
3. Line map: chain base -> macro (knob_of_base, macro; CA:1336-1361); warnings.
4. Per-link costs c_lo, lut_lo, per-chain mean steps (CA:1362-1369).
5. Sensitivity: one audit per measured line with its chains' internal arcs x 0 (CA:1398-1431).
6. Greedy proposal: pad short rows (fix_negative), shrink longest-first, draw floor (off) (CA:1541-1580).
7. Verify loop: full audits with the proposal's lines scaled to their predicted delay; bump / pad / stall-undo
   (CA:1581-1615); trim by bisection and a final verify (CA:1616-1634).
8. Outputs: verify.txt, negative_sized.tsv (from the BASE audit's rows, not the verify's), report.txt, lines.tsv,
   sizes.vh, stdout summary (CA:1635-1788).

With CA_FAST=1 (live) the base audit runs in the corner_audit process and every later audit (sensitivity, verify) in an
os.fork() of it, through ca_fast's memo (CA:1166-1180 POOL, CA:233 install; ca_fast.py Pool 1083-1140); the results are those of fresh runs
(ca_fast's own claim, checked by research's ca_fast_e2e.sh). The port should treat CA_FAST as transparent.

### 1.2 The live configuration (frozen candidate list for SPEC.md)

Sources: size_step.sh:24-31, 38-47 (defaults), the flow's export line (research/data/unroll8/u8_v30.sh:44, identical in
npnr's composition draft `repo/npnr/data/cyc/abf_body.draft:67`), corner_audit / tighten / skew defaults.

| knob | value in the flow | read at | effect |
|---|---|---|---|
| AUTO_RULE_CORNERS | unset -> "0.20 0.31" | size_step:25 | two bands |
| --inst-rx | `\.chain\.g\[\d+\]\.u$:0.20` | size_step:30 | chain cells' IOPATH and IC into them at 0.20 at both bands |
| --cell | default "CARRY4=1,SELMUX2_1=1,SLICE_FFX=1" | CA:1265 | then CA_CELL_BAND=m36 rewrites CARRY4 / SELMUX2_1 |
| CA_CELL_BAND | m36 | corner_sdf.py:110-125 | CARRY4 / SELMUX2_1 band from a formula in the band (0.31 -> 0.4817 / 0.4305) |
| CA_RAM_BAND, CA_CHAIN_BAND_REL | unset | corner_sdf.py:126-160 | dead |
| AUTO_GUARD_E | 0.90,1.10 | size_step:24 | --guard-lo 0.90 --guard-hi 1.10 (rule E and J; rule E's nominal slope 0.90) |
| --a-frac / --a-min | defaults 0.03 / 50 | CA:1262-1263, 272 | req_guard = max(int(0.03 t), 50) for A, A', A'j, F, H, I, K, L, D |
| --slack / --floor / --max-iter | 0 / 1 / 30 | CA:1270-1284 | |
| CA_SIZERULE | 1 | size_step:28, CA:91, 1296-1297 | shrink priced at the line's own mean step; selects sized like any line (no protected set) |
| CA_SIZERULE_FLOOR, CA_SIZERULE_MLO | unset | CA:92-93 | dead |
| CA_TRIM | unset in size_step (auto_size.sh sets it only for its own trim step, auto_size.sh:506) | CA:102 | dead in the round |
| CA_JOINAWARE | 1 | size_step:28, CA:128 | A'j live |
| CA_BENCHCAP | 1 (flow export) | CA:176-178 | A'j's clocked / own-join sinks; CA_BENCHCAP_PS=19000, OWNJOIN=1 defaults |
| CA_PAD_STALL_PS | 10 (flow export) | CA:137 | verify loop's stall undo live |
| CA_PAD_SLOPE | unset | CA:145 | dead |
| CA_FAST | 1 | size_step:27, CA:186 | forks + memo (transparent) |
| CA_JOBS | 2 (flow export) | CA:1409 | sensitivity forks 2 at a time (transparent) |
| CA_ALLCONS, CA_DEBUG_FOREIGN, CA_JOIN_PEERS, CA_ODD_LINKS, CA_MUX_PEERS | unset (defaults: odd links ON, mux peers ON, join peers excluded) | CA:459, 467, 481, 486, 812, 1659 | as default |
| BD_SKEW_AND_JOIN | 1 | size_step:28 | positive C-elements wait for their latest input on earliest walks (E, A') |
| BD_SKEW_MUXN | 1 (default `${BD_SKEW_MUXN-1}`) | S:210 | rule E also at bdc_muxnN decode LUTs |
| BD_SKEW_STEER_SELF | 1 | S:185 | rule E steer-self floor live |
| BD_SKEW_E_JOIN | "" | S:199 | dead (all of skew.py's (6), e_join_*, ej_*) |
| BD_SKEW_GATE_LAPS_OFF | removed in v29: the lap cut is always on (S:173); any value but "1" exits (S:176) | | live: lap-cut request graph |
| --own-gate-laps-off-strict | not passed | S:155 | dead |
| BD_RAM_GUARD_PS | 400 | T:195 | rule B guard = vendor T_SU + 400 |
| BD_PEERS_CELL | unset -> on | T:841 | rule A's "downstream of the tail" (dropped from the peers) stays inside the cell, plus every stop the tail reaches |
| PYTHONHASHSEED | 1 | size_step:27 | fixes set iteration orders (sec. 6) |
| AUTO_RACE_Z | 4.5 | size_step:38 | race check live from round 3 or on a clean round |
| AUTO_RACE_KAPPA | 0.13 | size_step:41 | race_kappa live |
| AUTO_RACE_KEEP | 1 | size_step:47 | race_lines.txt kept across rounds; size_io never shortens those lines |

Dead code paths under this configuration (the port can omit them): `--cut/--drop-inst/--osc` handling (CA:292-308,
1280-1281, 1330; T:1928-1958); CA_TRIM everything (`_entry_pins`, `_trim_entries`, trim pricing, entry verify: CA:237-262,
1041-1056, 1088-1165, 1378, 1401-1402, 1441, 1466, 1488, 1509, 1530, 1688-1689); CA_SIZERULE_FLOOR / MLO (CA:1388,
1575-1580); CA_PAD_SLOPE; `select_path_macros` (CA:1235, needs `not a.shrink_selects`, which SIZERULE forces true,
CA:1297, 1404); skew's E_JOIN (S:1016-1216, 1408-1431, 1454-1462, 1520-1523, 1560-1567), STRICT_LAPS (S:155); tighten's `--emit`, `--select-pads`, `--list-audited`, `input_lead` (T:1362, never
called); rule L and K produce rows only on bd_link_dc designs (no rows on countloop; whether the flow ever emits
bd_link_dc: not determined, keep them). The default (non-SIZERULE) d_new branch (CA:1392-1393) is dead.

---------------------------------------------------------------------------------------------------------------------

## 2. The timing graph

### 2.1 Nodes, arcs, variants

* **Nodes are pins**, the string `"<instance>/<port>"` (SDF names, backslashes removed, T:318-324). A bd_c2n_split pair
  (`<C>$LUT6`, `<C>$LUT5`) is folded into one instance `<C>`: the O5 half's input arcs dropped, its output net folded
  onto `<C>/O6` with the largest (O5 - O6) IOPATH difference added (T:440-479, 520-528). countloop r1: 66 266 pins
  (13 410 outputs), 52 071 with outgoing arcs, 87 474 arcs after false-arc pruning.
* **Arcs** `edges[src] = [(dst, w), ...]`: every IOPATH (input pin -> output pin of one cell, first value of the first
  triple: the rise) and every INTERCONNECT (driver pin -> sink pin). **Order matters** (sec. 6): `edges` is a dict in
  order of a src pin's first appearance in the SDF, each list in SDF line order, the folded split arcs appended last
  (T:526-528).
* **False arcs** (T:1619-1690): a LUT input the INIT function provably ignores (using X_ORIG_PORT_A<k> to map logical to
  physical pins) loses its pin -> output arcs. Pruned in place, order kept (T:1571-1579). Must not change the storage
  census (else abort).
* **Storage nodes ("stops")** = output pins that feed an input pin of their own instance (T:568-583): every latch LUT,
  C-element, arbiter state. countloop: 3 717. Walks never expand a stop except as a walk's own start / a level's seed.
  A combinational cycle once stops are removed aborts (T:1918-1966; Tarjan `state_nodes` T:586).
* **feed** = {(o, ip): o a stop, ip an input of o that o drives} (the stop's own feedback arc; CA:554-568, S:339-350);
  never walked.
* **AND nodes** = stops matching `\.g[234]\.u\.u/O[56]$` (bd_ctree C-elements; 91 on countloop). On an EARLIEST level walk
  they are seeded with the LATEST of their reached inputs (S:556-576; BD_SKEW_AND_JOIN=1, and always in A'j).
* **Graph variants** (all share pins; differ by arc masks):
  - `edges` (all live arcs): every longest walk, `early_any`, rule I/F/L/K arc lookups;
  - `early_edges` = edges minus the FASTFALL side taps (`fastfall_side_arcs`, T:378: arcs into chain stage i>=1 not from
    stage i-1, on a stage that is fed by stage i-1, excluding `.uack` FASTRISE lines): the rising request;
  - `fall_edges` = edges minus the FASTRISE side taps (T:390): the falling acknowledge;
  - `req_edges` (rule E only) = early_edges minus every out-arc of a bd_steer select pin (the lap cut, S:804-811);
  - `binc[d]` = incoming (src, w) lists **in `edges` iteration order**, `srcs_of[d]` sets.
* **Delay lines**: instances matching `^(.+)\.chain\.g\[(\d+)\]\.u$` grouped by base, sorted by index (T:1078-1088);
  countloop: 292 chains, 712 elements. A **line** (macro) is a set of chains with one size: base -> knob_of_base
  (CA:1192-1220: memory port prefix fold, `.udly`, `.udly_s`, `.uack`, pipe `.rdly` stage -> `.sdelay` unless last
  stage, `.rdly`) -> `macro()` = "BD_SZ_" + upper(non-alnum -> _) (CA:1221). Kernel lines: macro prefix
  BD_SZ_BRIDGE_I_UDUT_ (--prefix bridge_i.udut.).
* **Changed pins of a line** (what a sensitivity / verify scale touches): every src pin of the line's chains whose arc
  goes to a pin of the same line (its LUT arcs and the element-to-element hops; CA:209-220, 279-288); countloop: 1 429
  over all lines (~5 per line).
* **Sites and structures read from the routed JSON** (topology only, once per route): request sites (`.uor` anchors,
  T:1099), select consumers (bd_steer `u`+`uack`, bd_mux `uj0/uj1`, T:1713), bdc_muxnN decode LUTs (T:1782),
  arbiters (arb_fork), bench clocks (BUFG-driven SLICE_FFX CK, CA:700-707), link C-node logical pins (orig_ports),
  latch / controller names (regexes T:1139-1263).

### 2.2 Weights per corner

corner_sdf.py:102: each triple `(lo:mid:hi)` of an IOPATH or INTERCONNECT line becomes `v = int(round(lo + b*(hi-lo)))`
(Python round: half-even on the double) with lo = FAST_MIN, hi = SLOW_MAX of the xray SDF (integer ps), and
b = 0.20 for an IOPATH of a chain instance and for an INTERCONNECT INTO a chain instance (--inst-rx), else the cell band
for IOPATHs of CARRY4 / SELMUX2_1 (m36 formula, rounded to 4 decimals) / SLICE_FFX (1.0), else the band (0.20 or 0.31).
SETUPHOLD keeps FAST_MIN (read by nothing in the rule). So every arc weight the rule sees is an integer ps; every
arrival is an integer sum. A sensitivity / verify run rescales a line's arcs per arc: `int(round(w * f))` (CA:287).

### 2.3 Sizes (countloop r1, band 0.31; horner x8 from research's profiles)

| | countloop r1 | horner x8 (research) |
|---|---|---|
| pins / with arcs out / arcs | 66 266 / 52 071 / 87 474 | ~80 068 / ~62 k / ~97 k (dict README: 4.7 graphs x 62 k rows = 458 k arcs) |
| stops / AND nodes | 3 717 / 91 | n/a |
| chains / elements / measured lines | 292 / 712 / 216 | 232 lines (inc README) |
| constraints (base) | 471: A 46, a 20, E 93, H 150, I 72, F 35, D 45, J 10 | n/a |
| verify audits a band | 34 (kept verify.txt) | n/a |
| Python CPU a band-round | 678 s (r1 at 0.31, measured, sec. 7.4) | 404-735 s with research's held speed patches rulefast7_v3 + rulefast8_c applied (dict/README.md:97-120); HEAD lacks them, ~1.8x that by research's ratios (0.684 x 0.83; derived, not measured) |

---------------------------------------------------------------------------------------------------------------------

## 3. Every walk: the graph quantity, its sources, its cost, its C++ form

Notation: `L(s, x)` longest arrival from s to x, `e(s, x)` shortest, over the stated variant, never expanding a stop
other than s, optionally confined to an instance-prefix region (a pin is entered only if its instance is in the region;
s itself may be outside). Counts are countloop r1 0.31, ONE base audit, Python, CA_FAST off
(runs/rulemap/cl_r1_031/stats.json); "tables" = distinct walks computed (Timing caches per (start, confine)).

### 3.1 tighten.walk (T:636) -- the Timing tables (T:944-989)

* **What**: single-source label-correcting relaxation in FIFO passes, longest or shortest, stops not expanded,
  optional confine (T:636-688). Returns {pin: arrival}. A pin is re-expanded only when its value changed (T:674).
* **Values are order-independent** (true extremal path lengths over a DAG: stops cut every cycle). Its dict order is read
  by nothing live (the only order-reading caller, `input_lead` T:1362, is never called). So: **exactly one O(V+E) pass
  in topological order of the (confined) cone** in C++. This removes the label-correcting loop's re-expansion that makes
  horner's confined longest walks cost 8x their shortest twins (226 vs 28 ms).
* **Calls**: late_conf 7 826 (avg 35 pins), early_conf 8 011 (avg 35), unconfined shortest (early / early_fall /
  early_any) 4 181 (avg 65), unconfined longest 1 833 (avg 17); 2.3 s Python. On horner x8: 20 602 tables a base
  audit, 89.5 s, 65 s of it in 288 confined longest walks of ~2 830 pins (inc/README.md).
* **Who reads them**: check / check_bundled (3.2), earliest_disturbance (3.4), rule I (3.5), F (3.6), C, upstream_data_lag
  (3.3), A' (`foreign`, `unc`, the gate `T.check` at CA:476-480), dc_ack_exit (bd_link_dc only).

### 3.2 check() / check_bundled() (T:992, T:1013): rule A (tighten), B, D, and A''s gate -- per (source x peer) pairs

* check(timing, srcs, late_pins, early_pin, guard, confine) = min over s in srcs reaching early_pin, p in late_pins
  reached from s, of `e(s, early_pin) - L(s, p) - g(L(s, p))` (early on early_edges, late on edges, both confined).
  check_bundled = `min_s e(s, early_pin) - max over (s, p) [L(s,p) + g(L(s,p))]`.
* **Calls**: check 58 (sum |srcs| 7 826, sum |peers| 3 027, 932 k (s, p) pairs), check_bundled 100 (2 742 srcs, 406 k
  pairs). Each source costs one confined early and one confined late table (that is where 3.1's ~16 k confined tables
  come from).
* **C++, exact**: g(t) = max(int(0.03 t), 50) is non-decreasing, so t + g(t) is strictly increasing and
  `max_p [L + g(L)] = Lmax + g(Lmax)` with `Lmax(s) = max_p L(s, p)`. So per site:
  - one BACKWARD shortest pass from early_pin over early_edges (confined: a predecessor u is relaxed into, and expanded
    from only if u is inside the region and not a stop) gives e(s, early_pin) for every s at once;
  - one BACKWARD longest pass from the super-sink {late_pins} over edges gives Lmax(s) for every s;
  - margin(s) = e - Lmax - g(Lmax); the row is the min over s. Equal in exact (integer) arithmetic: **2 passes per site
    instead of 2 x |srcs|**. A source u that is a stop or lies outside the region gets its value when the backward
    pass reaches it but is not expanded further back (a forward walk starts at such a pin but never passes through it),
    which keeps the per-source semantics exact; the margin is then read only at the sources in `srcs`.
  - The argmin text (which source, which peer, t_e / t_l printed in the row) needs one forward pass from the winning
    source; ties among sources are broken by **set iteration order** (sec. 6, low outcome risk).
* rule A tighten adds, for bundled pairing, `upstream_data_lag` (T:1194): max over the upstream links' latch pins and
  their controllers (stops whose arcs enter the latch inputs, plus a dc link's b) of L(ctl, latch_pin) confined: one
  forward longest pass per controller (10 calls). Rule B: check over srcs = starts_reaching(clk) with guard
  T_SU[port] + 400; rule C: min over s in starts_reaching(head) of e(s, tail) - e(s, ram/CLKARDCLK) (two backward
  shortest passes); rule D: per consumer, min over request pins of check_bundled (report only, not sized).

### 3.3 Topology functions that dominate the Python profile (no weights; once per route, not per run)

| Python | cost on countloop | quantity | C++ |
|---|---|---|---|
| `upstream = {p for p in edges if is_output(p) and head in reaches(p)}` (T:876-877, CA:450, also A'j CA:755) | 800 k `reaches` calls, 20.6 s | outputs that reach the chain head through non-stop pins | ONE backward BFS from head: a predecessor is collected, and expanded only if it is not a stop |
| cell_boundary (T:888) | 130 calls, 20.3 s | pins entering the region from outside + stops inside | prefix index over instances (sorted names / hierarchy tree): O(region) |
| latch_data_pins (T:1332) | 326 calls, 7.9 s | latch inputs that are not enable / feedback / constant-driven | per-instance pin lists: O(latch pins) |
| downstream_of, site_peers, reaches(tail), starts_reaching (T:926, limit 20 000), back_reach (S:719, crossing-levelled backward BFS), request_sites, select_consumers, muxn_decode_sites, find_chains, chain_side_arcs, false_arcs, storage_nodes, state_nodes | ~10 s together | structure | indexes built once per route; incremental across rounds by region |

These are pure topology and are equal in exact arithmetic by construction (set equality). A sensitivity or verify run
never changes them (only weights change); ca_fast memoizes them for that reason.

### 3.4 Rule H: earliest_disturbance (T:1402) -- Dijkstra over storage crossings

* Per controller ctl (a stop that drives bd_latch enables; 157 with data pins): Dijkstra from ctl where a settled
  stop s contributes its whole shortest table (`early_fall(ctl)` or `early(ctl)` for the start, `early_any(s)` after),
  pushing every other stop it reaches unless `skip` (own latch instances); `hit` = min over settled s of
  best[s] + e(s, any target d_pin). 9.5 s Python (incl. the early_any tables; cached across controllers).
* Values are unique (Dijkstra labels and a min): order-independent.
* **C++, exact**: build once per run the **condensed stop graph** Gs: for every stop s, an arc s -> o of weight
  e_any(s, o) for every stop o its shortest table reaches, plus `near[s]` = min over latch data pins of e_any(s, pin)
  -- but `near` depends on the controller's targets, so keep per stop the (pin, e) entries for latch data pins, or
  compute per controller `min over targets` by a backward pass from the targets (one multi-source backward shortest pass
  per controller's d_pin set, stopping at stops). Then each controller is a Dijkstra on Gs (~3.7 k nodes) + its own
  first table. Cost = sum over stops of their cone (each combinational arc counted once per stop that reaches it
  without crossing storage; ~width-fold on datapaths) + controllers x Dijkstra(Gs).
* Incremental: a sensitivity run only DEcreases weights (scale 0): the decremental update ca_fast already uses
  (ca_fast.py:20-27, 876-1040: relax from the stops whose tables changed) is exact.
* Rest of rule H: t_en = max over enables (arc + max LUT arc), t_exit = e_fall(ctl, tail of the uack line) confined to the
  link, t_ext = min over d_pins dp and s in starts_reaching(dp) not reached / not own of t_exit + e(s, dp) (one backward
  shortest pass per d_pin set), margin = min(t_int, t_ext) - t_en - g(t_en) (T:2108-2213).

### 3.5 Rule I (T:2214-2358) -- composed arrivals between consecutive link stages

Per controller ctl with data pins, per upstream controller `up` that reaches ctl (`ctl in e(up)`) and whose latches
feed ctl's data: t_close = e(up, ctl) + e(ctl, up) + e_fall(up, ctl) + t_close_rel (Muller; dc: e(up, ctl) +
t_close_rel); t_data = max over feeders f (up's latch outputs) and dp of L(up, f) + L(f, dp) + max arc(dp) +
loop_wire; margin = t_close - t_data - g(t_data); worst over ups. All unconfined single-source tables from stops: the
same condensed-stop-graph tables as 3.4 (early / early_fall / late from each stop). Exact.

### 3.6 Rule F: audit_fastfall (T:728-800) -- per FASTFALL line

Arc lookups along the chain (the ripple min / max recursion, T:752-787), L(src) for the head input, e_fall(src, tail),
and `shortest_to(tail, src)` (T:690): a point-to-point Dijkstra over the WHOLE graph through stops and cycles (limit
200 000 pops; 35 calls). margin = (e_fall + shortest_to) - t_flush - g(t_flush). Exact as is; cheap in C++.

### 3.7 skew.walk (S:407) and walk_floor (CA:598) -- level walks, one table per storage-crossing count

* **What**: from `launch`, level 0 = the FIFO label-correcting relaxation (as 3.1) over the variant, never expanding a
  stop nor re-relaxing a pin seeded at this level (S:480-515), arcs in `feed` skipped; then the next level's seeds: each
  stop o != launch with an input ip in this level's table: o = min (earliest walk) / max (latest walk) over its
  non-feedback inputs of tab[ip] + arc; on an earliest walk an AND node = MAX over its reached inputs (S:556-576);
  walk_floor adds `floor` (A'j join credit: seed = max(reached, floor)) and `req_only` (a link C node seeded from its
  request pin alone, CA:648-670). Up to K + 1 = 7 levels (S:247), stops at an empty level. `term` (a cell prefix the
  walk may enter but not leave, S:550-552: rule E's bd_steer gate cell, and A''s BD_PEERS_CELL laps, CA:519-525).
  Returns per level {pin: arrival} and {pin: (level, predecessor)}.
* **Values are order-independent** (per level a DAG pass from the seeds; seeds are min / max of values).
  **Predecessors are not**: the loop keeps the first relaxation that reached the final value, in FIFO order, which
  depends on the seed order (the iteration order of the stop SET, S:327-336, 550 / CA:648; _walkc.c the same), the adjacency
  order (SDF order) and binc order (first of equal inputs for AND / stop seeds, S:571 `v > best_v[0]`).
* **Calls** (base audit): earliest 269 (avg 9 685 table entries over all levels), latest 171 (avg 19 760); walk_floor
  earliest 35 (8 925), latest 37 (17 165): ~9.6 M level-table entries, 2.6 s in C (_walkc). On horner r4 0.31:
  531 calls in the parent, 2 782 in the forks (dict README).
* **Who reads the values**: `at(levels, pin)` = (value, first level holding pin) (S:749) in rule E, A', A'j; A' also
  `wt[:r+2]` (data may cross one more storage than the request, CA:525); A'j `at(lo, p, 3)` (levels < 3).
* **Who reads the predecessors** (path_to S:769, 3 664 calls): rule E divergence point t_c (S:938-958) and knob
  (req_knob S:1533 on the binding request path), steer-self chain test (S:592-652), A'j capture-path test (`tail in
  pe`, CA:877), A'j credit-path tests (CA:829-850), A'j row text (stops_on).
* **C++**: values: a topological DAG pass per level (exact). **Lazy levels**: level k depends only on levels < k, and
  every consumer reads the FIRST level holding a pin (or levels < 3 / < r+2), so compute levels on demand and stop at
  the deepest one asked for: exact, and probably most of the saving on long walks (most walks reach their target in
  levels 0-2 while the full walk sweeps 7 levels; the per-level split was not measured here). Predecessors: port
  _walkc.c's FIFO loop verbatim over the same adjacency and seed orders if exact tie-breaks are wanted (it is already C,
  "step for step"), with a canonical stop order (sec. 6.1); or adopt a canonical tie-break (a flow change).

### 3.8 Rule E (skew.main S:821-1649) -- per select gate, a search over launches

* Gates: every bd_steer / bd_mux request-select pin pair on one LUT (S:972-983) and, MUXN, every bdc_muxn decode LUT's
  (request, index pin) pair (S:989-994).
* Launch candidates: `back_reach(rp)`, `back_reach(sp)` (backward BFS with crossing counts, topology); common stops,
  non-constant, sorted by (select crossings, request crossings, name) (S:1232); the first 4 plus each latch output's
  link C node at the minimum select crossing count (S:1286-1296).
* Per launch: earliest level walk on req_edges (term = the gate's cell at bd_steer gates, S:804-819) and latest on edges
  (cached, CACHE_MAX 64 LRU, S:1006); e = at(out_f, rp), l = at(out_t, sp); steer-self (5): for a latch launch X of link
  L with L's C node cn in stops and a qualifying join J: walks from cn; floor = max over J's inputs ip of
  e(cn, ip) + arc - L(cn, X) along a validated chain; if floor + wj > e: e = floor + wj, t_c = -L(cn, X) (S:1320-1388, self_request_floor S:592-652);
  else t_c = min(divergence(), e, l) (S:1404).
* Guarded margin per launch `g = 0.90 (e - t_c) - 1.10 (l - t_c)` (float); worst = min g (strict <, launch order);
  row = int(0.90 (t_req - t_c) - 1.10 (t_sel - t_c)) (S:1478-1480, int() truncates toward 0); MUXN keeps the worst
  (guarded, raw) pair per decode LUT (S:1481-1486); rows sorted as tuples (S:1488).
* Cost: per gate <= ~5 launches x 2 walks, cached; 93 E rows on countloop.
* Enumeration bound: launches per gate <= 4 + (latch outputs at the minimum select crossing count); the divergence
  comparison is O(path length). Not a path enumeration.

### 3.9 Rule A' (rule_a_from_link CA:400-552) and A'm (keys set in worker, CA:370-381)

Per request site (parent, head, tail, links) whose peers are not all covered by a common-source check: gate
`T.check(...) is not None` -> tighten's A stands (unless uncovered peers `unc` -> A'm rows); `foreign(s)` refuses the
site if a source outside the region reaches a peer without crossing an upstream link's latch. Then for each upstream
link L (sorted) and each of its C nodes (`.ctl.u.u/O6`, `.ctl.ub/O6`) in stops: wf = earliest level walk on
early_edges, wt = latest level walk on edges (term for BD_PEERS_CELL laps); r = at(wf, tail); t_d = max over peers of
at(wt[:r_level + 2], p) (ties: higher level, then larger pin name); margin = r - t_d - g(t_d); worst over launches
(strict <, launch order). Values only: **no predecessor is read** -> exact with DAG levels.
* `foreign()` was research's hot spot (8.95 M lookups on usqrt): per source, any peer in L(s, region); in C++ one
  backward reachability pass from the peer set inside the region marks every source that reaches a peer (exact).
* `unc` (CA:483-484): peers p with no s in srcs such that p in L(s, conf) and tail in e(s, conf): backward reachability
  from tail (early_edges) gives the s set; forward reachability from that set (edges) marks covered peers (exact).

### 3.10 Rule A'j (rule_a_joined CA:675-928; keys CA:382-391)

Per site with an A' row: the data cone from the peers forward to captures (latch data pin -> its enables; select pin ->
its gate's request pins; CA_BENCHCAP clocked D/CE -> the request's entry pins into that clock domain + 19 000 ps;
own-join inputs ignored; anything else "odd" -> unsized "j" row) (topology, CA:751-806). Per launch S (upstream link C
nodes): lo = latest walk_floor from S; data at captures = at(lo, p, 3); join credit floor[J] (CA:808-858): for the
single AND join J the tail reaches, for each input ip of J not reached from the tail, for each forward ancestor /
acknowledge source L0 of S: e2 = earliest walk_floor from L0 (req_only if L0 is an ancestor), ri = at(e2, ip),
rS = at(latest from L0, S) at level 0, with path tests on e2's predecessors; cand = min over L0 of ri - rS;
floor[J] = max over ip of cand + arc. Then ea / ef = earliest walks from S without / with floor; per capture pin:
best event = min over its events of at(tabs, e) + a_e (latch EN->Q min arc, or 19 000), **valid only if the
predecessor path to the event passes `tail`** (CA:877), else the pin is "odd" and the whole cell keeps A'. Guard
g(t_d + a_d), or g(t_d + a_d + t_e + 2 l_cred) when the credit binds; margin = t_e - (t_d + a_d) - g. Knob = parent
unless the credit binds and the own-request bound differs (then None: pad_target picks by slope).
* Enumeration bound: per site |launches| x (|J inputs| x |L0 candidates| walks); L0 = handshake stops driving S's
  req / ack pins (hs_sources, a backward DFS to stops). Small (37 + 35 walk_floor calls on countloop).

### 3.11 What is a true enumeration, and its bound

| item | why it is not one pass | bound |
|---|---|---|
| rule E launch set | worst over launches, each its own walk pair | <= 4 + latch outputs at min select level, per gate; walks cached by (launch, dir, term) |
| rule E divergence t_c, knob; steer-self chains; A'j capture / credit path tests | read ONE recorded optimal path (predecessors), not a value | O(path length) each; but which path is a tie-break (sec. 6.1) |
| A' / A'j / E per-launch worst | min over launches | as above |
| rule H | Dijkstra over stops whose arcs are whole tables | condensed stop graph: sum of stop cones, then |controllers| Dijkstras on ~|stops| nodes |
| rule I | pairs (ctl, up) of linked stages | per controller its upstream stages (handful) |
| check / check_bundled | (source x peer) pairs | 2 backward passes per site (exact, 3.2) |
| rule F shortest_to | point-to-point through cycles | one Dijkstra per FASTFALL line (35) |
| median_hop (T:1439) | sorts every arc weight > 0 every audit | an integer histogram, O(E) once, O(1) per changed arc; text-only use (sec. 4) |
| sensitivity | one audit per line | sec. 5.1 |
| verify loop | <= 30 iterations + bisections, serial | each differs from the last by a few lines: incremental (sec. 7) |
| race_find | per steer IC lookups by full scan (O(races x IC)) | an index by dst / src pin |
| race_mc | 20 000 draws per race | per draw O(path arcs + pips) |

---------------------------------------------------------------------------------------------------------------------

## 4. Every rule row: formula, guard, rounding, text

All margins are integers (ps). `g(t) = max(int(0.03 t), 50) + SLACK` (corner_audit's patch of tighten.req_guard, CA:272;
SLACK 0); int() truncates. SIZED_RULES = "AEFHIKLBC" (CA:190): rows with these rules and a kernel key (label starts with
bridge_i.udut.) are sized and counted as negatives; a, j, D, J are reported only.

| row key | rule | margin | knob (pad target hint) | source |
|---|---|---|---|---|
| `A <parent>` | A (or "a" when A' exists) | check (common source) else check_bundled - upstream_data_lag; text: links, chain_ps, req, peak, guard, margin, verdict | parent | T:1994-2107, parse CA:959-962 |
| `A' <parent>` | A ("a" when A'j is sized) | sec. 3.9 | parent | CA:530-552, 378, 391 |
| `A'm <parent>` | A | A' on uncovered peers only | parent | CA:483-495, 376 |
| `A'j <parent>` | A, or "j" (unsized, keeps A') | sec. 3.10 | parent / None | CA:877-903, 389 |
| `H <ctl inst>` | H | min(t_int, t_ext) - t_en - g(t_en) | ack_knob (link.uack, T:1266) | T:2108-2213, CA:963-964 |
| `I <ctl inst>` | I | t_close - t_data - g(t_data) | stage_delay_knob(up, ctl) (T:1280) from the next log line | T:2214-2358, CA:965-970 |
| `F <base>` | F | t_reuse - t_flush - g(t_flush) | None | T:728-800, CA:972-977 |
| `L <ctl>` / `K <ctl>` | L / K (bd_link_dc only) | t_close - t_follow - g / t_close - t_data - g | None | T:2402-2553 |
| `B <ram>` (`#2` for port B) | B | e(s, clk) - L(s, payload) - (T_SU + 400) | None | T:2554-2714 (B and C) |
| `C <base>` | C | min_s [e(s, tail) - e(s, clk)] - T_CO (2454, T:179) | None | T:2554-2714 (B and C) |
| `D <parent> (<kind>)` | D (screen) | check_bundled | None | T:2715-2800 |
| `E <request pin>` | E | int(0.90 (t_req - t_c) - 1.10 (t_sel - t_c)) | req_knob, from "fix:" (only when <= 0) | S:1478-1615, CA:980-1013 |
| `J <arb> c<k>` | J (screen) | int(0.90 (early - c) - 1.10 (late - c)), c from the route tree | None | arb_fork.py:150-176, CA:1014-1018 |

* Rows come from parsing the audits' TEXT logs (CA:941-1019): a row is any 2-space-indented line containing
  `margin <int>` inside a section header `X. `; E rows from the verbose blocks. A duplicate key gets " #2", " #3" in
  emission order (CA:945-950).
* Rounding: arcs integer at the corner (int(round()) per arc, sec. 2.2); sensitivity / verify scaling int(round(w*f))
  per arc (CA:287); guards int(0.03 t); E / J int() of a float toward zero (so an E row in (-1, 0) reads 0, not short).
  t_elem (median LUT + median hop, int) and median_hop only price the audits' own text (want / verdict / "fix: n
  elements"); corner_audit never uses them except to read E's knob from the "fix:" line.
* Text: report.txt = header + NEGATIVE list + every row sorted by margin (stable on row order) with "depends on:
  MACRO(-dM|all)" (CA:1666-1733); lines.tsv = macro, size, proposed, D_ps, D_new_ps (%d of a float: truncation),
  c_rm_ps, #constraints, why (CA:1734-1745); sizes.vh = header + every macro of the input sizes.vh in its order,
  "   // was N" when changed (CA:1747-1758); negative_sized.tsv = "rule margin key fix" for sized kernel rows of the BASE
  audit below slack, sorted by margin (CA:1651-1655); verify.txt = the last verify audit's rows + its FULL tighten and
  skew logs (CA:1635-1643; its "iterations" = every verify made, trims included: byte-identical verify.txt needs every log line; recommend leaving it out of the bar).

---------------------------------------------------------------------------------------------------------------------

## 5. Sensitivity, greedy shrink, verify, D(m), merge, size_io, races

### 5.1 Sensitivity (CA:1398-1431)

* For each measured line (every sizes.vh macro with a chain in the netlist and size > 0, kernel or harness; sorted by
  name; countloop 216, from 292 chain bases): a full audit with all its chains' internal arcs x 0. `sens[mac][k] = M_base(k) - M_zero(k)` when
  > 2 ps, math.inf when row k is absent in the zeroed audit (CA:1421-1429). A row's key must therefore be stable across
  audits (sec. 6.2, the "#n" numbering).
* Only margins and keys are read from these audits (texts and knobs come from the base audit).
* **C++ forms**:
  - **Exact, incremental (recommended first)**: zero the line's arcs, recompute only the tables whose read set holds one
    of its changed pins (~5 pins a line), with early cutoff where a recomputed value equals the old one, recompute the
    rows that read a changed table, compare, revert. Per-pin read sets: a tighten table reads every pin it expanded
    (= every non-stop pin in it); a level walk reads, per level, the pins in that level's table. countloop measurement
    (stats.json, read sets of the base audit's tables): a line touches a median of 1-3 tighten tables of each kind
    (sum over the 292 chain bases: 2 204 tables, 0.17 M entries: negligible) but a median of 57 / 171 latest and 45 / 269 earliest
    level walks and 8 + 4 walk_floor walks; summed over the 292 chain bases (a line's set is the union of its chains'), the touched level-walk tables
    (all levels, whole tables) hold **8.9e8 table
    entries a band** -- the dominant term. Exact savings: resume at the first level holding a changed pin (ca_fast's
    `_resume`); lazy levels (3.7); early cutoff on values.
  - **Arrival / required-time closed form** (shortest quantities only): zeroing the line's arc set F (its ~5-10 changed
    arcs) can only shorten shortest paths, and the new distance is exactly
    `e'(s, t) = min(e(s, t), the best walk s -> u1 ->(0) v1 -> ... -> uk ->(0) vk -> t)` over the arcs (u, v) of F,
    the legs between them at their ORIGINAL distances: a Dijkstra on a "portal" graph of the 2|F| endpoints, fed by
    forward arrivals e(s, u) (already in s's table), backward required times e(v, t) (sec. 3.2's backward pass) and the
    portal-to-portal distances (one short pass per portal, once per line, shared by every row). Equal in exact
    arithmetic (the textbook decrease-only update; for a linear chain the single-segment form
    `min over i <= j of e(s, in_i) + e(out_j, t)` is the usual case, re-entering the same line is not excluded in
    general). Valid for the shortest sides of A (tighten), B, C, D, H and I. **Not** a closed form for: a LONGEST side
    through the line (a decreased weight can lower a longest path, and the new value is a max over paths that avoid
    the line: a re-walk of the affected cone, "pull" recomputation in topological order with early cutoff), the level
    walks (min / max / AND-max seeding couples levels), rule E's t_c and steer-self floor and A'j's floors / path tests
    (predecessor-dependent). Those need the cone re-walk.
  - **Early cutoff inside a walk** (exact): process the affected pins in topological order, recompute each from its
    in-arcs (max / min over all of them, or the AND rule at a seed), and propagate only where the value changed; across
    levels, a level's seeds change only where a seeding value changed. The cost is the region whose arrival actually
    moves, not the whole table. ca_fast re-makes a stale walk in full from its first stale level (`_Walk`, ca_fast.py:359)
    and cuts off only at the composite: a site row is reused when every pin it read kept its arrival and predecessor
    (`_fine_ok`, ca_fast.py:435). Predecessors of pins whose value did not change keep their old pointer, which can differ from what a
    fresh FIFO walk would record on a tie (sec. 6.1-1).
  - **Approximate** forms (e.g. dM = the line's delay on the binding path) differ whenever the binding path switches;
    a flow change.

### 5.2 Per-link cost model D(m) (CA:1362-1397, SIZERULE branch live)

From chain_geometry (CA:1023-1087): per chain n elements, D = the rise path through the chain's own arcs (first element
from its input LUT arc, then hop + LUT arc, min at each element), steps = per element the min hop + LUT arc.
c_lo = min step over every chain of the route; lut_lo = min chain LUT arc; c_own(b) = mean step of chain b (float),
D/n with no steps.
`d_new(b, m)`: m = n -> D; m > n -> D + (m - n) c_lo; m = 0 -> 0; else max(0, D - (n - m) c_own) (CA:1373-1391, c_own CA:1387).
`d_of(mac)` = max D over the macro's chains; `delta(mac, m)` = max over chains of D - d_new (shrink) / min (pad).
`slope(mac, k)` = max(nominal(k), dM / D) with nominal 0.90 for E, 1.0 otherwise; `drop(mac, k, m)` = 0 when padding,
else min(slope x delta, dM) (CA:1432-1443). Floats (Python doubles) throughout.

### 5.3 Greedy (CA:1449-1634)

1. **Pad what is already short** (fix_negative, CA:1494-1523): rows k with margin < 0, in margin order (stable on row
   order); need = -(margin + gain[k]); target = pad_target(k): among sized lines that depend on k and are not stalled
   for k: the one whose knob path equals the row's knob or ends with "." + knob (first in sized_lines order), else max
   by (slope, dM) (first max in sized_lines order); grow m from n0 until credit >= need (credit = gk (m - n0) c_lo,
   gk = min(nominal, dM / D), nominal if dM = inf; cap n0 + 200); every row the line depends on gains credit.
2. **Shrink, longest line first** (CA:1543-1574): budget[k] = margin + gain[k] for every sized row; for each sized line
   in order of -d_of (stable: **ties keep sized_lines order = find_chains order**), skip padded lines; a line on no row
   goes to floor 1 if its A'j row is sized (measured free) else keeps; else the smallest m (from n - 1 down to 1,
   stopping at the first failure) with drop(m) <= budget for every row it is on; budgets debited.
3. **Verify loop** (CA:1581-1615, max 30): verify(prop) = a full audit with every changed line's chains scaled by
   d_new / D (per arc int(round(w f))); bad = sized kernel rows < 0. PAD_STALL 10: a bad row whose margin moved < 10 ps
   since its last pad undoes that pad and marks the line stalled for the row. For each bad row (in the verify audit's
   row order): if some shortened line depends on it, the one with the largest drop gets +1 (several bad rows can bump
   the same line in one iteration); else it is padded by fix_negative; a key not in the base rows is noted "_new".
4. **Trim** (CA:1616-1634): every raised line, in order of the largest raise (stable on first-raise order), is bisected
   between its pre-raise size and its size, each probe a full verify; then one final verify.
5. sizes.vh = prop; negative_sized.tsv from the BASE rows (sec. 4).

### 5.4 merge_rules.py

Per macro: the largest size over the band dirs, first-seen order; negative rows: every band's, with the band dir
appended. Trivial.

### 5.5 Races (size_step.sh:38-53; round >= 3 or a rule-clean round)

* race_find.py: every bd_steer half whose condition pin is driven by a link latch `L.lat.odd.u/O6` and whose request
  pin is driven by a join `*_j.*` fed by L's request line `L.rdly.chain.g[last]` -> a spec (S path: ctl -> latch enable
  -> latch -> condition pin -> output; F path: ctl -> rdly g[0] .. g[last] -> join -> request pin -> output), from
  arcs.tsv only (O(races x |IC|) dict scans as written). Needs from the graph: per-arc FAST_MIN..SLOW_MAX (not just the
  corner value) and, for race_mc, each IC arc's route branch pips (routed JSON ROUTING) and the sink's region (BEL).
* race_mc.py (per race, N = 20 000): a Monte-Carlo of the draw model: XC, XR ~ U[0.20, 0.31], per-pip factors
  1 + 0.126 N(0,1) (one per pip per draw, shared by every arc through it), per-arc IOPATH factors, 10x10-slice region factors 1 + 0.02 N(0,1);
  `random.Random(12345)` (MT19937, Python's gauss); prints mean, pstdev (statistics: exact-rational sums), quantiles.
* race_kappa.py: per spec, kappa = min over corners c in {fast, slow} of (F_c - S_c) / (F_c + S_c); elements to add per
  corner ceil((S_c (1 + T) / (1 - T) - F_c) / e_c), e_c = the median corner-c minimum of one element (statistics.median;
  race_kappa.py:9-23, 75, 115-130).
* race_pad.py: races with printed z = mean / sd ("%.2f") < 4.5, or kappa < 0.13: raise the link's DELAY line to
  max(proposal, cur + 1) (kappa: cur + max(1, estimate)); R rows appended to the merged negative_sized.tsv.

### 5.6 size_io.py

`cur`: per macro of SZ_START in its order, the max element count of its chains in routed.json (else START's value);
extra kernel macros sorted. `chains`: per kernel chain base (sorted), the merged proposal's size for its macro (else
cur's), raised to cur's for race_lines.txt macros, at least 1 -> chains.tsv. Needs only the chain instance names.

---------------------------------------------------------------------------------------------------------------------

## 6. Exactness hazards, ranked by OUTCOME risk (can it move a line by an element or flip a row by > ~1 ps?)

### 6.0 Measured: the same round under PYTHONHASHSEED 1 and 2

The HEAD rule was run twice on the kept countloop r1 inputs at band 0.31 with everything equal except PYTHONHASHSEED
(1, the flow's value, and 2). That changes every set iteration order at once: the stop order that seeds the level
walks (so the predecessor tie-breaks of 6.1-1), the chain / line order (6.1-2), check()'s source order (6.3), and the
order of every other set of pins.

| output | seed 1 vs the kept round (12-21) | seed 2 vs seed 1 |
|---|---|---|
| base tighten.log / skew.log / arb_fork.log | (not kept) | identical (all rows, t_c, knobs, "fix:" lines) |
| sizes.vh, negative_sized.tsv | identical | identical |
| report.txt (every row, margin, "depends on") | identical | identical |
| verify.txt (34 verifies; last verify's rows + full logs) | identical (iterations 34) | identical |
| lines.tsv | identical | same rows; 49 rows of equal D in a different order (the stable sort keeps line order) |

So on this round no tie that the hash order breaks reaches any number or proposal: the order hazards are latent, not
active. One round of one kernel is not the corpus, and the adjacency order (SDF order, 6.1-1 (b)) was the same in both
runs, so a C++ graph built in a different arc order is not covered by this test. The cheap way to cover both on the
corpus: run the reference with a canonical stop / line / adjacency order against its current output (sec. 6.1-1).

### 6.1 HIGH -- can move lines by elements

Ranked by how far an outcome moves if the port gets the item wrong; 6.0 says how often the ordering ties occur.


1. **Predecessor tie-breaks of the level walks** (S:407-589, CA:598-672, _walkc.c). Equal-length paths are common
   (integer ps, repeated cells, a = 50 ps guard floor). The recorded path decides:
   rule E t_c -> guarded margin moves by (1.10 - 0.90) x delta(t_c) = 0.2 x delta(t_c) ps (tens of ps for a shared
   prefix of a few hundred ps); rule E's knob (req_knob S:1533: which line a short E row pads first); the steer-self
   floor (chain accepted or not: the row may move by the whole floor); A'j's `tail in pe` (CA:877: a capture with no
   path through the tail turns the WHOLE cell back from A'j to A', a different row with a different margin and knob)
   and the credit path tests (CA:829-850: credit on / off changes the guard and the knob).
   The tie-break depends on (a) the FIFO processing order, (b) adjacency order = `edges` order = first appearance of a
   src pin in the corner SDF (so M1 must emit arcs in nextpnr's SDF order, and research found that order changes
   every round: inc/README.md), (c) binc order (S:571, CA:657 `v > best_v[0]` keeps the first equal input), and
   (d) **the iteration order of the Python set `stops`** (S:327-336 `pos` and S:550, CA:648 `for o in stops`; _walkc.c
   stops_sync) -> hash-seed dependent. C++ cannot reproduce CPython's set order robustly (SipHash-1-3 keyed from the
   seed + the table's insertion / resize history). Recommendation: make the reference canonical first (a one-line
   change: iterate `sorted(stops)` / SDF order in `_stop_index` and walk_floor), check on the corpus that proposals
   are unchanged or the changes are ties (6.0 measures how often they are), then port _walkc's loop over the same
   orders. Alternative: define t_c and the path tests canonically (e.g. the conservative smallest t_c over all optimal
   path pairs) -- a flow change with an A/B.
2. **Line order** (T:1078-1088: `find_chains` iterates `set(pins)`, so the bases' dict order is hash order) ->
   `lines` / `sized_lines` order (CA:1336-1404) -> (i) the greedy shrink's order among lines of equal D (stable sort,
   CA:1545): on countloop r1, 134 of 216 kernel lines in 39 equal-D groups (both bands); two tied lines sharing a row
   split its budget differently; (ii) pad_target's first knob match and max-by-(slope, dM) ties (CA:1468-1475);
   (iii) the verify bump's max-by-drop ties (CA:1603); (iv) chain order in C rows (T:2629, row order, sec. 6.2).
   **Measured on the kept countloop r1 round** (report.txt's "depends on" lists = each row's lines with dM > 2 or inf,
   i.e. exactly the shrink's `on` sets): no two lines of one equal-D group share a row, and no row's dependent lines
   tie on (dM, D), at either band. So (i) and (ii) changed nothing in that round: the hazard is latent, it needs two
   equal-D lines on one row. (iii) not measured (it needs the verify audits' rows). Same recommendation: canonical order
   (sorted base names) in the reference, then in C++; it costs nothing.
3. **The greedy / verify / trim procedure itself** must be ported statement for statement (orders of 5.3: margin
   order with stable ties, bump-per-bad-row, stall undo, trim order). Any reordering moves elements.
4. **Rounding to integer ps per arc** (corner SDF: corner_sdf.py:102; verify / sensitivity scaling CA:287). If
   the C++ keeps full precision (the owner's 22:25 bar allows it), every path sum differs from Python's by up to 0.5 ps x arcs (typically
   a few ps over 20-40 arcs), and a verify-scaled line of n elements by up to ~n ps (2 rounded arcs an element). That
   crosses the 0-ps (negative), 2-ps (sensitivity "on") and verify (< 0 bump) thresholds on near-boundary rows: an
   element here and there, by design. Recommendation: a compat switch (integer arcs, per-arc int(round(w f)),
   int() guards) to validate the port against the corpus, then full precision as a separate, traced step.
5. **Race MC** (race_mc.py:147-168): z = mean / sd from 20 000 draws of `random.Random(12345)`; race_pad compares the
   PRINTED z (%.2f) with 4.5. A different RNG or draw order moves z by Monte-Carlo noise (~0.02) and flips races near
   4.5 (one element on a link). Exact emulation is cheap: MT19937 (init_by_array([12345])), random() = 53-bit, uniform,
   Python's gauss (Box-Muller pair with the cached second value), the draw order (af dict S then F; then pcache / rcache
   lazily in total(F) then total(S)), statistics.mean / pstdev (exact sums), %.0f / %.2f.

### 6.2 MEDIUM -- can move a row near a boundary, or reorder ties

1. **Row order** (dict insertion order of `cons`, from the logs: A by sorted request sites, H / I by sorted
   controllers, F by sorted base, B by SDF cell order, C by chain (hash) order, D by sorted parent, E sorted tuples,
   J sorted arbiters, A' / A'j by request sites): ties in fix_negative's margin order (CA:1497) and in which bad verify
   row bumps first (CA:1600); report / negative file order (low).
2. **Row keys across audits**: `put()` numbers duplicates " #2", " #3" by emission order (CA:945-950); if an earlier
   duplicate vanishes in a sensitivity audit, later keys shift and compare against the wrong row (inf or a wrong dM).
   Port the same emission order or key rows by identity.
3. **Float accumulation** in budget / gain / drop / slope (CA:1432-1523): order is deterministic given 6.1-2; IEEE
   double in the same order matches; a different order moves a `drop <= budget` decision only at exact ties
   (sub-ps): within the new bar. Compile with -ffp-contract=off if bit-equal floats are wanted for the compat check.
4. **int() truncations**: g's int(0.03 t) (1-ps steps), E / J int toward zero (a row in (-1, 0) is 0, not short).
   Reproduce in compat; otherwise +-1 ps.
5. **The sensitivity threshold** `> 2` ps (CA:1428): a 1-ps arithmetic difference flips whether a line is "on" a row
   (then the shrink ignores that row for the line). Inherent; stays within the bar only if margins agree within ~1 ps.

### 6.3 LOW -- text and file order only (do not hunt)

check() / check_bundled() pick the winning (source, peer) by set iteration order (T:999-1010, 1063-1075): margins are
order-free, the printed req / peak / chain_ps / "paired by" / verdict in rows A, B, D are not. Rule H's ext_src (T:2172),
rule J's A0 net among equal fanouts (min over a set of ints, arb_fork.py:158). D_new %d truncation, header paths, `%g` bands,
the full logs embedded in verify.txt (CA:1635-1643), report "depends on" lists (sorted), merge order. JSON order of the
routed cells (read in file order; every consumer sorts or takes a max).

---------------------------------------------------------------------------------------------------------------------

## 7. An incremental design for C++, and what it should cost

### 7.1 State (one per band, inside nextpnr)

* **Graph**: pins as int ids (name table for text), CSR out-arcs in SDF order and in-arcs in `edges`-iteration order;
  integer (compat) or double weights; masks for the variants (fastfall side, fastrise side, lap cut, false arcs, feed);
  flags: stop, AND, latch, link C node + its req / ack pins, chain element (line id, index), const driver; an instance
  table with a prefix index (regions).
* **Topology caches, once per route** (invalidated by region when nets or cells change across rounds): request sites,
  their peers / upstream / downstream / boundaries / regions, select gates and their launch candidates (back_reach),
  A'j capture cones, controllers' enables / data pins / feeders / upstream stages, F lines, RAM ports, arbiters.
* **Weight-dependent tables** with read sets: confined DAG passes per site (3.2), condensed stop graph (3.4-3.5), level
  walks per launch (lazy levels + predecessors), each with the list of pins it expanded; an inverted index
  pin -> tables. Rows: key -> (margin, text, knob) and row -> tables read.

### 7.2 Operations

* `scale(lines, factors)`: rewrite the changed pins' arcs; mark tables whose read set holds a changed pin; recompute
  them in dependency order with early cutoff; recompute the rows that read them. Sensitivity = scale(line, 0) on a
  copy-on-write overlay of the base state, read margins, discard: independent per line -> threads (each its own overlay
  and scratch; the base is read-only). Verify iteration i+1 = scale from verify state i (a few lines differ).
* Level walks: re-run from the first level holding a changed pin (exact), and only up to the deepest level its
  consumers read (lazy; exact). Predecessors from the same loop as _walkc.c (for exact ties under a canonical stop
  order) -- this is the one place the FIFO loop, not a DAG pass, is needed.
* Rule H in sensitivity: decremental Dijkstra (decrease-only), as ca_fast does.

### 7.3 Across sizer rounds

nextpnr re-routes the nets of the lines it edited (and adds / removes their cells). Research's measurement of exact
reuse across rounds (inc/README.md:22-31, horner x8): 1.2 / 2.2 / 0.4 % of the base audit for r1->r2 / r2->r3 /
r3->r4, 45.9 % in the final clean round (all of tighten.walk), and **0 % of the fork work**, because the expensive tables read the whole region around every changed
line; per-pin arc identity between rounds is 98-99.98 % (repeat/README table) but the SDF ORDER changes every round
(binc order at 3 431 of 43 k pins on usqrt), which an exact cache with order-dependent tie-breaks must treat as a change.
So: keep the graph, ids and topology caches in memory and patch them per round (changed nets / cells), but recompute the
base tables in full each round (cheap in C++); value-level reuse (early cutoff against last round's tables) is an
option once the port is checked, not a requirement for 10x. Under a canonical seed / adjacency order (6.1-1), SDF
order changes stop mattering.

### 7.4 Expected cost per round

Measured today (Python, kept countloop rounds `bq_countloop_1/r1..r4`, file timestamps; both bands run in parallel,
CA_JOBS=2 each):

| round | xray_delay (M1) | rule, slower band | of which base audit | sensitivity + verifies | verifies (0.20 / 0.31) | merge + races + chains | round (sizer.log) |
|---|---|---|---|---|---|---|---|
| r1 | 12 s | 347 s | 32 s | 313 s | 17 / 34 | 1 s | 360 s |
| r2 | 12 s | 192 s | 31 s | 158 s | 2 / 3 | 1 s | 205 s |
| r3 | 12 s | 190 s | 33 s | 155 s | 2 / 3 | 69 s (26 races) | 271 s |
| r4 | 11 s | 181 s | 32 s | 146 s | 2 / 2 | 66 s (26 races) | 258 s |

So per band: base ~32 s wall (CA_FAST; 89.5 s CPU without it, instrumented), sensitivity ~145 s wall at 2 jobs (216
forks, ~1.4 CPU-s each), each verify ~5 s wall (r1: 160 s for 32 extra verifies), and from round 3 the race check ~67 s
serial (26 races x 20 000 Monte-Carlo draws in Python). horner x8 (research): 929-1378 s a round; its base audit alone
171-195 s CPU (inc/README.md table).

**Measured split of one band (r1 at 0.31, the HEAD rule re-run here on the kept inputs, CA_JOBS=1, nice 10 on a
loaded desktop; `runs/rulemap/full_timed.py`).** It reproduces the kept round exactly: sizes.vh, negative_sized.tsv and
lines.tsv identical, verify "iterations 34".

| part | runs | CPU s | share |
|---|---|---|---|
| base audit (in the parent) | 1 | 57.4 | 8 % |
| sensitivity (forks) | 216 | 307.8 (1.43 each) | 45 % |
| verify + trim + final (forks) | 34 | 310.8 (7.6-10.5 each; each scaled 256 of 292 chains) | 46 % |
| total | | 678 (25 min wall here, under load) | |

In rounds 2-4 (2-3 verifies) the sensitivity runs are ~85 % of the rule. In r1 every verify scales nearly every line
(256 chains), so the FIRST verify of a round is a near-full audit; the later ones differ from their predecessor by a
handful of +1 bumps (the case for incremental verify).

**C++ estimate (a guess from operation counts, not a measurement):**

| part | operation count (countloop, a band) | C++ at ~10-30 ns per arc relaxation / table entry | Python today |
|---|---|---|---|
| graph build + topology indexes | 66 k pins, 87 k arcs; regions, sites | < 0.1 s (once per route; patched per round) | (inside the 32 s base) |
| base audit | ~0.9 M tighten-table entries (collapsible to ~2 passes a site), 9.6 M level-walk entries, H's condensed stop graph | 0.1-0.4 s | 32 s wall |
| sensitivity, exact incremental (whole-table re-walk from the first stale level, ca_fast's granularity) | <= 8.9e8 level-walk entries summed over lines (all levels; an upper bound) | 9-27 s single thread; /4-6 with threads (lines are independent) | ~145 s wall x 2 jobs |
| sensitivity, with in-walk early cutoff and lazy levels | the region whose arrival moves (not measured) | guess 1-5 s single thread | |
| verify (2-34 a band) | a scale of a few lines from the last verify's state, incremental | 0.05-0.5 s each | ~5 s each |
| races (r >= 3) | 26 races x 20 000 draws x ~100 arcs / pips | < 1 s | 66-69 s |

Expected round on countloop: ~2-10 s of rule time (both bands in parallel threads) + xray_delay (M1, in-process: well
under a second) against Python's 190-360 s: 20-100x, the high end needing in-walk early cutoff and threads. horner x8
(~1.2x the pins, ~2.5-5x the Python CPU, larger confined walks): same ratio expected, i.e. a round of ~10-60 s of rule
time against 929-1378 s. The owner's >= 10x is reachable with the exact incremental design and no algorithmic
approximation; the risk to it is the level walks' re-walk volume (sec. 5.1), not the tighten rules.

---------------------------------------------------------------------------------------------------------------------

## 8. What I could not determine

* How often the predecessor tie-breaks (6.1-1) and line-order ties (6.1-2) change an outcome across the corpus: 6.0
  shows no effect on one round (countloop r1, 0.31) under a changed hash seed, with the adjacency order held fixed.
* The per-level split of the level walks (how much a lazy-level walk saves): not instrumented.
* horner x8 numbers first-hand (no kept horner round on this desktop; research's kept rounds were in /tmp/bot on
  Engaging and not kept).
* Whether any flow design emits bd_link_dc (rules K / L): no rows on countloop; kept as live code.
* The exact semantics of M1's arc ORDER (nextpnr's SDF writer order) that the walks' tie-breaks depend on.
* Whether the "entry" (INIT 1100 LUT2) offset in chain_geometry (CA:1045-1052) is ever non-zero inside the sizer's
  rounds (it is for routes trimmed by auto_size.sh's trim step).
