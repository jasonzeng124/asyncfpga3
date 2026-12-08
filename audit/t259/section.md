## ON CALL 2026-12-08: BDC_MEM_XBLOCK and BDC_STORE_LOOPTOKEN_MC=1 before their board items (T259; answers research/ONCALL/audit.md at 28f18266cd)

**Verdicts in short.**
- **BDC_MEM_XBLOCK's order is sound** on every shape the audit could build: own reasoning (below), 17 hand-written
  shapes and 288 random kernels (249 emitted, 198 of them threading a token) random kernels in the flow's exact form, all right in every mode. No counterexample.
- **Deadlock: no remaining case found, and a static check now exists for the class.** The audit's MIRS check
  (audit/t259/mirs.py) finds the 12-07 class from the emitted graph. With the handoff links taken out, it flags exactly the
  8 of the 24 force-mc tests that deadlocked in research's FA0 runs and none of the 16 that passed. On the current code it
  flags nothing on any of the 24 tests or the audit's 266 (17 hand-written, 249 random) kernels. Own random kernels in the default build:
  696 runs on the 249 emitted (551 on the 198 that thread a token), 0 wrong, 0 timeouts.
- **Forks no rule checks: nothing of a new kind.** The new wiring adds C-elements that the protocol protects, and
  latch-enable vs data forks (rule H's family). The stations keep T258's unchecked forks 2 and 4, one more instance per
  threaded access.
- **The negative control: the redundancy is real on the 24 tests, not in general.** Own shapes where only the token
  orders: au_dw (a do-while's exit block), au_it (an if-then block reading what its predecessor block stored) and 13 random kernels (fz71, fz100, fz113, fz115, fz129, fz164, fz184, fz210, fz260, fz265, fz288, fz296, fz300: NEGJ wrong in 24 of their 26 runs, the default build right in all).
  On them the briefed NEGJ gives wrong values in every mode, and the default build is right in every mode.
- **BDC_STORE_LOOPTOKEN_MC=1 is sound:** it is the =1 / =2 construction once per controller. The chained taps are plain
  forks. 3 own kernels (exit to ctrlEnd, exit into an outer loop, exit to a merge) are right in every mode, with no store
  landing after its call returned. The late-store control fails only on au_mc3, so that check has teeth on one kernel.

**Method (own code, audit/t259/).**
- **Kernels.** `kernels.py` holds 17 hand-written C shapes. `fuzz.py` writes random structured C (nested for / do-while /
  if-else / break, one or two 8-word arrays, loads and stores at computed and indirect indices).
- **Frontend.** Dynamatic's frontend (bdc/frontend.sh) and force-mc (research/tools/suite/dyn_forcemc.sh, which keeps
  Dynamatic's deps) in a scratch worktree of 28f18266cd. The MC kernels take the plain frontend, because =2 needs
  Dynamatic's own MC marking.
- **Emission: the flow's exact form.** bdc/auto.py, then BDC_AUTO=1 with flow v24's BDC_ switches
  (suite13t_s5a_v24u4r's env, BDC_STORE_LOOPTOKEN_MC=1 included); BDC_MEM_XBLOCK is on by default.
- **RTL.** memtb's bench, copied as `mtb.py`, dumps every result and every word read back. The verdict is the audit's
  own oracle (`gen.py`: the kernel's C under the audit's own gcc driver, two kernel calls per vector call on the same
  arrays, as the bench does; `cmp.py` compares). Modes: plain; slow (RAM delays 40 arcs); sl (slow plus --store-late:
  a store landing after its call returned fails); jitter seeds 1 / 2 / 3 at +-30 % per LUT arc.
- **Static.** `synth.sh` (own synthesis) with T258's forks.py / agg2.py, and `mirs.py`.
- Results: `res/` (one line per run).

**1. Is the order sound?** Yes, by construction, and no test contradicts it.
- **One token.** Each threaded controller has ONE token per call. It is a copy of start (emit.py mem_xblock_rewrite) and
  is consumed by the end join into ctrlEnd, so memEnd waits for it.
- **Every access.** Every accessor of the controller takes the token as an operand, not only the deps pairs. The station
  joins it with its address and data (bdc/mem.py ujoin) and acknowledges it only with `hold`.
- **Passing it on.** The token leaves a station only from the station's completion: a load's z through `uxtok`
  (bd_fork), a store's completion channel through a tap fork. That completion is the RAM's acknowledge of this access.
  So the controller's accesses are totally ordered, one at a time, in the token's order.
- **The token's route is the control's.**
  - At a block's entry, a Dynamatic `mux` on that block's control_merge index. bd_mux takes only the selected input.
  - At the exit, a steer on a fork of the block's own control cond_br condition (`trace` checks it is that block's own).
  - By induction over the sequence of blocks run, the k-th token arrival at a block comes from the predecessor named by
    the k-th index. A zero-trip loop's header passes the token straight to its exit, as it passes the control.
- **Ask 1(a), the wrong predecessor.** Since only one token exists, a mux can never hold a token from the wrong
  predecessor: it can only wait.
- **Ask 1(b), two controllers in one block.** Two independent tokens. Different controllers are different RAMs, so
  their accesses need no mutual order. Tested: au_2c threads two controllers through the same blocks.
- **Ask 1(c), a block with no access of the controller.** The token goes mux then steer. Tested: au_el (an empty loop
  between a store and a load), fuzz kernels with access-free loops and ifs.
- **Program order within a block** is the controller's operand order. bdc checks it equals the MLIR line order; both are
  Dynamatic's, not a separate proof. au_2c has load / store / load / store of two arrays in one block, right.
- **One RAM port.** A threaded controller always gets one arbitrated port. BDC_MEM_2PORT needs every accessor MC with no
  deps; a threaded controller has deps by definition. So there is no cross-port collision.
- **No contention.** With one token, the arbiter or tree never sees two kernel slots request at once, so T258's fork 3 (bd_arbiter A0's
  rise) cannot hurt these ports.
- **Evidence.** 17 hand shapes x {X} x 6 modes: all right. Random kernels: 696 (551 of them on the 198 kernels that thread a token) runs of the default build right, none
  wrong, none timed out.

**2. Deadlock.**
- **The class, stated as a check (MIRS, audit/t259/mirs.py, ~170 lines over bdc's own emitted graph).**
  - A four-phase merge (control_merge, merge, or a mux's data inputs) takes one input per firing. Input a's request
    must fall before the next firing.
  - Suppose one fork F reaches input a of M with no storage on the way, and another of F's outputs reaches input b != a
    of M with no storage either. Then M.a cannot return to zero until every output of F is taken, and F's output toward
    M.b is taken only by M's next firing.
  - "Taken": storage (bdc's links, rule M's merge links, fork-output links) takes a token at once. Any other node takes
    its input only when its outputs are taken; a station's operands lead to its results.
  - Paths never pass through M itself: that would be a ring, which is ring_depths' and xblock_ring_check's job.
  - A path through a cond_br records (the condition's root, polarity). Two paths needing opposite polarities of one
    root are exclusive and not reported.
- **Validation.**
  - Run on the current code with the 12-07 handoff links removed (`MIRS_NOHANDOFF=1`, the state between bdc's two
    fixes), it reports kmp's documented cycle exactly: fork0 -> constant0 -> store0 -> its token -> bb1 mux -> steer ->
    bb4 mux -> store5 -> stdone_join_bb4 -> cond_br23 -> control_merge0 input 1, against fork0 -> stdone_join_bb0 -> br4
    -> input 0.
  - Over all 24 force-mc tests it flags exactly research's 8 FA0 deadlocks (kmp, wrap_if, nested_conditionals_1 / 2,
    test_memory_13 / 14 / 15 / 16) and none of the other 16.
  - On the audit's own kernels, the NH arm (the same emission without the handoff links, `emit_nh.py`, simulated on all
    212 kernels that thread a token, plain and jitter 1) deadlocks on 6: au_br, fz63, fz171, fz184, fz237, fz263 (12 of
    424 runs time out, both modes on each). **MIRS hits every one of the 6.**
  - It also hits 3 whose NH sims pass: fz113, fz149, fz195. fz113 was traced on a VCD. Its path b needs the false side of
    `if ((j1 & 1) == 0)` in the do-while's first iteration, where j1 = 0, so the token goes through load5, whose token
    output is linked. The hit is real for the graph but infeasible for the program's values: one decision per condition
    root cannot see that. fz149 and fz195 were not traced. So the check is conservative: no missed deadlock and 3 of 9
    over-reports on own kernels, and 0 of 8 over-reports on research's tests.
  - **Current code: 0 hits** on the 24 tests and 266 (17 hand-written, 249 random) own kernels.
- **Answer to "a construction that still deadlocks".** None found. Own random kernels in the default build: 696 runs on the 249 emitted (551 on the 198 that thread a token), 0 wrong, runs,
  0 timeouts. The 24 tests: MIRS 0 hits.
- **A static check bdc could run: MIRS.** Refuse (or link a channel on path b) when it hits.
  - It is a check of the class, not a liveness proof.
  - It approximates path conditions by one decision per condition root per path.
  - It does not model the reset phase of a single bd_link (decoupled: BD_LINK_DC, cells/rtl/bd_link.v).
  - Together with xblock_ring_check (simple cycles) and token_floor (walks through forks and joins), it covers the three
    shapes the audit knows.
- **Refusals.** 39 of the 288 random kernels are refused at emission, and each of the 39 is refused with BDC_MEM_XBLOCK=0
  too (`res/refused_xblock_off.txt`), so xblock costs no coverage:
  - 25 by token_floor (with xblock off: "a memory dependence ... not on one program-order ...");
  - 9 by "a function with a store and a result no call bounds";
  - 5 by "a store chained before a load on an arbitrated port".
  token_floor refuses the 25 on a walk through token muxes and steers only
  ("no channel walked forward that can take storage"). Example fz101: an inner loop with a `break` that holds no access
  of the threaded array. That is a safe refusal and a coverage limit, not a deadlock.

**3. Forks no rule checks (T258's class) in the new wiring.**
- **Builds.** Own synthesis of the 15 xblock fixtures research has, 7 own xblock kernels, video_filter and 3 own MC
  kernels (flow v24 env; MC=0 builds for comparison). 30 netlists, then forks.py depth 4 and agg2.py.
- **New kinds of fork: none.** Every fork template that appears is one of:
  - a C-element (bd_ce) in the token mux (uxa / uya), the load's `uxtok` fork or the LOOPTOKEN merge mux. These are
    protocol-protected as T258's mux and fork C-trees. Example: the exit-block load's `uxtok` C-element sees memEnd's
    acknowledge against the link's output, which cannot fall before the fork's request falls.
  - a latch enable against data derived from it, on the new links of the index / condition taps (rule H's family);
  - the arbiter tree's payload mux (grant -> tsel -> m_addr / m_we: a data path, bundled by the RAM's setup line,
    rule B's family).
- **Rule J and the tree.** Rule J (cells/verify/arb_fork.py) finds every `*.ustate` LUT by name, so the tree's inner
  arbiters are covered.
- **No new depth-1 control fork.** The only depth-1 hits are those C-elements.
- **The 'x & ~f(x)' gates** are still only T258's 1 / 1b / 2. Every threaded station carries T258's fork 2 (p_req =
  joined & ~done, unchecked by any rule, min margin 66 ps on T258's routes) and fork 4, as every station does.
- **The two places the request names.** The token and a load's data leave through one bd_fork: a C-tree on the
  acknowledges, order-free while the protocol holds. A station joins its token with its operands: bd_ctree, order-free.
- **BDC_STORE_LOOPTOKEN_MC=1.** Against MC=0 on the same kernels, MC=1 adds only bench counter forks (synthesis noise),
  latch-enable vs data forks on its FIFO links, and its merge mux's C-elements. The per-controller chaining is a series
  of bd_forks; it adds no gate of a new kind.

**4. The negative control.**
- **On the 24 tests the redundancy is real.** Own au_xr / au_xr3 (a load after the loop at an address steered out of
  it): NEGJ is right in every mode. The reason is that the exit block has two predecessors (the zero-trip guard and the
  loop), so the load's address passes a mux whose select is the exit block's control_merge index. That index waits for
  the loop's per-block store join.
- **Not in general.** The token is the only order when the accessor's block has ONE predecessor and no control-triggered
  constant sits on the address path. Then the address comes through a data cond_br alone. Shapes:
  - **au_dw**: `do { a[i] = f(i); i++; } while (i < n); return a[i + m];`. NEGJ and NEG: 5 / 70 words wrong in all 6
    modes. X: right in all 6.
  - **au_it**: in a loop, `a[i] = slow(t, x); if (t > 0) x += a[t];`. NEGJ and NEG: 34 / 90 wrong in all 6. X: right in
    all 6.
  - **Random kernels:** 13 random kernels (fz71, fz100, fz113, fz115, fz129, fz164, fz184, fz210, fz260, fz265, fz288, fz296, fz300: NEGJ wrong in 24 of their 26 runs, the default build right in all).
- **Suggestion.** Add a shape like au_dw / au_it to xblock's coverage, so that the briefed control can fail there. On
  such shapes the token is the order, not belt-and-braces.

**5. BDC_STORE_LOOPTOKEN_MC=1.**
- **Construction.** For each eligible controller, emit.py _store_looptoken builds the same ring as with one controller:
  entry tap, mux on the loop's index, join of the iteration's completions, steer on the loop's condition, and exit to
  ctrlEnd, to a merge, or joined into the loop's exit (=2).
  - Taps of entry / index / condition / the merge's other inputs on the same channel become a chain of 2-way forks,
    each re-reading H's / T's / M's current operand.
  - The exit joins of =2 chain as x -> x_join2 -> x_join1 -> user.
- **Each controller's stores** are ordered before its ctrlEnd and before the loop's exit (=2): its c_next waits for every
  completion of the iteration, and the token is sequential over iterations.
- **No order between controllers is needed.** Different controllers are different RAMs. =1 has no load; =2 has its loads
  in B only, so no access outside B reads these stores.
- **What MC drops** is only the refusal; the per-block join keeps the stores of any ineligible controller in B.
- **Tests.** Own kernels: au_mc (three arrays in one loop, exit to ctrlEnd), au_mc2 (two stores-only arrays in an
  inner loop, exit into the outer loop: =2's "exit" join, chained), au_mc3 (two in-place arrays in a loop under an if,
  exit to a merge).
  - All right in plain / slow / sl / vsl (RAM 200 arcs plus --store-late) / jitter 1-3. No store lands after its call
    returned.
  - **The late-store check is weak here.** Its negative control (BDC_STORE_NOJOIN=1, the per-block join removed) fails
    only on au_mc3 at vsl: 5 stores land after their call returned. au_mc and au_mc2 pass even without the join. So the
    "no late store" result has teeth only on au_mc3; on the other two only the values check.
  - MC=1 changes the emission against MC=0: different dut.v on all three (md5 X / MC0: au_mc 44c896d2345b / adcac56fca7c, au_mc2 5a3746fda30e / d4df121033ec, au_mc3 ad35ba88d42e / cf5ea1b66cf8). The emit log has 3 / 2 / 2 controllers whose stores "complete into a loop-carried" token under MC=1 and 0 under MC=0. MC0 is right too (plain).
- **video_filter's vectors** (research/data/suite/vec/video_filter.hex, 34814ab3b7: offset 42, scale 19) now change
  every word, so item 69's array check can see a lost store (T244 is fixed for it).

**Limits.**
- Zero-wire-delay RTL plus jitter, not GLS or routes.
- MIRS is a check of one class; the fuzz covers small kernels (8-word arrays, depth <= 3).
- The audit did not route any of these kernels, and did not re-judge xblock_cov / xblock_cov2 (not asked).
