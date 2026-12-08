# A store before a load on one memory port: the fork, and the deadlock it exposed (2026-12-08)

## What changed in bdc (bdc/emit.py, no knob)
- **The 2-way arbitrated port** used to refuse a store (with a completion channel) chained before a load: "a store chained
  before a load on an arbitrated port ... a fork that is not built or verified". That was the refusal of Dynamatic's
  test_memory_4, the one force-mc LSQ test it blocked. Now the store's completion is forked to the load's program-order
  token and to its block's join (`ss_fork`, as for two stores; the arbiter tree's chains already did this).
- **The deadlock.** The first RTL run of test_memory_4 (`a[i] = x; x = a[i + 1]`) TIMED OUT at call 0, flow and plain
  emit. The store's station releases its operands only when the load has taken its token; the load gives the token back
  only when its word has been taken; that word goes (steer, a 2-stage link, the loop's mux) straight into the next trip's
  store. So the ring has to hold two values -- the store's current operands and the load's new word -- and the links the
  ring analysis placed hold one (VCD at the hang: ustore0.z and the token pending, uload1.z pending, ulink_n_trueResult_8
  full, umux1.y unconsumed since the first trip).
- **The fix:** links of >= 2 stages on the store's address and data (`sl_oplink`, BDC_STORE_OPLINK's mechanism). The next
  trip's operands wait there; the order S(k) L(k) S(k+1) is still the station's.
- **The arbiter tree had the same ring.** kernels/sl_tree (a 3-accessor port: `a[i] = x; x = a[i + 1]; s += 3 * a[i + 2]`)
  TIMED OUT 12 / 12 on the existing tree. A first form with an add between the load and the store passed, which is why the
  tree's 9 kernels (research/data/tree) never showed it. A tree store with a load after it on its block's chain now gets
  the same links (`tree_sl`).
- **And a store-first pair was chained across blocks.** kernels/sl_xb (the store in the loop body, its load in a then-block,
  no deps list) emitted with the new fork chained across the two blocks and DEADLOCKED in RTL at the first trip the load
  skipped (6 / 6 TIMEOUT at call 1). Before the fork every such pair with a completion channel was refused, so nothing had
  shown that `chained` checked the blocks only for a load first. Now a 2-way pair is chained only within one block, store
  first too; across blocks with no dependence named both stations are plain (Dynamatic's own MC does not order them
  either; a named dependence across blocks takes BDC_MEM_XBLOCK's threaded token). sl_xb 12 / 12 PASS; every other fixture
  byte-identical (ident_xb.txt).
- BDC_MEM_SL_NEG=1 is the 2-way fork's negative control: two plain stations, no token, no links. Never for a real build.

## Tests
- kernels/sl_raw: `a[b[i]] = s + i; s += 3 * a[c[i]]`, with c[i] in {b[0..i]}. Every word a call reads was written earlier in
  the same call (run-stable: runstable.sh ok at 2 and 5 runs), and c[i] == b[i] reads the word the same trip stored. Only
  the token orders that load after that store.
- kernels/sl_tree: above. Run-stable at 2 runs.
- test_memory_4 (Dynamatic): its load never reads the word its store writes, so it cannot show the order (its NEG passes).
- Fixtures: research/tools/suite/dyn_forcemc.sh (fixtures/). Vectors: tools/vecs.sh and research/data/suite/vec/sl_tree.hex.
  Oracle UB check clean. test_memory_4's C is now in research/data/suite/dynsrc (sha256 in its README).

## RTL against the C (memtb; tools/arm.sh: flow's exact emit X, plain emit P, NEG; plain, ram-slow 40 / 200, store-late,
## jitter 1 / 2)
| kernel | X | P | NEG |
|---|---|---|---|
| test_memory_4, before the links | 6 / 6 TIMEOUT | 6 / 6 TIMEOUT | 6 / 6 PASS |
| test_memory_4 | 6 / 6 PASS | 6 / 6 PASS | 6 / 6 PASS (cannot fail: see above) |
| sl_raw | 6 / 6 PASS | 6 / 6 PASS | **6 / 6 FAIL**, 13 of 14 call-runs wrong |
| sl_tree, before tree_sl | 6 / 6 TIMEOUT | 6 / 6 TIMEOUT | - |
| sl_tree | 6 / 6 PASS | 6 / 6 PASS | - |
| sl_xb, chained across blocks | 3 / 3 TIMEOUT | 3 / 3 TIMEOUT | - |
| sl_xb | 6 / 6 PASS | 6 / 6 PASS | - |
Files: rtl.txt, rtl_tree.txt, rtl_xb.txt. The tree's own RTL suite on the new code: tree_rtl.txt (every verdict as recorded in
research/data/tree/rtl_results.txt; pivot +1.8 % cycles from the links; image_resize_x2's flow rows moved earlier, with
the bank's adoption).

## Emission (tools/ident.sh: HEAD's bdc against the working tree's, plain and flow form, every fixture)
- The 2-way fork (ident.txt): 171 + 171 identical, 43 refused by both, test_memory_4 and sl_raw newly emit.
- The tree links (ident_tree.txt): flow form changes pivot and sl_tree only; plain form also image_resize, mul_example,
  share_test_2, test_stdint, vector_rescale and video_filter, which the flow builds banked (plain6_rtl.txt: RTL 6 / 6 PASS).

## Routed (farm)
- sl_cov: test_memory_4 X, sl_raw X, sl_raw NEG x seeds 1-4. Prediction: X 8 / 8 PASS, NEG 4 / 4 wrong values.
  **Result (complete 12 / 12, nextpnr 8eb763d9512916cd): X 8 / 8 PASS 4/4 rule-clean EQUIVALENT (test_memory_4 call sum
  684-708 ns, sl_raw 3720-3972 ns); NEG 4 / 4 FAIL, every failing draw wrong values (MISMATCH in batch 3 and / or arrays
  wrong in batches 0, 1, 4, 5), none a hang. Two of NEG's 16 draws PASS (s3: 2 / 4): without the token the order is a
  race the delays decide, so one draw would not have shown it.** sl_raw X s1's draw 10101 runt: research/data/ceret/srcfork.
- sl_cov2: sl_tree, pivot x seeds 1-4. Prediction: 8 / 8 PASS; pivot's call latency -5 .. +8 % of tree_cov's.
  **Result (complete 8 / 8): 8 / 8 PASS 4/4 rule-clean EQUIVALENT, 0 runts. sl_tree call sum 1134-1218 ns. pivot 5766 / 5580 /
  5682 / 6198 ns against tree_cov's 6402 / 6228 / 6210 / 6600: -9.9 / -10.4 / -8.5 / -6.1 %, mean -8.7 %, OUTSIDE the -5 .. +8 %
  predicted.** The control was not isolated: tree_cov ran flow v21, sl_cov2 v24 / v25 with BDC_MEM_XBLOCK=1 and
  BDC_STORE_LOOPTOKEN_MC=1, so the gain belongs to those versions as much as to anything here; tree_sl's own cost is RTL's
  +1.8 % cycles. luts 1975-1996 (tree_cov 1851-1856: +124 .. +140, the store operand links and the versions).
- sl_cov3: sl_xb x seeds 1-4. Prediction: 4 / 4 PASS. **Result (collected 21:21): s1 / s2 / s4 PASS 4/4 rule-clean EQUIVALENT,
  0 runts (narrowest pulse 2.3 ns), call sum 1074 / 1050 / 1026 ns; s1 = the local route (sdf 50553f55). s3 preempted twice,
  no result: refiled alone as sl_cov3r.** sl_cov3r (21:49): s3 PASS 4/4 rule-clean EQUIVALENT, 0 runts, call sum 1050 ns,
  ceret_int_ps 473 / 1233. **sl_xb: 4 / 4 seeds PASS, as predicted.**

## Open
- The cross-block token (BDC_MEM_XBLOCK) is untouched: whether a threaded store followed by a load whose word feeds the
  next trip's store has the same ring is not tested here (audit T259 found no deadlock on 266 kernels).
