# Assumption sweep, half A: the safety chain (helper sweepA, audit T270)

Status: FINAL (version 2). An interim version was written at about 60 minutes. Anything I could not check says UNVERIFIED.

Scope: what decides that a shipped route (or a board bitstream) is correct, and how long its delay lines are.
- Code read at claude/research 4e068edbed (/tmp/bot/t270/research).
- Farm records read at claude/cluster 6fb030f8a2 (/tmp/bot/t270/cluster/results).
- prjxray-db read from the local toolchain: /home/afpga/dev2/lib/fpgatoolchain/openxc7/share/nextpnr/prjxray-db/zynq7.

"Flow v30" means:
- the export line at research/data/validation/vbuild.sh:45 (the same line as u8_v30.sh and suite_v27.sh:61);
- run through research/tools/suite/suite_one.sh with 4 draws and MAXIT 4 (vbuild.sh:51).

Grades:
- BOUNDED: static, over all paths.
- PARTLY: static, but with a hole, which the row names.
- UNBOUNDED: a sample or an untested assumption decides, and nothing static backs it.

## How a route ships today

1. auto_size.sh sizes the lines with the static rule (corner_audit.py), inside nextpnr's sizer and in the loop around it.
2. It ships the last clean route. If no route is clean, it ships the LAST route anyway (auto_size.sh:15; AUTO_SHIP_LEAST is unset in v30).
3. suite_one.sh then runs **4 random draws** of the delay model. The route is PASS only if all 4 pass (suite_one.sh:290-297).
4. The rule is "a tool here, not a gate" (suite_one.sh:6-7, from PROGRAM 2026-11-16 "The board decides").

So the code lets a NOT CLEAN route ship on 4 passing draws.
- Older farm sets did this often: 440 result rows in cluster/results have rule=not-clean with status=PASS, mostly suite2-suite13t (A/B arms included).
- In v27-v30 it never happens. Every PASS row is rule-clean: suite_v27 152, tripcut_a 140, tripfuse_a 131, val_build_s1-s4m 84, u8_v30 9.
- So today both the rule and the draws stand behind each shipped route, but only the draws are a gate.

## Table

| id | place (file:line) | what is sampled or compared | what it decides | what bounds it (evidence) | grade |
|---|---|---|---|---|---|
| S1 | research/tools/suite/suite_one.sh:290-297; vbuild.sh:51 (4 draws) | 4 GLS draws per route | whether the route ships (PASS). suite_x4.sh's form choice also needs a PASS. | **The decision itself:** 4 draws miss a failure of model probability p with chance (1-p)^4. At p = 0.05 that is 81 %; at p = 0.25, 32 % (draws_miss.txt). Seeing p = 0.01 with 95 % confidence takes 299 draws. **What backs it in practice:** the rule (S5); every v27-v30 PASS row is also rule-clean. **What the code allows:** a NOT CLEAN route can ship on its draws (above). | UNBOUNDED as a decision |
| S2 | research/tools/corner/bench_gate_m50.sh:27-50; research/tools/eventgraph/bench_gate.sh:45-62 | The draw model. Die band XR uniform on [0.20, 0.31]. Chains at XR +- 0.02. CARRY4 / F7 at board item 36 +- 0.025. RAMB / FF at item 50. Within-die: N(0, 0.126) per pip, 0.02 per region. | what the draws can see at all | **One board.** Rings 0.2877 (p05-p95 0.276-0.303); item 36 x0 0.2305; item 50 x0 0.2285; August kernels 0.211-0.225 (PROGRAM:1576-1600; JOURNAL:2440-2512). **One sample statistic:** within-die "M" is fitted to the rings' 0.76 % MEDIAN residual. **Never drawn:** FAST_MIN (band 0) and SLOW_MAX (band 1) for LUT / wire. **No data:** die-to-die, voltage, temperature. **Not consistent with prjxray's corners:** the board's band sits between FAST_MAX (median band 0.09-0.14) and SLOW_MIN (median band 0.70-0.76) of every fabric class (xray_corner_spread.txt). **DSP48: never measured** (S9). | UNBOUNDED (one die) |
| S3 | suite_one.sh:289-292 (`K = 10000 + 100 S + j`); bench_gate_m50.sh:31-37 | which 4 model points | where in the model each route is judged | **Deterministic and stratified:** a Latin hypercube over the XR, RAMB and FF quarters, seeded per (design, seed). A failure filling a whole quarter is hit for sure. A region of width w is hit with probability 4w (draws_miss.txt). **The same points every time:** every form and flow of one kernel and seed (design K_bench_gen) gets the same 4 points. | UNBOUNDED (a sample) |
| S4 | the vectors: suite_one.sh:23-37 (kernels/*/vec.hex, research/data/suite/vec/*.hex) | the inputs of every draw | which paths the draws exercise | **Chosen by hand,** or taken from Dynamatic's tests. **fold64:** over its 10 vectors and all their iterations, no carry ripples more than 12 bits of 64 in add1, 13 in add2 or 14 in the compare (fold64_carry.txt). My model reproduces kernels/fold64/vec.exp on all 10 calls. **Already known for xorshift:** PROGRAM:1601-1616 says the same of its 31-bit counter. **So** a line guarding a long carry is judged only by the static rule (S5). | UNBOUNDED for the draws |
| S5 | research/tools/auto/auto_size.sh:137-191 (rule()); corner_audit.py:1256-1300; corner_sdf.py:107-150; inplace/size_step.sh:22-34 | The sizing rule, checked at two points of the band model. Chains at 0.20; the rest at 0.20 and at 0.31. CARRY4 / F7 at 0.355 / 0.482 (CA_CELL_BAND=m36: item 36, + 0.025). FF / RAMB at SLOW_MAX. Guards: A/F/H/I/K/L max(3 %, 50 ps); E 0.90 / 1.10; RAM setup +400 ps. | line lengths; "clean" | **Static over the timing graph:** every path, whatever the inputs. **But not the owner's sign-off:** prjxray's MAX/MIN within one corner is 1.21-1.25 (medians) for LUT, pip, CARRY4, F7 and FF (xray_corner_spread.txt). **Chain part of a request:** the rule asks a ratio of 1.18 (LUT) to 1.23 (pip) where the request is all delay chain (guard_ratio.txt). **Non-chain part of a request** (C-elements, joins, their wires): it sits at the data's band, so only 1.03 applies there. **Rule E:** its 1.222 is at sign-off level. **Where the 3 % comes from:** "the measured within-die scatter (ring residual 0.76 %, setting M 1.34 %)" (research/data/sizerule/README.md:80-81). That is one board's median. **A spread already seen that is larger:** model vs board spread between builds is ~5 % (JOURNAL:10527). **Completeness** of the constraint set (every bundling and race constraint): UNVERIFIED here. | PARTLY |
| S6 | skew.py:1238-1300 (rule E launches `cand[:4]` + C nodes) | rule E evaluates only the 4 candidate launches nearest by select crossings, plus the C nodes of links whose latch ties for nearest | the E rows, so the select-path lines | **A search limit with no proof.** The comment shows the limit hid a launch once (isprime ucond_br16, item (3)). Launches past index 4 are argued to be laps, not checked. **One cut of this kind is proved:** the lap cut at steers (skew.py:158-172), audit T262 / T263 SOUND. | PARTLY |
| S7 | auto_size.sh:677-707; research/tools/race_find.py; race_mc.py; auto/race_pad.py | latch-fed steer races. race_mc: Monte Carlo over the draw model, 20 000 points, seed 12345. A race below z = mean / sd = 4.5 gets a pad. | line length (a pad) | **A sample-based z.** z = mean / sd from 20 000 points of the one-die model, read as a normal tail. **It never binds in v30:** the weakest z in every race file of the sets above is 9.24. **So** race_mc's verdict is coded to decide, but in practice it is a diagnostic. | diagnostic in practice |
| S8 | research/tools/race_kappa.py (AUTO_RACE_KAPPA=0.13) | the same races at prjxray's own corners: the request at each corner's MIN, the condition at its MAX | line length (a pad) | **Static, per corner, ratio >= 1.299:** stronger than sign-off. It binds: the weakest kappa in the farm sets is exactly 0.130. **Coverage:** only what race_find.py's pattern finds (a link latch `lat.odd` into a `ucond_br` steer), with 0 "skipped" in about 9 200 race lines. **The threshold is fitted:** 0.13 comes from formal B32's 32 races, and 1 of the 22 above 0.129 still lost formal's adversary (race_kappa.py:16-22). | BOUNDED for its pattern |
| S9 | cells/gls/fid/xray_delay.py:565-600 (dsp()); corner_sdf.py (DSP is "rest" band) | A combinational DSP48E1 is timed by prjxray's per-BUS arc. For A->P, MULTIPLY: FAST 609::1642, SLOW 1391::3841 ps. Its MAX/MIN is 2.7-5.7 (median 3.7) against 1.24 for a LUT, so it is a bit-to-bit spread, not a PVT range. The rule and the draws interpolate it like a LUT. | the multiplier lines' length | **At the rule's slowest point** (band 0.31) the DSP's A->P is 1611 ps. That is below the same arc's FAST_MAX of 1642 ps. The same holds for all 8 combinational DSP rows in prjxray-db: their FAST_MAX sits at band 0.32-0.37, above the rule's 0.31 (xray_corner_spread.txt). **What sign-off would ask of a DSP-only data path** (measured in LUT chain): slow 3841 / 100 = 38.4 units; fast 1642 / 45 = 36.5. The rule asks 1.03 x 1611 / 60.8 = 27.3. **So** sign-off costs +34-41 % there, against about +6 % for a LUT-only path. **No board item measured a DSP** (SIM-VS-BOARD.md:11). **Thin margins:** 16 multiplier lines on PASS routes of the v29 / v30 sets; 7 have < 100 ps left at a rule corner. The least are mul_example s1 UMULI3 at 13 ps and vector_rescale s4 UMULI1 at 16 ps, on 7-11 ns lines (mul_lines.txt). The rule cuts every line down to its bound, so small margins are normal; what is special here is that the DSP part of the data has the weakest model. How much of each data path is DSP: UNVERIFIED. | UNBOUNDED |
| S10 | research/tools/corner/p_corner.sh:41-45; suite_one.sh:312-325 (SUITE_CORNERS="slowmax meas") | A full GLS at uniform SLOW_MAX (and at "meas") runs on every judged route. Its answers are printed and **never compared** with the oracle. | nothing (P only) | **I compared them** (pcorner_answers.txt). meas: 363 / 363 right. **slowmax: 2 of 363 comparable runs are WRONG,** both on rule-clean routes that passed 4 / 4 draws. **First:** suite_v27 task 83, iterative_sqrt s3 x2 (sdf 66b49026), **shipped by flow v27**: 12 / 12 calls HANG with x answers. **Second:** suite_v27 task 108, quadrec s4 x2 (sdf caad2242, not shipped because x4 was faster): 2 HANG, 2 wrong, illegal-transition flags. **Why it matters:** a uniform SLOW_MAX point lies inside the slow corner's sign-off box, so if this is a kernel timing failure, these routes fail the 22:47 sign-off. **Cause UNVERIFIED** (the routes are not in the records). iterative_sqrt s3: the bench FSM never left state 0 (fsm=0, prepcyc=1, completed=0, from call 0), so start-up or the bench is as likely as a race. quadrec s4: normal start (prepcyc=32), then illegal transitions and run-to-run mismatch mid-run (ill=3d80, mism_st=3), which looks like the kernel. Both routes answer right at meas. | UNBOUNDED (the check exists and its result is dropped) |
| S11 | research/tools/ceret_gate.py:4-8, 43-52; auto_size.sh:230-300 | C-element return gate: GUARD_LO 0.772 x return >= GUARD_HI 1.155 x the cell's own loop, at FAST_MIN only | which seed's route is kept | **Static, with a guard ratio of 1.50, at one corner.** SLOW_MAX is reported only (suite_one.sh ce_return). **Can still ship:** after 2 re-seeds the last route is kept anyway; that happened 0 times in the farm sets, while 19 tasks were re-seeded at least once. **Where 0.772 comes from:** "95/95 from five silicon ring oscillators" (cells/verify/mulderate.py:8-10). | PARTLY |
| S12 | GLS runt model (bench_gate.sh:22-30, GATE_RUNTS=1, report only) | GLS rejects a pulse shorter than the receiving C-element's loop; whether silicon does is H_RUNT, never run | whether a race that makes runts passes | **No shipped route relies on it:** 0 pulses < 150 ps in any passing draw of 516 PASS routes of the v27-v30 sets, 2 064 draws (runts_shipped.txt). **Elsewhere it shows:** iterative_sqrt s4 x8 (u8b_v30, not shipped) has 2 ps runts and one draw with an X answer. | not relied on in practice; UNBOUNDED in principle |
| S13 | research/tools/auto/auto_size.sh:478-635 (trim_route), :709-828 (final) | lines trimmed by LUT INIT after the route | line length on the shipped bits | **The static rule decides each trim** (CA_TRIM=1), on the trimmed route itself. A step that opens a new short constraint, or raises the total miss, is reverted. Race request lines are never trimmed (AUTO_RACE_KEEP). The bound is the rule's (S5). | as S5 (PARTLY) |
| S14 | research/tools/inplace/size_step.sh; README.md there | nextpnr's in-place sizer: at most 6 edit rounds + 1 evaluation; then the auto loop: MAXIT 4, finish 6, late 4 | when sizing stops | **What is checked:** the rule runs on xray_delay.py's SDF of the routed state, the same data as the final check. **When it does not converge:** the NOT CLEAN route ships to the draws (S1). Not reached in v27-v30. | PARTLY |
| S15 | cells/gls/fid/fasm_equiv.py:1-45; build_ps.sh:23-30; research/tools/suite/board_rebuild.sh:1-30 | GLS netlist decoded from the .bit against nextpnr's JSON; board bitstream against the judged route | that the simulated, ruled and boarded circuits are one | **Static over every cell, pin, LUT function and pip.** A board rebuild must match the route's SDF md5 and its trimmed FASM md5. So trimmed bits are never judged against untrimmed bits. | BOUNDED |
| S16 | cells/gls/fid/xray_delay.py:40-60, 85-95 | **Delay source:** the Elmore model from prjxray-db, which prjxray reports within +-1.5 % of Vivado, clocks excepted. **Same RC term at all four corners.** **Arcs missing from the db** keep nextpnr's one number at every corner. **Unknown slice site pips** are charged 0. | every delay above | **The RC term:** prjxray has one R and one C per element, so the band moves only the intrinsic part. **How many fallback and zero-charged arcs a shipped route has:** UNVERIFIED (xray.log is not in the farm records). | PARTLY |
| S17 | research/tools/corner_audit.py:146-176 (CA_BENCHCAP); cells/hw/build_bench.sh:398-415 | **The kernel's last data into the bench flops:** taken as sampled >= 19 000 ps after the request reaches a synchroniser (2 periods at 100 MHz, less 1 ns). **The bench's clocked logic:** closed at 83 MHz by nextpnr's own delay estimate, not by prjxray's. | the last operator's line; the harness | **The kernel side** is a static argument with a stated clock. The bench runs at 83.3 MHz (build_bench.sh:411-412), so 100 MHz is conservative. **The harness side:** nextpnr's estimate is a Manhattan guess with no fanout loading (xray_delay.py:9-16). | PARTLY |
| S18 | GATE_NRUNS=2, TBATCH 1.2 ms (bench_gate.sh:86-88); the oracle compiled from the C (suite_one.sh:120-133) | runs per vector; the time limit per batch | PASS / HANG | **The oracle is derived, not sampled.** A batch that runs too long counts as a HANG, which fails the route (the safe side). Kernels with very long calls (matrix) cannot be judged and are refused (validation README:192-201). | BOUNDED (fails safe) |
| S19 | bd_arbiter metastability (cells/verify/MTBF.md) | nothing; it cannot be simulated | that a contended memory port is safe | "nothing in this tree discharges the obligation" (MTBF.md:3-5). CLAUDE.md: "trust the arbiter" (decided; not reopened here). | UNBOUNDED by decision |

Rows not listed because they do not decide anything that ships:
- the edge searches (the other helper's half);
- race_mc outside race_check;
- ssta / guard_est / draws_table;
- mulderate.py;
- rule D (a screen, never sized on: skew.py:103-115). Negative rule-D rows sit on 510 of 516 shipped routes. They are not counted, by design: rule E measures the same race from a common launch.

## The places that matter most

1. **S1: a 4-draw sample is the only gate.**
   - The static rule is not required to ship. In older farm sets, 440 result rows were NOT CLEAN and PASS.
   - 4 draws see a 5 % failure region with only 19 % probability.
   - Under the 22:47 principle, this should be inverted: a route ships only if it is clean under corner sign-off, and the draws become a diagnostic.
   - Today, v27-v30 happen to ship only rule-clean routes; nothing enforces it.

2. **S5: the static rule is not corner sign-off.**
   - It checks two points of a band fitted on one board, with a 3 % residual guard set from that board's median ring residual.
   - prjxray's within-corner MAX/MIN is 1.21-1.25 for every fabric class.
   - The rule's chain-against-data split gives 1.18-1.23, but only 1.03 on the non-chain part of a request.
   - Rule E (1.22) and race_kappa (1.30) are already at or above sign-off; the A-family rules are not.

3. **S9: DSP48.**
   - The rule and the judge time a combinational DSP by interpolating a per-bus prjxray spread (fastest bit's FAST_MIN to slowest bit's SLOW_MAX) at the LUT rings' band.
   - Its value at the rule's slowest point is below its own FAST_MAX.
   - It was never measured on the board.
   - Shipped multiplier lines keep 13-79 ps at the rule's corners, on 7-11 ns lines.
   - This is the class where sign-off costs most (+34-41 % against +6 % for LUT paths) and where the model has least support.

4. **S10: a SLOW_MAX simulation already runs on every route and its answers are dropped.**
   - 2 of 363 comparable runs are wrong or hang, both on rule-clean routes that passed 4 / 4 draws. One of them shipped (iterative_sqrt s3, flow v27).
   - Comparing those answers costs nothing. A real failure there means the route fails sign-off at the slow corner.

5. **S4 with S2: inputs and one die.**
   - The draws exercise only what the vectors reach (fold64: at most 14 of 64 carry bits).
   - Every number of the draw model comes from one board, in sessions whose LUT band moved 0.21-0.29.
   - So the draws cannot bound a long path or another die. Only the static rule can, which makes S5 the place to fix.

6. **S6: rule E's `cand[:4]` launch limit.**
   - A static check with a search limit, and no argument that the launches it skips cannot bind. It once hid a binding launch.

## Scripts and outputs (this directory)

- scripts/xray_corner_spread.py -> xray_corner_spread.txt: prjxray-db's four corners per arc class; DSP / BRAM rows appended.
- scripts/guard_ratio.py -> guard_ratio.txt: the rule's guard ratios against the sign-off's MAX/MIN.
- scripts/draws_miss.py -> draws_miss.txt: the chance that K draws miss a failure of probability p.
- scripts/fold64_carry.py -> fold64_carry.txt: the longest carry run fold64's vectors exercise.
- scripts/runts_shipped.py -> runts_shipped.txt: runts in the passing draws of PASS routes.
- scripts/pcorner_answers.py -> pcorner_answers.txt: the SLOW_MAX / meas runs' answers against the C oracle.
- scripts/mul_lines.py -> mul_lines.txt: the multiplier lines' margins in the rule's own line tables.
- Each script takes the results dir as its argument: /tmp/bot/t270/cluster/results.
