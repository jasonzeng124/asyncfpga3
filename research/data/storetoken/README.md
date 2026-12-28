# A store's completion off the loop's cycle: BDC_STORE_LOOPTOKEN (2026-11-29, opt-in)

**ON SILICON (BOARD-QUEUE item 51, 2026-11-29 18:47-18:52 UTC, claude/board results/2026-11-29-item51-store-token; the
August ring route at 0.9237 of August):** fill s1 under flow v14 without and with BDC_STORE_LOOPTOKEN=1, both PASS
5 / 5 (out0 and the array after every call = the C): 27.374 vs 21.553 ns per iteration, **ratio 1.270** (predicted
1.28 from the simulation at the measured band, range 1.20-1.36).
**THE FARM A/B (suite13t_s5a_v14st2, 2026-11-30, done): =2 + TOKLINK against flow v14 on the same seeds, 37 pairs
over 10 kernels -- median -15.4 %, geomean -13.2 %, 31 faster / 6 slower.** test_stdint -26.8, mul_example -19.5,
vector_rescale -19.4, fill -17.7, image_resize -14.8, if_convert -8.3, nested_loop -7.6 % (medians over 4 seeds);
single_loop / loop_path flat. 49 of 52 PASS rule-CLEAN; share_test_2 s2-s4 lost their final stack (P=NA) and are
rerun with more memory. Corner runs: 0 wrong answers. Into flow v15.
**And in place (BOARD-QUEUE item 52, 2026-11-29 21:22-21:26 UTC):** test_stdint s1 under flow v14 without and with
BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1, both PASS 4 / 4 (every array = the C): 4629 vs 3321 ns per call, **ratio
1.394** (predicted 1.34, range 1.25-1.43) -- loads passing earlier iterations' stores on one RAM, right on silicon.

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

**Which kernels it reaches** (2026-11-29 13:41, after the exit side was generalized: a merge with any number of inputs,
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

## BDC_STORE_LOOPTOKEN=2 (2026-11-29, opt-in; =1 and unset unchanged): in-place controllers and nests -- correct, but no RTL gain on in-place loops

**What it adds** (bdc/emit.py, the knob's comment): (a) in-place controllers (one load and one store, LS) whose every
accessor Dynamatic's dependence analysis marked `mem_interface<MC>` with no `handshake.deps`, all in the loop's block;
(b) a loop whose exit does not lead to ctrlEnd (the inner loop of a nest): its exit token waits for the completion token
(a join), so everything after the loop is still after its stores. Reach in the suite: the four of =1 plus image_resize,
mul_example, vector_rescale, share_test_2, test_stdint, test_memory_1 / 2 (in-place) and nested_loop,
test_flatten_array (nests): 13 of the 20 store kernels. Not reached: iir (a load outside the loop's block), video_filter
(three controllers' stores in one block), while_loop_3 / stencil_2d / sobel / spmv / simple_example_1 (shapes).

**Byte-identity** (2026-11-29, finished 14:10 UTC, HEAD worktree against the working tree, every fixture in build/frontend x {default,
BDC_AUTO=1, BDC_HOST_MEM=1}): unset 195 / 195 identical (138 fail the same way in both), =1 195 / 195 identical.

**RTL** (rtl_bench.sh, the flow's BDC_AUTO=1 emission, arrays read back after every call against oracle_mem.sh's C;
ext2/*.txt): every kernel PASS in both arms at 0 and 500 ps per arc. Host cycles for the whole bench, base / =2:

| kernel | 0 ps | 500 ps | shape |
|---|---|---|---|
| fill | 460 / 406 | 1902 / 1626 (-14.5 %) | store-only (=1's) |
| nested_loop | 7206 / 7066 | 32296 / 31620 (-2.1 %) | nest |
| test_flatten_array | 4640 / 4636 | 20852 / 20848 | nest |
| single_loop | 7406 / 7410 | 33480 / 33478 | store-only (=1's) |
| loop_path | 6926 / 6930 | 33266 / 33274 | store-only (=1's) |
| mul_example | 1716 / 1716 | 7728 / 7734 | in-place |
| vector_rescale | 17128 / 17128 | 76648 / 76648 | in-place |
| test_stdint | 1624 / 1624 | 6976 / 6984 | in-place |
| test_memory_1 | 154 / 156 | 310 / 360 | in-place |
| test_memory_2 | 184 / 192 | 395 / 452 | in-place |

**Why the in-place loops do not move -- and why the RAW negative control cannot fail.** kernels/rawdep (new, not a suite
kernel: `a[i] = a[i-1] * 3 + i`, a read-after-write through memory across iterations) gets an LSQ and a deps list from
Dynamatic's analysis; under research/tools/suite/dyn_forcemc.sh it gets an MC and keeps the deps list, and =2 refuses it
on that (checked: "accessors ['store1'] are not marked MC with no deps"). With the deps list stripped, =2 takes it --
and it still PASSES 7 / 7 at 0 and 500 ps (rawdep_slt2_nodeps_*.txt). The order is structural: in bdc's LS chain the
store's token is the load's completion, and the store station acknowledges its operands, that token included, only at
its own port-quiet (bdc/mem.py: `hold` rises on the store's own completion acknowledge). So the load's completion of
iteration k is acknowledged after the store of iteration k has landed, and the load station takes iteration k+1's
address only after that. The next iteration's load is behind this iteration's store with or without the per-block
join: the join ordered nothing the chain did not, and removing it frees nothing the loop's data path can use (its next
address waits on the same station). An in-place loop is serialized through its port by the chain itself: load, compute,
store, next load. Taking that apart (a latch between the load's completion and the store's operands, so the next load
can be issued while this store waits) is where Dynamatic's analysis would be needed, and it is not built.

## BDC_MEM_TOKLINK=1 (2026-11-29, opt-in): a latch on the in-place chain's token -- 1-2 % in RTL; the store's other operands still hold the loop

bdc/emit.py (knob comment there): a bd_link between the load's completion fork and the store's token input, for an LS
controller whose both accessors are MC-marked with no deps list (refused otherwise: checked on rawdep's force-mc fixture,
"no latch"). RTL, 500 ps per arc, base / latch / latch + =2 (ext2/*_tl_*, *_slt2tl_*), every run PASS with arrays right:
mul_example 7728 / 7668 / 7668, vector_rescale 76648 / 75400 / 75408, test_stdint 6976 / 6856 / 6856, share_test_2
18840 / 18714 / 18840, test_memory_1 310 / 310 / 358, test_memory_2 395 / 401 / 458 (host cycles). rawdep with its deps
list stripped still PASSES under latch + =2 (7 / 7 at 0 and 500 ps).

Why so little: a store station acknowledges ALL its operands at its own port-quiet, and its address (and often its
data) comes straight from a fork of a loop-carried value with no latch (rawdep: the fork of i feeds the store's address,
so the i ring cannot produce the next iteration's i until this store has landed; fill: the fork of j). So the loop's
value rings, not only its control and the token chain, wait for every store. The structural lever would be a latch on
every operand of a store station (address, data, token), so that the rings are released when the latches close and
the next iteration's load can meet this iteration's store at the arbiter -- the point where Dynamatic's analysis would
carry the read-after-write order, and where rawdep's stripped fixture should start to fail. Not built: in RTL a latch on
fill's store address (BDC_FORK_OUT_LINK=n15__1 with =1) changed nothing (406 / 1626 cycles either way: ext2/fill_fo_*),
so the RTL does not show that these holds bind; the routed graphs decide.

## The RAW negative control, decoupled as far as the knobs go (2026-11-29): still no reorder -- the loop's lockstep orders it

kernels/rawdep with its deps list stripped, RTL at 0 / 500 ps per arc, adding one decoupling at a time on top of =2 +
BDC_MEM_TOKLINK (ext2/rawdep_nodeps_{full,deep,free,free2}_*.txt): latches on the store's address and data operands
(BDC_FORK_OUT_LINK=n11__1,n32__0) -> 682 / 2724 cycles; + a 3-deep pipe on the load's data (BDC_LINK_DEPTHS=
ulink_n_dataResult=3) -> 700 / 2816; + a latch on the i fork's copy into the stored value's compute (n11__3) -> the same;
+ latches on the token ring's index and condition copies -> 674 / 2794 (base 732 / 2952: -8 / -5 %). **Every variant
PASSES 7 / 7 with the array right.** A RAM trace (ext2/rawdep_free_500_ramtrace.txt; a monitor on umem0's CLKARDCLK) shows
why: load a[0], store a[1], load a[1], store a[2], ... -- each load of iteration k+1 lands ~82 ns after the store of
iteration k, every iteration. The loop's muxes share one index fork, which presents the next iteration's index only when
its slowest consumer has returned to zero; that is the accumulator s's mux, whose update s + v needs this iteration's
stored value v. So the read-after-write here is ordered by the dataflow's own lockstep, not by the memory lowering, and
no configuration buildable with today's knobs reorders it. The check (arrays read back against the C) can fail -- the
BDC_MEM_NEG_STORE controls show it -- but this kernel cannot be made to exercise the hazard. A kernel whose stored value
feeds nothing else in the loop would be the next negative control; not pursued (the in-place lever it would guard
gives -1 .. -8 % in RTL).

## CORRECTION (2026-11-29, later the same day): the RTL "no gain on in-place loops" rested on a metric that cannot show it

The RTL tables above report rtl_bench.sh's host cycles for the whole bench. For a memory kernel those are mostly the
host's own work (filling every array through the PS host port before each call and reading it back after), so a
change in the kernel's loop barely moves them: with the flow's port fast fall (BDC_MEM_FASTFALL=2, rtl_bench.sh
RTL_OPTIN=1) the totals are **identical** to the runs without it (mul_example 7728 / 7668, test_stdint 6976 / 6856,
vector_rescale 76648 / 75408 for base / =2 + MEM_TOKLINK), although on a routed graph the fast fall alone takes
image_resize 13 % off. The routed timed graph is the measure; on it the levers are not small:

| image_resize s3 (flow v10's route, measured band, timed event graph) | P (ps) | |
|---|---|---|
| as routed | 76829 | the port 32.6 ns rising + 32.8 falling of the cycle (two accesses per iteration) |
| + port fast fall (v13 / v14 have it) | 66839 | -13.0 % |
| + the store's completion join off the loop (=2 on this nest; upper bound: its arcs removed) | 60352 | -9.7 % more |
| + the store no longer holding the load's token (BDC_MEM_TOKLINK; upper bound) | 49976 | -25.2 % against fast fall alone |
| + latches on the store's operands | 49976 | no more: the port's own load-then-store sequence binds |

These are upper bounds (deleted arcs; the real constructions add a latch and a join of their own). The routed A/B
that decides runs locally: mul_example s1 under flow v14 + BDC_STORE_LOOPTOKEN=2 + BDC_MEM_TOKLINK=1 against the farm's
flow v14 result for the same seed (P 55289 ps). The RAW negative control above is unaffected (it is an ordering
check, not a speed measure).

## Routed A/B in flow v14 (2026-11-29): fill s1 -22.7 %

**Caveat (2026-11-30 audit):** the two arms ran at the same time in one repo tree, and the search phase reads
research/data/eventgraph/graphs/su_fill_1_I back. Each arm's search may have read the other's graph, so the margin is a
preview. Both routes are real: the token route ran on silicon at the predicted 1.270x (item 51), and the control
reproduced the farm's route exactly. The farm A/B (suite13t_s5a_v14st2, one tree per task) gives fill -22.7 / +10.8 /
-14.8 % over three seeds.

flow v14 (suite13t_s5a_v14_1a's body and environment, run locally by research/tools/suite/local_part.sh), seed 1,
with and without BDC_STORE_LOOPTOKEN=1: both PASS 4 / 4 (m36 draws, every array right, no runt), rule-CLEAN,
EQUIVALENT, ffmux-clean; both shipped from the search phase with the same seven fork-output latches. P at our flow
column 28772 -> 22239 ps (-22.7 %); at the measured band 28264 -> 21899 (-22.5 %); at SLOW_MAX 55454 -> 43558
(-21.5 %); latency summed over the 5 calls 2580 -> 2178 ns; LUTs 1993 -> 2065. The bound on fill's v10 graph was -29.9 %.
Correctness at the token level: formal A70 / A71 (claude/formal). At scale: farm suite13t_s5a_v14st2.

**In-place, mul_example s1 (2026-11-29): -18.3 %.** Same harness, BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 on flow
v14's suite13t_s5a_v14_1b, seed 1, against the farm's flow v14 route of the same seed (results/suite13t_s5a_v14_1b):
both PASS 4 / 4 (every array right against the C), rule-CLEAN, EQUIVALENT, ffmux-clean. P 55289 -> 45156 ps (-18.3 %;
the arm shipped from the search phase, BDC_FORK_OUT_LINK=n17__0,n20,n6__0), at the measured band 54384 -> 44771
(-17.7 %), at SLOW_MAX 107818 -> 89553 (-16.9 %); latency per call (median) 5574 -> 4566 ns (-18.1 %); LUTs 337 -> 376.
Prediction written before the route (journal 15:13): -10 .. -25 %. ONE seed each: a preview, not a claim; the farm A/B
(suite13t_s5a_v14st2: 13 kernels x 4 seeds) decides. share_test_2 s1 / test_stdint s1 (=2 + TOKLINK) still running.

**In-place, test_stdint s1 (2026-11-29): -26.6 %.** Same harness and knobs (=2 + MEM_TOKLINK) against flow v14's
suite13t_s5a_v14_1b seed 1: both PASS 4 / 4 (arrays against the C), rule-CLEAN, EQUIVALENT, ffmux-clean. P 47616 ->
34947 ps (the arm shipped from the search phase, BDC_FORK_OUT_LINK=n22__0,n25,n7__0), measured band 46321 -> 34210
(-26.1 %), SLOW_MAX 92569 -> 68289 (-26.2 %); latency per call (median) 4704 -> 3504 ns (-25.5 %); LUTs 409 -> 463.
The prediction written before the route (journal 16:43): 5-20 % below -- MISSED on the good side (the port bound
less than the arm's latch could take off). One seed: a preview; the farm A/B decides.

**In-place, share_test_2 s1 (2026-11-29): -19.3 %.** Same harness (=2 + MEM_TOKLINK) against flow v14_1b's seed 1:
both PASS 4 / 4 (arrays against the C), rule-CLEAN, EQUIVALENT. P 92755 -> 74813 ps; measured band -> 74348; latency
per call (median) -> 7590 ns. One seed: a preview. With mul_example (-18.3 %) and test_stdint (-26.6 %; 1.394x on
silicon, item 52) the in-place pair has gained on 3 of 3 kernels run.

## The next lever on in-place loops: the store token still paces the loop (2026-11-29, graph surgery, upper bounds)

test_stdint s1 with =2 + MEM_TOKLINK (P 34210 ps at the measured band; 1.394x per call on silicon, item 52). Its
critical cycle: the load's port access (7.6 ns) -> the add (7.0) -> the store's port access on the SAME port (0.5 ns
arbiter flip + 7.3 ns) -> the store token's join / steer / back edge -> the next load's token (uload0_uztok) -> the
loop index fork -> the load. What-ifs on that graph (arcs removed: each an upper bound):

| change (what-if) | P | vs as built |
|---|---|---|
| the store latches its operands at issue + its own RAM port (port B; bd_mem leaves it off) | 33417 | -2.3 % |
| the store token's ring no longer gates the loop (its 10 arcs into the loop's merge index, compare fork and the load's token cut) | 28617 | **-16.3 %** |
| both | **21675** | **-36.6 %** |
| link stages on the two loop channels the ring reads (the compare fork's n26__2, the merge index n_index), alone | 34210 | 0 % |

On fill s1 (=1, store-only) the ring cut alone gives -7.3 %, then the loop's own recurrence binds. So: the store token
removed the per-block join from the loop, but its ring still runs in step with the loop -- the ring reads the loop's
condition and index through 4-phase forks, and the in-place load takes its token from the ring's back edge -- and the
store's access shares the load's port. Taking both away is worth up to a third of an in-place loop's period. Not
built: the ring would need its own buffered view of the loop's condition / index (a FIFO, so the loop runs ahead of
its stores) and the in-place load a token that does not wait for the previous store's completion (formal A71's
reordering, as proved); the second port is a new cell (cells/rtl/optin) and new lines the sizing rules must learn.

**BDC_STORE_LOOPTOKEN_FIFO=3 (2026-11-29, opt-in; bdc/emit.py): 3 link stages where the ring reads the loop's index
and condition and on each store's completion. test_stdint s1 preview (flow v14 + =2 + TOKLINK + FIFO=3, local_part.sh,
2026-11-30):** PASS 4 / 4 (m36 draws, arrays right, no runt), rule-CLEAN, EQUIVALENT, ffmux-clean.
- Shipped su_test_stdint_1_8 (search BDC_FORK_OUT_LINK=n22__0,n25,n7__0).
- Against the in-place arm, the same seed and harness:
  - flow column 34947 -> 33018 ps (-5.5 %);
  - measured band 34210 -> 32508 (-5.0 %);
  - SLOW_MAX 68289 -> 64928 (-4.9 %);
  - median latency per call 3504 -> 3360 ns (-4.1 %).
- Prediction (journal 23:18): 3-16 % below, so this is inside it, at the low end. About a third of the -16.3 % bound
  for taking the ring off the loop.
- Why not more: on the shipped route the binding cycle runs from the store's completion back into the next load's
  token. The store acknowledges its address operand (the fork-out link n7__0) only at its own port-quiet, so the load
  is still at most one iteration ahead of its store. The FIFO adds room, not tokens. One seed: a preview.

**image_resize s1, FIFO preview (2026-11-30):** P 40497 ps against flow v14's 54301 (-25.4 %; prediction 15-40 %
below), PASS 4 / 4 with arrays right, rule-CLEAN, EQUIVALENT; measured band 39617.

**What is left on that route (2026-11-30, graph bounds on su_test_stdint_1_8 at the flow column, 33018 ps):**

| change | P | |
|---|---|---|
| the store acknowledges its operands at issue (arcs from its completion into its operand acks cut) | 29147 | -11.7 % |
| + a second port | 20773 | -37.1 % |
| buildable: the operand fork-out link, the TOKLINK latch and the load's data link each one stage deeper (whatif depth) | 30595 | -7.3 % |
| + a second port | **22716** | **-31.2 %** |
| a second port alone | 33018 | 0 % |

So the second port pays only once the load can run more than one iteration ahead of its store. That needs a TOKLINK
deeper than one, and formal's word on distance-D reordering (research/FOR-FORMAL.md 2026-11-30).

**image_resize s1, flow v14 (item 53b's route, silicon PASS; P 58719 ps at the measured band; 2026-11-30, same
method, cumulative arc cuts, upper bounds):** the cycle runs the address add -> the load's port access (12.7 ns) -> the
subtract -> the store's access on the same port -> the store's completion join -> the branch -> the return to zero
back through the store's and the load's token to the next index.

| cut (cumulative) | P | vs as built |
|---|---|---|
| the store's completion join off the loop (what =2 removes; 2 arcs) | 52514 | -10.6 % |
| + the load's token no longer waits for the store (what MEM_TOKLINK removes; 2 arcs) | 43219 | -26.4 % |
| + a second port: the store's access no longer arbitrates with the load's (the 4 arbiter arcs between them) | **35174** | **-40.1 %** |
| a second port alone, or with the join cut only | 58719 / 52514 | 0 % |

With all three cut, the loop's own recurrence binds (index mux -> compare -> branch -> shift -> add -> load -> subtract
-> store). After the join and token cuts the binding cycle is the port's own sequence: the load's access, the
subtract, the store's access, and the store's return to zero before the next load's grant. Inside it, one net of the
port costs about 2.0-2.1 ns on each of its 10 sinks at the measured band (`m_req`, the port's request to its line
elements), and it is crossed three times per iteration. The k_ack wires are 1.4-1.6 ns. That is a placement matter,
flagged to claude/npnr.

So on in-place loops the second port is worth as much as the store token again, but only after the token: about -19 %
relative here and -24 % on test_stdint. It is a large factor on the in-place class (image_resize, mul_example,
share_test_2, test_stdint, ...). It is not built yet; see the journal for the plan and what blocks it.

## BDC_STORE_LOOPTOKEN_MC=1 (2026-12-07, opt-in; unset byte-identical): several controllers' stores in one block

**What:** =2 used to refuse every controller in a block that also held another controller's store ("block B also holds
another controller's store"). That is video_filter: three arrays, each read and written in the loop's one block (two
stores each after v22's unroll). With the knob, each controller is judged on its own shape and every eligible one gets
its own completion token. The per-block join keeps only the stores of the controllers that are not eligible. Why that
is the same construction: a token orders only its own controller's stores before that controller's ctrlEnd or its loop's
exit, and =2 already requires all of that controller's accesses in this block. Different controllers are different
arrays, so nothing has to order one controller's stores against another's. (bdc/emit.py, the knob's comment.) Of the
suite's kernels it reaches video_filter only (census over the 68 fixtures that emit).

**Checks** (files in mc/):
- Byte-identity, knob unset: HEAD's bdc against this one on every build/frontend fixture x {plain --no-top --host-mem,
  flow env (bdc/auto.py + flow v22's BDC_ knobs)}: 136 identical, 86 refused by both, 0 differ (ident.txt).
- emit_lines.txt: with the knob all three controllers take the token; without it, all three keep the per-block join.
- RTL, rtl_bench.sh with flow v22's knobs (RTL_OPTIN=1 for bd_mem2p), arrays after every call against oracle_mem.sh's C:
  flow PASS 1/1, 3456 cycles at 0 ps and 16774 at 500 ps per arc; knob PASS 1/1, 2338 and 11168 (-32 / -33 %). A crude
  predictor only.
- **The order at the call's end** (research/tools/suite/memtb.py --store-late, new): every store station's completion
  (z rising) is counted, and one that rises while no run is in progress -- after the run's last result was taken -- is a
  store that landed after its call returned, which fails the run. Stores slowed (--ram-slow 40: every RAM's setup and
  DCO >= 40 arcs, about 5 ns), 1 call x 2 runs on the flow-env Verilog:
  - knob: PASS, arrays right, 5400 completions, 0 late; 16.9 us per run (memtb_mc.txt);
  - flow (the per-block join): PASS, 5400, 0 late; 26.1 us per run (memtb_base.txt);
  - **negative control** BDC_STORE_NOJOIN=1 (no completion join at all): 5 stations complete 12.7 ns after run 1 returned
    (STORE-LATE), the host's read-back then meets a kernel load still live on port A (the port's one-hot check), and the
    bench waits there until the watchdog's TIMEOUT (memtb_nojoin.txt). The check can fail, and fails on the design built
    to fail it.
  memtb's RAM-boundary line read "bd_mem=0" in these: its monitor knew bd_mem, not bd_mem2p. Fixed the same day
  (memtb.py: port A of every bd_mem2p is watched, its port B's ack_b joins the host's quiet test) and rerun
  (memtb2_*.txt): knob PASS, 12 RAMs watched, ack at least 4960 ps after every edge against a 2454 ps clock-to-out, 0
  read-data changes under the acknowledge, 0 late stores; its control --keep-dco (the emitted 12-arc DCO, 1488 ps)
  FAILS: 10599 changes under the acknowledge, arrays wrong; NOJOIN fails as before.

**Not shown here:** a route, call latency in the flow, the corners. The A/B is suite13t_s5a_v23mc (flow v23, video_filter
s1-4, both arms; prediction -15 % call latency, -8 .. -25 % per seed).

### The routed A/B, suite13t_s5a_v23mc (flow v23, video_filter seeds 1-4, both arms): -43.5 % geomean, adopted as flow v24
Every task PASS 4/4 m50 draws, rule-clean, bits EQUIVALENT, ffmux-clean, nextpnr a18 8eb763d9512916cd; each pair used the
same placer seed (both arms' auto/seed_0.txt). Call latency, lat_call_med_ns, one call:

| seed | flow v23 (sdf) | + BDC_STORE_LOOPTOKEN_MC=1 (sdf) | change |
|---|---|---|---|
| 1 | 24570 (4d7116af) | 14268 (a61b0305) | -41.9 % |
| 2 | 24792 (fb7fcc9b) | 13962 (871394de) | -43.7 % |
| 3 | 25320 (aff828cf) | 14094 (95a17bcd) | -44.3 % |
| 4 | 25320 (fa92f47c) | 14190 (2e5cd71c) | -44.0 % |

Geomean -43.5 %; no seed slower. The timed call cycle P: 805346 / 811920 / 836676 / 826953 ps -> 465768 / 457102 / 458311
/ 457246 (-42 .. -45 %). Seed 1 of both arms was also run locally before filing; both local runs were byte-identical to
the farm's (same sdf, same latency).
- **The prediction (-15 %, -8 .. -25 % per seed) missed on the fast side, by a factor of about 3.** It was made from the
  RTL bench's -32 % and an assumed share of the loop that the per-block join held. A reading that fits, not checked
  against the timed graph: the join of the three controllers' stores held most of each trip.
- **Not shown:** the GLS edge (ouredge38_v24), the corners (sc_v24s1), silicon (a board item once all four specs are
  filled).
