# PREDICTION -- memtree2p_ab (tree store on RAM port B, BDC_MEM_TREE2P; helper heldout5)

Written 2026-12-23T18:54:31Z (date -u), before any routed result of the arm (the local start-test, task 1, had not started).

## The figure
kwin (the GLS kernel window of the call set, ps, of the route as SHIPPED: result.txt's kwin=), arm t2p / its
same-checkout ctl, per (kernel, seed); per kernel the geomean over seeds 1-4 (research/tools/ab_pair_ctl.py --kwin-only).

## Prediction (point, range)
| kernel | kwin t2p / ctl | why |
|---|---|---|
| test_memory_10 x2 | 0.82 (0.65-0.97) | per trip the arbitrated port carried L0, L1, S (31 of 57.5 ns at v30, valslow GLS hops); with S on port B it carries 2; a trip's store overlaps the next trip's loads, but only 5 of the call set's 9 trips have a next trip in the same call, and 3 of its 7 calls have no trip (16 ns windows, unchanged) |
| test_memory_18 x2 | 0.78 (0.60-0.97) | same, 3 trips in each of 4 calls (8 overlaps of 12 trips), L0 + L2 on A, the multiply-add and the store overlapping the next trip's loads |
Discount stated: the arithmetic on valslow's hops gives ~0.70 / ~0.65; M3's own arithmetic (35-40 ns trips) was about 2x
too optimistic against mt_ab's measured 0.958 / 0.932, so the points sit half-way back toward 1.
Everything else: no other fixture's emission changes (census: 121 / 123 identical with the knob on; 123 / 123 with it off),
so no other kernel is timed (PROGRAM 4.4).

## Decision rule (ADOPT as a fix, knob removed, only if ALL hold)
0. Formal answers the question in keep/formal_question.md "sound" for L L S with the store on a second RAM port (A104 +
   bd_mem2p's pair premise), with any condition bdc can check added to the guard before landing.
1. No (kernel, seed) loses PASS / EQUIVALENT against its ctl; the arm adds no gate row the ctl lacks (CLEAN where the ctl
   is CLEAN; where the ctl is NOT-CLEAN, the arm's NOT-CLEAN rows are a subset of the ctl's), under the request's rule
   code; no arm task has a RAMB18 COLLISION line in any GLS log (result.txt collision_files=0).
2. Each kernel's 4-seed kwin geomean t2p / ctl <= 0.97, and no kernel above 1.03; fewer than 4 kwin pairs = UNDECIDED.
3. Every task built what census.tsv says (the body refuses otherwise).
If 1 fails on any seed, or 2 fails on either kernel: NOT ADOPTED, reported as a result.

## Start-test (local, task 1 = test_memory_18 s1 x2 t2p alone, no local ctl; npnr_a21)
status PASS 4/4 draws, bits EQUIVALENT, collision_files=0; rule CLEAN or NOT-CLEAN only on rows of a kind the shipped
memory routes already carry (G I-capture / S); kwin (meas band) 420000-690000 ps over the 4 calls (v30's s1 edge rung was
747.6 ns per call set at meas, M3 0.932 of that, times the 0.60-0.97 above; not a ratio: there is no local control).
A failed gate, draw or GLS on the arm is the result: reported, nothing filed.

## Addendum 1 (helper memtree2p, written 2026-12-23T19:45:01Z (date -u), before the start-test below was launched; nothing above is changed)
The start-test now runs at origin/claude/research 8cca605118d (rule code 38b998c0e8d1; the arm's tree with t2p.patch
9f881ef517ee), where auto_size.sh's rule() is the v34 corner rule and suite_one.sh's verdict is the static sign-off at
both corners (so_slow / so_fast) plus two SLOW-corner vertex simulations (v1 chains SLOW_MIN / rest SLOW_MAX, v2 the
reverse); kwin= on the result line comes from those two vertex runs, NOT from the measured band the 18:54 prediction
used. So the 18:54 start-test kwin range (420000-690000 ps, meas band) is NOT the test for this run; the line below is.
Start-test (task 1 = test_memory_18 s1 x2 t2p, body t2p_ab.sh, npnr_a21 e5015ac1c00ecc25, CPUs 53,117):
- bits EQUIVALENT + ffmux-clean; both vertex runs PASS against the C (draws=2/2); collision_files=0;
  built_from.txt: one bdc_memport_2parb and bd_mem2p in the routed netlist.
- verdict: status PASS (so_slow CLEAN, so_fast CLEAN, rule=clean, controls ok) p = 0.5. If NOT-CLEAN, the rows are of
  a kind the corner rule leaves on RAM routes when its rounds run out (class (a)), not a port-B row: port B's
  DSETUP_B / DCO_B lines are sized by the same rule B keys as the landed LS pair's (p = 0.8 that no row names umem0's
  _b lines).
- kwin (SLOW vertices, median of v1 / v2 per vector, summed over the 4 calls): 950000 ps, range 650000-1500000
  (18:54's 418-676 ns at meas x a SLOW/meas factor 1.6-2.2, which I take from no measurement: wide on purpose).
- port-B rows: DSETUP_B and DCO_B each sized >= 1 element with a non-negative margin at both corners; the store's
  port-B clock comes after L0's port-A clock of the same trip by more than 3000 ps at FAST_MIN (inferred: two DCO lines
  and L1's whole access between them; formal Q2 decides, not this route).
- wall time 40-120 min on 2 logical CPUs of one core (53 / 117), maxrss < 8 GB.

## Addendum 2 (helper memtree2p, written 2026-12-23T20:13:18Z (date -u), before any result of the A/B; the start-test of addendum 1 had no verdict yet; nothing above is changed)
The A/B is re-cut (memtree2p_ab_request.DRAFT.sh, t2p_v34.sh, tasks_t2p_v34.txt, pair_v34.py): 8 arm tasks
(test_memory_18 / test_memory_10, x2, seeds 1-4); each one's CONTROL is the v34 refresh's own row of the same (kernel,
seed, x2) at the refresh's rule code (CTL_RULE_CODE), not a same-request ctl task. The arm runs the refresh's body on that
row in a private tree (t2p.patch committed, BDC_MEM_TREE2P=1); its rule code differs from the control's in bdc/emit.py's
blob only and its flow code is the control's (both checked by the body).
- Figure and decision rule: as stamped above (18:54:31Z), unchanged. The figure stays result.txt's kwin= (the v34 body
  carries suite_one.sh's line after " || suite: "; kwin= there is the kernel window of the two SLOW vertex runs). The
  v34 body's kwin_smax_ps (SLOW_MAX at bench_sta's period, PROGRAM 4.1's headline basis) and kwin_meas_ps are reported
  beside it, not decided on. My prediction for kwin_smax_ps arm / ctl is the same as for kwin: tm10 0.82 (0.65-0.97),
  tm18 0.78 (0.60-0.97) (the same circuit change on the same window; no measurement behind a different number).
- Test 1 is read per pair at the count level by pair_v34.py (status, bits, so_slow / so_fast CLEAN or g no larger than the
  control's, collision_files=0); where a control row is NOT-CLEAN, the gating rows are compared by hand.
- A seed whose control row is missing or carries another rule code is not a pair; fewer than 4 pairs on a kernel =
  UNDECIDED (as stamped).
- Test 0 still first: formal's answer to formal_question.md (not posted to FOR-FORMAL.md at 8cca605118d; no answer on
  claude/formal at 502e86885a).

## Addendum 3 (helper memtree2p, written 2026-12-23T20:31:32Z (date -u), before the run it predicts; nothing above is changed)
Start-test 2: the RE-CUT request's task 1 (test_memory_18 s1 x2 t2p = the refresh's row 86) through
memtree2p_ab_request.DRAFT.sh (CTL_RULE_CODE=3d6a352b4c89) in a local checkout = 2fa02a000fd + land341b's stack n7
(landing.patch d255e44a) + v34flow's research_data_v34 (keep, v34_build.sh c4f4f0e5; pin_codes.sh: rule 3d6a352b4c89, flow
ba4bcfa2bbfb) + research/data/heldout5; npnr_a21; CPUs 53,117. Prediction: the arm's guards pass (arm rule code differs
from 3d6a352b4c89 in bdc/emit.py only, flow code unchanged, compiled kernel.v 22faf77c, one bdc_memport_2parb);
the refresh body's line status=PASS clean=CLEAN (p = 0.6; if NOT-CLEAN, class (a) rows or a kernel-window status, not a
port-B row); collision_files=0; kwin= (suite part) within 0.85-1.15 x start-test 1's 1149029 ps (the rule code moved by
land341b's parts, so the route may differ); kwin_smax_ps reported (no basis for a number: not predicted); wall 50-110 min.
