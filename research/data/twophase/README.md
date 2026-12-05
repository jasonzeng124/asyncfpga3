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
