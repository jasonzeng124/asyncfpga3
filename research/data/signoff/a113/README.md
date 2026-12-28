# A113: formal's fixes to the corner sign-off (signoff helper, 2026-12-23)

The sign-off is NOT published. These are patches and the re-run of stage B's sample. Nothing here is committed or landed.
Nothing here was routed or simulated.

## Inputs and method
- Patch base: 2f37ab3f5d (research HEAD). `a113.patch` applies cleanly at 2f37ab3f5d and at 5ac58368ec (checked with
  `git apply --cached --check` against a temporary index).
- It needs keep/xray_fastmax.patch (not landed) for the FAST_MAX columns. a113.patch does not contain it.
- Memo keys: the patch touches tighten.py, skew.py and corner_audit.py, all memo keys. Land it between AUTO_CKPT flows.
- Routes: stage B's 6 shipped routes, seed1, rebuilt byte for byte by gen_vcd. Toolchain: nextpnr npnr_a18
  8eb763d9512916cd, the same routes as keep/signoff_results.
- prjxray SDF: re-made with xray_delay.py + xray_fastmax.patch (tools/xray_only.sh).
- Environment: the shipped flow's (tools/run_so.sh): BD_SKEW_STEER_SELF=1, CA_JOINAWARE=1, BD_SKEW_AND_JOIN=1, and the
  rest.
- "Today" is corner_audit's own band SDF at 0.20 and 0.31, guards 0.90 / 1.10 / 3 % + 50 ps, run with the patched code.

## The fixes (each with a test that FAILS at HEAD, PASSES patched, and a NEG that FAILS; tests/RESULTS.txt)

### 1. Q-S1 directions
- New hook `tighten.arc_later(s, d, w)`. It is the identity, so plain runs and the shipped flow are unchanged.
  install_twin sets it to `wmin`.
- Sites routed through the hook:
  - Rule I close (2265), L (2436) and K (2521): `latch_enables(..., later=True)` sends each folded arc (b -> ult,
    ult IOPATH, ult -> EN) through the hook, plus the LUT arc.
  - skew --steer-self: 627-649 (the binc arc) and 921 (`wj`).
  - corner_audit A'j: 1204 (credit arc) and 1220 (capture EN -> Q, new `out_arc_later`).
  - F's side tap (768 / 782).
- Rule C (2669-2672): the RAM clock now comes from `timing.late(s)` (the longest walk). Ch = 2 x best follows.
- ca_fast's latch_enables memo key now includes `later`.
- `--e-join` (skew.py 655-692 / 1157-1162) is NOT changed: it is off in the shipped environment. Its credit is still a
  Dijkstra on MAX arcs.
- Test qs1_test.py: an all-0 MIN map. Every must-be-later term must read 0, and C must be negative.
  - gather_s4 at HEAD: FAIL (I 13/13 wrong, C 4/4, A'j 2/3).
  - Patched: PASS (I 13, C 4, A'j 3). It also passes on lfsr_s1 and brl_s4.
  - NEG (hook left as identity): FAIL (I, A'j).
  - C's fix does not go through the hook, so the NEG does not cover C. HEAD's FAIL does cover it.
- NOT exercised by any sample row:
  - K and L (no rows on the 6 routes);
  - steer-self (binds at 0 gates on the sample);
  - F's tap (no probe in the test).

### 2. Q-S2 (b) made sound: formal's cheaper option
- A shared arc gets credit only if removing it disconnects the launch from BOTH pins.
  - The search is a BFS on MAX arcs. It does not expand through storage nodes other than those on the two measured
    paths.
  - Credit stops at the first storage node after the launch.
  - If a pin is unreachable, the row gets no credit.
- signoff_netsplit's in-net credit is applied only if the whole prefix is bridged AND X's two sink arcs are bridges for
  their own pins. When the legs leave the launch pin itself, the prefix is vacuously whole.
- Applied to E rows, check() rows (A, B) and, new, rule C. For C, the bridge credit is computed per start and (b) is
  the minimum over starts of d + credit; Ch is twice that.
- `--no-bridge` gives stage B's critical-pair credit.
- Test qs2_test.py: formal's 4-arc counterexample through tighten.check under the twin.
  - HEAD: +50 against a true worst of -40: FAIL.
  - Patched: -50: PASS.
  - NEG (BRIDGE off): +50: FAIL.
  - `--bridge` positive control (s->x on every path): the credit is kept (+50 = true worst) in all three trees.
- Bug found and fixed in the replay (it also affected stage B, pessimistically). When the launch is a storage pin that
  the walk reaches again round a loop, `pwalk` recorded a predecessor for the launch. The chain then missed the launch
  and the row got no credit.
  - Example: gather_s4 fast B umem_controller2.umem0 was -48 at stage B and is +104 now, with 4 of 4 bridges (152 ps).

### 3. Q-S5 join dip (A'j rows)
- corner_audit records, for each A'j row (in the all-MIN run, which matches the twin's shortest walks), the AND nodes
  on the capture path and the arrival of each input (`aj_joins`).
- New tool `research/tools/signoff_joindip.py SO_DIR`. Per join, q = SLOW - FAST of each input, and the dip is
  (max q - min q) / 4, summed over the joins on the path. A row passes only if min(corner margin) - dip >= 0.
- For k > 2 inputs: the join's max(t) is at least the max of the FAST leader and the SLOW leader, and the chord is
  that pair's chord. So the 2-input bound for that pair bounds the dip.
- Also reported, NOT the gate and not Lean-checked: the crossing-aware dip `dip_x`.
  - If one input arrives last at both corners, the join is that input's line and the dip is 0.
  - Otherwise the dip is d0*d1/(d0+d1), which is <= |q1-q2|/4, with equality when d0 = d1.
- Test qs5_test.py: formal's join_breaks_interior numbers.
  - HEAD (no tool): FAIL.
  - Patched: dip 100, +10 -> -90, FAIL as it should be. This matches a brute force over t.
  - NEG (dip forced to 0): FAIL.
- E rows with AND seeding are NOT covered (no capture of their join inputs).

### 4. Q-S4 ce_return
- parse_sdf keeps four columns: (FAST_MIN, SLOW_MAX, FAST_MAX, SLOW_MIN), with the old indices unchanged.
- New corners `fast` and `slow` take the return at the corner's MIN and the loop at its MAX (CORNER_IDX).
- ceret_gate `--signoff` (or CERET_SIGNOFF=1) uses those corners unguarded. The default gate is unchanged.
- Test qs4_test.py:
  - HEAD: FAIL (two columns, no corner).
  - Patched: loop 310, return 240, margin -70, PASS. Today's guarded one-column reading gives +12.
  - NEG (loop read at MIN): FAIL.

## Effect on the shipped flow (plain runs, one SDF)
- arc_later is the identity and c_pair is a no-op, so every direct read is unchanged.
- Rule C reads the clock from the longest walk in plain runs too. On the 6 routes, today's C margins at both bands are
  identical to HEAD's. A route whose RAM clock has several paths from a start would get a smaller C margin.
- corner_audit's result JSON gains an `aj_joins` key wherever an A'j row's capture path has a join with 2 or more
  inputs. Byte-for-byte comparisons with outputs made before the patch will differ.
- ce_return.parse_sdf returns 4-tuples; indices 0 and 1 are unchanged. ceret_gate's default mode prints the same line at HEAD and patched on all 6 routes
  (results/ceret_gate_default_head_vs_patched.txt).

## Re-run of the stage-B sample (fixes 1-4; results/<route>/; verdict_changes.txt)
Table: gating rows below 0, stage B -> A113. "Today" is 0 / 0 at both bands on every route, before and after: fix 1
moves no today verdict, and today's C margins are unchanged.

| route | corner | (a) B -> A113 | (b) B -> A113 | (b) worst |
|---|---|---|---|---|
| brl_s4 | slow / fast | 11 -> 11 / 14 -> 14 | 5 -> 5 / 9 -> 9 | -839 / -272 |
| lfsr_s1 | slow / fast | 5 -> 5 / 4 -> 5 | 4 -> 4 / 4 -> 5 | -311 / -234 |
| lfsr_s2 | slow / fast | 12 -> 12 / 12 -> 12 | 9 -> 9 / 10 -> 10 | -333 / -251 |
| mul_s1 | slow / fast | 3 -> 3 / 10 -> 11 | 2 -> 2 / 8 -> 9 | -228 / -2210 |
| gather_s4 | slow / fast | 6 -> 8 / 7 -> 10 | 4 -> 6 / 6 -> 7 | -494 / -1829 |
| horner_s2 | slow / fast | 23 -> 26 / 30 -> 30 | 14 -> 17 / 24 -> 24 | -4406 / -5190 |

### Verdict changes under (b), the column the sign-off would publish
- Fix 1, rule I: lfsr_s1 fast, ulink_n_trueResult_24 stage[1], +4 -> -25. The latch's close arcs are now at MIN.
- Fix 1, horner_s2 slow: I ulink_n44__0 stage[1] +78 -> -29, I ulink_n54__3 stage[1] +77 -> -38, and A'j ushli0
  +19 -> -10 (the A'j credit and capture arcs at MIN).
- Fix 2, rule B: mul_s1 fast, umem_controller1.umem1.uram, +62 -> -223. Only 2 of the 4 shared arcs are bridges
  (17 of 287 ps).
- Fix 2 (replay bug), rule B: gather_s4 fast, umem_controller2.umem0.uram, -48 -> +104 (a pass).
- Fix 1, rule C: gather_s4 umem_controller3.umem0 / umem1 fail at both corners.
  - Slow: +2266 -> -338 and +2037 -> -362.
  - Fast: +831 -> -439 and +720 -> -468.
  - Under (a), mul_s1 fast umem3 (-23) and gather fast umem_controller2.umem0 (-18) fail too. Under (b) they are
    +62 and +39.
- Fix 3 (the join dip, formal's bound): 10 A'j verdicts (5 rows, under both (a) and (b)) that pass at both corners
  fail. Values are (b), min corner -> minus
  the dip.
  - lfsr_s1 uaddi0: +538 -> -1910 (dip 2448).
  - lfsr_s1 uxori1: +870 -> -642 (dip 1512).
  - lfsr_s2 uxori3: +1051 -> -285 (dip 1336).
  - horner_s2 ucmpi1: +752 -> -488 (dip 1240).
  - horner_s2 ucmpi3: +174 -> -862 (dip 1036).
  - The same 5 rows under (a), which gives the 10.
  - Rows that already fail get deeper.
  - The crossing-aware dip is 0 on every row with a join except lfsr_s2 uxori3 (80 ps; 0 of 4 on horner_s2).
    Under that reading, no verdict changes on any of the 6 routes.
- Fix 4: ceret_gate gives `ok` on all 6 routes in both modes, so no verdict changes. The --signoff margins are larger
  than today's guarded ones (brl 207 -> 378, lfsr_s2 5 -> 134, horner 117 -> 243 ps;
  results/ceret_gate_default_vs_signoff.txt).

### Rule C: why it moves so much, and what is open
- Formal expected about one wire of change, because the clock branch leaves the uco net.
- On the sample, the binding starts are ps7 FCLKCLK0 and the uload*.udone flags. From those starts the clock and ack
  legs share a long prefix: 14-44 arcs through the controller's storage nodes.
- Formal's cheaper bridge rule stops at the first storage node and so credits only 4 arcs (55-468 ps).
- Reported, NOT the gate, and not checked by formal: a DOMINATOR reading, given in the crpr_how column.
  - Condition: the divergence node X is on every path from the start to both pins, using reach()'s search.
  - Then both legs see X's single transition, so the row is shortest_MIN(X -> ack) - longest_MAX(X -> clk).
  - All 16 C rows pass under it: +646 to +761 at FAST and +1793 to +2309 at SLOW. That is close to formal's estimate
    (stage B: +709 to +851 at FAST).
  - Formal's "sound (b)" formula also minimises over divergence nodes before X. I did not compute it.
- Question for formal: does a node that dominates both pins, with storage-free legs after it, admit the X-relative
  margin past storage nodes before X?

### Delay-element cost (pad-only, tools/so_cost.py; NOT a sizing; see the caveats in its docstring)
Columns: elements added (% of the route's elements). bj = (b) minus formal's join dip; bx = (b) minus the
crossing-aware dip.

| route | today | stage-B (b) | A113 (a) | A113 (b) | A113 bj | A113 bx | (c) |
|---|---|---|---|---|---|---|---|
| brl_s4 | 0 | +10 (4.7 %) | +16 (7.5 %) | +10 (4.7 %) | +17 (8.0 %) | +10 (4.7 %) | 0 |
| lfsr_s1 | 0 | +6 (4.3 %) | +7 (5.1 %) | +6 (4.3 %) | +34 (24.6 %) | +6 (4.3 %) | 0 |
| lfsr_s2 | 0 | +11 (5.9 %) | +14 (7.5 %) | +11 (5.9 %) | +51 (27.4 %) | +11 (5.9 %) | 0 |
| mul_s1 | 0 | +32 (12.7 %) | +33 (13.1 %) | +32 (12.7 %) | +32 (12.7 %) | +32 (12.7 %) | +11 (4.4 %) |
| gather_s4 | 0 | +12 (5.2 %) | +14 (6.1 %) | +12 (5.2 %) | +46 (19.9 %) | +12 (5.2 %) | +5 (2.2 %) |
| horner_s2 | 0 | +57 (9.5 %) | +65 (10.8 %) | +59 (9.8 %) | +124 (20.6 %) | +59 (9.8 %) | +11 (1.8 %) |

- Not priced (no knob): the RAM B / C rows. Under (b) that is 4 rows on mul_s1 (3 at stage B) and 8 on gather_s4 (5).
- Padding a join row's line changes its own q, so bj overstates the cost.

## Not done / not shown
- Steer-self, K, L and F's tap are not exercised by rows. --e-join is unchanged.
- No join dip for E rows with AND seeding.
- C's dominator reading and the crossing-aware dip are not the gate and need formal.
- Sample: one seed, one route per kernel. No GLS, no board.
- The I-capture station rows that 6c9fcfb12d's journal names are not addressed.
