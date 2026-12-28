# BDC_LOAD_OPLINK: a latch on a load's address (2026-12-05; PROGRAM 12-03 22:00 "the lever was always structural")

## Why (research/data/memorder/README.md, "image_resize, step 2's named candidate")
image_resize is 1.84x Dynamatic in the headline. On flow v20's seed-1 route (= v18's, sdf 24458c60) its critical cycle
(eventgraph P = 21443 ps, equal to the flow's own P for that route) is the load's own four-phase ring: the four fused adds
that make the load's ADDRESS (uaddi0, 4709 ps rising / 1995 falling) -> the load -> the port's read (7301) -> z -> the fork
-> ulink_n_dataResult -> the load's hold (bdc/mem.py: a station acknowledges its operands only when its z is acknowledged
and its port is quiet) -> uaddi0's input link -> uaddi0. The address computation for the next iteration cannot start until
the RAM round trip of this one is over. A latch between them takes uaddi0 off that ring.

## The knob (bdc/emit.py, opt-in; unset: byte-identical)
BDC_LOAD_OPLINK=N puts N link stages on the address operand of every load station (a channel with a net; one absorbed into
a station is skipped and said so), as BDC_STORE_OPLINK does for an in-place store's address and data. Program order is
untouched: the station still issues only when its token (if any) and its own previous access allow; the latch changes when
the address is computed, not when the RAM sees it, so no ordering is given up (unlike STORE_OPLINK / MEM_TOKLINK, which
rely on the analysis's no-deps).
- **Unset, every fixture:** all 111 under build/frontend emitted by HEAD's bdc and the patched one with flow v20's BDC_
  environment: 65 byte-identical, 46 refused by both with the same message, twice. (An earlier "nested_loop DIFFERENT" in
  this comparison, also in research/data/storepred's, was the harness: `rm -f $O/${k}_*.v` for k = nested deleted
  nested_loop's files while it ran. Fixed; 12 sequential and parallel emits of nested_loop are identical.)
  **Rechecked on the current fixtures** (21 of the local build/frontend's were stale, from before v19 / v20; refreshed from
  cloud/fixtures/frontend, what the farm and the board build from): bdc before both of today's changes (d5f1a59092^) against
  HEAD with the knob unset: 65 byte-identical, 46 refused by both. None of the 21 refreshed fixtures has a load the knob
  links, so kernels.txt stands.
- **Set (=1):** 65 still emit, none newly refused; 31 change (kernels.txt), 19 of them headline kernels (binary_search dot2
  fir gather if_convert if_loop_1 if_loop_2 iir image_resize loop_path memsum mul_example nested_loop share_test_1
  share_test_2 single_loop sumi3_mem vector_rescale video_filter). image_resize gets one link, ulink_n64.

## Prediction from the graph (one route, whatif / search.py --all-sites, stage SDELAY 3 / DACK 1)
image_resize s1: 21443 -> 20174 ps (-5.9 %); then the store loop-token ring (n_slt_mux_mem_controller1) binds. This does not
reach 1.5x alone (needs ~-18.5 %); it is the first of the storage steps the graph allows (-11.5 % with the second, which no
knob builds).

## RTL (rtl.sh; rtl_results.txt): 58 / 62 PASS, then 30 / 30 kernels with a vector -- no failure the knob causes
Every fixture the knob changes, flow v20's BDC_ environment + BDC_LOAD_OPLINK=1, against oracle_mem.sh on the C (every
array after every call), flow (2 runs, 0 ps per arc) and flow500 (1 run, 500 ps per arc): 29 kernels PASS both ways.
- **matrix FAIL both ways (HANG in every batch, memory wrong).** Not the knob: HEAD's bdc WITHOUT it hangs the same way at
  500 ps (hang=4, the same t_end): matrix does not finish in rtl_bench's default batch time either way. **With 10x the batch
  time (RTL_TBATCH=4000000, 0 ps, 1 run) both arms PASS 4 / 4:** HEAD's bdc 339976 bench cycles, with the knob 341092
  (2026-12-05 21:41 UTC). So every one of the 30 changed kernels that has a vector PASSES with the knob.
- **if_loop_3 REFUSED both ways:** it has no suite vector (research/data/suite/vec/if_loop_3.hex), so nothing to compare.
- The harness can fail: research/data/storepred's and research/data/memorder's negative controls (same rtl_bench.sh, same
  oracle) FAIL on exactly the defective calls.

## The A/B: research/cluster/requests/suite13t_s5a_v20lo.sh (image_resize x seeds 1-4), filed 2026-12-05 20:5x UTC
Prediction -5 % (0 .. -10) call latency against v18's routes; decision rule mean <= -3 %. ~8 h a task, behind ouredge38_v20.
**First look, not a result (task 1 run locally, state saved to $SHARED/local_parts/v20lo):** iteration 0, untrimmed, PASS,
EQUIVALENT, ffmux-clean, sdf 695de731: call 1713 bench cycles (both batches), against v18 s1's 1668 after its trims (its
untrimmed P was 1.7 % above its trimmed). No sign of -5 % at this point. Its "P=683607" is the auto marker on a net that
toggles once per row (32 inner iterations: 21363 ps each), not a slowdown: eventgraph.py's auto marker is the request net
with the longest run of EQUAL rise intervals, and with the latch the inner loop's intervals are no longer all equal (two
cycles of near periods now interact), so a per-row net wins. **A confound, not checked:** the flow's trim keeps a round only
if its P drops (auto_size.sh) and scopes itself to the graph's critical cycle, both on whatever marker each run picks; if
the marker switches between rounds, or the per-row graph's cycle is not the inner one, this arm's trims can differ from what
the knob alone would give. The A/B's measure (call latency, the GLS draws) does not use the marker, but the route it
measures was trimmed with it. Read v20lo's per-seed trim logs (auto/log.txt) before reading its call latencies.
Local task 1 (an early read; the farm's task 1 is the result): a worktree at f52bde21a3 or later, build/frontend copied from
its cloud/fixtures/frontend, `$SHARED/local_parts/v20lo/research_tc -> $SHARED/research_tc`, then from the worktree:
`TASK=1 OUT=$B/out RUNS=$B/runs JOBS=4 SHARED=$SHARED/local_parts/v20lo bash research/cluster/requests/suite13t_s5a_v20lo.sh`
(B any local dir); it resumes from the state saved under $SHARED/local_parts/v20lo/state_v20lo/image_resize_1.

## RESULT (suite13t_s5a_v20lo, 4 / 4 tasks, finished 2026-12-05 23:04 UTC): NOT ADOPTED -- mean -1.3 %, the rule asked <= -3 %
Flow v20's environment + BDC_LOAD_OPLINK=1, image_resize x seeds 1-4, nextpnr a18 (8eb763d9512916cd), against flow v18's
routes of the same seeds (v20's image_resize routes are v18's). Every task PASS 4 / 4 draws, rule-clean, EQUIVALENT,
ffmux-clean. Call latency (lat_call_med_ns, measured band):

| seed | v18 | with the latch | change |
|---|---|---|---|
| s1 | 20106 (1668 cyc, sdf 24458c60) | 20610 (1699 cyc, sdf 695de731, trims 3) | +2.5 % |
| s2 | 21192 (1764 cyc, sdf 28222b2f) | 21168 (1758 cyc, sdf 4876c273, trims 4) | -0.1 % |
| s3 | 19626 (1638 cyc, sdf 107e7aca) | 20754 (1713 cyc, sdf 30682750, trims 4) | +5.7 % |
| s4 | 21432 (1777 cyc, sdf 80f55136) | 18558 (1543 cyc, sdf 19b3454c, trims 4) | -13.4 % |

- Mean of the per-seed ratios -1.3 % (geomean -1.6 %), range -13.4 .. +5.7; mean latency 20589 -> 20273 ns. Predicted -5 %
  (0 .. -10); the decision rule (mean <= -3 %) says no. The seed scatter (v18: 19626-21432, 9 %; this arm 18558-21168, 14 %)
  is larger than the effect, as the graph's -5.9 % on one route suggested it might be.
- **The marker confound (above), read before the latencies:** in all four tasks the auto marker was the per-row net for
  every round (P 615829-701837 = 32 rows), the trim round 1 took 47-56 lines on that graph's cycle, moved 3-4 chains, and
  round 2 lowered P by 0.3-0.9 % (v18's trims: 0-1.9 %). So the trims ran on a different cycle than v18's, by at most about
  1 % of the arm's latency on this evidence; that does not reach the rule's -3 % either.
- **The knob is removed** (PROGRAM 12-03 18:30: a knob lives only while its A/B runs): bdc/emit.py is again exactly
  678b76ac41^'s (git diff empty), which was byte-identical with the knob unset. loadoplink.patch here keeps the change.
- **Does not show:** whether two loads in flight (the next storage step the graph allows, -11.5 % on one route) would pay;
  that needs a load cell that takes its next address during an access -- new machinery, not started.
