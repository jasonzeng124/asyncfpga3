# exitmerge: one exit steer per trip for a break loop (trace37 binary_search, M7 family, break form; helper exitmerge,
2026-12-22): PREPARED, NOT applied, nothing filed

fe_exitmerge.patch (adds bdc/fe_exitmerge.py and bdc/frontend.sh step 4h, opt-in FE_EXITMERGE=1 while a candidate;
FE_EXITMERGE_NEG=exit / =nexti are the negative controls) applies at HEAD 2775b11804.

## The change (bdc/fe_exitmerge.py's docstring is exact)
`for (i = C0; i < N; i += S) if (a[i] == x) break;` leaves two blocks per trip after step 4: the header H (load, compare,
the break branch) and the latch T (i += S, i + S < N, the back-edge branch). trace37 measured binary_search's trip as one
rising chain through both: load -> compare -> break steer -> T's increment + test -> back steer -> control merge -> select
link -> mux (23.80 / 25.92 ns, loop 1 / 2, against Dynamatic's 3 x 6.38 = 19.14). Step 4h moves T's update and test into
H (in parallel with the load), ends H in ONE branch `go = f ? <exit> : c` (continue = the break not taken and the bound
test passed: LLVM's poison-safe logical form), and tells the exits apart after the loop: the exit phis become selects on
the break test (binary_search: `evenIdx = found ? i : -1`), or an exit block branches on it (ns_search: found -> the
return path, else the next k).

CONDITION (refuse anything else): a loop of exactly two blocks H -> T -> H; H ends in a conditional branch to T and to an
exit E1 on a condition H computes (the early exit), and holds no store / call / fence / atomic / volatile access (loads
are allowed: nothing in H moves); T's only predecessor is H, it ends in a conditional branch to H and an exit E2, and
holds nothing but (at most) the induction update `%in = add %i, C` (%i a phi of H fed by %in from T) and the bound test
`%c = icmp %in-or-%i, <constant or a value from outside the loop>` that its branch reads. Every live-out keeps its C
value at each exit (the phi entry of the exit the C took: i when found, i + S or a constant at the bound; values of H / T
used after the loop are those of the last trip). The only instructions that run where the C would not run them are T's
add and icmp, on the trip that leaves by the break: pure, no fault, never chosen (the select's other arm).

ORDER: 4f (ifconv, before 4d) -> 4d -> 4e -> 4g (prefetch, opt-in) -> 4c -> **4h** -> 5. 4d / 4e see the loop as the C has
it, so their decisions do not change (binary_search's 4d unroll is still made and refused by criterion C, then remade
rolled; 4h refuses the unrolled shape and rewrites the rolled one). ifconv can only make more loops qualify (a diamond in
the body becomes one block; checked on a scratch loop, see "Checks"). If 4g's prefetch took the same loop, T holds only its branch (prefetch moves l + 1 and the
test into H) and 4h accepts it: the two compose (checked on ns_search, see "Checks").

## PREDICTION (written 2026-12-22 10:57 UTC, before the local pilot started at 10:57:32; copy README.md.prediction_1057Z)
Pilot = binary_search s1, arm em, through v30's per-kernel step; ratio = its lat_call_sum_ns / v30's shipped s1 record.
AMENDED 11:13 UTC (the pilot running, no result line of it seen; only its task.txt): the denominator is the figure
ab_judge.py pins -- the result.txt of the farm task the shipped spec's header names (tripcut_a/1: PASS, sdf 46615871,
lat_call_sum_ns **16242**; s2-s4: tripcut_a/2-4, 15360 / 15702 / 15702) -- not ours_v30.tsv's lat_ship column (15624,
the edge stage's figure), which the first version of this line named. The predicted ratio is unchanged.
- Mechanism: per trip the latch's link (n15, ~0.6), its compute line (ucmpi1, 1.5) and its fork-out link (n25, 1.8) and the
  second steer leave the cycle; the break test gains an AND (fused into the compare's region, ~0.3-0.5) and its fork
  feeds 5 steers. ESTIMATE per trip 23.8 -> ~20-21 ns (loop 1), 25.9 -> ~22.5-23 (loop 2: its loop-invariant steer's
  ack path stays). 544 trips of the 7 calls are ~96 % of the kernel window.
- RTL bench (crude predictor, not speed): 0.897 at 0 ps/arc, 0.885 at 500 ps/arc (7472 / 8444 cycles).
- **PREDICTION: 0.88 (range 0.80-0.95)** on the pilot's seed; the same central value per seed for the A/B (4 seeds).
  Correctness: PASS, bits EQUIVALENT, rule clean. Named risks: (a) the 5-way fork of the merged condition adds a fork
  stage the old break steer's 3-way fork did not have; (b) sizing / trims are redone for the new graph, so the shipped P
  may move either way by a seed's scatter (s1-s4 pinned lat_call_sum_ns 15360-16242, +-3 %).

## Scan (125 kernels: research/data/ifconv/scan_out.txt's list = cloud/fixtures/frontend's 111 + the suite list + the
validation's 21; x2 form, the flow's own path incl. 4d's fallback; scan_out.txt, earlyexit.txt)
- **Changed: 2.** binary_search (both loops, form b: the exit phis become `found ? i : -1`; handshake cond_br 16 -> 11,
  control_merge 6 -> 4, mux 9 -> 5) and ns_search (the innermost loop, form a: an exit block X branches on the found
  test to the return path or the next k; cond_br 34 -> 35, as X adds steers outside the inner loop and the latch's go).
  Both: no LSQ, u4 / p8 forms same as x2 (gen_fx.txt), and HEAD's frontend without the patch remakes both control
  fixtures byte for byte (binary_search 65bbea74, ns_search c8f42261). **Neither while_loop_3** (trace37 named it: its
  `while (i * i < bound) i++` has no early exit; loop-rotate made it one block and step 4e predicates it).
- Unchanged: 123 (byte-identical IR by construction: nothing rewritten -> the input is written out as it came; every
  handshake equals its committed fixture except sum3's, whose committed fixture HEAD's frontend does not remake with or
  without the step -- pre-existing, not investigated). complexdiv and external_integration fail at translate-llvm-to-std
  with or without the step (no fixtures exist for them).
- Early-exit loops it refuses (earlyexit.txt; the condition is conservative on purpose): expint (one-entry phis in the
  latch), insertion_sort (the latch holds a second update, and the body stores), kmp x2 (the latch's test is not an
  induction bound test: `q > 0`), prime (the latch computes `i * i > n`); multi-block bodies: isprime, lfsrfind,
  iterative_sqrt (4d unrolled its loop x2: two exits per trip); ns_search's outer loops (exit through X). A latch of
  pure integer ops without a divider (prime, expint with its one-entry phis) would be exact too; not built.
- 4d unrolls a ONE-load early-exit loop (criterion C holds at 2 accessors): such a loop stays out of 4h's form (scratch
  t_reti / t_down / t_varn / t_pol; checked). binary_search (4 accessors) and ns_search (3) are made again rolled by 4d's
  fallback, and 4h takes the rolled form; the unrolled form's first pass is refused by 4h (nothing rewritten).

## Checks
- **IR-level differential** (irdiff/: the rewritten LLVM IR compiled with Dynamatic's clang against the C compiled with
  it, random arrays with a planted match first / last / next-to-last / second / none; expected values from the C):
  0 mismatches in 200000 calls each on binary_search (N = 101), scratch t_bse (N = 100, even), t_reti (`return i`: i + 2
  at the bound), t_acc (an accumulator live-out, both exits read the same value: no select), t_down (signed index counting
  down, -1 at the bound), t_varn (variable bound n in [0, N], form a), t_pol (break on the inverted test, stride 3), and
  0 / 20000 on ns_search, ns_search with prefetch alone and with prefetch + exitmerge. Harness control: the unrewritten
  IR 0 mismatches. Mutants (FE_EXITMERGE_NEG): =exit 196905-200000 / 200000 (ns_search 19994 / 20000); =nexti 93378-194771 /
  200000 (ns_search 19227 / 20000, every found call).
- **bdc RTL** (rtl/: research/tools/suite/rtl_bench.sh, BDC_AUTO=1, zero delay; expected values by oracle_mem.sh from
  the C): binary_search arm PASS 7/7 (the kernel's vectors) and 12/12 extreme vectors (found at the first even (0) and
  the first odd (1) element, at the last even (100) and last odd (99), none (-1), both parities (even wins: 98, 100),
  all equal (0), INT_MIN / INT_MAX searched, a sequence); control fixture PASS 7/7, 12/12. N is the C's #define 101 (odd);
  N even through bdc too on the scratch copy t_bse (N = 100; rtl_t_bse.txt): found at 0, 1, 98 (last even), 99 (last odd),
  none, both parities, a sequence: arm and base PASS 7/7. **Negative controls: NEG=exit FAIL 0/7, 0/12; NEG=nexti FAIL 1/7, 1/12** (only
  the not-found call agrees, as designed). ns_search (rtl_ns_search.txt): arm PASS 13/13 (the kernel's vectors; the C
  oracle remakes the committed vec.exp byte for byte) and 10/10 extreme vectors (found at keys[0][0][0][0] and at
  [4][4][4][4], at l = 4 of the first row and l = 0 of the second, none, two matches, a negative x, all equal, two
  sequences); control PASS 13/13, 10/10; **NEG=exit FAIL 0/13, 0/10; NEG=nexti FAIL 7/13, 1/10** (X read past the row).
  Crude predictor (bench cycles, not speed): binary_search 1710 / 1906 (0.897) at 0 ps/arc, 7472 / 8444 (0.885) at 500;
  ns_search 28196 / 29727 (0.948) at 0, 135599 / 143246 (0.947) at 500 (both seen after the A/B PREDICTION was written).
- **Emission:** bdc of v30 (ba914fe9e3) and of HEAD (2775b11804) emit both binary_search fixtures identically (ctl
  b32eb14c, arm b59c170f: kernel.v md5 less line 1), so HEAD's pilot is comparable with v30's record.
- **Composition:** ifconv.patch, fe_exitmerge.patch and prefetch's frontend hunk apply together in any of these orders
  (distinct anchors: 4f before 4d, 4g after 4e, 4h after 4c). With FE_PREFETCH=1 FE_EXITMERGE=1, ns_search's inner loop is
  first prefetched (4g moves l + 1 and the test into H; T keeps its branch) and then merged by 4h (one block: the next
  load, the compare of the carried element and the merged go in parallel); IR differential 0 / 20000. binary_search:
  4g refuses (stride 2), 4h takes it. ifconv + exitmerge on ONE loop (scratch t_ifem: a body if / else whose arms reload
  a[i], then `if (s == x) break;`): 4f converts the diamond (4 selects, 4 reloads reused), H becomes one block, 4h merges
  the latch; IR differential 0 / 200000 with x drawn as the running sum at a random trip (196838 calls break).

## The A/B (PREPARED, not filed): em_ab.sh, tasks.txt, gen_fx.sh, cache_em.tsv
**PREDICTION and design written 2026-12-22 11:16 UTC (date -u), before any arm result of the A/B (the pilot below still running;
none of its lines but task.txt seen) and before ns_search's RTL bench numbers (its first line, arm PASS 13/13 at 28196 cycles, arrived at 11:16 as this was saved).**
- **Kernels:** the two whose fixture step 4h changes (scan): binary_search (headline, set h) and ns_search (validation,
  set v). All of them, seeds 1-4, the shipped form (suite_x4.sh: x2, then the forms the kernel has: none for either --
  the arm's u4 / p8 equal its x2, and the control has none).
- **Arm em:** the per-kernel step on the fixtures HEAD's frontend + fe_exitmerge.patch makes with FE_EXITMERGE=1 (tasks
  1-8); patch + fixtures committed in a private worktree of the task (as if_ab.sh), so every lane builds them;
  built_from.txt shows the lane's head, the fixture and the cond_br count of each compile.
- **Control:** every arm task's ctl task, the same (kernel, seed) at the same checkout without the patch (tasks 9-16 =
  1-8 + 8). v30's records are a reproduction reference only (ab_judge.py's pin: binary_search tripcut_a/1-4 16242 / 15360
  / 15702 / 15702; ns_search val_build_s1/11, _s2/28, _s3/45, _s4m/62 178620 / 182988 / 175896 / 178524 ns).
- **Memo:** arm tasks read cache_em.tsv = cache_val.tsv + one row "none ... exitmerge" per arm fixture (2); the control's
  rows for both kernels are none, so no rewrite differs between the arms.
- **Farm time:** ns_search's val_build took 4 h 05 - 5 h 07 (306 min max: x3 is above 720, so 720); binary_search's v30
  builds 46-98 min. One request, cores=2 mem=16G time=720.

### PREDICTION (ratio = arm / ctl lat_call_sum_ns of the shipped route; per kernel the geomean over 4 seeds)
| kernel | central (range) | why |
|---|---|---|
| binary_search | 0.88 (0.80-0.95) | the latch's link, compute line, fork-out link and second steer leave every trip (trace37: ~3-4 of 23.8 / 25.9 ns); 544 trips are ~96 % of the window; RTL 0.885-0.897 |
| ns_search | 0.94 (0.85-1.02) | the same saving on each inner trip (35.3 ns, valslow2: its chain is mostly the 4-D address, the port and the loop-invariant steer acks, M8, which stay), but only 5 trips per inner loop and the exit block X adds a steer stage per inner exit; **named risk: X** -- above 1.0 would mean the dispatch costs more than the 5 latches it replaces |
Correctness, every task: PASS, bits EQUIVALENT, rule clean wherever the control is.

**Decision rule (fixed now):** adopt step 4h (no knob) as the next flow version's frontend if (0) formal finds it sound,
(1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its ctl, and (2) no kernel's geomean ratio is above
1.03. If only ns_search is above 1.03, adopt the forms without an exit block (E1 = E2: phis -> selects) and refuse form
(a) -- after checking that restriction on ns_search's form a alone; not as is. A gain is not required to adopt, as for
ifconv (it removes a block, a steer and a link per trip; nothing new runs but two pure ops).

## Local pilot (task 1: binary_search s1, arm em), run as the farm would
A fresh worktree at 2775b11804 with research/data/exitmerge committed locally (270b924022; no build/frontend; TASK / OUT /
RUNS / SHARED set, JOBS=2, TMPDIR on /tmp), em_ab.sh's body: 10:57:32 -> 11:53:28 UTC = **56 min** wall on the shared node
(v30's tripcut_a/1-4 took 46-98 min on the farm). nextpnr 8eb763d9512916cd (task.txt, toolchain.txt). The pilot's
worktree carried the first fe_exitmerge.patch (9bf9829d); the final one (62320410) differs only in dropping selects whose
two entries are equal, and makes the same binary_search fixture (8bd857b7, gen_fx.txt), so the route is the final patch's.
Result: **PASS, draws 4/4 (7/7 each), rule clean (it 0), bits EQUIVALENT**, ffmux-clean, rw=none(memo@exitmerge), form x2,
sdf 8e72b45e, P 22062 ps (v30: 27672), LUTs 1943 (1748), lat_max_cyc 195 (245), **lat_call_sum_ns 12720 against v30's
pinned 16242 (tripcut_a/1, sdf 46615871): 0.783** on one seed -- a pilot, not the result. It is BELOW the predicted range
(0.88, 0.80-0.95): the trip shortened more than the estimate (against ours_v30.tsv's lat_ship 15624 it would be 0.814).
built_from.txt: the lane's head is the local exitmerge commit with bdc/fe_exitmerge.py, its fixture is the arm's
(8bd857b7), the compile read 11 cond_br / 4 control_merge (control fixture: 16 / 6), every netlist has 11 steers.
Text files: pilot/out1/.

### Where the pilot's gain comes from (MEASURED: full-stack GLS of both shipped s1 routes, gls/)
trace37's meas_dump.sh + calltrace.py / rawhops.py / kinds.py (copied, paths pointed at this worktree; gls/run_gls.sh) at
the edge judge's `meas` corner (fid model, prjxray SDF, ps7_bench FIXED, NRUNS=2), on the arm's shipped route (sdf
8e72b45e) and on v30's (trace37's rebuild of tripcut_a/1, sdf 46615871): annotate DONE, 0 SDF warnings, both.
Kernel windows (calltrace, 7 calls, first run): arm 12091.7 ns, v30 15307.7 ns: **0.790** (the farm figure 0.783 adds the
bench's per-call cost). Steady trips (trips.py: intervals of the index mux's j1 rises, call 2 of the dump = the vectors'
`@41=7` call, 51 + 21 trips): **loop 1 27.161 -> 21.507 ns (-5.65, -20.8 %), 49 of 49 intervals identical; loop 2
28.828 -> 22.723 ns (-6.10, -21.2 %)**. (Each route's P_meas equals its loop-1 trip: 27161 / 21507.)
One loop-1 trip by kind (kinds.py; ns, v30 -> arm): memory 9.95 -> 9.70, compute 6.49 -> 2.96, link 5.35 -> 5.14, merge/mux
4.24 -> 2.64, steer 1.78 -> 1.56. Per instance: the latch's compare line ucmpi1 (2.55) and second steer cond_br9 (0.88)
are gone; the break test ucmpi0 (3.94) became the fused region uandi0 (addi -> cmpi ult -> cmpi ne -> andi, 2.96; its
matched delay is sized per route, 2.34 ns of delay elements against ucmpi0's 3.40 -- the flow's sizing on another
graph, not a structural change); the control merge's rise (1.43) is replaced by its arbiter's fall (0.40) on the chain;
the fork-out link n25 (1.77) by n23 (1.42). Loop 2 also loses the loop-invariant `search` steer's ack path trace37 found
on it (cond_br16 / cond_br14 / ufork13 / the load's data-link fall: steer 2.97 -> 1.90, fork 0.89 -> 0, memory falls
0.58 -> 0): its trip now has loop 1's shape. So the estimate (-3 to -4 ns, trace37, at the edge rung) was low because
(a) the shipped route's latch line is longer than the edge rung's, (b) loop 2's invariant path left the cycle too, and
(c) ~1 ns comes from the compare region's sizing on this route (not attributable to the step; other seeds will say).
NOT shown: other seeds; the edge stage (P at the edge, the headline's ratio against Dynamatic); the arm's u4 / p8 (same
as x2). One route each, the meas corner, fid model -- not silicon.

## Formal A107 (answered 2026-12-22 ~14:41 UTC, origin/claude/formal dcfc404648, formal/FOR-RESEARCH.md "A107"): SOUND, two checks to add
Decision rule test (0) is met. Formal checked fe_exitmerge.patch at research bdd026d7a3 (bdc/fe_exitmerge.py md5 acdbc645)
and remade our four fixtures byte for byte with it (binary_search 65bbea74 / 8bd857b7, ns_search c8f42261 / 61e2ac30).
- **Lean** (Formal/Rewrite/ExitMerge.lean, no sorry; axioms propext / Quot.sound only; compiled with plain lean, NOT
  check.sh's lake build, which NFS stalled). merge_sound: the same number of H runs from the same states, the same exit
  and the same live-outs, for ANY value T's ops take on the trip that breaks, poison included. Its hypotheses are our L1-L3:
  T total, T writes only its own registers, %f defined in H. Also UB-free where the C is, the same access sequence, exit
  phi = select, and the four select polarities = and / or on defined bits. Controls: an LLVM `and` is poison where the
  select is not; a faulting latch op; nexti; a swapped dispatch.
- **Differential (untrusted):** 12000 random kernels x 1000 inputs at -O0 / -O2, 3543 loops merged, **0 mismatches**.
  18269 calls break exactly where the moved `add nsw` overflows. The mutants exit (793 / 811) and nexti (772 / 811) are
  caught; andp (LLVM `and` in place of the select) is NOT seen by the test, so the select's safety rests on the Lean.
- **bdc (Q3):** no site assumes one compare or one exit test per block. The token floor's walk skips the break steers'
  channels now (they steer on %go, the back-edge root), adding 0 stages on all 4 fixtures. A read-only remark, not hit
  by the 125-kernel scan: if E / E2 were the header of an enclosing loop, X would become that loop's latch and the
  floor's pass-through check could miss a loop placed between them. bdc RTL on 209 merged random scalar kernels: 209 / 209
  PASS on extreme vectors (expected values from the C, gcc -O1 -fwrapv); NEG=exit fails 38 / 40.
- **Q4:** 4g + 4h compose with no further condition. L3 ("update and bound test only") is stricter than the proof needs:
  any total pure T (prime's `i * i > n`) would be exact. A widening is possible; dividers, loads, stores and calls stay out.
- **Q5, two checks for the landing patch (no defect found on any kernel here):**
  1. succs() reads only a block's last line. A multi-line `switch` jumping to E could make merge_in_E wrongly true and
     silently drop the switch's phi entry when the H / T entries are equal constants. Refuse when the function holds
     `switch` or `indirectbr`, or parse terminators to their closing `]`.
  2. phi_entries drops entries whose value has a comma or bracket (constant expressions). That fails loudly (KeyError or
     verify) but aborts the compile. Refuse the loop when any phi of H, E1, E2 or E parses to fewer entries than its block
     has predecessors.
- **Consequence:** if loopexit_ab meets tests (1)-(2), the landing patch carries both checks. Both are refusals, so they
  must leave the four fixtures byte-identical (to be checked before landing). Not shown by formal: routes, timing, cost.

## loopexit_ab, PARTIAL (9 / 16 back, 14:46 UTC; ab_pair_loopexit_ab_1446Z.txt, research/tools/ab_pair_ctl.py)
binary_search, 4 seeds against the same-checkout ctl: 0.783 / 0.864 / 0.817 / 0.864, **geomean 0.831**. That is below the
predicted range (0.88, 0.80-0.95), as the pilot was. All 4 arms are PASS / EQUIVALENT / clean, and each ctl reproduces
v30's record (sdf identical, tripcut_a/1-4). ns_search (set v, ~4-5 h builds) is not back. No decision until it is:
test (2) has a named risk there, the exit block X.

## loopexit_ab, preemption losses (17:14 UTC)
- Tasks 5 and 6 (the ns_search s1 and s2 arms) and task 16 (the s4 ctl) FAILED with no result. 5 and 6 were preempted at
  ~14:33Z; their logs say "CANCELLED ... DUE TO PREEMPTION". 16 died at 13:39Z with no message. Task 15 (the s3 ctl) is
  still running.
- All 6 ctls back reproduce v30's pinned record exactly (same sdf and latency): binary_search s1-4, and ns_search s1 and
  s2. On that basis, v30's record stands in for the missing ns_search ctls, as in so_ab.
  - ns_search s3: arm 151362 against val_build_s3/45's 175896, 0.861.
  - ns_search s4: arm 148824 against val_build_s4m/62's 178524, 0.834.
  - Over 2 seeds the geomean is 0.847, just below the predicted band (0.94, range 0.85-1.02): faster than predicted.
  - binary_search: 4 seeds, 0.831.
- The ns_search s1 and s2 arms are not rerun alone. Helper exitwide's v2 A/B (v2 == v1 on ns_search: the handshake is
  identical) re-cuts at HEAD after the ifconv landing and adds ns_search s1 and s2, em + ctl at one checkout.
- Judge output: ab_judge_loopexit_ab_1714Z.txt.
- Not decided yet. The decision rule needs 4 seeds per kernel; ns_search has 2.
- **loopexit_ab done (17:29 UTC).** Task 15, the ns_search s3 ctl, reproduces val_build_s3/45 exactly (sdf a6389e4b,
  175896). All 7 ctls that came back reproduce v30, so s3's 0.861 is now against its own same-checkout ctl. s4 (0.834) is
  still against v30's record, since its ctl, task 16, was lost.
  - binary_search: 4 seeds, 0.831.
  - ns_search: 2 seeds, 0.847.
  - Nothing lost. ab_judge_loopexit_ab_done_1729Z.txt.
  - The decision waits for ns_search s1 / s2, which come from exitwide's v2 A/B.

## Formal A110 (seen 20:54 UTC): 4h is unsound for the FLOW, not the IR. Landing BLOCKED until a gate is in the patch
FOR-RESEARCH.md f9173265 adds a CORRECTION to A107. The full A110 entry is not posted yet. These facts come from formal's
commits c6db67cdff .. 62246e3c9d (formal/tools-A/exitmerge/out/{gy7,gx129,gv1}/, samecond_*.txt, split_check.txt).
- **Shape.** Form a's X dispatches to E1 / E2. When E1 only passes through to E2, Dynamatic's --canonicalize folds E1
  into the edge. X becomes one cond_br with the SAME successor twice and different block arguments, e.g.
  `cf.cond_br %5, ^bb3(A), ^bb3(B)`. lower-cf-to-handshake wires that block's muxes from the TRUE outputs on both
  sides, so the break receives E2's values. bdc RTL: wrong values on vectors 0-1, then a hang.
  - The fair control (no 4h) passes, and 4h's output IR, compiled natively at -O0 and -O2, equals the C oracle.
  - So the defect is Dynamatic's lowering, and 4h is what makes it reachable.
- **Who fails.** gy7 and gx129 fail under v2. gv1 (gy7 with v1's add + icmp latch) fails under v1, so v1 is affected too.
  A107's 209 / 209 RTL sample never met the shape.
- **Reach, measured by formal's samecond.sh** (a grep of cf_transformed.mlir for a same-target cond_br):
  - research's 125 kernels: 0 nonzero over base, v1 and v2 (379 lines), and 0 over v2 at u4 and p8 (250 lines). This
    includes binary_search, ns_search, prime and expint.
  - Generated kernels: 1 of 480 lines (gen_w gw129, v2).
  - Wide differential: 0 mismatches over 7995 kernels. bdc RTL: 160 / 161, and the one FAIL is gy7's shape.
- **Diagnosis confirmed.** Formal's split_same.py moves the doubled false edge into a new block between
  --mark-memory-interfaces and --lower-cf-to-handshake. With it, gy7, gx129 and gv1 PASS with 4h kept. Formal labels
  split_same.py a diagnosis tool, NOT a proposed fix.
- **Consequences here:**
  1. loopexit_ab's and loopexit2_ab's numbers stand as timing. None of their kernels reaches the shape (samecond 0 on
     binary_search, ns_search and prime, base / v1 / v2), so their routed circuits are the ones a gated 4h would build.
     loopexit2_ab keeps running.
  2. Neither v1 nor v2 lands until the landing patch carries a gate. The candidates, to choose when A110 posts its
     gate:
     - (a) the frontend fails loudly on a same-target cond_br after --canonicalize. This also guards every non-4h path.
     - (b) 4h refuses form a when E1 or E2 is a pure passthrough to the other.
     - (c) split the doubled edge before lowering. This keeps the speedup but edits Dynamatic's MLIR as text.
     Whichever is chosen must leave every fixture's emission byte-identical (0 hits on 125 x 5 forms) and must turn
     gy7, gx129 and gv1 from FAIL into refuse-or-PASS. The NEG check is the gate removed, which must FAIL on gy7.
- Not shown: whether Dynamatic can produce the shape WITHOUT 4h, from some other canonicalize fold. If it can, (a) or
  (c) is a flow fix in its own right.
- **Gate (a) LANDED (20:58 UTC) as a flow fix in its own right, independent of 4h.**
  - bdc/frontend.sh now runs bdc/samecond_check.py on cf_mem_interface_marked.mlir, the exact file
    --lower-cf-to-handshake reads. On a cond_br whose two successors are the same block, it fails loudly ("FAILED at
    step: a cond_br to one block twice ..."). A cond_br whose successors it cannot read exits 2, which also fails.
  - Measured in a worktree at dc269664ec + fe_exitmerge_v2.patch (logs /tmp/bot/tmp/samecond/fe/, not kept):
    - gy7 and gv1 (formal's sources), FE_UNROLL_N=1 FE_EXITMERGE=1: both refused at the check, naming the line formal
      found (gy7 :29, gv1 :26).
    - Their no-4h controls: rc 0.
    - binary_search, ns_search, prime and expint with FE_EXITMERGE=1 (default form): rc 0, no hit.
    - NEG: the same frontend with the check's two lines deleted lowers gy7 with rc 0. That is the miscompile formal
      measured in RTL.
  - Reach on our own files: the checker passes all 234 cf_mem_interface_marked.mlir in build/frontend (123) and
    cloud/fixtures/frontend (111), over 631 cond_brs, all with two ^bb labels. With formal's scans (0 over 125 kernels,
    base / v1 / v2 / u4 / p8), no fixture's emission changes: the check writes nothing.
  - Tests: bdc/test_samecond.py (gy7 refused at :29, fixtures pass, synthetic same / different / unreadable). bdc:
    127 passed.
  - What (a) does NOT do: a 4h kernel that meets the shape now fails to compile instead of falling back to no-4h. So the
    4h landing still needs (b) or (c), so that it refuses quietly. That choice waits for A110's gate. (a) stays as the
    safety net under either.
- **4h's own refusal, PREPARED as (d), a fallback (21:01 UTC): v2/a110/.** When gate (a) trips on 4h's output,
  frontend.sh compiles the kernel again without 4h. Measured:
  - gy7, gv1 and gx129 then give exactly their no-4h controls' handshake.
  - binary_search, ns_search, prime and expint stay byte-identical to the A/B arm fixtures.
  - This is the candidate for the 4h landing patch, unless A110 argues for (b) or (c).
