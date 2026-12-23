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
