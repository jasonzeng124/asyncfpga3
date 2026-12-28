# Single-loop collatz: the whole loop body in ONE stage (PROGRAM, Owner 2026-12-03 21:40 UTC)

(helper of the research session, 2026-12-04; worktree /tmp/bot/wt_slc, scratch /tmp/bot/runs/slc)

## PREDICTION (written 2026-12-04 01:14 UTC, before any build)

**Per iteration (measured-band GLS, vec_slope.py on col18): 12.5 ns, range 11-14 ns** -- 0.87-0.92 of shipped v16
(13.8-14.4), about 1.3 x Dynamatic's static 9.45 ns and 1.6 x its GLS edge (~7.6 ns). **Not near Dynamatic's cycle.**
**Per call (col18, lat_call_sum_ns): about 0.9 x shipped's** (the per-call fixed part -- entry, the exit, the
bench's synchronizers -- barely changes; the loop part scales with the per-iteration time).

Why. With one token in a ring of simple four-phase (Muller) stages, the period is bounded below by the LOCAL
four-phase cycle of the stage that holds the logic, whatever the ring's length. Call L_C the link before the logic
(the loop-back input of the merge) and L_A the link after it (behind the steer). Each iteration needs
c_C up -> c_A up -> c_C down -> c_A down -> c_C up:
- c_C up -> c_A up: the arbiter's R0, the one matched delay (rise), the steer's AND, L_A's C-element. The chain must
  cover the data: header mux (~0.8 ns), n + 2n + 1 (~3.0), the select (~1.4) = ~5.2 ns at the band; sized by the rule
  at 0.20 / 0.31 with its guards, ~6 ns at the measured band;
- c_A up -> c_C down: L_A's ack (DACK line, rises fast), the steer's ack OR, the arbiter's A2 C-element, L_C's C-element;
- c_C down -> c_A down: R0 falls, the chain's fast fall (one gated LUT), the steer's AND, L_A's C-element;
- c_A down -> c_C up: L_A's ack fall (through its DACK line), the steer OR, A2, L_C's C-element.
That is the chain plus ~14 LUT + wire hops of handshake at ~0.45 ns each (~6.5 ns). The two empty stages are off this
cycle (they move while the handshake completes). So fusing removes the forward latency of ~10 separate stages but
exposes the return-to-zero and both acknowledges of the one stage that is left; the gain should be small (~10 %).
If the measurement lands below ~10 ns, this hop count is wrong and the owner's hypotheses 3 / 4 gain weight; if it
lands near shipped, the overhead is the four-phase handshake per token on this fabric (a floor of the protocol and
the cells, hypothesis 1), not the number of stages.

## RESULT, FLOW-TRIMMED (the comparison with shipped v16; added 2026-12-04 02:52 UTC)

**After the flow's own trim step, the one-stage loop runs 13.78 ns per iteration (mean of 4 seeds, 12.78-14.51)
against shipped v16's 14.02 (13.82-14.37, also trimmed): 0.98 x. Per call 23169 ns against 23616: 0.98 x. 1.46 x
Dynamatic's static 9.45 ns, 1.81 x its GLS edge ~7.6 ns.** The trim moved little: on every seed the chain is held by
rule E at the steer's select, not by the sizer's pricing.

How (research/tools/single_loop/flowtrim.sh S, launched by flowtrim/run_ft.sh): the sized route of seed S is placed as
iteration 0 of an auto_size.sh run directory (hw/, sizes_0.vh, seed_0.txt, xray.sdf from xray_delay.py, the sizer's
race_lines.txt), and auto_size.sh's own functions (rule, nneg, mkbit, ck_tools, ck_put, stk_key, l2run, cycd,
rck_key, rule_memo, neg_keys, trim_record, trim_route, race_check, final) are extracted from it verbatim and sourced,
under flow v18's export line (AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_RACE_KAPPA=0.13 AUTO_RACE_KEEP=1
TRIM_STAGEFIX=1 ...) and nextpnr a18. Then `rule 0` (0.20 / 0.31 merged; every seed: 0 negative rows after
race_check, "no latch-fed steer race found") and `final 0`: the flow's trim step as auto_size.sh runs it (full-stack
event graph, cycle decomposition, trim_route on the lines of the critical cycle, rule in trim mode CA_TRIM=1 after
every step, a second round on the new cycle). LUT INIT only: same placement, routing and SDF. No length chosen by hand.
Then the measured-band GLS of the trimmed bitstream (gls.sh, as above).

Every row: PASS 17/17, VERDICT EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings / errors (flowtrim/sN_gls_result.txt).

| seed | what the flow's trim changed | P untrimmed -> trimmed (ps) | ns / iteration | per call (ns) | shipped v16 | ratio iter / call | / Dyn 9.45 | / Dyn edge 7.6 |
|---|---|---|---|---|---|---|---|---|
| 1 | ULOOP 23 -> 17, ulink_b ack line 3 -> 1 | 13898 -> 13454 | 13.369 | 22476 | 14.371 / 24192 | 0.930 / 0.929 | 1.41 | 1.76 |
| 2 | ulink_c ack line 2 -> 1 (ULOOP stays 23) | 14783 -> 14617 | 14.449 | 24264 | 14.056 / 23652 | 1.028 / 1.026 | 1.53 | 1.90 |
| 3 | nothing (ULOOP stays 24) | 14633 | 14.513 | 24360 | 13.848 / 23316 | 1.048 / 1.045 | 1.54 | 1.91 |
| 4 | nothing (ULOOP stays 24) | 12885 | 12.776 | 21576 | 13.816 / 23304 | 0.925 / 0.926 | 1.35 | 1.68 |
| mean | | | **13.777** (12.78-14.51) | **23169** | 14.023 / 23616 | **0.982 / 0.981** | **1.46** | **1.81** |

- **Why so little moved.** The chain on every seed is "bound by E bridge_i.udut.ucond_br0" (the steer's LUT5, its
  select input: the stored n != 1 against ulink_a's request), in trim mode, with less than one element of slack left
  at the band that holds it: s1 at 17: 45 / 362 ps (0.20 / 0.31); s2 at 23: 326 / 262; s3 at 24: 344 / 269; s4 at 24:
  201 / 179 (flowtrim/sN_uloop_bound.txt). So the earlier reading below ("the sizer's pricing kept 8 elements the rule
  does not need") holds on seed 1 only, and only for 6 of them: the size-mode re-check of my hand rungs called 15-16
  clean on s1, but the flow's trim-mode rule stops at 17, and the flow's number is the one reported.
- **Seeds 3 and 4 are a reproducibility check:** nothing trimmed, fasm and bitstream identical (md5) to the untrimmed
  routes, and the GLS gives the untrimmed numbers to the ps (14.513 / 24360, 12.776 / 21576).
- **The trim made one line slower (s1).** It cut ulink_b's ack line 3 -> 1 by re-entering at g[2]; g[2]'s direct input
  from ulink_b's C-element is routed with a 1.76 ns wire on this route, so that line on the critical cycle went from
  789 ps (g[1] -> g[2]) to 1826 ps. The six chain elements saved 1.04 ns (6472 -> 5432 ps) and this cut gave about
  as much back; P fell 444 ps (13898 -> 13454), GLS 13.808 -> 13.369. The trim step judges P per round, not per cut.
  Not acted on here (that would be a hand-picked length); worth a look in the flow (link_lines_on_cycle.txt).
- **The links' own delay lines on the cycle** (2.53 ns on s1 untrimmed) are all bd_link's acknowledge line `uack`
  (cells/rtl/bd_link.v: `bd_delay #(.N(DACK), .FASTRISE(1)) uack (.a(c), .z(ack_in))`), the ack a link returns to its
  sender (ulink_a -> the arbiter, ulink_b -> the steer's ack OR, ulink_c -> ulink_b), which rises in one hop and holds
  the fall. Its length is a parameter sized by the rule (rule H, BD_SZ_BRIDGE_I_UDUT_ULINK_X_UACK; s1: a 1, b 3, c 1),
  floor 1 element (a LUT, never removed), and the trim may cut it to 1 by LUT INIT. The links' request pads (rdly) are
  on no seed's critical cycle (research/tools/single_loop/cycarcs.py, flowtrim/link_lines_on_cycle.txt).
- So the conclusion below stands, with the trimmed number: one stage with the flow's sizing and trim is 0.98 x ten
  stages on collatz, and 1.8 x Dynamatic's GLS edge.

## RESULT, UNTRIMMED (first comparison: our untrimmed routes against shipped's trimmed ones; GLS only; nextpnr a18 sha256 8eb763d9512916cd, toolchain.sh 10/10 ok, `$SHARED/research_tc/npnr_a18`)

**Sized by the flow's rule (untrimmed comparison; the flow-trimmed one is above), the one-stage loop runs 13.93 ns per
iteration (mean of 4 seeds, 12.78-14.63) against shipped v16's 14.02 (13.82-14.37): 0.99 x untrimmed. Per call 0.99 x. 1.47 x Dynamatic's static 9.45 ns, 1.83 x its GLS edge
~7.6 ns. Not near Dynamatic's cycle.** Fusing removes the ten stages' forward latencies but the time does not go away:
the one matched delay (6.1-7.4 ns, 23-24 elements) sits in series on the critical cycle with the ring's handshake
(~7.4 ns: wire between instances, the links' own lines, C-element and LUT arcs). The data path it covers (header mux,
n + 2n + 1, select) is not on the critical cycle at all. Two things below that number:
- **the chain is longer than the rule's own constraints need.** The in-place sizer kept 23-24 elements because the
  rule priced every ps of the chain against a steer-select row (rule E, +362 ps, launch ulink_a; its measured
  dependency on the chain is 1865 ps when the chain is removed whole) and so never proposed a cut. Re-timed on seed 1's
  route with the chain trimmed by LUT INIT (same placement, routing, SDF), the same rule at the same corners is CLEAN
  at 15 and 16 elements (rule A +999 / +531 ps at 0.20 / 0.31) and short at 13 (rule A -9 / -477 ps). At 15 elements
  seed 1 runs **11.52 ns per iteration (0.80 x shipped s1, 1.22 x Dynamatic static, 1.52 x its GLS edge)**.
- **even with no chain the loop costs ~9 ns per iteration.** Seed 1 with the chain trimmed to 1 element: 9.37 ns;
  the 1-element negative-control build (another route): 8.70 ns. That is the ring's handshake alone, with the logic
  hidden under it: about Dynamatic's whole static period and 1.15-1.23 x its GLS edge.
So on collatz the owner's hypotheses 3 / 4 (stage decomposition) are not where the gap is. What is left is (a) the
matched delay paid in series with a full four-phase handshake, and how the rule sizes it, and (b) a handshake floor of
~9 ns per iteration for a three-stage ring on this fabric (hypothesis 1, with the cells we have).

### The design (collatz_single.v, md5 b1e197df; hand-written, cells/rtl/ unchanged)
- `uloop` (a bdc_fused_* region: `bd_arbiter` merge of the entry and the loop-back, bdc_amerge2's held select
  `won = g2 | in1_ack`, then plain combinational logic: header mux, n & 1, n >> 1, (n << 1) + n + 1, the select,
  n != 1, steps + (n != 1)) behind ONE matched delay, `uor` + `udly` (`bd_delay_gated`: rises through N elements, falls
  in one). Its request and {n != 1, steps', n'} go to `ulink_a` (W 65).
- `ucond_br0` (`bd_steer`) after ulink_a, its select the stored n != 1: continue to `ulink_b` -> `ulink_c` -> uloop's
  loop-back input; exit to out0 (steps). Three storage stages in the ring's one simple cycle, all logic in the segment
  ulink_c -> uloop -> ulink_a, the other two segments empty but for the steer's one LUT.
- Outside the ring: start forked to p_end (as bdc's collatz) and joined with n into `ulink_e` (entry); out0 is the
  steer's exit branch.
- Names are bdc's, so gen_bench.py, the rule and the GLS read it as an emitted kernel: DELAY_ULOOP ->
  BD_SZ_BRIDGE_I_UDUT_ULOOP etc. cells/hw/build_bench.sh takes it via a BD_KERNEL_V hook (opt-in; unset, unchanged),
  kept as a patch, build_bench_kernel_v.patch, that research/tools/single_loop/build.sh applies in its own lane
  worktree; cells/hw/build_bench.sh itself is not modified (cells/ is frozen while flow v18's parts are submitted).
- **v1 (not measured) and why it changed.** v1 had the steer straight behind uloop, its select combinational from the
  header mux. The rule (skew.py rule E) then times that select through bdc_amerge2's held select: in1_ack is the
  arbiter's A2 C-element, which rises only after the steer's downstream acknowledged, i.e. through the chain and back.
  It called the select 4.2-4.8 ns late, "unfixable", and the sizer padded the chain toward 224+ elements. It is a
  false path (A2 rises only while g2 is already high, so it never moves won), but the rule cannot see that. With the
  select stored in a link, as bdc builds every steer, the walk stops at the latch's d input and the rows are clean.
- RTL check before building (cells/sim/bd_prims_sim.v arcs, tb_rtl.v): 8 calls right against the C (27 -> 111 etc.).

### How it was built and sized (research/tools/single_loop/build.sh)
cells/hw/build_bench.sh as lane2.sh / auto_size.sh build() run it: BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0
BD_SIZES=start.vh, NEXTPNR_SEED 1-4, --freq 83 (build_bench.sh), flow v18's export line, and nextpnr's in-place
sizing (NEXTPNR_SIZER=research/tools/inplace/size_step.sh: corner_audit.py CA_SIZERULE=1 at 0.20 and 0.31,
merge_rules.py, the race steps; v18's two task patches applied in the worktree, not committed). Start: the chain 24,
link ack lines 2, request lines 2 on ulink_a / ulink_b, 0 elsewhere (start.vh). Every seed ended **clean**
(routes/sN_sizer_rounds.txt). Sizes the routes have (routes/sN_sizes.vh): ULOOP 23 / 23 / 24 / 24; ulink_a request
3 / 3 / 2 / 2; every other line 1-3. Not trimmed (shipped v16 is; trimming could only shorten ours). The flow's trim
step on these four routes is in RESULT, FLOW-TRIMMED above.

### Per seed (measured-band GLS: margin_gate.sh `meas`, col18.hex, 17 calls, expected values from the C, GATE_ANNOTATE=1)
Every row: PASS 17/17, VERDICT EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings / errors (gls_results.txt).
ns per iteration = vec_slope.py on run.log; per call = lat_call_sum_ns (latmin x 12 ns summed over the 17 calls).

| seed | sdf | chain | ns / iteration | per call (ns) | shipped v16 (same seed no.) | ratio iter / call | / Dyn 9.45 | / Dyn edge 7.6 |
|---|---|---|---|---|---|---|---|---|
| 1 | e35f7f92 | 23 | 13.808 | 23208 | 14.371 / 24192 | 0.961 / 0.959 | 1.46 | 1.82 |
| 2 | bb71bb06 | 23 | 14.632 | 24540 | 14.056 / 23652 | 1.041 / 1.038 | 1.55 | 1.93 |
| 3 | 245e390b | 24 | 14.513 | 24360 | 13.848 / 23316 | 1.048 / 1.045 | 1.54 | 1.91 |
| 4 | c5a9e153 | 24 | 12.776 | 21576 | 13.816 / 23304 | 0.925 / 0.926 | 1.35 | 1.68 |
| mean (untrimmed) | | | **13.932** (12.78-14.63) | **23421** | 14.023 / 23616 | **0.994 / 0.992** | **1.47** | **1.83** |

(shipped: research/data/ouredge/ladder.md "ship" rows; its per call from those runs' run.logs, same formula.)

### Seed 1's route with the chain trimmed by LUT INIT (trim_lines.py --partial; same placement, routing and SDF)
Diagnostic rungs below the sizer's 23, NOT shippable sizes. "Rule" = size_step.sh's rule re-run on the trimmed route.

| chain | rule (0.20 / 0.31) | ns / iteration | per call | / shipped s1 | / Dyn 9.45 | / Dyn edge 7.6 |
|---|---|---|---|---|---|---|
| 23 (sized) | clean | 13.808 | 23208 | 0.961 | 1.46 | 1.82 |
| 16 | clean (A +1342 / +874) | 11.880 | 20016 | 0.827 | 1.26 | 1.56 |
| 15 | clean (A +999 / +531) | **11.517** | 19464 | **0.801** | **1.22** | **1.52** |
| 13 | short: A -9 / -477 | 10.476 | 17760 | 0.729 | 1.11 | 1.38 |
| 1 | short: A -2957 / -3425, E -1225 / -1565 | 9.372 | 15972 | 0.652 | 0.99 | 1.23 |

The chain costs ~0.29 ns per element on the cycle from 23 down to 15 and ~0.09 below 13: there it stops being the
cycle's bound. At the prjxray max column the sized seed 1 runs 26.67 ns per iteration (PASS).

### Negative controls
- **Wrong expected value** (seed 1's route, call 1's expected 0x6f -> 0x70): **FAIL 16/17**. The judge fails a wrong
  answer.
- **The chain built 1 element long** (ctl_chain1.vh, no sizer; seed 1 missed the 83 MHz bench clock, so seed 101):
  **PASS 17/17** at the measured band (8.698 ns per iteration), at the prjxray max (16.487) and min (6.367) columns.
  It could fail and did not: the defect is hidden by the circuit, not by the harness (the same judge fails shipped
  collatz's all-lines-at-1 rung, 0-2 / 17, research/data/ouredge). In this ring a latch closes only one full handshake
  after its request, and the steer's select (n != 1) is a short path, so the data needs no matched delay in this GLS
  (no scatter). The rule disagrees by 3.0-3.4 ns (rule A) and 1.2-1.6 ns (rule E) on the 1-element rung; the rule
  stays the gate (CLAUDE.md), so this is a measurement of where the time goes, not a size.

### Where the time goes (timed event graph, research/tools/eventgraph: fullstack_dump.sh at the itercost band --
chains 0.21, CARRY4 / FF 1, rest 0.288 -- one call of vec_collatz.hex, eventgraph.py, cycdecomp.py; eventgraph/)
- **seed 1, sized** (P 13.898 ns; the GLS at the band: 13.808): one critical cycle of 38 arcs, one token, through all
  five instances: uloop's chain **6.47 ns (23 elements)**; the links' own lines 2.53 ns (ulink_a 0.95, ulink_b 0.79,
  ulink_c 0.79; all three are bd_link's ack line `uack`, DACK, sized by rule H, see RESULT, FLOW-TRIMMED); wire between instances **3.84 ns**; LUT and C-element arcs 1.06 ns (uloop's arbiter, uor, the steer,
  the links' C-elements). The datapath (mux, adder, select, compare) is on no critical arc.
- **the 1-element control** (P 8.950; GLS 8.698): 19 arcs: the links' lines 4.04 ns (start sizes, 3 elements each on
  the cycle), wire 4.23 ns, arcs 0.68 ns; uloop only its wire and arcs (1.0 ns).
- Against the prediction: the chain was right (6.5 vs ~6 ns), the handshake 7.4 ns against ~6.5, and the empty stages
  are NOT off the critical cycle: the cycle runs through all three links and the steer (ulink_a/b/c: 4.8 ns). The
  sized result, 13.93 mean, is at the top of the predicted 11-14 range.

### What it says for the next item
- A stage-assignment pass alone (fusing operations into fewer stages) does not close collatz's gap: one stage with
  the flow's sizing is as slow as ten.
- The levers are (1) the matched delay: the in-place sizer's pricing kept 8 elements (2.3 ns per iteration on s1)
  that its own rule does not need when re-measured (the flow's trim, above: 6 of them on s1, none on s2-s4); worth checking on other kernels whether "bound by E" lines are
  held by the pricing rather than by a re-timed row; and its placement in series with the handshake (the logic here
  finishes inside the handshake; a rule that times data against the latch's close, not the request, would see that);
  (2) the handshake floor, ~9 ns for a three-stage ring here, mostly wire (3.8-4.2 ns) and the links' own lines.

Scratch (not in git): /tmp/bot/runs/slc (hw/, gls/, sizer/, eg/, rulechk/, v1/; the flow trim: ft/auto/sl_collatz_S,
ft/hw, gls/sS_trim). s2's first GLS run was lost to an
in-place edit of gls.sh while it ran (its run had completed, 17 batches, no hang); it was re-run whole.
