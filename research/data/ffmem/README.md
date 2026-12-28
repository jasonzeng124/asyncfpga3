# ffmem: link / mux fast fall on memory kernels too (owner 2026-12-22 02:05 UTC: validation findings are flow work)

**State (2026-12-22 02:29 UTC, research session cluster-research-33829571-2): PREDICTION and request committed before any
arm result.** Two local pilots (if_loop_3 s1, test_memory_10 s1, x2, the patched tree) were started at 02:24 UTC; their
results were not read before this commit.

## The change

Since flow v13 (BDC_AUTO, 2026-11-17) bdc gives a link's request line and a 2-input mux's output line a fast fall
(rtl/bd_link.v RFAST, rtl/bd_mux.v FASTFALL: rise through the line, fall one element after the node) on every function
WITHOUT a memory port, and refuses it with one (`bdc/emit.py` _auto_apply: `BDC_LINK_FASTFALL = not has_memory(func)`;
_op_load / _op_store / _op_mem_controller raise "a fast-falling request shortens the RAM clock's low phase").
So on a memory kernel every link and mux on a loop's cycle pays its line on both edges of the four-phase handshake.

The validation set found what that costs: if_loop_3's trip is 96 % one mux line (mux3, 441 elements, 120 ns) crossed on
both edges (research/data/validation/trace/if_loop_3/REPORT.md). On the 37 the timed graphs had priced it at 0 to -0.4 %
(journal 12-0x 18:26: fill, memsum, image_resize), because those kernels' cycles run through rising phases and the ports.

**Why it is right in principle** (owner 02:00: such a change can be adopted without a measured gain if it is correct and
the kernels it changes show no clear regression):
- It removes a cost the circuit should not pay: a handshake paying its line twice.
- The refusal's reason no longer holds. The RAM's clock is not a link's request: it is the station's claim
  `p_req = joined & ~done` (bdc/mem.py THE PORT CLAIM), which falls at `done` (the RAM answered) whatever the operands do,
  and rises again only after `hold` has released the operands, which waits for the port's ack to fall. A link's earlier
  request fall moves only `joined`'s fall, which no RAM edge waits for. The RAM's own lines already fast-fall
  (rtl/optin/bd_mem_ff.v, BDC_MEM_FASTFALL=2, in the flow since v10-v13); its header bounds the clock's low phase by
  DSETUP's rise and its high phase by DCO's rise, neither of which depends on the operand links' falls.
- Data hold is unchanged: a link's latch enable (its node c) moves exactly as before; RFAST changes only when req_out
  falls after c. The next rise is rule F's (cells/verify/tighten.py: every stage drained before the line's next rise),
  as on every scalar kernel since v13.

The patch (ffm.patch, 64 lines, bdc/emit.py only): `BDC_LINK_FASTFALL = True` for every function, and the three
refusals removed. Fixed, not a knob (owner 12-03): the knob BDC_LINK_FASTFALL stays only as the existing explicit
override.

## Which kernels change (emission, 2026-12-22 02:25 UTC; /tmp/bot/ffm/em1.sh, the flow's bdc environment, line 1 of
kernel.v (the source path) ignored)

Over every fixture (cloud/fixtures frontend / _u4 / _p8; validation frontend / _u4 / _p8 / _u8): **51 change, 68 are
byte-identical, 43 are refused by both trees** (LSQ and the other known refusals; none newly refused, none newly
emitted). The 51 are exactly the fixtures with a memory port:
- headline 37: binary_search, dot2, fill, fir, gather, if_convert, if_loop_1, if_loop_2, iir, image_resize, loop_path,
  memsum, mul_example, nested_loop, share_test_1, share_test_2, single_loop, sumi3_mem, vector_rescale, video_filter,
  while_loop_3 (x2 and p8): 21 of 37;
- other suite kernels: matrix, sobel, spmv, stencil_2d, test_bitint, test_bool_array, test_flatten_array,
  test_memory_1, test_memory_2, test_stdint;
- validation: countnegative, crc32buf, edn_fir (x2, u4, u8), if_loop_3, matrix (x2, u4, u8), ns_search, test_memory_10,
  test_memory_12 (x2, u4, u8), test_memory_18.

## The A/B (research/cluster/requests/ffm_ab2.sh, body ffm_ab.sh, tasks.txt)

Per the owner's 02:00 rule (time only what changes; a sample by kind when many change, chosen before the result):
- **Sample, chosen before any result:** every changed kernel has a memory port, so the kinds are memory kinds. From the
  37: streaming loops fill, memsum, gather; through memory iir, share_test_2 (the biggest win, so any loss there shows);
  p8 while_loop_3; nested / multi-block video_filter, image_resize, nested_loop; memory + branch if_loop_1, if_convert.
  From the validation set: if_loop_3, test_memory_10, test_memory_12, test_memory_18, edn_fir, countnegative.
  Left out: the long builds (share_test_1, sumi3_mem, ns_search, matrix) and the rest of the same kinds.
- **Arm:** flow v30's per-kernel step (suite_x4.sh: x2, then x4 / p8 where the kernel has them, the faster PASSING one
  ships) with ffm.patch applied inside the task's own checkout, seeds 1-4: 68 tasks.
- **Control:** v30's own records (research/data/headline38/ours_v30.tsv; research/data/validation/table/ours_val.tsv),
  plus one ctl task per kernel (seed 1, no patch) that checks today's checkout rebuilds the recorded route (sdf). Where it
  does not, that kernel's control is rebuilt on all seeds before it is judged.

**ffm_ab withdrawn, ffm_ab2 filed (2026-12-22 03:1x UTC).** The first body applied ffm.patch to the task's checkout without
committing it. The flow builds each route in a lane worktree checked out at HEAD (research/tools/fifteen/lane2.sh), so the
arm would have built v30's routes: the local pilot of test_memory_10 s1 in the patched tree shipped sdf 0fbdbc2d, v30's
own (val_build_s1/13), although its compile step said "link fast fall 1". The body now commits the patch in a private
worktree ($RUNS/wt_ffm, as research/tools/rebuild_prefix.sh does) and records built_from.txt (the lane's head, bdc's line,
the RFAST count of each route's netlist). Checked locally on task 53 (test_memory_12 s1): the lane's head is the local
ffm.patch commit and its kernel_bench.v has 5 RFAST / FASTFALL(1). The pilots' v30 results are not arm results, so the
PREDICTION below still precedes every arm result.

**The control's figure, pinned (2026-12-22 03:4x UTC, after one local arm route, before any farm arm result).** The
ratio's denominator is v30's BUILD result of the same (kernel, seed): `lat_call_sum_ns` in the result.txt of the farm task
that each shipped spec's header names (`farm results REQ/TASK`), i.e. the same figure, from the same flow step, that the
arm's result.txt reports. Not the edge rows' `lat_ship` (ours_v30.tsv / ours_val.tsv), which is the edge task's own
re-measure of the ship: on test_memory_12 s1 x2 the build says 378 and the edge row 360. Disclosed because it was
pinned after seeing one arm route: the local task 53 (test_memory_12 s1, arm ffm, lane at the local ffm.patch commit,
5 RFAST links) shipped x2 with PASS / EQUIVALENT / rule clean, sdf 06a46c3a, lat_call_sum_ns **378**: ratio 1.00 by the
build figure (v30 val_build_s1/14: 378, sdf 36c65f86), 1.05 by the edge row. Its u4 form was slower (552). The ctl tasks
check that the build figure reproduces.

## PREDICTION (2026-12-22 02:29 UTC, before any arm result; ratio = arm / control lat_call_sum_ns at ship, per kernel the
geomean over 4 seeds)

| kernels | ratio predicted (range) | why |
|---|---|---|
| the 11 from the 37 | 0.99 (0.97-1.02) each; no kernel above 1.03 | their cycles run through rises and the ports (the 12-0x pricing) |
| if_loop_3 | 0.55 (0.45-0.70) | mux3's 120 ns line crossed once instead of twice: ~128 ns a trip of 249 (vtrace's estimate) |
| test_memory_10 / 12 / 18 | 0.92 (0.80-1.01) | short calls on one port; some link falls may sit between serial accesses |
| edn_fir, countnegative | 0.99 (0.95-1.02) | as the 37's memory kernels |

Correctness, every task: status PASS, bits EQUIVALENT, rule clean wherever the control is.

**Decision rule (fixed now):** adopted as the next flow version if (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean
rule against its control, and (2) no sampled kernel's 4-seed geomean ratio is above 1.03 (a clear regression). A gain is
not required (owner 02:00). If adopted, the kernels it changes are re-timed at the GLS edge at the next headline refresh;
the validation table is not re-scored (owner 02:05): its rows are reported beside the v30 ones as "after the fix".

## RESULT (ffm_ab2 done, 2026-12-22 13:5x UTC; ab_result_ffm_ab2.txt = ab_judge.py's full output): NOT ADOPTED
- Decision test 1 holds: no (kernel, seed) lost PASS, EQUIVALENT or a clean rule; 85 / 85 tasks PASS.
- **Decision test 2 FAILS on edn_fir: geomean 1.049 over 4 seeds (1.079 / 1.002 / 1.053 / 1.062), every seed at or
  above 1.00.** Its ctl task (seed 1) REPRODUCES v30's record (sdf 65a3f6df), so the control is right. By the rule fixed
  before any arm result, ffm is not adopted.
- The others, per kernel (4 seeds unless said): if_loop_3 **0.547** (0.492-0.591; PREDICTION 0.55, its predicted mechanism),
  gather 0.972, if_loop_1 0.982, image_resize 0.988 (3 seeds), fill 0.994, test_memory_18 0.994, video_filter 0.998,
  test_memory_10 1.000, iir 1.006, memsum 1.006, if_convert 1.010, countnegative 1.013, share_test_2 1.013 (2 seeds),
  nested_loop 1.019, test_memory_12 1.024. PREDICTION for test_memory_10 / 12 / 18 was 0.92 (0.80-1.01): missed; they
  are at ~1.00. share_test_2 s1 / s2, while_loop_3 and image_resize s4 have no pinned control (the shipped spec names no
  farm task); their arm results are listed but not judged.
- What it means: ffm's one large gain is if_loop_3's (mux3's line crossed once), and divack (A/B divack_ab in flight;
  local pilot if_loop_3 s1 0.169 of v30) removes that cycle by another route. Elsewhere ffm moves nothing beyond the
  scatter, and on edn_fir it costs ~5 %. Why edn_fir is slower was not traced (seed scatter is 0.90-1.08 within a
  kernel; all four seeds above 1.00 is not scatter alone).
- Consequence: v31 (research/data/v31, prepared as v30 + M3 + ffm) is not filed as prepared. M3 alone changes
  test_memory_10 / 18 only (validation kernels; not re-scored, owner 02:05), so no headline re-timing follows from it.

## Why ffm "slowed" edn_fir (helper firffm, 2026-12-22, research/data/ffmem/firffm/REPORT.md): a flow flaw, not the fast fall
- **MEASURED:** the arm's circuits are level with v30's on the same form and structure (x2 0.996, u4 it0 P 0.991;
  lines and rule rows unchanged).
- ffm moved the search's predicted gain of a 2-deep load-result link past its 300 ps stop on s1 / s4. The deeper
  route is FASTER: rebuilt (sdf matches the farm's), inner trip 17.3 ns against v30's 19.6; bench latency per call at
  meas 0.884 (s1) and 0.784 (s4) of v30's shipped route.
- But its inner trips alternate, so eventgraph.py's auto marker takes an OUTER-loop net. P becomes one outer trip
  (886707 ps) against it0's one inner trip (26796).
- auto_size.sh (search: line ~1273; trim: ~809) compares the two as one number and drops the route ("P not lower").
- **The same flaw** refused countnegative x2 in if_ab on all 4 seeds (11.8-14.1x "higher"; the gain is a hypothesis
  from arithmetic, not simulated), atax x2 (memorder_cov s2) and v30's own edn_fir s2 build.
- Scan of 2215 search acceptances and 7196 trim rounds: every jump above 2.5x involves a BDC_LINK_DEPTHS structure.
  Trim-round level changes occur only in flows v10-v17.
- So ffm_ab2's edn_fir 1.049 is this decision, not the fast fall. ffm's NOT ADOPTED verdict stands as judged by its
  fixed rule. A re-test of ffm would follow a fix of the comparison.
- Fix (helper pmarker, launched after this): compare a new route's P on the BASE route's marker, or on bench latency
  per call.
