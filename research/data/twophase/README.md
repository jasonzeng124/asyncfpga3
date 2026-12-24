# Two-phase bundled data on the single-loop testbed (PROGRAM, owner 2026-12-04 16:15 UTC: a TEST, not a rewrite)

Built 2026-12-05 00:20-02:00 UTC by the research helper: the RESULT section is below the PREDICTION, which is unchanged.

This file holds the prediction the owner asked for ("Write yours down before the build"), written
2026-12-04 at 21:38 UTC by the research session. The build is the next helper-slot item after the
GLS harness split (owner 19:00), which this session finished locally and filed as gsplitval_61.

## What the four-phase testbed's 13.78 ns per iteration is made of (research/data/single_loop/README.md)
- The one matched delay: 6.1-7.4 ns, 23-24 elements, covering the header mux, the step and the exit test.
- In series with it, about 7.4 ns of handshake per trip around the ring: wire between instances about 3.8 ns, the
  links' acknowledge lines about 2.5 ns, plus C-element and LUT arcs.
- The event graph with every falling arc set to 0 (its two-phase bound) gives 1.40-1.46x, about 9.5-10 ns.

## PREDICTION
- **ns per iteration, measured-band GLS, col18 + item 64's col_wide, flow-trimmed as the four-phase result:**
  **11.0 (10.0-12.3)**, so 1.25x (1.12-1.38x) faster than 13.78. That is short of the bound's 9.5-10, by three costs
  the graph edit does not model:
  - (a) **The matched delay signals on both edges.** It is sized on the slower edge, with the guard on both. LUT-chain
    rise and fall differ by about 5-10 % here, so the chain comes out 5-10 % longer than four-phase's (+0.3-0.7 ns).
  - (b) **The XNOR enable.** Each stage's latch enable is a LUT (XNOR of the outgoing request and incoming acknowledge)
    plus its route, about 0.5-0.8 ns, on the critical cycle at each of the ring's storage stages. The four-phase
    C-element path loses some of that, so net +0.8-1.5 ns.
  - (c) **Phase tracking.** The entry merge (an XOR of requests, with a phase bit per output) and the exit steer (a
    toggle per output) add one LUT level each to the control path on the cycle: +0.4-1.0 ns.
- **Per call:** about the same ratio on the loop part. The call boundary stays four-phase behind converters (off the
  loop's cycle), so the fixed part per call does not shrink: about 1.2x per call.
- **The two hard parts:**
  - **Enable glitches.** At the measured band I expect no runt under 150 ps on any latch enable. At the fast corner I
    expect at least one enable to show a pulse under 1 ns, where the outgoing request and the incoming acknowledge
    move within about one LUT delay of each other. Any runt on an enable counts as a failure (the owner's rule). This is
    the outcome I am least sure of.
  - **Steer and merge in two-phase:** about 1.5-2x the plan's effort, more than the latch controllers.
- **Area:** ring control +15-30 % LUTs (an XNOR per stage, phase bits and XOR / toggle logic at the merge and steer).
  The datapath is unchanged.
- **The negative control, designed so the latch cannot hide it:** each transition is a request in two-phase, so a delay
  short on ONE edge corrupts every other token. Keep the rising path and cut the falling one (or the reverse) below the
  logic. It must FAIL in the measured-band GLS. A chain cut on both edges alone is not enough, since the four-phase
  short-chain control passed because the latch hid it.
- **If it pays and the unrolled form pays** (the sizer fix put x4 at 6.26 ns per iteration), one build of the x4 ring in
  two-phase says whether they stack. I expect they stack only partly, about 0.85x on top of x4: the handshake is a smaller
  share of a longer trip.

## RESULT (helper run, 2026-12-05 00:20-02:00 UTC; nextpnr npnr_a18, sha256 8eb763d9512916cd, toolchain.sh 10/10 ok)

**Two-phase runs the single loop at 11.47 ns per iteration at the measured band (mean of 4 placer seeds,
10.97-12.05, col18), 1.20x faster than four-phase's 13.78, inside the prediction (11.0, 10.0-12.3). Per call:
19512 ns against 23169 (1.19x). col_wide (item 64's 16 calls): 11.48 (10.94-12.09), 25056 ns per call (the
four-phase testbed was never run on col_wide, so that ratio is not formed). Every positive run: PASS, VERDICT EQUIVALENT,
ANNOTATE_DONE, 0 SDF warnings / errors. No runt on any enable at meas, min or max. But it is not guard-clean: the
designed open pulse on S2's enable falls short of its latches' EN->Q + feedback by 40 / 188 ps at the slow corner on
seeds 3 / 4 once skew.py's guards are applied (check P below).** The 1.20x also includes two confounds that favour
two-phase (no arbiter at the merge) or four-phase (a larger guard on the chain); both are listed under Departures.

What was built (research/data/twophase/collatz_2p.v, cells/bd_tp.v): collatz_single's datapath unchanged in one
segment behind one matched delay. The ring has three Mousetrap stages (cells/rtl/bd_mlink.v, unchanged: S0 = ulink_a
after the logic, S1 = ulink_b, S2 = ulink_c). Each latch enable is the XNOR of the stage's done and its acknowledge
(slow reopen: NOPEN 6 / 3 / 2). The new cells:
- the merge: an XOR in front of S2, per-input phase acks, a sticky data select;
- the steer: two state LUTs and an ack XOR;
- the converters at the four-phase call boundary: 4->2 as a master-slave toggle in one LUT6_2, and 2->4.

The matched delay is a symmetric side-input LUT2 line (BD_SYMTRIM). It was built at 36 elements and cut on each route
by LUT INIT to the hand-sized length, with the same placement, routing and SDF. Bench, vectors, oracle and gate are
the four-phase testbed's.

### Speed (measured-band GLS, margin_gate meas; per call = lat_call_sum_ns; fixed = vec_slope intercept)
| seed | L (sta.py) | col18 ns/iter | col18 per call | fixed/call | col_wide ns/iter | col_wide per call | min | max |
|---|---|---|---|---|---|---|---|---|
| 1 | 25 | 10.971 | 18684 | 57.3 | 10.942 | 24000 | 7.887 | 21.315 |
| 2 | 29 | 12.048 | 20460 | 59.6 | 12.094 | 26244 | 8.716 | 23.316 |
| 3 | 26 | 11.116 | 18924 | 57.7 | 11.127 | 24336 | 7.953 | 21.751 |
| 4 | 27 | 11.731 | 19980 | 61.7 | 11.767 | 25644 | 8.427 | 22.914 |
| mean | | **11.467** | **19512** | 59.1 (4-ph 53.8-55.9, untrimmed routes) | **11.483** | 25056 | 8.246 | 22.324 |

(min and max are col18 at GLS_CORNER=min with GATE_TBATCH=60000 and at GLS_CORNER=max, all PASS 17/17.) The fixed cost
per call goes up by about 4.5 ns (the two converters). Against the prediction: per iteration is inside the range. The
call boundary did not shrink, as predicted.

### Sizing and the both-edge check (research/tools/twophase/sta.py; results/sta/)
- **Why by hand.** The flow's sizer cannot see two-phase arcs (it has no rule for the XNOR enable, the request latch,
  the two-phase steer or merge), so the chain was sized by hand. The tool is sta.py, run on the route's prjxray SDF at
  s020 / s031 / meas / min / max.
- **The guards.** skew.py's GUARD_LO 0.772 on the path that must be late and GUARD_HI 1.155 on the path that must be
  early, on both edges.
- **The checks:**
  - A: bundling at S0, with 4 launches (S2 opens on a waiting token, S2 transparent, the first loop-back, the entry);
  - L: S0's latch loop;
  - S: the steer's select;
  - H0 / H1 / H2: Mousetrap hold;
  - Hs: the steer settles;
  - W2: does a token wait at S2.
- **L_size.** The shortest L clean at s020 AND s031: 25 / 29 / 26 / 27. The binding checks were A-O, L-T, L-SEL and
  A-SEL.
- **Both edges.** The prjxray SDF has rise == fall on every arc of every route (sta.py counts the arcs that differ: 0),
  so the two edges are identical by the model. The guardband is the only allowance for a silicon edge asymmetry.
- **The trim.** On every trimmed route, the request path through the pruned graph equals chainpath(L) on the raw
  arcs: v4s1 L25 8370 = 8370 ps at s031 and 8646 = 8646 at meas.
- **Hold with guards, all 4 routes, all 5 corners:** H0 +310..+2086, H1 +621..+4279, H2 +225..+2852, Hs +1337..+4453 ps.
- **Diagnostic only, never a result: the flow's guard forms on the same hand STA.** These are rule A max(0.03 x data,
  50 ps) and rule E 0.90 / 1.10, the forms the four-phase 13.78 was trimmed with. They give L_flow 17 / 21 / 17 / 17,
  which run 8.30 ns per iteration (7.89-8.76; 14301 ns per call; col_wide 8.29). All 8 of those runs PASS at meas.
  So about 3.2 ns of the 11.47 is the choice of guard, not two-phase. Four-phase was never sized with skew.py's
  guards, so the like-for-like ratio lies between 1.20x and 1.66x and is not measured.

### Hard part 1: runts on every latch enable (bench_gate GATE_RUNTS=1, thresholds 150 / 500 ps / loop)
The monitor watches 24 kernel nets, among them every ring enable (ulink_a/b/c `.en`, the uz outputs) and ulink_e's
controller.

| corner | runts under 150 / 500 / loop threshold, every net, 4 seeds | narrowest pulse on any enable (all are S2's) |
|---|---|---|
| meas | 0 / 0 / 0 (col18 and col_wide) | 1154-1981 ps |
| min | 0 / 0 / 0 | 859-1536 ps |
| max | 0 / 0 / 0 | 2142-3471 ps |

A second pass (GATE_RUNTS_T=150,500,6000: every pulse under 6 ns itemised per net; results/runts/) shows what those
pulses are:
- **S2 opens once per iteration (3228 high pulses, one per trip).** S2's slow reopen (NOPEN 2, which H0 needs) lets
  the next token reach S2 while it is still closed: W2 predicted a wait on 3 of 4 routes. S2 then opens and shuts
  again one request latch later. This designed pulse is the narrowest on any enable.
- **S0 and S1** show only their closed phases and full open phases: narrowest 1927-2631 ps at min, 2665-3625 at
  meas, at least 5135 at max. No token waits at either.
- **No two signals moved together.** Every pulse is the sequence: acknowledge, then the waiting request through uq,
  then done.

**Check P (research/tools/twophase/pulse.py; results/pulse_v4.txt).** This is static, from the route's SDF:
- the open pulse W = en -> uq EN + uq EN->Q + done -> uz + uz;
- the bit's need = EN->Q + the bit's own feedback wire, taken at the worst bit of the stage;
- P = 0.772 W - 1.155 need.

W reproduces the GLS widths (s3: 859 / 1154 / 2142 static = GLS at min / meas / max). Results:
- **S2, the stage that pulses every iteration:**
  - s1: +310 / +373 / +574 ps (min / meas / max);
  - s2: +596 / +683 / +979;
  - s3: +86 / +56 / **-40**;
  - s4: +74 / +13 / **-188** (W 2713 against need 1977 at max).
  - Without guards, every S2 margin is +360 ps or more.
- **S0 and S1** would be negative on every seed at some corner (down to -468 ps, s3 S1 at max). They never pulse
  this way in this one-token ring, since no token waits at them. Their GLS pulses are all at least 1927 ps.
- **So:** no runt, but by the house rule (margins quoted with the guardband) S2's open pulse is not clean on 2 of 4
  seeds at the slow corner.
- **Not done: a fix.** Widen the pulse by slowing S2's close (done -> uz), buying back H2 with S1's NOPEN. This needs
  a variant of bd_mlink_ctl beside cells/rtl. Alternatively, remove the wait at S2.

### Hard part 2: the steer and the merge in two-phase
- **The cells.**
  - steer: 3 LUTs, and the cell held from the first build;
  - merge: 5 LUTs, with one revision. v1's select also cleared on a pending entry, which gave the entry a false long
    path into the data select; v2 clears it only on the exit's phase.
  - converters: 3 + 2 LUTs. The 4->2 toggle must sit in one fractured LUT6_2, otherwise its two state bits race.
- **Departure: the merge has NO arbiter.** It is an XOR of requests and relies on the bench's one-call-at-a-time
  protocol (gen_bench S_WAIT_RES / S_ACK / S_RTZ). CLAUDE.md says to emit bd_arbiter unconditionally. A flow cell
  needs a two-phase mutex. The four-phase cycle carries bd_arbiter (6 LUTs, part of its ~1.06 ns of LUT and
  C-element arcs), so the 1.20x is flattered by up to that much.
- **Effort.** Hard part 1 took about 4x the planned routes: v1-v4, 16 routes plus 4 at seeds 1-4.
  - v1 (NOPEN 1/1/1) failed hold with guards: H1 -1295, H0 -256 ps.
  - v2 (NOPEN 6/2/2): H0 / H2 were negative from enable spread, down to -1757.
  - v3 (RLOC v3: latch bank in one column; NOPEN 6/2/1): H2 -50, H0 -87.
  - v4 (NOPEN 6/3/2) is clean. Hard part 1 also needed the hand STA. Hard part 2 took about 1.2x the plan.
  - This is the reverse of the prediction's ordering.

### Negative controls
- **RTL (rtl.sh: logic as a 2500 ps transport delay).** The positive arm passes col18 17/17 and col_wide 16/16. With
  CUTFALL=1 (the chain's fall in one element) it FAILS col18 2/17 and col_wide 3/16. With the logic at 4000 ps,
  longer than the chain, it TIMEOUTs.
- **GLS (v4s1_L25cut).** This is the seed-1 route at L=25 with the chain's 34 pass elements changed by INIT
  1010 -> 1000: the rise goes through all 25 elements, the fall through one. **It fails, but most of the cut is
  hidden.**
  - **Call 0** (27, 111 steps) returns the right answer at the same 77 bench cycles as the L17 rung. The falling-edge
    tokens wait at S0 for its slow reopen (NOPEN 6). By then their data, which settles much sooner than the static
    worst path for these small values, is in.
  - **At call 0's exit** the early request beats the slow `n != 1` select at the steer. Both steer outputs fire
    (pulses of 40-345 ps on x_req and ab_req), and the merge, S1's and S2's enables (93-440 ps) follow. That is 38
    pulses under 500 ps in call 0; every positive run has 0. The answer still leaves by x_req, and a half token stays
    in the ring.
  - **Call 1** (n = 1, 0 steps) passes.
  - **At call 2's entry (t = 9.65 us)** the whole ring runs away: S0, S1 and S2's enables and requests, the chain's
    output and the merge all toggle with pulses down to 11 ps, about 640 pulses per net in 0.85 us
    (results/cut_probe_10500.txt: vvp run to +TEND=10.5 us). The call never completes.
  - **The simulator crawls through the oscillation, so no run reached its own verdict line in this session:**
    - the col18 run at TBATCH 60 us was stopped by hand after 78 min. The gate then scored it FAIL 2/17, which is an
      artefact of the kill: only the 2 batches that completed were scored.
    - the col18 run at TBATCH 20 us (gls/v4s1_L25cut.tb.col18.meas) was still running.
    - so was a run on col18's first 3 calls at TBATCH 6 us (gls/v4s1_L25cut.first3.meas).
    - when the two live runs finish, their verdict lines will be in result.txt in those directories.

### Area (research/tools/twophase/area.py; results/area.txt)
These are routed SLICE_LUTX cells / LUT6 sites in the kernel. The comparison is four-phase seed 1 at its shipped
sizes, rebuilt at seed 1 without the sizer (build4p.sh), against two-phase v4s1.

| role | four-phase | two-phase | change |
|---|---|---|---|
| ring control | 22 / 19 | 25 / 25 | +14 % / +32 % |
| call boundary | 37 / 21 | 44 / 27 | +7 cells (converters) |
| logic | 180 / 149 | 179 / 148 | unchanged |
| storage | 193 / 97 | 193 / 97 | unchanged |
| total without the matched delay | 432 / 286 | 441 / 297 | +2.1 % / +3.8 % |

- **Ring control.** In four-phase this is the 3 C-elements, the ack lines, the rdly pads, the arbiter (6) and the
  steer. In two-phase it is the 3 XNORs, 3 uz, 3 request latches, 8 slow-reopen elements, the merge (5) and the
  steer (3). Without the 8 slow-reopen elements, ring control would be 14 cells.
- **The matched delay** was built at 23 in four-phase (the flow trimmed it to 17) and at 36 in two-phase (cut to
  25-29). It is not counted in the totals above.

### Departures and confounds
1. No arbiter at the merge (see hard part 2).
2. The chain is hand-sized with skew.py's guards, where four-phase used the flow's guard forms.
3. RLOC v3 here, where the four-phase testbed used the default v2.
4. rise == fall in the model, so the both-edge check is identical by construction.
5. The four-phase col_wide was never run.
6. The p4s1 area reference is a fresh route at the shipped sizes, not the shipped route itself. The cell count is the
   same by construction.

### Files and how to reproduce (TC=$SHARED/research_tc/npnr_a18; RUNS=/tmp/bot/runs/twophase)
Cells and kernel: research/data/twophase/{collatz_2p.v, cells/bd_tp.v, start_2p*.vh}. Tools are in
research/tools/twophase/:
- build.sh, build4p.sh
- route.sh, lut_edit.py
- sta.py, sta_all.sh, pulse.py
- gls.sh, campaign.sh
- rtl.sh, area.py, lut_inits.py

Results: research/data/twophase/results/ (gls_results.txt, runts/, sta/, pulse_v4.txt, area.txt, builds.txt,
rtl_summary.txt, toolchain.txt).
```
cells/verify/toolchain.sh                                    # TC as above: 10/10 ok, 8eb763d9512916cd
for s in 1 2 3 4; do BD_RLOC=v3 research/tools/twophase/build.sh v4s$s $s research/data/twophase/start_2p_v4.vh; done
research/tools/twophase/sta_all.sh v4s1 v4s2 v4s3 v4s4      # L_size 25 / 29 / 26 / 27 (and L_flow)
research/tools/twophase/route.sh v4s1 v4s1_L25 25           # likewise v4s2_L29, v4s3_L26, v4s4_L27
research/tools/twophase/route.sh v4s1 v4s1_L25cut 25 fall   # the negative control
research/tools/twophase/campaign.sh JOBS 8                  # lines "NAME col18|wide meas|min|max"
GATE_RUNTS_T=150,500,6000 research/tools/twophase/campaign.sh JOBS_RT 7   # per-net pulse widths
python3 research/tools/twophase/pulse.py $RUNS/hw/v4s1 $RUNS/sta/v4s1  # check P
research/tools/twophase/build4p.sh p4s1 1 research/data/single_loop/routes/s1_sizes.vh; python3 research/tools/twophase/area.py ...
research/tools/twophase/rtl.sh OUT [CUTFALL] [LOGIC_PS]
```

## RESULT 2 (fix round)

**PREDICTION 2** (written 2026-12-05 between 02:30 and 02:43 UTC by date -u brackets, before any build of this round):
- **(b) Both confounds out** (arbitrated merge; S2's open pulse guard-clean): **12.0 ns/iter (11.2-12.8)**,
  measured band, col18, mean of 4 seeds. The arbiter adds about 2 LUT hops to the S1 -> S2 trip (+0.8-1.2 ns). On v4
  the token already waited 0.2-0.8 ns at S2 on 3 of 4 seeds, which absorbs part of that. The slower close on S2 is off
  the cycle.
- **x4 in the fixed two-phase ring:** **6.4 ns/iter (5.5-7.5)** with skew.py's guards, about level with x4
  four-phase's 6.26 (flow guard forms). At x4 the chain is a larger share of the trip, so the 1.5x guard eats most of
  the handshake saving and the two barely stack under unequal guards. Under the flow's guard forms (diagnostic only)
  I expect about 4.9.

**RESULT 2 in short** (n = 4 placer seeds each, col18 at the measured band, nextpnr npnr_a18 8eb763d9512916cd):
- **(b) Both confounds out.** bd_arbiter now sits at the merge, and S2's open pulse is guard-clean through a close
  delay. Two-phase runs the single loop at **12.008 ns/iter (11.32-12.73)**, 1.15x faster than four-phase's 13.78,
  inside PREDICTION 2. Every check is clean with skew.py's guards at all 5 corners on all 4 seeds: A, L, S, H0-H2,
  Hs, C2, W0 / W1, and P at S2. S0 / S1 make no open pulse: one token, and W0 / W1 >= +847 ps. All 16 GLS runs PASS
  with 0 runts. The negative control FAILs 0/3.
- **(d) x4 in the two-phase ring: 6.892 ns/iter (6.42-7.09)**, inside PREDICTION 2's range. That is 0.91x of x4
  four-phase's 6.264, and 1.16x against the pre-fix 8.006. All checks clean, all 20 GLS runs PASS, and the negative
  control FAILs 1/3 with a hang.
  - **Stacking.** The two stack per trip (about 5 ns of handshake saved per trip at both x1 and x4), not per
    iteration. Under the same (flow) guard forms the two-phase gain falls from 1.50x at x1 to 1.26x at x4. Under the
    result's unequal guards it is gone: 0.91x.
- **(a)** Round 1's negative control has its own verdict: FAIL 2/3, hang=1, and its positive twin PASSes 3/3.
- **(c)** Four-phase under skew.py's guards did not converge in two sizing rounds, so the like-for-like ratio exists
  only in the flow-forms column: 1.50x at x1, diagnostic.

(Results below were written as they came in, 2026-12-05 between 03:57 and 04:50 UTC by date -u brackets; nextpnr
npnr_a18, sha256 8eb763d9512916cd, toolchain.sh 10/10 ok before the first build of this round and again at the end
(results/toolchain2.txt); build2.sh checks the binary's sha256 before every build. Routes:
research/data/twophase/results/builds2.txt.)

### (a) The round-1 GLS negative control gets its own verdict line
- PIDs 20459 (v4s1_L25cut, col18, TBATCH 20 us) and 22619 (first 3 calls, TBATCH 6 us) were still inside the
  call-2 oscillation, where vvp crawls; they were stopped by PID. The result.txt lines in those two directories
  (FAIL 2/17 and FAIL 2/3, both "cycles 184") are artefacts of the kill, like round 1's 60 us run, and are not used.
- **The verdict, reached by the gate's own logic:** the same route on col18's first 3 calls at GATE_TBATCH=4000
  (gls/v4s1_L25cut.first3tb4.meas): **FAIL 2/3, BENCHSUMMARY batches=3 hang=1** (call 2, n = 97, HANG with
  odata 0x1e4), 34374 pulses under 150 ps on 14 of 24 nets, narrowest 11 ps. Expected values from kernel_oracle.sh.
- **Positive twin** at the same vector and TBATCH (v4s1_L25, uncut): **PASS 3/3**, 0 runts. So TBATCH 4000 does not
  fail a good route by itself (results/neg_controls2.txt).

### (b) Both confounds out: v6, x1, seeds 1-4 (start_2p_v6.vh, BD_RLOC=v3 as round 1)
**What changed** (research/data/twophase/cells/bd_tp2.v; ring_2p5.v + uloop_x1.v; build2.sh):
- **bd_tp_amerge, the merge with an arbiter.** bd_arbiter (cells/rtl/bd_arb.v) is instantiated unchanged. The four-phase
  entry (ulink_e) is its client 1 as it is. The two-phase loop-back is client 2 as p1 = in1_req ^ a1, with
  a1 := A2 ? in1_req : a1. The grant R0 drives a master-slave toggle (one LUT6_2) that makes S2's two-phase request, and
  A0 = R0 & (toggle made) & (S2 has it). 7 LUTs plus the arbiter's.
- **bd_tp_mlinkc at S2.** bd_mlink with a close delay: ux / uz read S2's done through NCLOSE symmetric elements, so
  the pulse S2 makes when a token reaches it closed is NCLOSE elements wider. New check C2: the acknowledge cannot come
  back before the delayed done has reached ux / uz.
- **Sizes:** NOPEN 6 / 7 / 3, NCLOSE 3, chain built at 36 and cut on each route to L_size 25 / 28 / 30 / 26. v5
  (NOPEN 6 / 4 / 2, NCLOSE 2) failed S2's P by 21 / 34 ps on seed 4 and H0 by 6 ps, so it was not run.

**Speed** (measured-band GLS as round 1; per call = lat_call_sum_ns; fixed = vec_slope intercept):
| seed | L | col18 ns/iter | col18 per call | fixed/call | col_wide ns/iter | col_wide per call | min | max |
|---|---|---|---|---|---|---|---|---|
| 1 | 25 | 11.322 | 19248 | 57.1 | 11.328 | 24708 | 8.089 | 22.127 |
| 2 | 28 | 12.100 | 20532 | 58.9 | 12.123 | 26412 | 8.672 | 23.627 |
| 3 | 30 | 12.734 | 21564 | 59.5 | 12.699 | 27744 | 9.071 | 25.055 |
| 4 | 26 | 11.876 | 20196 | 60.5 | 11.897 | 25956 | 8.530 | 23.143 |
| mean | | **12.008** | **20385** | 59.0 | **12.012** | 26205 | 8.591 | 23.488 |

- All 16 runs PASS (col18 17/17, col_wide 16/16, min, max), VERDICT EQUIVALENT, ANNOTATE_DONE=1, 0 SDF
  warnings / errors (results/gls_results2.txt).
- Against PREDICTION 2 (12.0, 11.2-12.8): mean and range inside.
- Against four-phase's 13.78: **1.15x** per iteration, 1.14x per call (23169 / 20385). Against round 1's v4 (11.47,
  no arbiter, S2 not guard-clean): +0.54 ns per iteration. L is about the same (25-30 against 25-29), so this is
  mostly the arbiter's hops on the S1 -> S2 trip.

**Static checks on the cut routes** (sta2.py / pulse2.py on each route's prjxray SDF; worst of s020, s031, meas, min,
max; ps, with skew.py's guards GUARD_LO 0.772 / GUARD_HI 1.155; results/sta2/):
| check | s1 | s2 | s3 | s4 |
|---|---|---|---|---|
| A, bundling at S0, both edges | +10 | +65 | +142 | +250 |
| L, S0's latch loop | +447 | +497 | +421 | +113 |
| S, the steer's select | +1861 | +1963 | +2082 | +2045 |
| H0 / H1 / H2, Mousetrap hold | +366 / +694 / +1505 | +187 / +940 / +1078 | +751 / +935 / +982 | +712 / +721 / +492 |
| Hs, the steer settles | +1405 | +1403 | +1289 | +1151 |
| C2, S2's close delay is safe | +4001 | +3952 | +4143 | +3455 |
| W0 / W1, no token waits at S0 / S1 | +2911 / +1220 | +2701 / +1276 | +3562 / +847 | +2883 / +1803 |
| **P at S2, the open pulse** | **+422** | **+781** | **+784** | **+807** |
| P at S0 / S1 (not a pulse they make, see below) | -152 / -26 | +439 / +64 | -202 / +146 | -393 / +211 |

- **S2 is guard-clean at all 5 corners on all 4 seeds**, and H0 / H1 / H2 / Hs stay clean. W2g is negative (-838 to
  -1010 at max): a token still waits at S2, and S2's P covers that pulse.
- **S0 / S1: no token can wait there.** There is one token in the ring: the call boundary is four-phase (a call
  enters only after the previous one has left by the exit's handshake), the merge is arbitrated, and the steer either
  sends the token round again or out. So a token reaches S0 (S1) only after a full trip from S1 (S2) round the ring.
  W0 / W1 compare that trip at 0.772 with S0's (S1's) reopen at 1.155: at least +847 ps on every route at every
  corner. S0 and S1 are therefore always open when a token arrives and never make the pulse that P bounds. The GLS
  agrees: no pulse under 1407 ps on any monitored net.
- **Runts on every enable:** 0 / 0 / 0 under 150 / 500 / loop threshold on all 29 monitored nets (every ring enable,
  request latch, the merge's and steer's state, ulink_e) in all 16 runs. Narrowest pulse: meas 1965-2535, min
  1407-1814, max 3828-4951 ps.
- **Both edges:** rise == fall on every arc of every route (0 arcs differ), as in round 1.
- **Negative control** (v6s1_L25cut: the chain's 34 pass elements 1010 -> 1000, so the rise goes through 25
  elements and the fall through one; col18's first 3 calls, GATE_TBATCH 5000): **FAIL 0/3, MISMATCH in batches 0,
  1, 2**, 20 pulses under 500 ps on S2's uz (narrowest 196 ps). No oscillation this time. Positive twin v6s1_L25:
  PASS 3/3 (results/neg_controls2.txt).

### (c) The like-for-like ratio: four-phase under skew.py's guards was not cheap, so it is not measured
- **What was tried (about 1 h).** flowtrim4p.sh, which is single_loop/flowtrim.sh with AUTO_GUARD_E=0.772,1.155 and
  rule A at `--a-frac 0.496 --a-min 0` (this reproduces skew.py's 1.155 / 0.772 on rule A), on the four-phase
  single-loop testbed, seeds 1-4, two rounds:
  - round 1 (shipped sizes, chain 40): negative H / I rows on every seed; the rule asked for chains of 29-36 and ack
    lines of up to 15 elements (results/p4skew_round1.txt);
  - round 2 (round 1's proposals, each padded line +1): still negative on every seed (results/p4skew_round2.txt):
    s1 I -342 / -673 (ulink_c's close); s2 H -395 / -641 (ulink_b), -65 (ulink_c); s3 H -1136 / -1346 (ulink_b),
    -690 / -852 (ulink_a); s4 I -1431 / -1836, H -698 / -786 (ulink_c), H -464 / -621 (ulink_b).
  - Each round moves the failure to another ack line, which grows by several elements; no seed was clean after two
    rounds. The flow's timed-graph period on those not-clean routes (16.3-20.9 ns per trip) is not a result.
- **So two-phase is given in both guard columns** (x1, v6, col18 at the measured band, 4 seeds, every run PASS
  17/17 / 16/16, EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings, 0 runts):

| guards on the chain | L | col18 ns/iter | per call | col_wide | four-phase (same column) | ratio |
|---|---|---|---|---|---|---|
| skew.py 0.772 / 1.155 (**the result**) | 25 / 28 / 30 / 26 | **12.008** (11.32-12.73) | 20385 | 12.012 | not measured (above) | - |
| flow forms: A max(0.03 x data, 50 ps), E 0.90 / 1.10 (diagnostic) | 17 / 19 / 18 / 15 | 9.168 (8.81-9.74) | 15735 | 9.162 | 13.78 (the flow) | 1.50x (1.47x per call) |

- The diagnostic row is the same hand STA (sta2.py) with the flow's guard forms, not the flow: the flow's other rules
  are not applied to two-phase. Round 1's no-arbiter rungs in this column were 8.30; the arbiter costs about 0.9 ns
  here and 0.5 ns in the skew.py column.

### (d) Stack test: x4 in the fixed two-phase ring (x8, seeds 1-4, start_2p_x4_v8.vh)
- **What was built.** uloop_x4.v holds collatz_x4.v's predicated x4 expressions (checked identical to
  research/data/unroll_collatz/collatz_x4.v) behind the same header mux. Ring, arbitrated merge, steer and S2's close
  delay are as in v6.
- **Sizes.** NOPEN 9 / 14 / 4, NCLOSE 2; chain built at 96 and cut to L_size 78 / 71 / 76 / 79. The steps that
  failed: x6 (v6's sizes) H2 -850 / -357; x7 (NOPEN 6 / 14 / 3, NCLOSE 2) H1 -279 on seed 1.
- **Placement departure.** x6, x7 and x8 were launched without BD_RLOC=v3 (build.log: BD_RLOC=v2), so they use the
  default RLOC v2, as the four-phase x4 testbed does. The x1 rows above use v3, as round 1 did.

**Speed** (measured-band GLS; the L_flow rung is the flow's guard forms on the same placement, diagnostic):
| seed | L | col18 ns/iter | col18 per call | fixed/call | col_wide ns/iter | col_wide per call | min | max | L_flow rung |
|---|---|---|---|---|---|---|---|---|---|
| 1 | 78 | 6.971 | 12612 | 80.6 | 6.978 | 15912 | 4.968 | 13.620 | 54: 5.031 |
| 2 | 71 | 6.420 | 11676 | 77.6 | 6.447 | 14712 | 4.607 | 12.507 | 47: 4.690 |
| 3 | 76 | 7.086 | 12876 | 85.4 | 7.155 | 16236 | 5.072 | 13.898 | 50: 4.968 |
| 4 | 79 | 7.091 | 12816 | 81.2 | 7.117 | 16176 | 5.043 | 13.954 | 54: 5.119 |
| mean | | **6.892** | **12495** | 81.2 | **6.924** | 15759 | 4.923 | 13.495 | 4.952 (9198 per call) |

- All 20 runs PASS (col18 17/17, col_wide 16/16, min, max and the 4 rungs), VERDICT EQUIVALENT, ANNOTATE_DONE=1,
  0 SDF warnings / errors.
- Against PREDICTION 2: 6.4 (5.5-7.5) predicted, 6.892 measured: inside the range, 0.5 ns above the point. The
  flow-forms diagnostic, predicted at about 4.9, measured 4.952.

**Static checks on the cut routes** (as for v6; ps, skew.py's guards, worst of the 5 corners; results/sta2/):
| check | s1 | s2 | s3 | s4 |
|---|---|---|---|---|
| A / L / S | +84 / +520 / +9247 | +95 / +315 / +9452 | +362 / +1016 / +10366 | +18 / +553 / +9359 |
| H0 / H1 / H2 / Hs | +587 / +855 / +1245 / +1367 | +677 / +547 / +1814 / +1819 | +154 / +1077 / +1332 / +1257 | +477 / +1032 / +2226 / +1885 |
| C2 | +12389 | +11728 | +13435 | +12691 |
| W0 / W1 | +11487 / +7842 | +10607 / +7635 | +11977 / +9679 | +11423 / +7713 |
| **P at S2** | **+814** | **+421** | **+547** | **+436** |
| P at S0 / S1 (no token waits there: W0 / W1) | -505 / +96 | -946 / -356 | -136 / -557 | -389 / -89 |

- **Runts.** In all 20 runs, 0 pulses under 150 or 500 ps on any of the 29 nets. The narrowest pulse on any enable
  (the 7 link nets) is 2309 ps at meas, 1672 at min and 4239 at max.
- **Under the loop threshold, seed 1 only.** umerge.A0 and the arbiter's A2 carry one high pulse per loop-back (1640
  in col18), 1545 ps wide at meas and 1098 at min. These are the merge's own handshake phase. That run's threshold
  (loop + 186 ps) is set by the merge's usel self-loop: 1380 ps at meas, from the x4 select's fanout. The longest loop
  at any reader of A0 / A2 is 557 ps, so the pulse is not a runt at its readers.
- **Negative control** (x8s1_L78cut: 94 pass elements 1010 -> 1000; first 3 calls, TBATCH 5000): **FAIL 1/3,
  BENCHSUMMARY hang=1.** Call 0 (n = 27) never completes in either run, call 2 (n = 97) MISMATCHes (odata 0x1b0), and
  call 1 (n = 1, no step) passes. The positive twin x8s1_L78 PASSes 3/3 at the same vector and TBATCH, and so do
  v6s1_L25 and v4s1_L25 (TBATCH 4000) (results/neg_controls2.txt).

**Do two-phase and x4 stack?** Per iteration, col18, measured band, n = 4. The four-phase x4 numbers are from
research/data/sizefix/README.md (same nextpnr a18, not re-run here).
| | x1 | x4 | x1 -> x4 |
|---|---|---|---|
| four-phase, flow forms (the flow) | 13.78 | 6.264 (8.006 before the sizer fix) | 2.20x |
| four-phase, flow forms, rule-clean rung (diagnostic) | - | 5.589 | - |
| two-phase, skew.py's guards (**the result**) | 12.008 | **6.892** | 1.74x |
| two-phase, flow forms (diagnostic) | 9.168 | 4.952 | 1.85x |
| two-phase's gain, same guard forms (flow) | 1.50x | 1.26x (1.13x against the 5.589 rung) | - |
| two-phase's gain, unequal guards (2p skew.py, 4p flow) | 1.15x | **0.91x** (1.16x against 8.006) | - |

- **They stack per trip, not per iteration.** Two-phase saves a fixed amount of handshake per trip round the ring:
  in the flow-forms column, 13.78 - 9.17 = 4.6 ns at x1, and 4 x (6.264 - 4.952) = 5.2 ns at x4. At x4 one trip is
  4 iterations, so per iteration the saving is about a quarter of x1's, and the factor falls from 1.50x to 1.26x.
  Multiplying the factors would give 3.30x over x1 four-phase; the same column measures 2.78x (13.78 / 4.952).
- **Under the result's guards they do not stack.** x4 two-phase (6.89) is 10 % slower than x4 four-phase (6.26).
  skew.py's guards need a chain of 71-79 elements where the flow's forms need 47-54 (1.49x). At x4 the chain is
  most of the trip, so the stricter guard costs more than two-phase saves. Over x1 four-phase, x4 two-phase is 2.0x;
  x4 four-phase alone is 2.20x.

### Area (results/area2.txt; routed SLICE_LUTX cells / LUT6 sites; seeds 1 and 2 identical)
| role | x1 two-phase, round 1 (v4s1) | x1 two-phase (v6s1) | x4 two-phase (x8s1) |
|---|---|---|---|
| ring control | 25 / 25 | 41 / 38 | 51 / 48 |
| call boundary | 44 / 27 | 41 / 25 | 40 / 24 |
| logic | 179 / 148 | 179 / 148 | 523 / 396 |
| storage | 193 / 97 | 193 / 97 | 193 / 97 |
| total without the matched delay | 441 / 297 | 454 / 308 | 807 / 565 |
| matched delay, as built | 36 | 36 | 96 |

- **Ring control, v4 -> v6 (+16 cells):** the arbiter (6), the merge's toggle and ack (+2), S2's close delay (3),
  and 5 more slow-reopen elements.
- **v6 -> x8 (+10):** 11 more slow-reopen elements, one fewer close element.
- **Not measured:** the four-phase x4 area; its routes are not on this node.

### Departures and limits (round 2)
1. Four-phase was not measured under skew.py's guards (see (c)). The only like-for-like ratio is in the
   flow-forms column, and there the two-phase side is a hand STA with the flow's A / E forms, not the flow.
2. x4 two-phase (x6-x8) uses RLOC v2, by omission at launch; x1 two-phase uses v3.
3. P at S0 / S1 is negative on some seeds. It is covered by the one-token argument and W0 / W1 >= +847 ps, not by P.
4. Per-call latencies are in 12 ns bench cycles. Two different runs gave identical rows (4.968 / 71.1 / 9216:
   x8s1_L78 at min and x8s3_L50 at meas; their run.logs differ).
5. The x4 four-phase numbers are another session's routes (research/data/sizefix), not re-run here.

### Files and how to reproduce (TC=$SHARED/research_tc/npnr_a18; RUNS=/tmp/bot/runs/twophase)
- **Cells and kernel** (research/data/twophase/): cells/bd_tp2.v (with cells/bd_tp.v), ring_2p5.v, uloop_x1.v,
  uloop_x4.v.
- **Sizes:** start_2p_v6.vh and start_2p_x4_v8.vh. The failed steps: start_2p_v5.vh, start_2p_x4_v5*.vh,
  start_2p_x4_v6.vh, start_2p_x4_v7.vh. The four-phase sizes for (c) are in p4skew/.
- **Tools** (research/tools/twophase/): build2.sh, sta2.py, pulse2.py, sta_all2.sh, sta_sum.py, flowtrim4p.sh,
  rtl2.sh, plus round 1's route.sh, gls.sh, campaign.sh and area.py.
- **Results** (results/): builds2.txt, gls_results2.txt, neg_controls2.txt, sta2/, runts2/, area2.txt,
  p4skew_round2.txt.
```
cells/verify/toolchain.sh                                   # 10/10 ok, 8eb763d9512916cd
for s in 1 2 3 4; do BD_RLOC=v3 research/tools/twophase/build2.sh v6s$s $s research/data/twophase/start_2p_v6.vh x1
  research/tools/twophase/build2.sh x8s$s $s research/data/twophase/start_2p_x4_v8.vh x4; done
research/tools/twophase/sta_all2.sh v6s1 v6s2 v6s3 v6s4 x8s1 x8s2 x8s3 x8s4    # L_size / L_flow per route
research/tools/twophase/route.sh v6s1 v6s1_L25 25   # v6s2_L28 v6s3_L30 v6s4_L26 x8s1_L78 x8s2_L71 x8s3_L76 x8s4_L79
                                                    # rungs: v6sN_L17/19/18/15, x8sN_L54/47/50/54
research/tools/twophase/route.sh v6s1 v6s1_L25cut 25 fall; research/tools/twophase/route.sh x8s1 x8s1_L78cut 78 fall
research/tools/twophase/sta_all2.sh v6s1_L25 ... x8s4_L79; python3 research/tools/twophase/sta_sum.py $RUNS/sta/NAME ...
research/tools/twophase/campaign.sh JOBS 4          # lines "NAME col18|wide meas|min|max"
GATE_RUNTS=1 GATE_RUNTS_T=150,500,0 GATE_ANNOTATE=1 GATE_TBATCH=5000 research/tools/margin/margin_gate.sh \
  $RUNS/hw/x8s1_L78cut collatz $RUNS/col18_first3.hex EXP OUT meas   # first 3 calls; TBATCH 4000 for v4s1_L25cut
research/tools/twophase/flowtrim4p.sh SEED          # (c): four-phase with skew.py's guards
python3 research/tools/twophase/area.py $RUNS/hw/{v6s1,x8s1}/collatz_bench_gen_routed.json
```
