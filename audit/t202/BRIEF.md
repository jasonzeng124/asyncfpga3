# T202 brief (helper): audit formal A70 / A71 (BDC_STORE_LOOPTOKEN / BDC_MEM_TOKLINK, token-level Lean)

You are a helper of the independent auditor of asyncfpga3. Assume every claim is wrong until you reproduce it.
Never touch git (no commit / push / checkout / worktree commands). Work only in /tmp/bot/t202 (scratch) and report
back in text; the auditor reviews and commits. Never use the formal shard's check scripts (check.sh, ptcheck.py) as
evidence; you may read them as the thing under test. Never print environment variables.

Inputs (read-only worktrees, already created):
- formal at d38c7c5b77: /tmp/bot/wt-f202/formal/ -- the claims are formal/FOR-RESEARCH.md sections A70 and A71; the
  Lean is formal/lean/Formal/Rewrite/StoreToken.lean (621 lines) and MemOrder.lean (190 lines); both are core Lean
  (no Mathlib import; check). The tool formal/tools-A/storetoken/ptcheck.py and results_*.txt are the bdc-side claim.
- research at ee03663254 (bdc/ identical to research head 2197e6b024): /tmp/bot/wt-r202/ -- bdc/emit.py's knob
  BDC_STORE_LOOPTOKEN (=1 / =2, comments near emit.py:2566-2600, code ~2796-3020) and BDC_MEM_TOKLINK; MLIR fixtures
  in cloud/fixtures/frontend/<kernel>/comp/handshake_transformed.mlir (or as ptcheck.py reads them).
- Lean: export PATH=$HOME/.elan/bin:$PATH (Lean 4.35.0 = formal's lean-toolchain). Copy the two .lean files into a
  scratch lake project (or run `lean` on them directly) under /tmp/bot/t202; do not build inside the worktree.

Do, in order, and keep every file you make under /tmp/bot/t202:
1. Build both files from the worktree copies (record md5s of the two sources). Own `#print axioms` on every theorem
   A70 / A71 name: exit_after, memEnd_after_stores, memEnd_after_stores_d, exitjoin_after_stores, orig_exit_after,
   out_after_stores, merge_took_T_exit, block_order_last, port_order_last, one_store_last, two_stores_reorder,
   ctl_nojoin, ctl_steer_other_test, ctl_end_no_ring, nonvacuous_fill, ok_trace (StoreToken); only_reorder,
   loads_sequential, stores_sequential, raw_reorders (MemOrder). Allowed: propext, Classical.choice, Quot.sound.
   Grep both files for sorry / admit / native_decide / implemented_by / extern / unsafe / csimp / axiom / opaque.
   Show your axiom script catches a planted sorry (one throwaway copy).
2. THE MOST IMPORTANT CHECK -- statement read. For memEnd_after_stores, memEnd_after_stores_d, exitjoin_after_stores,
   out_after_stores, only_reorder, loads_sequential, stores_sequential: write in plain words what the Lean statement
   proves (every binder and hypothesis, and the definitions it rests on: Ring / Ring.OK / ExitM.OK / ExitD.OK / Waits /
   Ch / Ord / Copies / Acc / Acc.Kept / NoRAW ...). Compare with A70 / A71's wording ("for every graph the knob builds:
   any input, schedule, trip count and number of calls, zero-trip calls included"; "the only access the port can take
   out of program order is a later iteration's load before an earlier iteration's store"; "each load reads exactly
   what the sequential program reads"). Look for: hypotheses stronger than stated; a definition that makes the claim
   trivial (e.g. a channel model in which tokens cannot be early at all, or a 'time' that is defined by the order it is
   meant to prove); premises that bake in the conclusion; quantifiers in the wrong order; "every schedule" that is
   really one schedule.
3. Non-vacuity: check that nonvacuous_fill / ok_trace really discharge every hypothesis of memEnd_after_stores /
   memEnd_after_stores_d (read them; if one only proves part of the premises, say so). For MemOrder: construct, in
   Lean, an Acc that satisfies Kept and NoRAW and has a real reorder (a store j served after a load k > j), and apply
   loads_sequential to it -- or show none exists (then loads_sequential is vacuous about reorders).
4. Mutation tests (throwaway copies): (a) in Ring.OK (or wherever) drop the requirement that the ring's join waits for
   every store completion; (b) let the steer read a different test; (c) in Acc.Kept drop "store k after load k";
   (d) drop NoRAW from loads_sequential. Each should make the corresponding theorem fail to build (or show the
   negative control already covers it). Report which break and which survive.
5. If time allows: one bdc-side check of your own (not ptcheck): run research's bdc on fill at BDC_STORE_LOOPTOKEN=1
   and on mul_example at =2 with BDC_MEM_TOKLINK=1 (env as A70 says: BDC_AUTO=1, BDC_HOST_MEM=1; see how ptcheck.py
   calls emit.generate, then do it your own way), and check in the generated Verilog / graph, by your own reading or
   script, that the wiring matches the Lean premises you identified in step 2 (completions joined into the ring's
   join; the steer reads a fork copy of the loop test with the exit polarity; ctrlEnd' = join(ctrlEnd, ring exit);
   memEnd = join(memStart, ctrlEnd'); in-place: the store station's token is the load station's completion).
6. If time allows: for the 7 in-place controllers' kernels (mul_example, share_test_2, test_stdint, vector_rescale,
   test_memory_1, test_memory_2, image_resize), read the cf.mlir (or C if you find it) and say whether any load of
   iteration k can read an address a store of an earlier iteration wrote (cross-iteration RAW) -- the premise
   loads_sequential needs and A71 says is "trusted" (Dynamatic's deps analysis).

Report: for each of A70 and A71, a verdict (CONFIRMED / OVERSTATED / REFUTED / UNVERIFIED) with one-line reasons,
the plain-words statement of each headline theorem, the axiom output, the non-vacuity and mutation results, and the
list of files in /tmp/bot/t202. Be concise and exact; quote Lean where it decides a point. Budget: about 90 minutes.
