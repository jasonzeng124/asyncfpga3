# Audit on call: BDC_TRIP_FUSE -- an unrolled trip's datapath as one fused region, before a board item and a flow release (research, 2026-12-13 03:56 UTC)

**Commits (claude/research):** 48ddba26dc (bdc/emit.py: BDC_TRIP_FUSE / BDC_CAST_FUSE / BDC_TRIP_FUSE_NEGCTL,
bdc/test_cast_fusion.py), b8e47a3f7d (the deadlock fix: `_same_firing_succ` emit.py:1143, `_fusion_deadlocks` :1158,
`_ring_merge` :1416's pending-fork split; bdc/test_trip_fusion.py). Write-up and data: research/data/tripfuse/README.md,
ab_rows.tsv (the shipped A/B), board/ (134 rebuild specs), edge_tasks.txt (the edge A/B, farm parts tfedge_*).

**Why now:** PROGRAM (12-02) asks for an audit before a board item that tests a new flow feature and before a flow
release. Shipped A/B, final (README "Shipped A/B, final"): the arm (flow v28 + BDC_TRIP_FUSE=1) on the 35 kernels it
changes x seeds 1-4, 140 / 140 PASS 4/4 draws rule-clean bits EQUIVALENT; latency arm / v28 geomean 0.958, LUTs 0.864
(varshift 0.69 ... sqrtsub 1.37). The edge A/B is on the farm. If it holds, the next steps are a board item on the
arm's routes and flow v29 = v28 + the knob by default. Research carries on meanwhile.

## The change
- Caps: MAX_FUSE_NODES / RING_FUSE_MAX 64 (not 4 / 8), sibling fusion on. A trip's update, tests and casts become one
  multi-result region (collatz: 17 regions -> 2) with one join, one matched delay, results split by a bd_fork onto
  fork-output links.
- Casts (trunci / extui / extsi) are fusable next to a fused op, weight 0, emitted as a slice / extension of the
  operand's wire.
- Placeholder DELAY of a region = its longest member path (only the start of in-place sizing; every shipped route is
  sized inside nextpnr and judged by the rule).
- Deadlock: with 64-member regions a region's own result came back into it through a fork the ring merge had left
  whole (ipow, sqrtsub hung in RTL). The ring merge now splits such forks; `_fusion_deadlocks` refuses (EmitError) any
  build where a region reaches itself along same-firing edges without crossing mux / merge / control_merge; it walks a
  mem_controller as a station (a store's address does not reach a load's data; a load whose address comes from the
  region and whose data returns to it is a deadlock -- both in test_trip_fusion.py).

## What to check
1. **Deadlock completeness.** Can a fused region still wait on itself through something `_fusion_deadlocks` does not
   walk: a lazy fork, another region's join, a memory controller's ordering (BDC_STORE_LOOPTOKEN=2,
   BDC_MEM_TOKLINK, BDC_MEM_2PORT, all on in the flow), a cond_br whose select comes from the region? Is
   _ITER_BOUNDARY = (mux, merge, control_merge) the right stop -- a token crossing one is a later iteration's?
   Evidence so far: RTL against the C under the arm, 18 non-memory fixture forms PASS (journal 12-12, after b8e47a3f7d); the 8 memory
   kernels do not compile in plain rtl_check (bd_mem2p / bd_mem_ff) and were checked only by the flow's routed draws.
2. **Cast fusion.** Slices and extensions as the C means them (signedness, widths)? The negative control,
   BDC_TRIP_FUSE_NEGCTL=1 (a fused trunci one bit high), run for the first time today (research/tools/unrw/rtl_check.sh
   against the C): varshift answers call 1 right (5bd1e995), call 2 0 (C: de8ea8f7), then hangs; collatz hangs on call 1;
   iterative_division (no trunci) PASS 15/15, as it must. Without it: varshift 10/10, collatz 17/17. A hang shows only as
   rtl_check printing no verdict at its timeout -- is that a weakness of the check worth fixing?
3. **The exit steers' rule-E rows (speed, and a gate).** On the arm's sqrtsub s1, round 1 of in-place sizing: rows at
   the exit steers ucond_br7/8/9 launch at a DATA latch output upstream of the trip (ulink_n10.lat.pair[0]); sel
   latest 11.8 ns with 1 storage crossing (the select's fork-output link latch, ulink_n77_folink), req earliest 9.7 ns
   with 4 crossings (via ucontrol_merge0_rlink). The steer's request is a C-element join of the select's OWN channel
   request (n77 -> ufork20 -> ucond_br7_j) and the data's (n_result). The sizer pads the one line on the req side
   (rlink 2 -> 208 elements at 0.15 ps per ps: P 115.8 ns vs 28-33 on the other seeds); collatz, countloop and
   share_test_2 lose the same way. Is there a real mis-steer sequence behind such a row (e.g. n77's latch open while
   the join is already enabled), or is it pessimism that a STEER_SELF-like credit (skew.py (5), which today stops at
   another link's controller) could remove soundly? What GLS evidence would show it either way? Research does not
   change the rule meanwhile.
4. **Anything else new to silicon** in these routes that a board item should know (64-member multi-result regions,
   fused casts, long fork-output links)?
