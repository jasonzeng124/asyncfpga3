# A store's completion off the loop's cycle: BDC_STORE_LOOPTOKEN (2026-11-29, opt-in)

**Why.** research/data/suite/stores.md's lowering joins every store's completion into its block's outgoing control
token: a call returns only after every store has landed, by construction, with no counter -- and a block's successor
cannot start until its stores have landed. On fill s1 at the board's measured band that join puts the memory port
(8.5 ns) on the loop's critical cycle: P 29950 ps; the timed event graph with the store's completion arcs into the join
removed gives 21935 ps (-27 %), and then the port's own store loop binds (research/JOURNAL.md 2026-11-29).

**The construction** (bdc/emit.py `_store_looptoken`, knob comment there). For a memory controller that owns stores
and no load (its array is written, never read, in the kernel -- so nothing in the kernel needs the store ordered before
a later access), whose stores all sit in one single-block loop: the completions feed a loop-carried control token c --
a fork of the loop's entry control starts it, the header muxes it on the control_merge's index like any loop-carried
value, c' = join(c, the iteration's completions), the loop test steers c' back or out, and the controller's ctrlEnd
becomes join(ctrlEnd, the c that leaves) (through a mux on the exit block's merge when the exit has a zero-trip path).
memEnd -- and with it every data result of the call (the existing end join) -- is therefore causally after every
completion: the promise holds by construction. Any other shape keeps the per-block join (and stderr says why).

**Checks.**
- Unset: emit.py byte-identical to HEAD on all 111 fixtures x {default, BDC_AUTO=1, --host-mem} (333 / 333).
- RTL, the gate's own bench (research/tools/suite/rtl_bench.sh, arrays checked after every call): fill PASS 5 / 5 in
  406 host cycles with the token, 460 with the join (zero wire delay); PASS 5 / 5 at 500 ps per arc too.
- **The ordering, with the defect made larger than the race** (research/tools/suite/tb_store1.v -DSTORE_Z: at every
  out0 every store of the run must have completed; stores slowed to USETUP 400): token **0 early out0** of 10, join 0,
  BDC_STORE_NOJOIN (the negative control: no ordering at all) **8 early** -- the check fails on a broken design and
  passes this one. The gate's read-back cannot see the difference (NOJOIN passes it): this check is the one that can.

**Which kernels it reaches** (2026-11-29 14:0x, after the exit side was generalized: a merge with any number of inputs,
ctrlEnd reached from it through forks): of the suite's store kernels, **fill, single_loop, loop_path, if_convert**. Kept on
the per-block join: in-place controllers (a load on the same controller: image_resize, mul_example, share_test_2, iir,
test_memory_1 / 2 ...), stores in an inner loop of a nest (nested_loop, test_flatten_array: the exit leads to the outer
loop, not to ctrlEnd), stores in a non-header block of a loop body (matrix, stencil_2d: the store's block has a
one-input merge). RTL bench with / without (zero wire delay, arrays right in every run): single_loop 2440 / 2440
cycles, loop_path 996 / 996, if_convert 2720 / 2754 -- their loops' time sits in their load ports at zero wire delay;
the routed graph decides.

**Not shown yet:** a routed route, the draws, the speed in the flow (the local A/B against flow v14 on fill s1 is
running), formal's token-level proof of the rewrite, kernels other than fill (the shape test reports which qualify).
Logs here: tb_store1_*_slowstores.log, rtl_*.txt.
