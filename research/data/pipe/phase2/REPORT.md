# pipe phase 2 report (PROGRAM 5 item 11; helper pipe, 2026-12-23)

The main session saved this from the helper's final message, because the harness refused the helper a REPORT.md.
Data: keep/RESULTS.txt, keep/phase2/, MANIFEST.txt.

## SHOWN
Setup for every result below:
- Routed on npnr_a21 e5015ac1c00ecc25. toolchain.sh with BD_NPNR_REQUIRE=a21 passed in every task.
- cells/flow.sh recipe with --freq 100.
- prjxray GLS at SLOW_MAX and FAST_MIN; 48 calls per run, each checked against straight.c.
- 4 placer seeds, run locally on CPU 55.

**straight, today's emission:**
- Per call (RTZ charged): 33.7 ns [32.0-35.6] at SLOW_MAX, 12.4 [11.8-13.0] at FAST.
- PIPE order / SEQ order = 1.005: it holds one call.
- Kernel window: 28.7 ns at SLOW_MAX.

**pipe4 (pipe_emit: fusion cap 4 + slack matching + an output link), PIPE order:**
- 27.8 [25.0-31.5] ns at SLOW_MAX, 10.8 [9.1-12.6] ns at FAST.
- A/B against today's SEQ: 1.22x [1.13-1.28] at SLOW_MAX, 1.16x [1.01-1.31] at FAST.

**pipe2:**
- 26.6 [24.6-29.5] ns at SLOW_MAX, 10.0 [9.3-11.2] ns at FAST.
- A/B: 1.27x [1.21-1.41] at SLOW_MAX, 1.24x [1.14-1.41] at FAST.

**Cost:**
- Latency in SEQ order: 81 ns (pipe4) and 96 ns (pipe2), against 29 ns today (2.8x and 3.3x).
- Area including the harness: 1456 and 1875 LUT sites, against 562 (2.6x and 3.3x).
- Slack matching puts 9-stage x 32-bit FIFOs on the short argument paths.

**PREDICTION FALSIFIED.** Phase 1 predicted 2.6x (1.8-3.5) for cap 4 and 3.2x for cap 2. Decision rule C (1.1-1.5: report
with the area cost, no recommendation) applies, so there is no recommendation. Straight-line pipelining moves no headline
number in any case: no headline kernel is straight-line.

**Why** (GLS probe of every channel, pipe4 s1 SLOW_MAX, keep/data/probe/):
- One four-phase cycle of a region stage has two parts:
  - its matched delay rising: 12-14 ns for one 32-bit add or sub;
  - its return to zero and its input links re-arming: about 12-13 ns.
- Pipelining divides only the first part.
- The largest single op (one subtract, 13-16 elements) cannot be split.
- Bound: about (25 + 10) / (10 + 13), roughly 1.5. Phase 1 assumed a 5.5 ns handshake (README, nextpnr nominal).

**Not half-buffer coupling.** ADDENDUM 1 predicted 2.1-2.5x for doubled inter-region channels. Measured at SLOW_MAX, s1:
pipe4x2 interval 26.4 vs 26.4 ns; pipe2x2 26.0 vs 23.0 ns. FALSIFIED.

**cmpchain** (seed 1, the second loop-free kernel): the pipelined forms are SLOWER.
- today: 20.8 / 7.7 ns per call.
- pipe2 PIPE: 60.8 / 20.8 ns (0.34x).
- pipe4: 37.0 / 13.8 ns (0.56x).
- ADDENDUM 2 predicted 1.3x: FALSIFIED. The cause is not diagnosed.
- On the pipe4 route even the strongest design control passed, so its PASS rows say nothing about its delays.

**Findings that hold beyond this prototype:**
- (a) An output stage needs a request delay sized from the route.
  - With DELAY 0, the data at the port trails its request by 1.25 ns at SLOW_MAX and 0.48 ns at FAST, and every call
    read the previous call's value.
  - 6 elements pass on the x1 forms, but pipe4x2's 2-stage output pipe still ran 7.1 ns early (46 of 48 wrong).
  - tighten.py does not audit a port.
- (b) On the pipe forms, the regions' matched delays are not what keeps the data in time on these routes.
  - Every region delay cut to 1 element still PASSES at SLOW_MAX (pipe4, pipe2, pipe2x2, s1): the slack FIFOs delay
    the short-path requests by more than the long path takes to settle.
  - The design control therefore cuts every kernel delay except the output link's request delay. It fails as it must
    (WRONG47-48 / WEDGE) on all 12 straight tasks.
- (c) verify/resize.sh refuses loop-free kernels: their rule F line is "not audited", because the cycle closes through the
  environment. tight.sh instead sizes from tighten.py's proposals with pad-only rounds. Nothing was shortened below what
  tighten.py asked for.
- (d) Re-runs reproduce to the ps (pipe4, pipe2, today s1).

**Loops** (phase 1, unchanged): overlapped calls deadlock on both sides. The gain model's headline mid is 1.07. The
measured ~13 ns handshake suggests reading the model's mids as upper bounds.

## NOT SHOWN
- Anything on the board.
- The bench or PS7 in the routed design. B1-B4 are designed in PHASE1.md and not built. A testbench drives the kernel
  boundary through forced nets, as bdc/fusion_bench.py does.
- Any loop kernel pipelined (needs K2 admission).
- The shipped INPLACE sizer.

## DELIVERABLES
- keep/pipe.patch (md5 796d31a4):
  - New files only: research/tools/pipe/{pipe_emit.py, mk_top.py, tight.sh, gls_stream.py, pipe_task.sh} and
    research/data/pipe/{straight,cmpchain}48.hex.
  - git apply --check OK; none of these paths exists at origin/claude/research 6a5246b64d.
  - No memo-key file, and nothing in cells/rtl, dynamatic or circt.
- keep/pipe_loopfree_req.sh: a farm DRAFT, not filed. 24 tasks: straight (a reproduction check) and cmpchain, x 3 forms x
  4 seeds, time=30, prediction inside.
- PREDICTION.txt has two date-stamped addenda, each written before the runs it predicts.
