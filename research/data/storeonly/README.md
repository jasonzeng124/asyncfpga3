# storeonly: BDC_STORE_OPLINK's operand links on a STORE-ONLY controller's one store (trace37 loop_path, valslow M3)

**State (2026-12-22, helper storeonly): prepared, NOT applied, NOT filed.** storeonly.patch (bdc/emit.py only, no knob:
"a fix is just fixed") stays a held patch until its A/B (request_so_ab_NOT_FILED.sh) and formal's answer
(formal_question.md, to be posted by the research agent).

## The change (storeonly.patch, md5 a94fb573, on research 2775b11804; applies unchanged on bdd026d7a3, no bdc change between)
trace37 (research/data/trace37/REPORT.md, loop_path) MEASURED by GLS: the store c[i] is on loop_path's cycle though no
trip reads what it writes. Its controller has ONE kernel accessor (store2) and the bench's host slot, so it got neither
BDC_STORE_OPLINK's links (chained load-first pairs, PSTORE pairs, the tree's L..L S chain since M3) nor sl_oplink; the
station acknowledges its operands only at its own port-quiet (bdc/mem.py `hold`), its address comes from the loop index
fork (ufork1) through a one-stage link, so the next i waits for the whole store port access (11.4 ns of a 29.96 ns trip).
The patch gives that store's address and data BDC_STORE_OPLINK's links, max(2, BDC_STORE_OPLINK) stages (2 in the flow),
as sl_oplink does: a new set `so_oplink`, filled in _resolve_mem_accessors (`so_link`), linked beside sl_oplink, and
the emitter says `emit: store-only controller: K: 2 stage(s) on [...]`. It adds storage on two channels and shortens no
delay; the new stages are ordinary ulink_* bd_pipes, sized by the flow's rules like every other link. Where the address
or data channel already had a one-stage fork-out link of a fused region (RING_FUSE_LINK, e.g. loop_path's n21__0), that
link becomes the 2-stage pipe (one link per channel); a BDC_FORK_OUT_LINK named by a spec stays and the pipe follows it.

## The exact condition (`so_link`), and why
1. the controller has exactly one accessor (n == 1) and it is a store; not BDC_MEM_XBLOCK, not BDC_MEM_BANK, not PSTORE;
2. the store has store_completion_rewrite's completion channel (third result `_stdone`);
3. the store is `_mc_marked` (`mem_interface<MC>`, no `handshake.deps`) -- not needed for one store's order (one
   station keeps its own WAW order), kept because every other operand decoupling in bdc requires it;
4. the memref has no consumer but this controller: no load of that array anywhere in the kernel (Dynamatic gives each
   array one controller; an LSQ would be a second consumer, and bdc refuses LSQs anyway);
5. the store's completion feeds BDC_STORE_LOOPTOKEN's loop-carried token (its name in a "looptoken" entry of
   store_completion_rewrite's plan). Only there does the hold cost a loop anything: with the per-block join the loop's
   control token waits for the store's completion whatever the operands do, so the links would add area and nothing else.
ONE store, not several: with one station the order of the writes is the order the operand FIFOs deliver (the station
pairs the k-th address with the k-th data), independent of any analysis or arbiter. With two or more stores on one
controller, what orders them against each other is the port's arbiter and their token chain (one block: ss_fork) or the
dataflow plus the completion joins (different blocks) -- a different argument that formal has not been asked about. The
fixtures a several-stores rule would add: test_flatten_array (store1, store3 on one controller, loop token; a suite
kernel, not in the headline) -- and fill, whose PSTORE pair already has OPLINK.

## Soundness: what keeps the kernel's end, and the bench's host read, after the last store lands
- A store's completion is the station's z = `done` (bdc/mem.py: `done = joined & (p_ack | done)`, `z_req = done`): it
  rises only after the port's acknowledge, the C-tree of every RAM gang's ack after its DCO line -- the word is written.
  The links sit UPSTREAM of the station (on its a / d inputs); the completion path is untouched.
- The completion path, in the emitted Verilog (keep/endchain.txt, so_tools.py `chain`, all 4 kernels, base and
  patched): ustoreN.z_req -> ulink_n_addressResult_K_stdone (bd_pipe N=3, the LOOPTOKEN FIFO) -> uslt_join_<mc> (bd_join:
  the ring's token for this trip AND this completion) -> uslt_steer_<mc>_j (join with the trip's condition, FIFO-3 tap)
  -> uslt_steer_<mc> (out on the trip whose condition is false) -> uslt_end_<mc> (join with ctrlEnd) -> umem_<mc>_uend
  (join with memStart held) -> n_memEnd -> <m>_end_req. nested_loop: the inner loop's exit token joins it
  (uslt_exit_<mc>), the outer control passes ucontrol_merge2 / cond_br7 / control_merge3 / fork12 to the same uend.
  The text of every instance on that path is byte-identical before and after the patch (md5 per kernel in endchain.txt).
- Counting: the ring holds ONE token; slt_join takes exactly one completion per pass, in order (FIFO); the steer lets
  the token out only on the trip whose condition is false. So for an N-trip call memEnd needs N completions = N writes
  landed, which are writes 1..N in program order (one station). A store still held in the new links (or in the
  station) has not produced its completion, so the ring cannot have passed it, so memEnd cannot rise. The bench's call
  completion is gen_bench's join of `end` and EVERY <m>_end (void_completion_lines), and the bench drives the host
  slot only between calls (gen_bench refuses a host access while a batch runs) -- so the host read is after memEnd.
- At memEnd the station's port claim is low (p_req = joined & ~done falls as done rises -- one fractured LUT, udone --
  and z_req = done is then at least seven handshake stages from memEnd) and no operand
  token is left in the links (N entered = N landed), so the plain port's one-hot obligation (host slot never live
  with a kernel slot) holds. Checked in RTL by a monitor (so_tools.py, every run below): at every rise of the
  controller's <m>_end, addresses entered == stores landed and p_req == 0.

## Which kernels change (keep/emdiff_so.txt; keep/scripts/em_so.sh, flow v30's bdc ENV, BDC_AUTO=1, --host-mem)
162 fixtures (cloud/fixtures frontend / _u4 / _p8, validation frontend / _u4 / _p8 / _u8): **4 CHANGED -- loop_path,
single_loop, nested_loop, if_convert (cloud/fixtures/frontend, x2; none has another form) -- 115 byte-identical, 43
refused by both trees** (38 LSQ, 3 parse errors, 2 RAM too deep; the same 43 as memtree's diff). None newly refused or
newly emitted. Exactly trace37's census. Store-only controllers in the loop token that the patch leaves alone: fill
(PSTORE pair, already OPLINK) and test_flatten_array (two stores); cnn and divergent_paths have one but are refused by
both trees (LSQ elsewhere).
ON TOP OF ffm.patch (keep/emdiff_ffm.txt: A = 2775b11804 + research/data/ffmem/ffm.patch md5 491431e6, B = A + this
patch, same 162 fixtures): the same 4 CHANGED with the same links, 115 SAME, the same 43 refused by both -- so the
patch does not depend on ffm landing first or not (the ctl of the A/B is the same checkout either way).

## RTL (zero wire delay unless noted; rtl_bench.sh's bench + gate verdict, arrays read back after every call against
## oracle_mem.sh's C; keep/scripts/rtl_so.sh, so_tools.py; results keep/rtl_results.txt)
Variants: base = HEAD, so = HEAD + storeonly.patch, at 2 runs per batch and 0 ps per arc and at 1 run and 500 ps, on
the RTL vectors (K_rtl.hex, 4-5 calls) and the farm's (K.hex); so_slow = the two new links slowed to 400 (loop_path) /
200 (the others) elements each, so the store lags the loop. NEGATIVE CONTROLS (patched, WRONG ON PURPOSE, so_tools.py):
`mut_end` = uslt_join no longer waits for the store's completion (the completion acknowledged at once): an end join
that does not wait for the store; `mut_order` = the station's address taken from the link's INPUT (the index the loop
has now) instead of its output (the index paired with this store's data): links that drop the pairing. Every run
carries the monitor: at every rise of the store-only controller's <m>_end it requires addresses entered == stores
landed (z = done) and p_req == 0, else `FAIL somon`. Expected arrays from the C (oracle_mem.sh); the vectors write
words that differ from their fill in every call (loop_path's call 0: 167 of 1000; single_loop 501; nested_loop 402;
if_convert 193 / 100 / 130), so a lost or misplaced store changes the readback.
PREDICTION (rtl_so.sh's header, before the run): base / so / so_slow PASS with no FAIL somon; mut_end FAIL somon at
least when slowed, the bench possibly still PASSING; mut_order a wrong array at least with the data link slowed.

| kernel | variant | runs | ps/arc | bench verdict (C oracle) | FAIL somon lines | port one-hot FAILs | monitor (entered vs landed at every memEnd) |
|---|---|---|---|---|---|---|---|
| if_convert | base | 2 | 0 | PASS 5/5 cycles 3804 | 0 | 0 | 0 of 10 memEnds bad; max pending 1; at sim end entered 1440 / landed 1440 |
| if_convert | base_f | 2 | 0 | PASS 3/3 cycles 2236 | 0 | 0 | 0 of 6 memEnds bad; max pending 1; at sim end entered 846 / landed 846 |
| if_convert | mut_end | 2 | 0 | PASS 3/3 cycles 2018 | 5 | 0 | 6 of 6 memEnds bad; max pending 1; at sim end entered 846 / landed 846 |
| if_convert | mut_end_slow | 2 | 0 | PASS 3/3 cycles 3906 | 5 | 0 | 6 of 6 memEnds bad; max pending 2; at sim end entered 846 / landed 846 |
| if_convert | mut_order | 2 | 0 | PASS 3/3 cycles 2020 | 0 | 0 | 0 of 6 memEnds bad; max pending 1; at sim end entered 846 / landed 846 |
| if_convert | mut_order_slowd | 2 | 0 | FAIL 0/3 cycles 0 | 0 | 0 | 0 of 6 memEnds bad; max pending 2; at sim end entered 846 / landed 846 |
| if_convert | so | 2 | 0 | PASS 5/5 cycles 3436 | 0 | 0 | 0 of 10 memEnds bad; max pending 1; at sim end entered 1440 / landed 1440 |
| if_convert | so500 | 1 | 500 | PASS 5/5 cycles 8052 | 0 | 0 | 0 of 5 memEnds bad; max pending 1; at sim end entered 720 / landed 720 |
| if_convert | so_f | 2 | 0 | PASS 3/3 cycles 2020 | 0 | 0 | 0 of 6 memEnds bad; max pending 1; at sim end entered 846 / landed 846 |
| if_convert | so_slow | 2 | 0 | PASS 3/3 cycles 3938 | 0 | 0 | 0 of 6 memEnds bad; max pending 2; at sim end entered 846 / landed 846 |
| loop_path | base | 2 | 0 | PASS 4/4 cycles 6364 | 0 | 0 | 0 of 8 memEnds bad; max pending 1; at sim end entered 2338 / landed 2338 |
| loop_path | so | 2 | 0 | PASS 4/4 cycles 5138 | 0 | 0 | 0 of 8 memEnds bad; max pending 1; at sim end entered 2338 / landed 2338 |
| loop_path | so500 | 1 | 500 | PASS 4/4 cycles 12100 | 0 | 0 | 0 of 4 memEnds bad; max pending 1; at sim end entered 1169 / landed 1169 |
| loop_path | base_f | 2 | 0 | PASS 1/1 cycles 916 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 334 / landed 334 |
| loop_path | so_f | 2 | 0 | PASS 1/1 cycles 742 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 334 / landed 334 |
| loop_path | so_slow | 2 | 0 | PASS 1/1 cycles 2930 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 334 / landed 334 |
| loop_path | mut_end | 2 | 0 | PASS 1/1 cycles 742 | 2 | 0 | 2 of 2 memEnds bad; max pending 1; at sim end entered 334 / landed 334 |
| loop_path | mut_end_slow | 2 | 0 | PASS 1/1 cycles 2904 | 2 | 0 | 2 of 2 memEnds bad; max pending 2; at sim end entered 334 / landed 334 |
| loop_path | mut_order | 2 | 0 | PASS 1/1 cycles 742 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 334 / landed 334 |
| loop_path | mut_order_slowd | 2 | 0 | FAIL 0/1 cycles 0 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 334 / landed 334 |
| nested_loop | base | 2 | 0 | PASS 4/4 cycles 6780 | 0 | 0 | 0 of 8 memEnds bad; max pending 1; at sim end entered 3220 / landed 3220 |
| nested_loop | base_f | 2 | 0 | PASS 1/1 cycles 1692 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 804 / landed 804 |
| nested_loop | mut_end | 2 | 0 | PASS 1/1 cycles 1494 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 804 / landed 804 |
| nested_loop | mut_end_slow | 2 | 0 | PASS 1/1 cycles 3696 | 2 | 0 | 2 of 2 memEnds bad; max pending 2; at sim end entered 804 / landed 804 |
| nested_loop | mut_order | 2 | 0 | PASS 1/1 cycles 1494 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 804 / landed 804 |
| nested_loop | mut_order_slowd | 2 | 0 | FAIL 0/1 cycles 0 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 804 / landed 804 |
| nested_loop | so | 2 | 0 | PASS 4/4 cycles 5985 | 0 | 0 | 0 of 8 memEnds bad; max pending 1; at sim end entered 3220 / landed 3220 |
| nested_loop | so500 | 1 | 500 | PASS 4/4 cycles 13977 | 0 | 0 | 0 of 4 memEnds bad; max pending 1; at sim end entered 1610 / landed 1610 |
| nested_loop | so_f | 2 | 0 | PASS 1/1 cycles 1494 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 804 / landed 804 |
| nested_loop | so_slow | 2 | 0 | PASS 1/1 cycles 3708 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 804 / landed 804 |
| single_loop | base | 2 | 0 | PASS 5/5 cycles 7176 | 0 | 0 | 0 of 10 memEnds bad; max pending 1; at sim end entered 3028 / landed 3028 |
| single_loop | so | 2 | 0 | PASS 5/5 cycles 5650 | 0 | 0 | 0 of 10 memEnds bad; max pending 1; at sim end entered 3028 / landed 3028 |
| single_loop | so500 | 1 | 500 | PASS 5/5 cycles 13148 | 0 | 0 | 0 of 5 memEnds bad; max pending 1; at sim end entered 1514 / landed 1514 |
| single_loop | base_f | 2 | 0 | PASS 1/1 cycles 2362 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 1002 / landed 1002 |
| single_loop | so_f | 2 | 0 | PASS 1/1 cycles 1856 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 1002 / landed 1002 |
| single_loop | mut_end | 2 | 0 | PASS 1/1 cycles 1856 | 2 | 0 | 2 of 2 memEnds bad; max pending 1; at sim end entered 1002 / landed 1002 |
| single_loop | mut_end_slow | 2 | 0 | PASS 1/1 cycles 4606 | 2 | 0 | 2 of 2 memEnds bad; max pending 2; at sim end entered 1002 / landed 1002 |
| single_loop | mut_order | 2 | 0 | PASS 1/1 cycles 1856 | 0 | 0 | 0 of 2 memEnds bad; max pending 1; at sim end entered 1002 / landed 1002 |
| single_loop | mut_order_slowd | 2 | 0 | FAIL 0/1 cycles 0 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 1002 / landed 1002 |
| single_loop | so_slow | 2 | 0 | PASS 1/1 cycles 4618 | 0 | 0 | 0 of 2 memEnds bad; max pending 2; at sim end entered 1002 / landed 1002 |

- Positive: every base / so / so500 / so_f / so_slow run PASSES (C oracle) with no `FAIL somon` and no port one-hot
  FAIL; with the store slowed the monitor sees up to 2 stores outstanding and memEnd still waits for all of them.
- **mut_end (an end join that does not wait for the store): the monitor fails it at every memEnd in all 4 kernels when
  slowed, and unslowed too in loop_path, single_loop and if_convert (loop_path: memEnd at 474.9 us with 167 entered / 166
  landed, p_req = 1, i.e. the last store still at the port), and the bench PASSES every one of them** -- its array
  readback comes microseconds after the end. nested_loop unslowed (0 of 2 bad): the outer loop's control between the
  inner exit and memEnd outlasts one store; slowed, 2 of 2 bad.
- **mut_order (pairing dropped): the bench FAILS (MEMORY wrong) in all 4 kernels when the data link is slowed**; plain
  it PASSES (at zero wire delay the store keeps up with the loop: max 1 pending, the link's input still holds the
  paired index). So the RTL harness sees a mis-paired store once the loop really runs ahead -- and in so_slow it does
  run ahead (2 pending) with the correct pairing PASSING.
- Cycles (zero-wire RTL, a crude predictor only -- "RTL bench cycles are not speed"): so / base = loop_path 0.807 (RTL
  vec) / 0.810 (farm vec), single_loop 0.787 / 0.786, nested_loop 0.883 / 0.883, if_convert 0.903 / 0.903.

## Pilot (PILOT, one seed, x2; the A/B decides)
so_ab.sh task 1 run locally exactly as the farm would (filing worktree = 2775b11804 + research/data/storeonly committed
locally as 1f91e44032; the body committed storeonly.patch in its private worktree: lane head b0ecdea483 "storeonly.patch
(local only)"; toolchain.sh OK, nextpnr 8eb763d9512916cd (npnr_a18), task.txt; CA_JOBS = DRAW_JOBS = 2; 10:54-12:06 UTC,
71.7 min wall). Files: pilot/t1/.
- **loop_path s1: status=PASS draws=4/4, bits EQUIVALENT, rule=clean, ffmux-clean, it 0, sdf 11ed4ff9,
  lat_call_sum_ns 4326 against v30's build 5382 (tripcut_a/89, sdf 438af5a8): ratio 0.804** (PREDICTION 0.82, range
  0.75-0.95: inside). Per draw (latmin, aclk; same draw keys): 379 / 350 / 371 / 344 against 476 / 432 / 465 / 423 =
  0.796 / 0.810 / 0.798 / 0.813. Timed graph P 24936 vs 31117 ps (0.801), P_meas 24521 vs 30819 (0.796), P_slowmax
  47334 vs 60316 (0.785). luts 1044 vs 1038 (+6). built_from.txt: the emitter's line "store-only controller:
  loop_path: 2 stage(s) on ['ulink_n21__0', 'ulink_n7']" and N(2) on both links in all three netlists built.
- The trip shortened: (5382 - 4326) / 165 steady trips = 6.4 ns per trip, against trace37's ESTIMATE of ~6 ns (29.96 ->
  ~24 ns at the edge rung). This is lat_call_sum_ns arithmetic on one route, NOT a GLS hop trace of the patched route
  (not done: the trip did shorten, which is when the task asked for a trace).
- Control: v30's record was built at flow v28 + TRIP_FUSE (tripcut_a, checkout 66ac848bb), not at this checkout; the
  same-checkout ctl (so_ab task 17, below) rebuilt it exactly (sdf 438af5a8, lat 5382), so the ratio stands as so / ctl.

## Same-checkout control (so_ab task 17, loop_path s1 ctl, local)
so_ab.sh task 17 run locally right after the pilot, from the same filing checkout (1f91e44032; lane head 1f91e44032,
so_oplink lines 0, no store-only line from the emitter, none of the links in any of the 6 netlists built: built_from.txt);
toolchain.sh OK, nextpnr 8eb763d9512916cd (npnr_a18); 12:06-13:39 UTC, 93.1 min wall. Files: pilot/t17/.
- **loop_path s1 ctl: status=PASS draws=4/4, bits EQUIVALENT, rule=clean, ffmux-clean, it 1, sdf 438af5a8,
  lat_call_sum_ns 5382, P 31117, P_untrimmed 31503, luts 1038, P_slowmax 60316, P_meas 30819** -- every field equal to
  v30's record (tripcut_a/89), the same sdf: this checkout rebuilds v30's loop_path s1 bit for bit in the SDF, so the
  pilot's 0.804 is a same-checkout, same-seed, same-draw-keys ratio (draw latmins 476 / 432 / 465 / 423, as v30's).
- **so / ctl (loop_path s1, one route each): lat_call_sum_ns 4326 / 5382 = 0.804; P 0.801; P_meas 0.796; P_slowmax
  0.785; luts +6 (1044 / 1038).** One seed: the routing scatter across seeds is not measured here (the A/B's 4 seeds).

## PREDICTION (written 2026-12-22 ~10:55 UTC, before the pilot was launched)
- Pilot, loop_path s1 x2 through so_ab.sh task 1 (flow v30's per-kernel step, patch committed in a private worktree):
  PASS 4/4, bits EQUIVALENT, rule clean; lat_call_sum_ns against v30's build of the same seed (tripcut_a/89, the spec's
  farm record: 5382 ns, sdf 438af5a8): **ratio 0.82 (range 0.75-0.95)**. Reason: trace37's estimate, ~24 ns per trip
  instead of 29.96 (the trip then bound by load -> uandi0 -> cond_br2 -> control_merge0 -> select link -> mux0), i.e.
  ~-6 ns x 165 steady trips of ~32 ns (5382 / 167) on the shipped route; the per-call parts (M5, M11) do not move.
  The store's own cycle (port access ~7.6 ns + station return ~3 ns) stays well under the trip, so it should not bind.
- If the trip does not shorten: trace it with trace37's scripts (trace_one.sh, rawhops.py, kinds.py, edges.py).
- **A/B (so / same-checkout ctl, geomean over seeds 1-4; written 2026-12-22 ~12:25 UTC, after the loop_path s1 pilot and
  the RTL above, before any A/B task exists; a first draft at ~11:1x said 0.82 / 0.85 / 0.87 / 0.90):**
  loop_path **0.80** (0.74-0.90), single_loop **0.80** (0.72-0.92), nested_loop **0.88** (0.80-0.97), if_convert
  **0.91** (0.83-1.00). Basis: the pilot (loop_path s1 0.804 against v30's record) and the zero-wire RTL cycle ratios,
  which matched the pilot on loop_path (0.81); the same mechanism in all four (the store's address from the loop index
  fork, its data from the loop body's fused region; trace37's census), less of the trip in nested_loop (the outer loop,
  the address add) and if_convert (the conditional increment). Every arm task PASS, bits EQUIVALENT, rule clean; luts
  within +1 %; no task newly refused or FLOW-FAILED.

## The A/B (request_so_ab_NOT_FILED.sh, so_ab.sh, tasks.txt) -- PREPARED, NOT FILED
- Kernels: every fixture whose emission changes, so no sample: loop_path, single_loop, nested_loop, if_convert, seeds
  1-4, the shipped form (x2: suite_x4.sh builds x2 alone, none of the four has a u4 / p8 fixture).
- Arm so (tasks 1-16): flow v30's per-kernel step (suite_x4.sh K S 4 4) with storeonly.patch applied AND COMMITTED in a
  private worktree of the task (divack_ab.sh's way: the flow's lanes check out HEAD); the arm fails unless the
  worktree's emit.py has the patch's lines committed, and refuses a checkout that already has `so_oplink` (landed).
- Control ctl (tasks 17-32): the SAME checkout without the patch, every (kernel, seed) -- ffm.patch may land first and
  changes memory kernels by itself, so v30's records (tripcut_a/89-92, 101-104, 53-56, comprest_a/117-120:
  lat_call_sum_ns listed in tasks.txt's notes below) are only a secondary reference. ctl refuses a checkout with
  `so_oplink` (the ctl would be the arm).
- built_from.txt per task: the lane's head and its so_oplink count, the emitter's store-only line, and the depth of each
  named link in every netlist built (arm: N(2) on both; ctl: none).
- Read: so / ctl lat_call_sum_ns per (kernel, seed), geomean per kernel (ab_judge.py's arithmetic with ctl in place of
  v30's record); PASS / EQUIVALENT / clean rule on every task.
- time=320: v30's builds of these 16 took 28-105 min on the farm (nested_loop s2 6284 s); 3x the longest.
- v30 references (lat_call_sum_ns, sdf): loop_path 5382 438af5a8 / 5310 fec040cf / 5394 fbc22f3a / 5484 2b72cda4;
  single_loop 17622 f17b9e04 / 18252 04fbcaba / 18474 9e4282b7 / 18990 f6fe7a60; nested_loop 12786 c5b42379 / 12690
  b41b0529 / 12204 3fde602e / 11814 c4db88a5; if_convert 15600 c1d5f8eb / 15150 85a7c2fe / 16344 993d67cd / 16146 518beabd.

## Formal (formal_question.md, a draft for the research agent to post)
The rewrite, its condition, and four things to prove: the writes' order (a one-accessor chain: A104's only_reorder is
empty), THE END (memEnd causally after every write, the ring's counting with its FIFO-3 taps, nested-loop variant),
the host slot's one-hot obligation at the call boundary, liveness with the added storage; and anything bdc should check
that the condition does not.

## What is NOT shown
- Formal has not answered: the end-ordering and liveness arguments above are bdc's (structural, plus the RTL monitor),
  not a proof. The patch stays held until formal answers and the A/B decides.
- The bench alone CANNOT see an end that overtakes a store by less than its array readback latency: the mutant whose
  memEnd does not wait for the store PASSES every bench verdict (RTL table) while the monitor fails it at every memEnd.
  So neither rtl_bench nor the flow's GLS gate (the same bench) is evidence for the end ordering; endchain.txt, the
  monitor and formal are. (A store late by more than the readback latency -- microseconds -- would be seen.)
- One pilot route (loop_path s1); single_loop, nested_loop and if_convert were not routed. No GLS hop trace of the
  patched route (trace37's tools): the pilot's per-trip figure is lat_call_sum_ns / trips, not a measured trip.
- RTL is zero wire delay (and a uniform 500 ps per arc): functional only. The slowed-link runs show the end waits
  however far the store lags in RTL, not on silicon. No board run.
- A controller with several stores and no load (test_flatten_array) is NOT covered (a different argument; not asked).
- The same-checkout control was run locally for loop_path s1 only (it rebuilt v30's sdf 438af5a8 exactly); the A/B's
  other 30 tasks (so and ctl, seeds 1-4, single_loop / nested_loop / if_convert) are not run: no mean or range yet.

## Formal A108 (answered 2026-12-22 ~15:5x UTC, origin/claude/formal e1aedffc2e): SOUND for the condition as written
- **Q1, order:** the writes are paired and in program order for links of ANY depth (Lean). Condition 3
  (`_mc_marked`) is not needed for soundness.
- **Q2, end:** memEnd comes after every write has LANDED. At memEnd the operands that entered the links are exactly
  the writes that landed. This builds on A70's ring theorems, whose premises still hold on the patched output
  (ptcheck PATTERN 4 / 4).
- **Q3, host:** no operand token is left in the links when the host gets the port; the claim is down.
- **Q4, liveness:** a marked-graph theorem for ANY chain lengths and capacities >= 1, under four conditions:
  - (a) every cycle carries a token;
  - (b) every channel holds at least one token;
  - (c) the store, the taps and the ring fire once per trip;
  - (d) the loop waits for nothing of the store's.
  On bdc's graph (socheck.py), loop_path / single_loop / if_convert have no path from the store's completion back to
  its operand producers. nested_loop has 63, every one through slt_exit_mem_controller3 (the nest's outer control).
- **Q5, checks for a landing patch:** (iv) a structural assert of condition (d). Forward reachability from the
  store's `_stdone` must not reach the store's operand producers except through a `slt_exit` join (socheck's
  `cycle`). Aliasing is covered by `consumers == [mc_idx]` plus one RAM per memref argument (the flow's premise).
- **Untrusted mutants:** order 4 / 4 FAIL, feedback 4 / 4 FAIL, ptcheck nojoin 4 / 4 FAIL, end 3 / 4 FAIL (it does
  not apply to the nest).
- **Not shown by formal:** routes, timing, cost; below the token level; the Kahn step.

## so_ab, PARTIAL (28 / 32 back, 2026-12-22 15:5x; ab_pair_so_ab_partial.txt, research/tools/ab_pair_ctl.py)
| kernel | arm / same-checkout ctl per seed back | geomean so far |
|---|---|---|
| single_loop | s2-s4 0.833 / 0.836 / 0.815 | 0.828 |
| if_convert | 4 seeds, 0.866-0.947 | 0.911 |
| loop_path | s1 0.804 | 0.804 |
| nested_loop | s1 / s2 0.971 / 0.974 | 0.973 |
Nothing lost against the ctl so far. No decision until the last 4 tasks are back.

## RESULT (so_ab done 2026-12-22 16:21 UTC; ab_pair_so_ab.txt, ab_result_so_ab.txt): ADOPTED
- **The control.** Four ctl tasks (18-21: loop_path s2-s4, single_loop s1) FAILED together 3-4 min after starting at
  14:37:33, with no exit line and an empty summary: a farm failure, not a result. Every ctl that ran (12 of 12)
  rebuilt v30's record of its (kernel, seed) exactly (same sdf; ab_judge.py REPRODUCES 12 / 12), and the checkout
  changes nothing else in these kernels. So for those four, v30's pinned records stand in for the same-checkout ctl:
  loop_path 5310 / 5394 / 5484 ns and single_loop s1 17622.
- **Arm / control, per seed (s1-s4):**

| kernel | per seed | geomean | PREDICTION (12:25) |
|---|---|---|---|
| loop_path | 0.804 / 0.812* / 0.773* / 0.790* | **0.795** | 0.80 (0.74-0.90) |
| single_loop | 0.906* / 0.833 / 0.836 / 0.815 | **0.847** | 0.80 (0.72-0.92) |
| nested_loop | 0.971 / 0.974 / 0.956 / 1.039 | **0.984** | 0.88 (0.80-0.97): ABOVE its range |
| if_convert | 0.925 / 0.947 / 0.866 / 0.906 | **0.911** | 0.91 (0.83-1.00) |

  \* = against v30's record (see the control above).
- Every one of the 16 arm tasks is PASS 4/4, EQUIVALENT and rule clean; nothing is lost against any control.
- **Decision.** No adoption rule was written in this README before the data; that is a gap, stated here. The rule
  applied is the one every other A/B of the day fixed in advance (ifconv, exitmerge, divack):
  - (0) formal finds it sound: A108, yes;
  - (1) no (kernel, seed) loses PASS / EQUIVALENT / clean: none does;
  - (2) no kernel's 4-seed geomean above 1.03: the highest is 0.984.
  All hold: **ADOPTED** (owner 02:00: right in principle, no clear regression; here a measured gain on three of four).
- nested_loop fell short of its prediction: 0.984 against 0.88. The outer loop's own cycle apparently binds once the
  inner store leaves it; that is not traced.
- **Landing** (not done): storeonly.patch plus formal A108's Q5 (iv) structural assert. Forward reachability from the
  store's `_stdone` must not reach its operand producers except through an slt_exit join; refuse the decoupling
  otherwise. Every so_ab.sh guard expects that tree.
- **v32:** loop_path / single_loop / nested_loop / if_convert are HEADLINE kernels, so table_v32s is no longer
  table_u8ms. They are re-timed on so_ab's arm routes (reused) and get new edge runs. Dynamatic is unchanged: this
  changes our emitter only.

## LANDED (2026-12-22, helper solanding; storeonly_landing.patch md5 57a70acd, cut at ce1dacd0f9)
- **Code** (bdc/ only, no knob): bdc/emit.py = storeonly.patch (a94fb573, byte for byte the so_ab arm's emit.py change) plus
  formal A108 Q5 (iv)'s structural assert, `_so_completion_feedback`. The assert runs where so_link is decided
  (`_resolve_mem_accessors`), on bdc's own graph at that point (after store_completion_rewrite and _auto_apply).
  - It walks forward from the store's `_stdone` and backward from its address and data producers, crossing no `slt_exit*`
    join (formal's socheck.py `cycle`). If a node is in both walks, the links are refused.
  - A refused store keeps its old form (no links, exactly HEAD's netlist). The compile log then says, in one line:
    `emit: store-only controller: K: storeN: no operand links (refused: its completion reaches its operands' producers
    not through a slt_exit join, via N node(s) [...])`.
  - This is condition 6 of "The exact condition". Condition 3 (`_mc_marked`) is kept, though formal A108 Q1 does not need
    it (it matches the other decouplings).
- **Regression test**: bdc/test_store_only.py, 6 tests, all on cloud/fixtures under flow v30's knobs. Results by tree
  (research/data/storeonly/landing/negctl_test_store_only.txt):

  | test | landed | negative controls |
  |---|---|---|
  | loop_path, single_loop and if_convert each get both links at N=2, with the names the so_ab arm tasks recorded (built_from.txt) | pass | - |
  | nested_loop: its 63-node path from the completion to the operands disappears only when slt_exit is cut (formal's count) | pass | fails with the assert off at the decision; fails with no assert at all (storeonly.patch alone); fails without the slt_exit exemption |
  | loop_path with a constructed feedback (the completion forked into the loop's back-edge control before control_merge0, no slt_exit on the way) is REFUSED, and neither link is a 2-stage pipe | pass | fails with the assert off; fails with no assert |
  | nested_loop gets both links at N=2, with the names its arm tasks recorded | pass | fails without the slt_exit exemption (nested_loop refused) |

  The refused output of the no-exemption control is HEAD's netlist byte for byte (nested_loop 57cedaf4).
- bdc's suite: HEAD 114 passed, 2 skipped; landed 120 passed, 2 skipped (+6 = the new file). In
  research/data/storeonly/landing/pytest_bdc_{head,landed}.txt.
- **No fixture, memo row or Dynamatic input changes.** This is bdc's emission only.
- **Checks** (keep/):
  - **(a) Emission** (landing/emdiff_landing.txt). 241 inputs, run through HEAD, HEAD + storeonly.patch, and the landed
    tree, in the flow's --no-top form and the bench's --host-mem form.
    - Among the flow's inputs (storeonly's 162 + xbingcd p8), only loop_path, single_loop, nested_loop and if_convert
      change. 116 are byte-identical; 43 are refused by all three trees (the same 43 as emdiff_so.txt).
    - The landed tree equals storeonly.patch on all 241, in both forms. No refusal line appears anywhere.
    - The 4 netlists, f / h form:
      - loop_path a69aa858 / b721c947;
      - single_loop 6c16a2c6 / bed2b75b;
      - nested_loop 611f6642 / 288b8d5d;
      - if_convert 6a152fc3 / f5708e65.
      These are v32's changed.tsv md5s and formal A108's patched md5s.
    - Tie to the arm's own netlists (landing/a_arm_sizes_est.txt). est_sizes.py on the landed kernel.v is byte-identical
      to the sizes_est.vh that all 16 so_ab arm tasks published (61 / 59 / 106 / 63 matched delays). HEAD's kernel.v
      gives the 12 published ctl files instead, and the two sets differ.
    - The arm's fixtures (task.txt f188ef01 / 3de064ab / fee200f9 / 3b22a411) are HEAD's.
    - frontend_exitcond, an old fixture set no current body reads, has 3 more changed (fill, nested_loop,
      test_flatten_array: one store-only store each there).
  - **(b) bdc suite**: see above.
  - **(c) Bodies.**
    - so_ab.sh at the landed tree (landing/c_so_ab_refuses.txt): task 1 (arm so) FLOW-FAILS "the checkout already has the
      store-only links (landed?): no arm to add". Task 17 (ctl) FLOW-FAILS "... the ctl would be the arm". toolchain.sh
      passed first.
    - No other committed body greps so_oplink / storeonly; mt_ab.sh has a comment only.
    - Unaffected:
      - gendyn_a1 / a2 / v: Dynamatic routes, dg_task.sh, no bdc.
      - gensuite_x2c: running at 80387e3b99, and routes_x2.tsv has none of the 4 kernels.
      - pf_ab: submitted at c19292fa1c; ns_search is SAME.
      - fofall_a1 / a2: part A refuses memory kernels at a v30-fast-fall checkout; no non-memory emission changes;
        fofall.patch applies at the landed tree.
      - divack3_ab: its 7 kernels are SAME; scale_exact / ceret_dead / divack.patch apply.
      - ffm.patch and u8_landing.patch apply.
    - Dry runs at a private head = ce1dacd0f9 + this landing only (no x8 landing), with retime's stubs committed so a
      body's private worktree carries them (dryrun/so_*.txt). Each of these passes every guard and hands off to the
      stubbed step:
      - fofall_a1 task 1 (branchloop, fofall.patch committed in its worktree);
      - divack3_ab task 1 (digitdiv s5 dv3);
      - pf_ab task 1 (ns_search pf).
      fofall's memory-kernel task 273 FLOW-FAILs by its own part-B rule, as at HEAD. so_ab task 1 FLOW-FAILs, as
      intended.
    - **racefind_v1 (filed, waiting)**: 16 of its 175 tasks (rv3_routes.txt lines 53-56, 89-92, 101-104, 117-120)
      rebuild v30 specs of these 4 kernels. At the landed tree those rebuilds no longer give the spec's sdf.
      rf_task.sh then runs on the rebuilt route and says so (route=rebuilt(...)). The OLD / NEW comparison still reads
      the same inputs, but not the spec's route. **Not run.**
    - As at ifconv's landing, every v30 / tripfuse spec of the 4 kernels now REBUILD-FAILs in edge_task.sh.
  - **(d) v32** (v32_storeonly.patch; checks/d_*.txt, dryrun/, rebuild/).
    - With ADOPTED = ifconv,storeonly, mk_v32.py and `mk_v32_specs.sh e1 if_ab mt_ab so_ab` give 40 tasks, 112 cores
      at once (plan.txt):

      | request | tasks x cores | time (min) | what |
      |---|---|---|---|
      | v32e1_l | 8 x 2 | 720 | loop_path, nested_loop on so_ab arm routes |
      | v32e1_s | 16 x 2 | 200 | if_convert, single_loop + M3's test_memory_10 / 18 |
      | v32e1_v | 8 x 4 | 720 | unchanged |
      | v32d | 8 x 4 | 720 | unchanged |

    - No v32b build. The 16 arm routes are reused (32 e1 specs: e1V 8, e1L 8, e1S 16).
    - Dynamatic rebuilds nothing more.
    - The headline: 16 rows of the 37 are replaced, so table_v32s is no longer table_u8ms. assemble_v32.sh self-test:
      SAME on all 4 tables; neg DIFFERS on all 4.
    - v32_check:
      - landed tree, new fingerprints less the x8 lines: rc 0;
      - landed tree, the committed (ifconv-only) fingerprints: FAIL "if_convert emits 6a152fc3, v32 emits e1ad4701"
        (re-make needed);
      - HEAD with the new fingerprints: FAIL.
    - Dry runs (dryrun/, steps stubbed) at a private head: the landing + u8_landing.patch + u8_brhash_ifconv.patch (less
      cache_pf.tsv) + this v32.
      - mk_v32.py and mk_v32_specs.sh re-run there rewrite nothing.
      - Pass every check: v32e1_l tasks 1 / 5 (loop_path s1 sdf 11ed4ff9, nested_loop s1), v32e1_s 1 / 5 / 9, v32e1_v 1.
      - v32d 1 stops at toolchain.sh with TC=/nonexistent, as designed.
      - Without the storeonly landing, v32e1_l 1 and v32e1_v 1 FLOW-FAIL in v32_check.
    - Real rebuilds at that head (rebuild/; npnr_a18 8eb763d9512916cd, toolchain.sh OK; BQ_FASM_REPORT=1, as v32_edge.sh
      sets it). Each is "OK" with its so_ab arm task's sdf:
      - loop_path s1 11ed4ff9 (so_ab/1);
      - nested_loop s1 dc2034f8 (so_ab/9; an it-1 route with BDC_FORK_OUT_LINK / BDC_LINK_DEPTHS);
      - if_convert s1 b81780a4 (so_ab/13);
      - single_loop s1 2e882a68 (so_ab/5).
      16:42-17:23 UTC, 8-15 min each.
- **NOT shown / not done:**
  - no new route, GLS or edge: so_ab's arm routes are the evidence;
  - the assert's refusal path has been exercised only on constructed graphs. No committed kernel triggers it;
  - formal has not seen the landed text: A108 checked storeonly.patch, and socheck's `cycle` with the same
    semantics;
  - racefind_v1's 16 affected tasks were not run at the landed tree;
  - the x8 landing was checked only as patches applied locally;
  - the sizes_est.vh tie covers the matched-delay list, not the whole netlist. The rebuilds check the sdf of the routes
    named above only (seed 1 of each kernel; seeds 2-4 rest on the arm's own records and the sizes_est tie).
- **Research at the landing (17:29 UTC).**
  - Both patches applied cleanly at af4df43a76; no bdc or v32 change since ce1dacd0f9.
  - `python3 -m pytest bdc/` here first gave 121 passed, 1 failed:
    test_slack's test_test_loop_free_is_the_vacuous_base_case, which expected 39 nodes and got 14.
    - The cause is ifconv's landing, not this one. That test reads build/frontend's test_loop_free (only slack.py and
      hs.parse, no emit.py), and step 4f predicated its if/else at 72f125bf83. The helper's tree passed because its
      build/frontend was older.
    - The test now loads the graph its counts were taken on: pinned=True, bdc/testdata/test_loop_free_pre_v19.mlir =
      31174bb6c7's fixture, md5 fbeea849, the same bytes as the fixture just before 72f125bf83.
    - Result: 122 passed.
  - Formal is asked (research/ONCALL/formal.md, top, low priority) to read `_so_completion_feedback` against A108 Q5 (iv).
  - racefind_v1 (waiting) is left as filed. Its 16 tasks on these 4 kernels will say route=rebuilt.

## Formal A111 and its two tightenings (research, 20:08 UTC)
- **A111:** the landed `_so_completion_feedback` is the walk A108 meant: same direction, same start sets, same slt_exit
  exemption, and stricter where it differs.
  - On all 25 store-only stores in 263 fixtures × 2 forms, landed = socheck = own-exit, node for node.
  - The 7 linked stores have no path in any of the four walks.
  - The negative control finds a path on 25 / 25.
- **Formal named two shapes it would miss, in no fixture. Both are now refused (bdc/emit.py):**
  1. Another controller's exit join. Only the store's OWN `slt_exit_<mc>` is cut now, where mc is the controller's
     handshake.name sanitized as the join is named. With no name, nothing is cut.
  2. A fusable op on the completion's forward walk. compute_fusion could fuse it with an operand producer into one
     multi-result cell, a dependency the pre-fusion walk does not see. The links are now refused, with a log line
     naming the op(s). This is formal's conservative option; it holds on all 7 linked stores.
- **Tests:** bdc/test_store_only.py has 2 new tests on bdc's own graphs, mutated in process for the one call:
  - nested_loop's exit join renamed to another controller's name: path found;
  - loop_path's first completion consumer relabelled fusable: refused.
  Both FAIL against the pre-change emit.py (the other 6 still pass there). The suite gives 124 passed.
- **Emission** (landing/a111/emission_a111.txt): HEAD vs the change on every handshake fixture in the repo (263),
  --no-top and --host-mem, under flow v30's knobs.
  - 218 are byte-identical in both forms; 45 are refused by both trees; neither tree logs a refusal.
  - NEG: an always-refusing mutant gives DIFF and a refusal on loop_path, single_loop, nested_loop, if_convert and
    exitcond fill.
  - No route changes, so no timing is needed.
