# T202 (helper, reviewed by the main session 2026-11-29 ~15:58 UTC): formal A70 / A71 at formal d38c7c5b77

Sources: StoreToken.lean md5 505fcee8, MemOrder.lean ddc4ddc8 (= formal head d38c7c5b77). Core Lean only (no import),
Lean 4.35.0, scratch lake project proj/ (byte copies in proj/Src).

Re-checked by the main session: md5s; `#print axioms` on all 20 named theorems (proj/AxCheck.lean): 18 x [propext,
Quot.sound], 2 x [propext, Classical.choice, Quot.sound] (two_stores_reorder, only_reorder); exitjoin_after_stores'
statement read (concludes `(R.comp s).ex j ∧ (R.comp s).t j < xj.t m` -- about the joined exit xj, not memEnd); the
emitted mul_example Verilog (bdc/mul_example.{off,1,2,2tl}.v, not committed: regenerate with research's bdc/emit.py,
BDC_AUTO=1 BDC_HOST_MEM=1): `assign p_end_req = n0__1_req` (a fork output of the start token) at every knob level, and
`assign a_end_req = n_memEnd_req`; test_memory_1 / 2's suite vectors (research/data/suite/vec) keep the trip counts in
bounds (arg1 4 / 0 / -2^31 and 5 / 0 / 1), so the wrap-around RAW case below is not exercised by the suite.

Verdicts:
- A70 OVERSTATED (scope): the theorems are right, standard axioms, non-vacuous, every key premise needed (9 mutations
  break the build; each mutated statement's negation proved: Extra/Neg.lean). But (1) "Proved in Lean for every graph
  the knob builds ... 13 of 13 at =2" includes the 3 nests, for which the Lean stops at the joined exit token
  (exitjoin_after_stores); the step to memEnd rests on Dynamatic's single control token, not proved (A71's body says
  so). (2) "every result of the call": the `end` control output of a kernel with no data result is the start token
  passed through (p_end_req = n0__1_req), ordered after nothing, knob on or off; the bench also waits for a_end =
  memEnd. (3) "Same arrays ... covers all 17": for the 7 in-place controllers it also needs NoRAW (A70's body says it).
- A71 OVERSTATED (headline "Both are proved in Lean"): part (1) for nests has A70's gap (the body: "not re-proved
  here"); part (2)'s "every store writes what the sequential program does" rests on the argued Kahn step (the body:
  "argued ..., not proved here"). Proved and confirmed: only_reorder, loads_sequential, stores_sequential under the
  trusted station model Kept and NoRAW, non-vacuous (own nvA: Kept + NoRAW with S0 served after L1).
- Scope notes: MemOrder has no notion of calls (NoRAW over the whole station stream; a second call re-reading what the
  first wrote violates it, so the theorem applies one call at a time); test_memory_1 / 2 with an out-of-bounds trip
  count wrap the RAM address into a cross-iteration RAW (undefined in C; not in the suite's vectors).
- bdc side, own Verilog trace (scripts/vcheck.py, not ptcheck): PATTERN on 10 of the 13 =2 controllers (fill ExitM at
  =1 / =2 / =2+TOKLINK; single_loop, loop_path, if_convert ExitD; mul_example, share_test_2, test_stdint,
  vector_rescale ExitD and test_memory_1 / 2 ExitM at =2 and =2+TOKLINK); image_resize's nest read by hand; nested_loop
  and test_flatten_array only bdc's report. 5 injected defects + the knob-off netlist FAIL the checker.
