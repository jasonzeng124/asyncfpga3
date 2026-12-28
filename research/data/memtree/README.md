# memtree: the pair's decoupling on a tree port (valslow M3) and pre-loop stores in the loop token (valslow M2)

**State (2026-12-22 04:10 UTC, helper memtree): prepared and checked, NOT applied, NOT filed. PREDICTION below written
before any route of the patched tree had a result (the two local pilots were building; they are pilots, not the A/B).**
Formal was asked first (research/ONCALL/formal.md, 2026-12-22 03:48 UTC); no answer yet. Both guards are the strictest
conditions the helper could justify from A70 / A71 / A76 / A92 and are stated below as HYPOTHESES for formal to confirm.

## The change (mt.patch, bdc/emit.py only; fixed, no new knob; on base 6d764e24ac)

**M3 (test_memory_10 / 18): BDC_MEM_TOKLINK's latch and BDC_STORE_OPLINK's links on a tree port's block chain.**
A controller with three or more accessors gets the arbiter tree (`elif tree:`) and, before this patch, neither of the
pair's decouplings, so the store's operand hold (bdc/mem.py `hold`) stalled the loop index's fork and the trips never
overlapped (valslow M3, MEASURED by GLS). The patch computes `tree_tl` in the tree branch and, when it is set, gives
- the token from the chain's last load into the store BDC_MEM_TOKLINK's latch (`info["z_fork_link"]`, the same
  bd_link / bd_pipe the pair's `_op_load` emits; depth BDC_MEM_TOKLINK_DEPTH as on the pair), and
- the store's address and data BDC_STORE_OPLINK's links (`self.store_oplink`, the pair's mechanism).
Both still read the flow's BDC_MEM_TOKLINK / BDC_STORE_OPLINK (on in every flow ENV since v14 / v15), as the pair does.
The tree's chain-order monitor (simulation only, `ifndef SYNTHESIS`) is relaxed for such a chain to exactly the order
the latch keeps: the loads in their cyclic order among themselves, and the store of trip k after the last load of trip
k. The synthesised netlist is unaffected by the monitor.

**Guard (HYPOTHESIS until formal answers Q1):** `tree_tl` is set only when ALL of these hold:
1. one arbitrated port with the tree (no BDC_MEM_XBLOCK, no BDC_MEM_BANK, not the nochain negative control);
2. exactly one block chain, holding every accessor of the controller (n >= 3);
3. program order L .. L S: every accessor but the last is a load, the last is the only store;
4. every accessor `_mc_marked` (`mem_interface<MC>`, no `handshake.deps`), as the pair requires.
Why this is A71's premise: with 1-4 the port's arbiter grants one access at a time; each station serves its trips in
order; the loads keep their chain (L1(k) -> L2(k) by the unlatched token, L2(k) -> L1(k+1) by L1's own station order);
the store of trip k still reaches the port after the last load of trip k (its token is that load's completion, through
the latch). So the only accesses that can swap with a write are a later trip's loads before an earlier trip's store --
A71's `only_reorder` pair -- and two loads swapping cannot change a value. With no read-after-write across trips (the
no-deps premise), `loads_sequential` / `stores_sequential` carry over. What formal should confirm: that the second load
and the tree's arbitration add no other swap (formal.md Q1).

**Formal, 04:39 UTC (origin/claude/formal 6edd9adf3d, formal/JOURNAL.md "progress 04:39"; the A104 entry in
formal/FOR-RESEARCH.md was not written yet when this was read):** Formal/Rewrite/MemOrderChain.lean (Lean, check.sh OK,
token level): a block chain of n accessors on one arbitrated port, stations in order, p+1 after p's completion within a
trip, one access at a time (any latches): the only swaps are an earlier-in-block accessor of a later trip passing a
later-in-block one of an earlier trip; for L .. L S the loads and the array are sequential iff no read-after-write across
trips. Negative controls there: RAW on L L S; **L S L is NOT covered by Dynamatic's no-deps (it lists RAW and WAW only,
so a WAR through a later load is unvouched)**; chain dropped. Its treechain.py on bdc's Verilog: test_memory_10 / 18 are
L L S, chain consecutive, all MC / no deps: ADMIT. This patch's guard (store last, the only store, one chain holding every
accessor, all MC / no deps, one port) is inside that: it never latches an L S L chain. M2 (Q2) not answered yet.

**M2 (test_memory_12): _store_looptoken takes a store-only controller whose other stores sit in block 0.**
Before: "per-block join kept (its stores sit in blocks [0, 1])", so each loop trip waited for its own store (valslow M2,
MEASURED: 9.8 ns of loop ring per trip between port accesses). After: block 0's stores keep the per-block join on block
0's terminator (so the loop's entry token -- the loop token's start -- already comes after them, exactly as before), and
only the loop block's stores complete into the loop-carried token. memEnd's argument is A70 / A76's (the token's exit
joins ctrlEnd) plus the per-block join's for block 0 (A76 checked the per-block join on all fixtures with a store).
**Guard (HYPOTHESIS until formal answers Q2):** the controller has no load accessor; its stores sit in exactly two
blocks, one of them block 0 with no control_merge (it runs once per call, before everything); the other block has one
two-operand control_merge whose entry operand comes straight from block 0's br / cond_br / fork; and the existing
single-block-loop checks of _store_looptoken pass for it. No load means no pre-loop store can be pending when a loop load
of its word issues (formal.md Q2's question does not arise); a controller with loads keeps the per-block join.

**Why it is right in principle (owner 02:00 UTC):** it removes a cost the circuit should not pay -- a store's port-quiet
holding the loop index (M3) and a loop trip waiting for its own store (M2) -- on the shapes where the flow already pays
none of it (the LS pair, the one-block store loop), under the same premises. It makes the flow more general: the same
decoupling for two accessors and for a tree, and for a loop whose pre-loop stores LLVM hoisted.

## Alternative for M3 (evaluated on paper, not built): the tree's store on RAM port B (BDC_MEM_2PORT's mechanism)
valslow M1 is the larger cost on test_memory_10 / 18: three serialized port accesses (31-34 ns of a 57-62 ns trip). The
latch can at best overlap the store of k with the loads of k+1 on ONE port (ESTIMATE 35-40 ns per trip, port-bound).
Putting the store on port B (the loads and the host on the A tree) would take ~9 ns + a handover off the serialized
port (ESTIMATE 25-30 ns). It needs more than the latch does: formal's two-port questions (FOR-FORMAL 2026-11-30 Q1/Q2:
on a RAMB18 a read of the word the other port writes returns undefined data, so every load(k+j) that can overlap
store(k) must touch another word, for every j the latch depth allows, and WAR within a trip must be kept by the token)
re-asked for two loads, and bdc/mem.py's port with a tree on A and a plain slot on B (a new port variant). Recommendation:
the latch first (this patch: same premise as the pair, no new cell), then port B as its own A/B if the latch's routes
show the port's three accesses as the remaining bound.

## Which kernels change (emission, 2026-12-22 04:0x UTC; /tmp/bot/runs/memtree/em.sh, flow v30's bdc ENV, BDC_AUTO=1,
line 1 of kernel.v ignored; base = 6d764e24ac's bdc, patched = the same + mt.patch)
emdiff.txt beside this file: 162 fixtures (cloud/fixtures frontend / _u4 / _p8, validation frontend / _u4 / _p8 / _u8).
**5 change, 114 are byte-identical, 43 are refused by both trees** (38 LSQ, 3 parse errors, matvec / one more over the
RAM's 1024 words; none newly refused, none newly emitted). The 5 are exactly the expected ones:
- M3: test_memory_10 and test_memory_18, x2 (cloud/fixtures/frontend and validation frontend: the same MLIR);
- M2: test_memory_12, the validation x2 fixture only. Its u4 / u8 forms and cloud/fixtures' older x2 fixture (all three
  emit the same, 28c27bc2) keep the per-block join: "its stores sit in blocks [0, 2]", a loop that is not the
  single-block shape the guard takes, so they are unchanged.
Nothing else in the 162 has a tree with an L .. L S chain of MC-no-deps accessors or a store-only controller with
stores in block 0 and in a single-block loop.

## RTL (zero-delay, rtl_bench.sh, arrays read back after every call against oracle_mem.sh's C; rtl_mt.sh)
- test_memory_10 / 12 / 18 on the validation fixtures, plain / flow (2 runs) / flow500: all PASS (7/7, 3/3, 4/4), no
  chain-order FAIL line, no collision; the flow runs carry the new parts (emit.log: "BDC_MEM_TOKLINK: uload1 / uload2:
  a latch", "BDC_STORE_OPLINK ... ulink_n14, ulink_n28 / ulink_n15, ulink_n6__0"; test_memory_12 "block 0's stores
  [store0, store1, store2] keep its join").
- Negative control (M3), first try: test_memory_5 (`a[i] = a[i-1] + a[i-2] + 5`, a read-after-write across trips on
  an L L S tree chain; research/data/tree/fixtures force-mc, Dynamatic's deps list kept). Deps kept: refused (no latch,
  "not marked MC with no deps"), PASS. Deps stripped: the latch and the oplinks apply, and it still PASSES 7/7 at 0 and
  500 ps, also with the store's two operand links slowed to 400 elements. **That control cannot fail:** N = 4 gives two
  trips per call, and a request trace (keep/rtl_trace5_tm5_stripslow.txt) shows the one trip boundary held by the loop
  token's ENTRY tap: _store_looptoken's slt_mux keeps trip 1's entry token until slt_join fires on store 1's completion
  (stdone 3015.8 ns -> slt_join 3015.9 -> the header's index / result fall 3018.6-3019.1 -> the next index 3022.6 ->
  load 0's request 3027.2), so control_merge0 cannot take trip 2's token before store 1 lands. (The index / condition
  taps have FIFO=3; the entry tap has none -- also why test_memory_10's trip 1 -> 2 gap does not move, below.)
- **Negative control that can fail (M3): test_memory_5 at N = 16** (rtl/n16: the force-mc fixture with memref<16xi32>
  and i4 addresses by sed, the loop's start constant restored to 2; its C at N = 16 in the worktree's
  kernels/test_memory_5 for oracle_mem.sh; vec: 4 calls, n = 16, 16, 12, 16 (14 / 14 / 10 / 14 trips), random fills and
  one constant fill; expected arrays from the C). Script keep/scripts/rtl_n16.sh; PREDICTION in its header written
  before the run. Flow ENV, RTL:
  | variant | latch | 0 ps / arc | 500 ps / arc |
  |---|---|---|---|
  | deps kept (refused) | no | PASS 4/4 (177 cyc) | - |
  | deps kept + token latch define slowed 400 el. (absent: no-op) | no | PASS 4/4 | - |
  | deps stripped | yes | PASS 4/4 (148 cyc) | PASS 4/4 |
  | deps stripped, the store's token latch slowed to 400 el. | yes | **FAIL 0/4** (arrays wrong, every call) | **FAIL 0/4** |
  | deps stripped, the store's address / data links slowed to 400 el. | yes | **FAIL 0/4** | - |
  The wrong words are exactly the read-after-write passing: call 0 a[4] = ffffe29d = fill a[3] (ffff9d25) + a[2]
  (4573) + 5, i.e. the load of a[3] at trip i = 4 read the word before trip 3's store landed (the C gives e4cb). No hang
  (4/4 batches completed). So the reorder the latch gives up is real, the harness sees it, and the deps guard is what
  keeps it off a kernel with a read-after-write.
- **Positive counterpart (rtl/pos):** the same slowings on the kernels the analysis vouches for (no deps) PASS:
  test_memory_10 token latch slowed 7/7 at 0 and 500 ps, operand links slowed 7/7; test_memory_18 token latch slowed 4/4
  at 0 and 500 ps, operand links slowed 4/4.
- rawdep / rawdep2 (the pair's controls): not rerun -- their force-mc fixtures are not in this job's /tmp
  (/tmp/bot/slt/fmc was wiped). By construction the patch cannot change them: M3 needs a tree (three or more accessors)
  and M2 a controller with no load; both are LS pairs. The emission diff's 114 byte-identical fixtures include every
  pair in the suite.

## The A/B (research/cluster/requests/mt_ab.sh, body mt_ab.sh, tasks.txt) -- PREPARED, NOT FILED
- Owner 02:00: time only the kernels whose circuit changes. The emission diff names exactly test_memory_10 / 12 / 18
  (validation set), so there is no sample to choose: all three, seeds 1-4, the forms suite_x4.sh tries (x2 for all
  three; u4 too for test_memory_12): 12 arm tasks + 3 ctl tasks (seed 1, today's checkout as is: does it rebuild the
  build task each spec's header names?). After the test_memory_12 pilot (below), tasks.txt is ordered so the request
  files M3 alone (lines 1-10, MT_PATCH=mt3.patch: test_memory_10 / 18 seeds 1-4 + their two ctl tasks); the M2 lines
  (11-15) are held.
- Arm mt: flow v30's per-kernel step (suite_x4.sh) with mt.patch applied AND COMMITTED in a private worktree of the task
  (ffm_ab.sh's way: the flow's lanes check out HEAD); built_from.txt records each lane's head and the shipped netlists'
  `toklink` / `slt_` counts, so an arm that did not build the arm shows it.
- Control: v30's own build records, like with like (research/data/ffmem/README.md's rule): the build task named in
  research/data/validation/specs/x2/K_sN.spec's header (lat_call_sum_ns of that task's result.txt). Seed 1:
  test_memory_10 val_build_s1/13 = 1014 ns (sdf 0fbdbc2d); test_memory_12 val_build_s1/14 = 378 ns (sdf 36c65f86).
- Interaction: ffm_ab2 (memory fast fall) changes the same three kernels. mt_ab.sh checks v30's fast-fall line; if
  ffm.patch is adopted first, rebase mt.patch onto it and refresh that check before filing.
- Local pilots (PILOTS, not the A/B): tasks 1 (test_memory_10 s1) and 5 (test_memory_12 s1) through this body, x2 only
  (MT_FORMS=x2), CA_JOBS = DRAW_JOBS = 1 (MT_JOBS=1), from a filing worktree (base + research/data/memtree committed).

## PREDICTION (written 2026-12-22 04:10 UTC, before any pilot or A/B result)
Ratio = arm lat_call_sum_ns / v30 build's, per seed; mean over seeds 1-4:
- test_memory_12 (M2): 0.95 (range 0.88-1.00). valslow's ESTIMATE is -9 ns of a 72.9 ns kernel window per call; the
  bench's per-call cost (36 ns + the 12 ns aclk round-up) dilutes it, and the round-up can absorb it on some seeds.
- test_memory_10 / 18 (M3): 0.95 each (range 0.85-1.02). valslow's ESTIMATE (trip 57.5-62 -> 35-40 ns) assumed the
  trips overlap once the operand hold is gone; the RTL trace above says the loop header may still wait for the store,
  so I expect much less than the estimate, and no clear regression (the latch and the links add stages on the store's
  side only).
- Every arm task: PASS, bits EQUIVALENT, rule clean, every audit; no task newly refused or FLOW-FAILED.
- The ctl tasks rebuild v30's sdfs byte for byte (0fbdbc2d, 36c65f86, and test_memory_18 s1's).

## RTL order trace, test_memory_10 (zero-wire RTL at 500 ps per arc; NOT speed: a structural check of what the patch moves)
A monitor on the port's RAM clock (rtl/trace10 patched, rtl/trace10b base 6d764e24ac; the same fixture, ENV and vec),
first call (n = 4: 3 trips), RAM edges in ns:
| | L0 t1 | L1 t1 | S t1 | L0 t2 | L1 t2 | S t2 | L0 t3 | L1 t3 | S t3 | call (first L0 -> last S) |
|---|---|---|---|---|---|---|---|---|---|---|
| base | 3052.6 | 3076.5 | 3127.2 | 3204.7 | 3228.6 | 3279.2 | 3339.2 | 3363.1 | 3413.7 | 361.1 |
| patched | 3052.6 | 3076.5 | 3130.3 | 3207.8 | 3231.7 | 3285.4 | 3306.8 | 3330.7 | 3384.4 | 331.8 |
- The order stays L0 L1 S in every trip (no later-trip load before an earlier store in this run), but from trip 2 to 3
  the gap S(k) -> L0(k+1) falls from 60.0 to 21.4 ns (trip L0 -> L0 134.5 -> 99.0 ns). In the patched run the loop index
  of trip 3 is already on L0's address (a0=2) at S(2)'s RAM edge: the index fork is released before the store lands, as
  the operand links intend. The trip 1 -> 2 gap is unchanged (77.5 ns).
- So in RTL the patch shortens the steady trip but does not make the loads of k+1 overtake the store of k; on the
  routed circuit the order can differ (the routed pilots and the A/B's GLS decide). Not shown: test_memory_18's trace,
  other calls, any routed timing.

## Local pilots (PILOTS, one seed, x2 only; the A/B decides) -- after the PREDICTION above
Through mt_ab.sh from the filing worktree (base 6d764e24ac + research/data/memtree committed locally), MT_FORMS=x2,
MT_JOBS=1; npnr_a18 8eb763d9512916cd (toolchain.sh OK in each task's toolchain.txt).
- **test_memory_12 s1 (task 5, M2): PASS 4/4, bits EQUIVALENT, rule clean, ffmux-clean, it 0; sdf 5831071e;
  lat_call_sum_ns 432 against v30's build 378 (val_build_s1/14, sdf 36c65f86): ratio 1.143, a REGRESSION on this
  seed.** Per call: latmin 11 aclk against v30's 10 (every call, 3 of 3). luts 360 against 295. Provenance
  (built_from.txt): the lane at aa4f008731 "mt.patch (local only)", the shipped netlist carries the loop token
  (71 `slt_` lines; v30's has none), the emitter said "block 0's stores ['store0', 'store1', 'store2'] keep its join".
  Reading (HYPOTHESIS, not traced): test_memory_12 has 2 trips per call, the loop token's ENTRY tap holds trip 1 -> 2
  until store 1 lands (the RTL trace above), so the ring's extra stages (FIFO=3 on idx / cond / stdone, the steer and
  the join into ctrlEnd at the exit) cost more than the one trip boundary it could free. Check: a routed GLS trace of
  this route (valslow's calltrace tools) before any M2 A/B.
- Consequence: the patch is split so the two can be judged apart: **mt3.patch (M3 only, md5 39802533) and mt2.patch
  (M2 only, md5 09c39722); mt3 + mt2 = mt.patch byte for byte (checked).** Recommendation: file M3 alone (set
  MT_PATCH=mt3.patch in the body's apply line, tasks 1-4 and 9-12 + their ctl) once formal answers Q1; hold M2 until
  the trace says where test_memory_12's extra aclk comes from (and whether an entry-tap FIFO, the same decoupling the
  index / condition taps have, would remove it).
- The body's MT_PATCH switch (mt.patch by default; mt3.patch / mt2.patch) was added AFTER the two pilots ran (they ran
  the body with mt.patch hard-wired). Its arm block was then run alone for each of the three choices from the filing
  worktree (c2dc544e26 locally): each commits "<patch> (local only)" in the task's worktree and passes the arm checks
  (tree_tl lines 9 / 9 / 0, the M2 line 1 / 0 / 1). No route was built with the switch.
- **test_memory_10 s1 (task 1, M3 + M2 = mt.patch; only M3 changes this kernel): first run, read before it was lost:**
  final it 0, route 3108217f, VERDICT EQUIVALENT, ffmux-clean; the four draws PASS 7/7 EQUIVALENT (cycles 238 / 248 /
  248 / 236). Per call (draw 10101, latmin in 12 ns aclk) against v30's build (val_build_s1/13, same draw): the two
  n = 4 calls (3 trips) 18 vs 20, n = 3 (2 trips) 15 vs 15, n = 2 (1 trip) 10 vs 10, n <= 1 6 vs 6. So -2 aclk only
  on 3-trip calls: consistent with the RTL trace (the trip 1 -> 2 boundary held by the loop token's entry tap, the
  boundaries after it shortened). Sum of latmin 79 vs 83 aclk (-4.8 %); NOT the result line's lat_call_sum_ns, which
  was lost. **Incident:** the helper overwrote research/data/memtree/mt_ab.sh IN PLACE in the filing worktree (04:23,
  the MT_PATCH edit) while this task's body was running; after the first suite_x4 run, bash read the new file at the
  old offset, truncated task.txt / summary.txt and started suite_x4 again (04:32). The body shell was killed at 04:41;
  the second suite_x4 run (same exported ENV, same checkout, same seed) was left to finish and
  /tmp/bot/runs/memtree/finish_t1.sh does the body's tail (out/t1/result.txt, built_from.txt; FINISHED when done). Its
  result line is the one to quote; it should rebuild route 3108217f.

## RESULT (mt_ab, 2026-12-22 06:00 UTC; M3 only, MT_PATCH=mt3.patch; research/data/ffmem/ab_judge.py -> ab_result.txt)
| kernel | ratio, 4 seeds (geomean) | range | PREDICTION |
|---|---|---|---|
| test_memory_10 | **0.958** | 0.946-0.975 | 0.95 (0.85-1.02) |
| test_memory_18 | **0.932** | 0.881-0.950 | 0.95 (0.85-1.02) |
All 8 arm tasks PASS 4/4, bits EQUIVALENT, rule clean, ship x2; the ctl tasks (s1 of each) rebuild v30's records byte
for byte (sdf 0fbdbc2d, fdf6632d). Formal A104 (Lean, MemOrderChain.lean): L..L S on one arbitrated port is sound under
no RAW across iterations; the guard excludes a load after the store.
**Decision: M3 is adopted** (owner 02:00: correct, and it gains). It lands in bdc/emit.py (mt3.patch) once gensuite_v is
submitted: that waiting request rebuilds test_memory_10 / 18's v30 routes from their specs (8 routes), which needs v30's
bdc at its checkout. M2 stays held (pilot 1.143; formal's A104 guard not yet checked against memtree's).
- Landing check (emdiff_mt3_head.txt, scripts/em3.sh): with mt3.patch ALONE on today's HEAD, the emission changes exactly
  test_memory_10 and test_memory_18 (both fixture sets; test_memory_12 is SAME, so its change in emdiff.txt was M2's).
  The patched md5s (9056abb5, 04285b92) equal the ones of the A/B's arm, and HEAD's base md5s equal 6d764e24ac's, so
  what lands is what was timed.
- **LANDED 2026-12-22 ~07:35 UTC** in bdc/emit.py (mt3.patch + a comment citing formal A104's Lean results in place of
  "HYPOTHESIS"), after gensuite_v was submitted at 07:28 (it checked out 920108c0fd, before this). Checked after
  applying: test_memory_10 / 18 emit 9056abb5 / 04285b92, and test_memory_12, fill and gather are unchanged. The
  structural condition formal requires (no load after the store in the block; Dynamatic does not record WAR) is the
  op-list test in the patch's condition (["load"] * (n - 1) + ["store"]). test_memory_10 / 18's figures under the
  flow are now mt_ab's arm tasks (4 seeds each, ab_result.txt). The held-out validation table keeps v30's figures
  and is not re-scored (owner 12-22 02:05).
