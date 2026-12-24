# A store loop in the predicated form: fill x2 (2026-12-05; PROGRAM 12-03 22:00 "the lever was always structural")

fill is the headline's worst kernel (2.97x Dynamatic at the GLS edge, flow v16; research/data/headline38). Neither of the
two structural changes that landed for tight loops reaches it: v19's unrolling refuses it (bdc/fe_unroll.py: "more memory
accesses" -- two copies and a remainder are three accessors of the array, and bdc's port takes at most two) and v20's
predicated form refuses any loop with a store (bdc/fe_predicate.py: a copy on a discarded path must have no effect).

## Why fill is slow (flow v20's seed-1 route, sdf d8b78b62, the dump at the flow's band column)
eventgraph P = 17689 ps per iteration, critical cycle 45 arcs, 1 token (research/tools/eventgraph/cycle_wire.py --hops):
the memory port's write (usetup 4 + strobe + RAM clock + uco 10 elements, 7.2 ns) -> the store's completion -> the store's
input link acknowledges -> the fork of uaddi2's output (x) acknowledges -> uaddi2 takes its next operands -> its 11-element
line -> the fork -> the store. The store holds the loop-carried x until the RAM write completes.
What-if (research/tools/eventgraph/whatif.py): one more stage on the store's fork-output link (depth:ulink_n35__0_folink:2)
gives only 17689 -> 16690 ps (-5.6 %): the loop's own control ring (merge -> mux -> cmpi -> cond_br -> control merge) is
then critical at ~16.7 ns. So the per-trip cost is the ring, the same as the tight loops unrolling helped, and decoupling
the store alone does not pay.

## The form (fill_x2.c, by hand; the owner's testbed-first pattern, as research/data/unroll_collatz)
One exit test per two iterations, no remainder loop, one block:
  x1 = step(x, i); j1 = (j + 7) & 31; go = i + 1 < n; x2 = step(x1, i + 1); m = -go;
  a[j] = x1; a[go ? j1 : j] = go ? x2 : x1;      <- the second store, off the path, repeats the first (idempotent)
  s += (x1 >> 3) + ((x2 >> 3) & m); j = (j1 + (7 & m)) & 31; x = go ? x2 : x1;
The masks (not ?:) keep LLVM from making a branch of the sum. The counter is unsigned behind n > 0, so i += 2 cannot wrap
below n (the original is defined for every n). Two stores = two accessors, so bdc's port takes it.
- **C level (eq.c, gcc -fwrapv):** equal to the original on 592 / 592 cases (n = -3..70, wrapping the 32-entry array twice;
  x in {12345, 0x12345678, 0xdeadbeef, -5, 0, 1, INT_MAX, INT_MIN}); negative control (the off-path store not held: a[j1]
  = x2 always) differs on 5 / 5 odd n.
- **Frontend:** Dynamatic's dependence analysis gives the two stores an LSQ (store0 <-> store1, distance 0: they do alias
  when go = 0); force-mc (research/tools/suite/dyn_forcemc.sh, as memorder's fixtures) gives one mem_controller with both
  stores and their deps list, which bdc's deps rule accepts (both on the controller's one program-order chain).
  fill_x2_forcemc.mlir (md5 d677826d1b3f...), fill_x2_neg_forcemc.mlir (the negative control's C through the same steps).

## The bdc change (ss_fork.patch, committed to bdc/emit.py 2026-12-05: the flow builds in worktrees at HEAD, so an A/B arm's bdc must be HEAD's; exact for every fixture the flow builds, below)
bdc refused a store that is not the last accessor of a port when its completion is also joined
(store_completion_rewrite's third result): "a fork that is not built or verified". For STORE, STORE only, the first store's
completion is now forked (bd_fork, as a load-first port forks a load's z) to the second store's program-order token and to
its completion channel. Order by construction: a station releases its operands (the token included) only when its z is
acknowledged; the fork acknowledges the first store only when the second store has acknowledged its token, which it does only
when its own completion is acknowledged. So the port serves S0(k) S1(k) S0(k+1) ... A store before a LOAD stays refused.
- **Every other kernel unchanged:** all 111 fixtures under build/frontend emitted by HEAD's bdc and by HEAD + ss_fork.patch
  (flow v20's BDC_ environment): 65 byte-identical, 46 refused by both with the same message. (A first parallel run showed
  nested_loop DIFFERENT once; four reruns, sequential and parallel, give identical output. Explained 2026-12-05 20:5x: the
  comparison script's `rm -f $O/${k}_*.v` for k = nested deleted nested_loop's outputs while it ran -- the harness, not bdc.)
  **Rechecked on the current fixtures** (the local build/frontend had 21 stale ones, the kernels v19 / v20 changed; refreshed
  from cloud/fixtures/frontend): bdc before this change (d5f1a59092^) against HEAD with BDC_LOAD_OPLINK unset (f52bde21a3):
  65 byte-identical, 46 refused by both with the same message.
- **RTL (rtl.sh; rtl_results.txt), against the ORIGINAL C (oracle_mem.sh, every array after every call), calls n = 32, 40,
  7, 1, 0:** plain (no knob) PASS 5 / 5; flow (BDC_AUTO=1 + v20's knobs, 2 runs) PASS 5 / 5; flow at 500 ps per arc PASS
  5 / 5. Negative control: FAIL 3 / 5 in both modes, memory wrong on exactly the odd n (7, 1).

## The A/B: research/cluster/requests/suite13t_s5a_v20fp.sh (fill x seeds 1-4)
Arm: flow v20 (HEAD's bdc has the fork), fill's fixture replaced by fill_x2_forcemc.mlir at task start; judged by the flow's own
gate against the original C. Control: flow v20's fill routes (= v18's: v19 / v20 do not change fill), call latency 1884 /
1794 / 1752 / 1698 ns for seeds 1-4 (research/data/sizefix/README.md, v20sz's control column).
**PREDICTION (written before any route):** every task PASS rule-clean; fill call latency **-30 %** (-15 .. -45) against
v20's same seed. Why: the control ring (~16.7 ns) is paid once per two iterations; the two stores on one port are serialised
(~8-10 ns each, the port's write plus the token's handshake), so a trip of two iterations costs ~18-22 ns where one costs
17.7 now; plus the per-call cost, which does not halve.
If it pays, the transform (fe_predicate.py for store-only arrays: the idempotent repeat, force-mc for the pair, the fork)
becomes a frontend step for every single-store counted or data-dependent innermost loop, by the usual A/B; fairness: Dynamatic
on the same unrolled source (PROGRAM 12-04 16:00 item 3).

## RESULT (2026-12-05 19:0x UTC): SLOWER -- a negative result at n = 1; the decision rule is decided by that seed
- **The farm's four tasks never ran:** the farm submitted suite13t_s5a_v20fp at its first commit (2407470623), one minute
  before the memo-row fix, and all four stopped at `AUTO_PROVED_RW=cache: no memo`. (The journal said it had not been
  submitted: true when looked at, not a minute later.)
- **The one sample: the request's task 1 run on this node** (the request file itself, at d5f1a59092; npnr_a18
  8eb763d9512916cd): fill s1 **PASS 4 / 4 rule-clean, EQUIVALENT, ffmux-clean**, sdf b1e992e1, LUTs 3112, P 44926 ps per
  trip (two iterations: 22.5 ns per iteration against v20's 17.7), **call latency sum 2202 ns against v20's 1884: +16.9 %**
  (predicted -30 %, -15 .. -45: missed, the wrong sign).
- **Decision rule (header):** adopt only if the mean is <= -10 % with no seed worse than v20's. Seed 1 is worse, so the rule
  cannot be met whatever seeds 2-4 give; the request is not refiled. The "+16.9 %" itself is one seed, not a claim at the
  evidence standard.
- **Why (the route's critical cycle, cycdecomp.py; 92 arcs, 1 token):** the memory port is 24.0 ns of the 44.9: BOTH stores
  go through the arbitrated port (bd_arbiter; BDC_MEM_2PORT does not split it, the pair carries deps) with their full
  four-phase cycles, rise and fall, in series, and the loop's fork of x waits for them: the chain makes store0 release its
  operands only when store1 has completed (the order the fork exists to give). The single store on a plain port it replaces
  costs 7.2 ns of port time per iteration with its fall off the cycle. what-if: every falling arc free (the two-phase bound)
  still 33.5 ns per trip (16.8 per iteration), memfastfall 0.
- **What would pay, not built:** the two stores in PARALLEL on the RAM's two ports. That needs (a) no duplicate write: a store
  whose write enable is the guard (the off-path access a no-write), so the pair never writes one address at once, and (b) the
  deps dropped where the two addresses provably differ (fill: j and (j + 7) & 31 never meet), so BDC_MEM_2PORT gives store1
  port B. Then the stores overlap and the loop ring binds (R-only floor 16.1 ns per trip, ~8 ns per iteration). Both are new
  machinery (a predicated store station in bdc/mem.py; a no-alias proof per pair) for one headline kernel: parked here.
