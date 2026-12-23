# divack3: why divack_ab fails its decision rule, and v3 (helper divack3, 2026-12-22 14:46-16:09 UTC by date -u; NOT filed)

Inputs: farm request divack_ab (origin/claude/cluster acae4578a8, results/divack_ab/N: 53 / 56 back), research/data/divack/
(README sections 1, 4, 6; divack.patch v2; divack_ab.sh; tasks.txt). Local routes used (no new build): helper divack's patched
if_loop_3 s1 x2 route (/tmp/bot/runs/divack2, sdf 3665a806, nextpnr 8eb763d9512916cd), the ffm helper's OLD-uhold if_loop_3 s1
round-1 route and amscan's OLD-uhold prime s1 round-1 route. Tools: HEAD 4c3a1e07df in a private worktree.

## 1. Test 1 (if_loop_3 s3, task 23: rule=not-clean-unfixable) is corner_audit's verify rounding, and the ctl has it too

- The row: tighten's own rule A at the divider, `A -120 udivsi0 377 links 107013 ps req 108692 peak 105643 guard 3169`
  (ca_1_0.31.txt). The rule pads 377 -> 378, credited at c_lo = 130 ps (d_new(m > n) = D + (m - n) * c_lo), then VERIFIES by
  re-timing the route with every arc of the line at `int(round(w * f))`, f = d_new / D = 1.00121. Every arc under ~410 ps
  rounds back to itself: the request moves by ~2 ps, not 130, and CA_PAD_STALL_PS=10 undoes the pad ("STALL: 377->378
  bought +2 ps, undone") and calls the row unfixable. it 0 of the same task: -80 at 420 links, "+1 ps".
- Reproduced (evidence/scale_verify_il3s1.txt; scripts/fast_scale.py = main()'s CA_FAST base run + forked verify runs) on
  the local patched il3 s1 route: f = 1.001156 (1 link at c_lo, +130 predicted) moves the request by +2 ps; f = 1.002313 by
  +229; f = 1.01156 by +1475. The data peak is 105238 ps at every factor from 0.95 to 1.05: it never tracks the line.
- The peak path (evidence/ruleA_path_il3s1.txt, scripts/trace_a.py) is the divider's own datapath: ujoin O6 -> joined ->
  uhold$LUT5 (O5 = tp[0]) -> dtap[1..264] (mean hop 382 ps) -> the last restoring stages -> the output mux8. No ack, no
  line, nothing divack adds: the OLD route's path is the same through uhold (LUT2) O6. This row is tighten.py's rule A,
  which divack.patch's install_ackcut does not wrap (it wraps skew.walk and walk_floor only).
- The ctl has the same failure: tasks 47 / 50 (digitdiv / digitsum s4 ctl, one route) at it 1: `A -111 udivui0 unfixable`,
  "PAD 350->351 ... bought +9 ps, undone". They shipped their clean it 0; task 23's it 0 was already short (-80), so it
  shipped the least short (it 1). The in-place sizer ends "short 1 up 0" on these placements (23 it 0 / it 1, 47 / 50 it 1; the
  next rule step's only negative row is that A row; 16 it 0's is rule I): it runs the same corner_audit with CA_PAD_STALL_PS. Placements with a
  negative divider A row: arm 2 (one task), ctl 2 (one design). A pad stalls when nearly every arc of the line is under
  D / (2 c_lo), i.e. on lines of ~80 ns and more (the dividers' ~95-120 ns; v30's 441-element mux3 and 515-element UCMPI4
  were that long too); shorter lines are under-credited and padded again, not stalled. And it needs a deficit under one c_lo (~125-130 ps):
  then the pad is ONE link; a 2-link pad on the same line re-times at ~+200 of +250 ps and passes (section 4's stand-in at
  -154 ps). Every stalled row in divack_ab was -80 / -111 / -120.

## 2. The CERET_GATE NEG at the divider's join is a false arc in ce_return (arm only, by construction of the LUT6_2)

- ce_return.py times every IOPATH the prjxray SDF gives, and the SDF gives every connected LUT pin an arc. In divack's
  LUT6_2 both halves sit on the shared A-pins, so uhold$LUT6 (O6 = I1 = z_ack, INIT CCCC_CCCC) also has `joined` (its I0, on
  A2 of SLICE_X33Y34 in the il3 s1 route) with an arc to O6. The search then finds the join's return
  `ujoin q -> uhold$LUT6 (A-pin of joined -> O6) -> join_ack -> sender ctl -> sender req -> ujoin`, which the logic cannot
  take (joined does not change O6); the real return runs joined -> the fast-fall gate -> z_req -> consumer -> z_ack ->
  uhold (I1 -> O6) -> senders, i.e. the ctl's return plus one LUT and one net.
- Shown on the il3 s1 route (evidence/ceret_prune.txt): ujoin's worst return 1748 ps is exactly that path; with the
  dead arcs cut it is '-' (beyond loop + the 5000 ps cap); n27's controller 1776 -> 2950. On the local v3 route of
  test_divui s1 (section 4; its gate line equals farm v2 task 17's: loop 392, return 1080 via uhold$LUT6), with the dead
  arcs cut the join's return is 7061 ps (cap raised): ujoin -> the line's last element (fast-fall gate) -> the consumer
  -> z_ack -> uhold$LUT6 (I1) -> the sender; margin 6669 instead of 688. Farm pattern: when the join is
  the gate's worst cell, arm returns are 979-2578 ps, ctl returns 2834-5450 ps (every returned task's auto/su/log.txt).
- The 4 NEGs need a LONG join loop: 1438 (tasks 2 / 6), 1829 (16), 1444 (23) ps, against 336-1299 on the other arm placements
  where the join was the gate's worst cell. The joined net also drives the gate of every element of the fast-fall line (350-420 pins), so its feedback branch can be slow; that is
  in the ctl too (ctl join loops 393-753 where printed), where the real return is long enough.
- "Is raw -33 a real race": on the false path it is not (O6 cannot move when joined changes: the single-input change
  between equal LUT entries that every fractured cell, bd_c2n_split's hold half and divack's own O5 argument assume). The
  real return on those placements was not measured (no route on disk); the ctl join returns, where printed, are 2.8-5.5 ns, against a
  1.44 ns loop.

## 3. Test 2 (test_divui 1.049): real on these 4 routes, from the divider line's length, not from the ack

- test_divui is ONE divui by 1083 per call (kernels/SUITE.md); a call (~150 ns) is the divider's line plus fixed overhead.
  The bench counts a 12 ns clock (fclk_ps=12000); every call of a draw has the same latency, and lat_call_sum_ns = 12 calls x
  the median of 4 draws, hence 72 ns steps (evidence/test_divui_draws.txt): arm 13/14/14/13, 13/14/13/13, 13/14/13/13,
  13/14/13/13 cycles, ctl 12/13/13/12, 13/14/12/13, 12/13/12/12, 13/13/12/12.
- The arm's shipped UDIVUI0 is longer on all 4 seeds: 405 / 392 / 370 / 393 vs 364 / 377 / 359 / 365 links, line delay at
  0.31 +7.1 / +4.8 / +7.0 / +6.8 ns, because rule A's data peak at the divider was +6.8 / +4.7 / +4.9 / +6.1 ns on those
  placements (estimated from lines_*: (D_new + 1500 - left) / 1.03). That is the +4.9 %. The senders' later ack (one LUT +
  one net) is not on a call's forward path at all.
- Systematic or scatter: over all 22 independent divider (kernel, seed, line) pairs of the A/B (digitsum's routes equal
  digitdiv's and are not counted; evidence/divider_lines_ab.txt) the shipped line is arm - ctl +1.3 ns (sd 6.3, se 1.3) and
  the estimated peak +2.05 ns (sd 4.6, se 1.0). Per pair the divider datapath moves +-5-6 ns with the placement; test_divui's
  4 / 4 is consistent with that plus at most a ~1-2 ns shift. No mechanism found: the first hop uhold -> dtap[1] is 1474 ps
  (O5, patched il3 s1) vs 1789 ps (LUT2, old il3 s1), the chain's mean hop 382 vs 372 ps (two different routes).
- With that scatter the decision rule's 1.03 bar on a 4-seed geomean is ~1.3 sd for test_divui (its call IS the divider):
  ~20 % chance to fail with a true +1 % effect.

## 4. v3 = divack.patch v2 unchanged + two opt-in tool fixes (scale_exact.patch, ceret_dead.patch)

Neither failure is in divack's circuit, so v3 does not change it: bdc/compute.py and corner_audit's ack cut are v2's.
- **Emission at HEAD 4c3a1e07df** (evidence/em_head_4c3a1e07df.txt; research/data/divack/em_divack.sh, the flow's BDC env,
  tree A = HEAD's bdc, tree B = HEAD + all three patches): the 7 kernels' md5s, both trees, are EXACTLY v2's
  (research/data/divack/em_result.txt): HEAD's bdc has not moved for them and v3 emits v2's netlists, so il3_ackhold.py
  (v2 section 2) and the emission check carry over unchanged. divack.patch, scale_exact.patch and ceret_dead.patch apply
  together on 4c3a1e07df and on 42f9e2f848 (HEAD at 15:24; flow v30's code checks of the body pass there too).
  scale_exact and divack.patch both touch corner_audit.py, in different hunks.
- **scale_exact.patch** (research/tools/corner_audit.py, research/tools/ca_fast.py; opt-in `CA_SCALE_EXACT=1`, unset:
  byte-identical): a scaled line's arcs are taken in chain order and each class (the line's hops, LUT arcs from a hop-fed
  pin, LUT arcs from a side pin = the fast-fall gate) carries its rounding residual to the next arc, so a walk along the
  line moves by D (f - 1) within a few ps. f = 0 (sensitivity runs) and f = 1 take the old loop (exact there); f <= 1
  still only lowers weights (residual in [-0.5, 0.5)), so ca_fast's decrease_only holds; ca_fast.changed_pins marks every
  pin of a line scaled by f != 0, 1 (a superset is exact, only slower). It also makes shrink verifies stricter (a 1-link
  shrink on a 100 ns line was re-timed at about half its loss). Applies to the in-place sizer too (env passes through
  research/tools/inplace/size_step.sh).
  Checks: il3 s1 route, f = 1.001156 -> request +130 ps (HEAD: +2), 1.002313 -> +260 (HEAD: +229), 0.95 -> margin -118 (HEAD:
  -102), f = 0 unchanged (evidence/scale_verify_il3s1.txt). SET case end to end (evidence/e2e_scale_exact.txt): the il3 s1
  route's xray SDF with udivsi0's line x0.9508 (a stand-in for a placement whose line came out short: A -51 at 0.31), then
  rule()'s corner_audit at 0.31 with the flow's knobs and CA_PAD_STALL_PS=10. Unset: "PAD 409->410 ... STALL: bought +2 ps,
  undone", `A -51 unfixable` (task 23's signature). CA_SCALE_EXACT=1: PAD 409 -> 410, verify +72 ps, fix "line"; every
  other line's proposal identical. With the line x0.95 (A -154, a 2-link pad) both pass and lines.tsv is byte-identical.
  CA_FAST exactness: the forked verify run and a fresh-process worker (CA_FAST=0) at f = 1.001156 give the same margin on
  all 171 constraints.
- **ceret_dead.patch** (research/tools/ce_return.py and ceret_gate.py; opt-in `CERET_PRUNE_DEAD=1`, unset:
  byte-identical, cmp-checked on the il3 s1 route; under the knob ceret_gate prints `ok ... worst_raw=-` instead of
  `ERROR ... no internal C-element return found` when no internal return is within the cap -- test_divui's case; both
  were never refused): a LUT arc from a pin its INIT does not depend on is cut (tighten.py's
  false_arcs test and its X_ORIG_PORT_A<k> permutation record; a pin recorded for several logical ports, or none, is never
  cut). Cutting can only lengthen a return. Checks: patched il3 s1 route, the join's return 1748 -> beyond cap, worst row
  unchanged (n30 ctl, 395 raw); OLD-uhold prime s1 route: gate line identical, 8 / 149 returns longer, 0 shorter
  (evidence/ceret_prune.txt). It rests on the library's single-input-change assumption, stated in the patch.
- **One local v3 task through the draft body** (evidence/local_task17_dv3/; divack3_ab.sh in a private worktree at
  42f9e2f848, TASK=17 = test_divui s1 dv3, RUNS/OUT on /tmp, 2 cores, 32.8 min; toolchain.sh ok, nextpnr 8eb763d9512916cd):
  lane head 2c5cffe3da carries uhold-LUT6_2 / ack_cut / scale_exact / ceret_dead (1 each), shipped netlist 1 LUT6_2 uhold;
  `status=PASS draws=4/4 rule=clean it=0 bits=EQUIVALENT lat_call_sum_ns=1944` (sdf 97ea0cfd, luts 2338) = v2's task 17
  (1944, sdf bf072b49, luts 2339; its ctl 29: 1800); UDIVUI0 404 links (v2 405, ctl 364), round 0 "404 -> 391 bound by A
  (223 ps left)". So v3 leaves test_divui s1 where v2 had it, as section 3 says it would (the line, not the tools). That
  run's gate was the patch BEFORE ceret_gate.py's `ok` branch ("CERET_GATE ERROR n_ce=2: no internal C-element return
  found", never refused); the delivered ceret_gate.py on the same route prints `CERET_GATE ok ... worst_raw=- ...
  (CERET_PRUNE_DEAD=1)` exit 0, and unset reproduces farm task 17's line (raw 688, loop 392, return 1080)
  (evidence/local_task17_dv3/ceret_gate_set_unset.txt).
- **At HEAD 07b3c32572 (16:09 UTC):** the three patches apply (git apply --check); since 42f9e2f848 only bdc/frontend.sh +
  fe_ifconv.py moved (ifconv step 4f, on), whose 7 changed fixtures (brhash, cmpchain, test_loop_free, nested_conditionals_1/2,
  countnegative, xbingcd) are none of these 7 kernels.
- **Not changed, on purpose:** returning z_ack to the senders (as the ctl) would bring back the uhold race divack removes
  (formal A103's P1 / P2 without RT_UHOLD; v2 section 2) to fix a gate artifact; LOC-ing uhold with the join does not
  remove the shared-pin arc (any LUT6_2 has it); nothing here explains test 2 by the ack, so nothing in the circuit is
  changed for it.

## 5. A/B design for v3 (NOT filed) and PREDICTION

**Arms, one checkout, every (kernel, seed) in all three** (divack_ab.sh's body; patches COMMITTED in a private worktree
per task as there, so the lanes build them; the knobs exported in the task):
- `base`: the checkout as is;
- `tls`: + scale_exact.patch + ceret_dead.patch, `CA_SCALE_EXACT=1 CERET_PRUNE_DEAD=1`;
- `dv3`: `tls` + divack.patch (v2, unchanged).
Kernels: the same 7 (every kernel whose emission divack changes and the flow builds), seeds 5-8: 84 tasks. Not 1-4:
v3 emits v2's netlists, so seeds 1-4 near-repeat divack_ab's placements (section 4's local rerun) instead of adding samples.
Optional, recommended: test_divui seeds 9-12 in all three arms (+12 tasks, 15-35 min each), because its call is one
divide and the divider line's placement scatter (sd ~6 ns per pair, section 3) is the size of the 1.03 bar. Task 97:
if_loop_3 s3 dv3 = divack_ab task 23's case again with CA_SCALE_EXACT (a direct replay of test 1's failure; a near-repeat
of its placement, not a guaranteed one). time=720 as divack_ab (prime's v30 build took 5:05). Draft body divack3_ab.sh,
tasks.txt (97 lines), request_divack3_ab_NOT_FILED.sh. (Seeds and task 97 were changed at ~16:05 UTC, after the one local
v3 task; the PREDICTION below was not changed.)
**Decision for divack (v2's rule, ratio dv3 / tls):** (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against
tls; (2) no kernel's 4-seed geomean above 1.03 (test_divui: on 8 seeds if they are run); (3) task 97 rule clean. **For the tools (tls / base):**
rule clean wherever base is clean, and no kernel's geomean above 1.02.

### PREDICTION (2026-12-22 15:22 UTC by date -u, before any v3 build or result)
| ratio | kernels | predicted (range) | why |
|---|---|---|---|
| dv3 / tls | if_loop_3 | 0.17 (0.12-0.30) | v2's netlist and cut, 0.162-0.171 on 4 seeds; the tools do not touch mux3's line |
| dv3 / tls | prime | 0.53 (0.45-0.65) | v2 arm s2-s4 0.514-0.532 of v30, ctls reproduce v30 (divack_ab's prime ctls were still running at 15:19) |
| dv3 / tls | digitdiv, digitsum, divmods, divmodu | 1.00 (0.96-1.04) each | the ack is one LUT + net per divide; the line's scatter dominates |
| dv3 / tls | test_divui | 1.01 (0.96-1.06) | v2's 1.049 was the line sized +11..41 links on 4 placements; pooled 22 pairs +1.3 +- 1.3 ns; P(> 1.03) ~ 20 % at a true +1 % |
| tls / base | all 7 | 1.00 (0.98-1.02) each | verify more exact (shrinks raised by 0-2 links where it was lenient); fewer reseeds |
Correctness: every task PASS / EQUIVALENT; rule clean in all dv3 and tls tasks (0 unfixable divider A rows; base may
show 0-2, as divack_ab 1 / 56); CERET_GATE NEG at a divider join: 0 in dv3 and tls (v2: 4 / 28 placements).
If dv3 fails (2) on test_divui again, read its divider lines and peaks first (lines_*_0.31.txt) before calling it the ack.

## Not shown
- The farm routes of tasks 2 / 6 / 16 / 23 were not rebuilt: that THEIR join returns run through uhold$LUT6 is inferred
  from the pattern (arm only, join only, 1.0-2.6 ns vs the ctl's 2.8-5.5) and shown on one local route; their real
  returns were not measured. Task 23's own verify was not re-run with CA_SCALE_EXACT (no route on disk); the stand-in
  is the il3 s1 route with its line scaled (section 4).
- One local v3 build (test_divui s1, section 4); no v3 A/B, no GLS beyond the flow's own, no board. The
  single-input-change assumption (both patches' and divack's) is not checked on silicon. Whether the arm's divider datapath is ~1-2 ns slower systematically is open (+2.05 +- 1.0 ns on 21 peak
  pairs): only more seeds can say.
- divmods s3 arm (task 11) FAILED at 1:32 with no exit line, a "partial" phase profile (rule 3712 s, peak 7 processes on
  2 cores / 16G), nothing else published: consistent with an external kill (OOM or node), cause not determinable from the
  published files; the other arm divmods tasks spent 1633-4297 s in rule, so 3712 s is not a hang. Its ctl (37) is clean.
  At 16:09 UTC prime arm s1 (25) and prime ctl s2 / s4 (54 / 56) were still running (status 53 / 56).

## 6. Re-cut for flow v32: two arms, base vs dv3 (helper heldab, written 2026-12-23T02:32Z, BEFORE any v3 result; NOT filed)

**Why.** Section 5's body checked flow v30's code. It FLOW-FAILs at today's head, because the x8 landing changed
suite_x4.sh's forms loop. Its tls arm is also obsolete: divack3's two tool fixes LANDED at 078d2d23c0 with no knob
(corner_audit.scale_line_exact, ce_return.dead_lut_arcs, ceret_gate's ok branch).

**The arms now** (divack3_ab.sh, tasks.txt):
- `base` = the checkout as it is: flow v32 with the landed fixes, which is section 5's tls;
- `dv3` = base + **research/data/divack3/divack_recut.patch**, committed in the task's private worktree. This is
  divack.patch v2 re-cut on 61d6c3a6bd. signoff's gates.patch (landed there) inserts its gap triage in corner_audit.py at
  the same place where divack inserts its ack cut, so v2 no longer applies (`git apply --check`: corner_audit.py:397). The
  re-cut (`git apply --3way`, keeping both blocks: gap triage first, then divack's ACK CUT block and its
  `rule_a_from_link(..., hrows=None)`) adds and removes EXACTLY v2's lines: 210 / 5 in corner_audit.py and 17 / 5 in
  bdc/compute.py, as multisets (checked). It applies at 7cdcb5acda. research/data/divack/divack.patch stays as the record
  of v2.
- **divack's ratio is dv3 / base.** No CA_SCALE_EXACT / CERET_PRUNE_DEAD exports (the landed code reads neither; the body
  unsets both), and no tls tasks.

**Checks.**
- v32_code.sh's v32_tc (npnr_a21 e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21) and v32_check. Its
  fingerprints include digitdiv emitting 20898c34 and corner_audit.py WITHOUT install_ackcut, so base cannot carry divack.
- base must have scale_line_exact / dead_lut_arcs / ceret_gate's ok branch and no knob.
- dv3 must have divack's uhold LUT6_2 + ack cut, the landed fixes, and nothing uncommitted in bdc / research/tools.

**Emission at 04d5981408** (evidence/em_v32.txt, v32_emit's environment): base and dv3 emit EXACTLY v2's md5s on all
7 kernels (research/data/divack/em_result.txt), e.g. digitdiv 20898c34 -> 62eca274, prime 507bf94b -> d69b8bb1. LUT6_2
uholds: 0 in base, 1 in dv3 (2 in divmods). The census used v2's bdc hunk, which is byte-identical to the re-cut's, and bdc
did not change between 04d5981408 and 7cdcb5acda.

**Forms: unchanged, no x8.** None of the 7 kernels has an x4, x8 or p8 fixture (cloud/fixtures/frontend_u4 / _u8 / _p8,
validation frontend_u4 / _u8 / _p8), so flow v32's step is x2 for all of them, as it was at v30. The body refuses a task
whose kernel gains an x8 fixture: this A/B is priced without x8.

**Tasks** (66, seeds as section 5; 66 added in 6c):
- 1-28 dv3 and 29-56 base (7 kernels x seeds 5-8);
- 57-64 test_divui seeds 9-12 x (dv3, base);
- 65 if_loop_3 s3 dv3, the replay of divack_ab task 23 with the scale fix (now landed);
- 66 if_loop_3 s3 base, the replay's partner for the amended test (3) (6c).

**Price** (divack_ab, the same kind of task at 2 cores, per-kernel max of 8 tasks: digitdiv 190 min, digitsum 117, divmods
119, divmodu 87, test_divui 32, if_loop_3 132, prime 415):

| request | tasks | cores | mem | time= | why |
|---|---|---|---|---|---|
| divack3_ab | 1-24, 29-52, 57-66 (58) | 2 | 24G | 570 | 3x digitdiv's 190 min |
| divack3_abp | 25-28, 53-56 (prime, 8) | 2 | 24G | 720 | 3x prime's 415 is over the cap |

mem 24G (was 16G): divack_ab's divmods s3 arm (task 11) died at 1:32 with peak 7 processes on 16G and no exit line, which
is consistent with an OOM kill. A silent OOM in the sizer gives a different sdf (12-20), so the extra 8G is cheap insurance.
About 60 task-hours at history, ~120 core-hours.

**PREDICTION and decision rule, restated (dated above, before any result).**
- Section 5's PREDICTION is KEPT as committed (15:22 UTC 12-22).
  - Its dv3 / tls rows now read **dv3 / base**: today's base IS the old tls, with the same tools, landed.
  - Its tls / base row is dropped (there is no tls arm). The tools' effect is not measured here; 078d2d23c0's landing
    check (OUTCOME SAME on its corpus rounds) is its only record.
- The figure moves from lat_call_sum_ns to the **kernel window at ship** (kwin=, PROGRAM 4.1):
  - divack3_judge.py takes kwin dv3 / base;
  - a pair without a window on both sides is NA (never 0, never the bench figure);
  - the bench ratio is a labelled column only.
  - Because the window leaves out the bench's 36 ns per call handshake and the 12 ns round-up, the same circuit gain gives
    a ratio farther from 1 on kwin. if_loop_3's 0.17 and prime's 0.53 should come out at or below those values, and the
    ~1.00 kernels stay ~1.00 with somewhat wider scatter (test_divui's one-divide call has the largest bench share).
- Decision rule, KEPT, on kwin dv3 / base:
  - (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against base;
  - (2) no kernel's 4-seed geomean above 1.03 (test_divui: on 8 seeds if 57-64 are run). A kernel with fewer than 4 kwin
    pairs is UNDECIDED, not passed;
  - (3) task 65 (the replay) rule clean. **AMENDED in 6c** (gates: a memory kernel is never clean): task 65 adds no gate
    row its base (task 66) lacks and has the same NOT-CLEAN rows.
  - The tools' own rule (tls / base) is gone with its arm.

### 6b. Checks of the re-cut, and the START-TEST (helper heldab, 2026-12-23, by date -u)

**The re-cut keeps both patches' behaviour.** rule()'s corner_audit command (the flow's knobs, guards 0.90 / 1.10,
CA_FAST, band 0.31) was run on divack's own routes. Each variant had its own fresh seed1, with the route's pnr linked in
(evidence/recut_checks/: dvcheck2.sh / dvcheck3.sh and each route's summary.txt). The variants:
- `rc_on` = divack_recut.patch's corner_audit;
- `rc_off` = the same with CA_ACKCUT=0;
- `head` = 63b6bca298's corner_audit (gates, no divack);
- `v2_on` = divack.patch v2's (before gates; divack's wt2).

Results:
- **prime s1, v2's final route** (/tmp/bot/runs/divack4, new uhold; routed json cef346a7, xray.sdf 0339b70f):
  - `rc_off` = `head`: lines.tsv, negative_sized.tsv and gates' verdict.tsv are byte-identical. With the cut off, the
    merge IS HEAD's corner_audit, gap triage included.
  - `rc_on` cuts 1 arc into udivui0.uhold$LUT5: 70 ucmpi4 sites, 70 walk_floor, 14 walk (CA_DEBUG_FOREIGN).
  - UCMPI4: 51 with the cut (PAD 50->51 for E ucond_br14, -92 ps), 925 without it (E ucond_br12..15 at -101.9..-102.3 ns,
    A'j ucmpi4 -93.2 ns through the divider's ack). Kernel links: 601 -> 614 with the cut, 601 -> 1488 without it.
  - gates' verdict: 13 sized rows below slack with the cut, 20 without it. 3 Ix gating rows in both.
  - `rc_on` vs `v2_on`: lines.tsv is byte-identical (the same 10 lines, kernel links 601 -> 614). negative_sized.tsv
    differs only by gates' 3 `Ix ... unfixable` rows (ulink_n46, n_index_29, n_index_31), which rc_off and head carry too.
    So the merged corner_audit is v2's ack cut plus gates' rows, and nothing else changed.
- **if_loop_3 s1, divack's patched route** (/tmp/bot/runs/divack2, new uhold): `rc_on` cuts 1 arc into udivsi0.uhold$LUT5
  at umux3 (100 sites). UMUX3 stays at 6 links, bound by A'm with 151 ps left, which is section 5's / divack's README
  figure. With the cut off, UMUX3 becomes 853 (A'm -111.2 ns through the ack;
  kernel links 649 -> 1484 instead of 649 -> 637). gates' verdict shows `G 2` (I-capture at ulink_n_dataResult and _9) and Ix 3, with the
  cut on or off.
- **NEG, OLD uhold:** the A/B's own base route, start-test task 45 (test_divui s5 at 63b6bca298; route 02ebf3cb):
  - `rc_on` = `rc_off`: lines.tsv and negative_sized.tsv are byte-identical. The cut finds no ack site: 8 udivui0 and 8
    walk launches, each "through storage only".
  - The dv3 route of task 17 (new uhold) gives the same: `rc_on` = `rc_off`, byte-identical. test_divui's one divide has
    no row through the ack, so on this kernel the cut acts nowhere, and its dv3 route did not depend on it.
  - This NEG is weaker than divack's negctl_oldhold. That one found the OLD uhold's ack site and refused it; here no row
    reaches the ack at all.
- The OLD-uhold route of divack's own NEG (negctl_oldhold.txt, ffm's il3 r1) is no longer usable: its xray.sdf is gone.

**Memory kernels under gates:** see 6c. Test (3) is amended there.

**START-TEST** (local, 1 CPU each, the request file's body with TASK set, own RUNS / OUT; build/frontend =
cloud/fixtures/frontend):
- task 17 (test_divui s5 dv3), tree 7cdcb5acda, 02:37-03:22Z:
  - task.txt: "v32_check ok, at cabdc4f413 = HEAD^ + divack_recut.patch 07358728 ... nextpnr e5015ac1c00ecc25";
  - built_from: "uhold-LUT6_2: 1 ack_cut: 1 scale_exact: 1 ceret_dead: 1";
  - result: `status=PASS draws=4/4 rule=clean it=0 bits=EQUIVALENT luts=2317 sdf=8c581bf6 lat_call_sum_ns=1944
    kwin=1382568 kwtail=524538/93900`.
- task 45 (test_divui s5 base), tree 63b6bca298, 03:33-04:15Z:
  - task.txt: "arm base ... v32_check ok, at 63b6bca298 ... nextpnr e5015ac1c00ecc25";
  - built_from: "uhold-LUT6_2: 0 ack_cut: 0 scale_exact: 1 ceret_dead: 1";
  - result: `status=PASS draws=4/4 rule=clean it=0 bits=EQUIVALENT luts=2295 sdf=c9e22c71 lat_call_sum_ns=1872
    kwin=1294734 kwtail=450348/61044`.
- divack3_judge.py --local reads both. The pair's row is: KWIN RATIO dv3 / base 1.068 (bench 1.038, label only), LUT6_2
  uholds 1 / 0. It is ONE pair, so test (2) reads UNDECIDED.
  - It is not a same-checkout pair: 17 ran at 7cdcb5acda, 45 at 63b6bca298. In between, genfast's cells/gls/gen.py
    changed (3faf3388db, the wire model indexed per net; meant as a speed-up only). bdc, corner_audit and the suite are
    the same.
  - It is above section 5's test_divui range, 1.01 (0.96-1.06), and in the direction of v2's 1.049 (section 3: on
    divack_ab's 4 routes it came from the divider line's length, not the ack). Here too the divider line is longer in dv3:
    UDIVUI0 383 vs 362 elements (sizes_final.vh), each set by its own rule A. Whether that accounts for the whole 88 ns
    was not measured. Test (2) reads test_divui on its 8 seeds (57-64 included); one pair is reported, not read.

### 6c. Test (3) AMENDED (helper heldab for research, 2026-12-23 04:07Z by date -u; after start-test task 17's dv3 result (test_divui), BEFORE task 45's base result, any pair and any if_loop_3 result)
**Why.** signoff's gates (61d6c3a6bd) add a `G I-capture` GATE row (fix "unfixable") at every load-result link. Their
README says: "Every memory kernel will read NOT CLEAN the same way". if_loop_3 is the one memory kernel of the 7, and its
route reads `G 2` (6b). Two things follow from the code:
- auto_size.sh's clean test, `nneg()` (research/tools/auto/auto_size.sh:846), counts every row of negative_sized.tsv,
  the gate rows included. ffm2_ab's start-test task 25 (test_memory_18 s1, 63b6bca298) shipped
  `status=NOT-CLEAN rule=not-clean-unfixable` with 6 `G I-capture ... unfixable` rows.
- So "task 65 rule clean" cannot pass in either arm, for a reason divack does not touch. Section 5's "rule clean in every
  dv3 task" cannot hold for if_loop_3 either.

**The amended test (3)** (research's decision, 04:0xZ). It is relative, as the gates allow:
- **the replay dv3 task 65 (if_loop_3 s3) adds no gate row (fix "unfixable") that its base lacks;**
- **and its NOT-CLEAN rows equal the base's: the same set of (rule, key), i.e. the same kinds at the same links, in the
  shipped route's negative rows (auto/su/neg_<it>.txt). Margins and corners are not compared.**
- The base partner is the new **task 66 = if_loop_3 s3 base**, added to tasks.txt at the end so that no other task
  number moves, and to divack3_ab's array.
- The 65 / 66 pair is also read by test (1). It is NOT in test (2)'s geomean, which stays on seeds 5-8 (test_divui 5-12)
  as committed.
- divack3_judge.py implements this. Self-test on synthetic pairs: evidence/judge3_selftest_v32.txt:
  - equal gate rows: pass;
  - an added unfixable A row: "dv3 adds gate row";
  - an added E row: "rows differ";
  - task 66 missing: "missing".
- Tests (1) and (2) and the PREDICTION are unchanged.
- if_loop_3's PASS / clean in the PREDICTION's correctness line will read NOT-CLEAN in both arms, for the reason above.
