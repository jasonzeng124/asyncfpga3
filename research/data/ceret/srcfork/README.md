# Internal C-element returns below the cell's own loop: links fed by a source's fork (2026-12-08)

## What was seen
- **The runt:** sl_raw X seed 1 (sl_cov task 5 run locally; sdf f72f6783; nextpnr 8eb763d9512916cd) draw 10101 of 4
  (m50) reported 6 low dips of 12-214 ps on `ulink_n23__1.ctl.u.u`: the C-element (= latch enable and `req_out`) of
  the link on fork8's second output. Run again alone it gave the same 6 pulses (sl_raw_s1_d10101_runts.txt, batch 0).
  The draw PASSES (runts are report-only); the other 3 draws have no pulse narrower than 3.1 ns.
- **The channel:** `%21 = source; %22 = constant %21 (1); %23:2 = fork %22`. `n23__1` carries the constant 1 into
  the fused shli + addi + addi (`3 * x + s`), which joins it but never reads its data (the shift is folded as `<< 1`).
  It is a rule-1 (measurability) link on a fused region's external input.
- **The mechanism (VCD of the C-element's pins, dump_n23.v; times relative to the 12 ps dip):** c_next falls at the
  pin (-1342), Q rises (-1261); Q's rise goes through uack (FASTRISE) -> fork8's C-element -> bd_src (`req = !ack`)
  and req_in falls at its pin at -66 (reaching O6 at 0); Q's own feedback reaches A1 at -74 and O6 at +5. So for
  ~5-12 ps the LUT evaluates the new req_in against the OLD feedback value: the hold term reads 0 and Q dips. Return
  1261 ps against a loop of 1266 ps. The GLS's metastability model let Q recover; a later feedback would have dropped
  the token.
- **Why this link:** the return is short because a source answers at once (3 LUTs: uack, fork, source), and the
  loop is long because the C-element drives a 32-bit LUT latch array holding a constant: its output net has 36 readers
  (68 on covariance's 64-bit case), and the router reaches the cell's own feedback pin late in that tree
  (O6 -> A1 1008 ps nextpnr, 1187 ps in this draw; ordinary C-element loops here are 150-450 ps).

## Static audit (research/tools/ce_return.py, prjxray SDF of each route, --dut-prefix bridge_i.udut.)
summary.tsv: 8 local routes x 2 corners (n_ce = C-elements with a return found within loop + 5 ns).
| route | FAST_MIN worst internal | SLOW_MAX |
|---|---|---|
| sl_raw X s1 (sl_cov t5) | **-28 ps** (ulink_n23__1, loop 906, return 878) | +448 |
| covariance s1 (xblock_cov4 t1, local) | **-100 ps** (ulink_n243__0 <- ufork50 <- usource24, loop 1124, return 1024) | +336 |
| sl_raw NEG s1, test_memory_4 s1, sl_tree s1, sl_xb s1, pivot s1 (2 routes) | +307 .. +548 | +907 .. +1570 |
Both negatives are the same shape: a link on a fork output of a source-fed constant, with a long self loop. Source-fed
links' returns are 800-1300 ps at FAST_MIN on these routes and their loops 250-1124 ps; covariance has 16 of them,
6 under +500 ps, the negative included (lowest_fast_min.tsv). The first audit (JOURNAL, session of 2026-10-29, progress 23:56 "C-element return-path audit": 169 routes, internal worst
+145 ps) found none: this is the first internal negative.

## What it means and does not show
- The GLS passes these routes because its runt model holds a C-element through a reversal shorter than its loop.
  Whether a LUT C-element on silicon does is board list item 2 (H_RUNT), never run. Until it is, a negative internal
  return is a route that works only if that model is right.
- Not shown: how common it is across the suite (8 routes here). From now on every flow task reports it:
  suite_one.sh's result line carries `ceret_int_ps=FAST/SLOW`, and ceret_low.txt (rows under 500 ps) is copied out.
- Fix candidates, none built: (1) nextpnr: treat a C-element's O6 -> own-pin arc as most critical (asked,
  research/FOR-NPNR.md 2026-12-08); (2) bdc: no latch for a channel whose value is a compile-time constant (a source
  tree), which removes the fanout; (3) bdc: no measurability link on a free-running channel, or BDC_SPLIT_SOURCES
  (measured 2026-11: helps ipow, hurts collatz / collatz64); (4) the flow: a negative FAST_MIN internal return
  re-places with the next seed, as a missed bench clock does.

## The fix (bdc/emit.py source_literals / emit_links, 2026-12-08; no knob)
A link on a value a bare source fires (source -> constant -> fork) is emitted at W=1 on 1'b0 and its readers take the
literal's net directly: nothing is latched, so the C-element drives ~5 readers instead of 36 / 68. The ack delay is
unchanged (it is on the return). It does not touch BDC_SPLIT_SOURCES (opt-in; it removes the fork altogether).
- **Emission** (research/data/memorder/sl/tools/ident.sh, HEAD 9cd41533e2's bdc against the change; ident*.txt): 57 + 57
  of 214 fixtures change (plain / flow), 114 + 114 identical, 43 refused by both; extra fixtures: image_resize_x2,
  sl_raw, sl_tree, matrix_power, triangular change; x4 (research/data/unroll4) 10 of 12 change (= frontend_u4's bytes).
- **RTL** (tools/rtl.sh: the flow's form, v24 / v25 env, against the C, every array read back; rtl_list.txt = the 62
  changed flow-form fixtures; rtl_new.txt with the change, rtl_head.txt without): **61 of 62 PASS in both arms with
  IDENTICAL bench cycles in every pair** (cnn 877472 cycles, arrays only); gemver is not judgeable in either
  (gen_bench.py: 9 memories, the host path addresses 8).
- **First routes** (local checks of the A/B requests, nextpnr 8eb763d9512916cd, iteration 0): sl_raw s1 luts 1865
  (sl_cov's s1 1934), ce_return worst internal +691 / +1784 ps (FAST_MIN / SLOW_MAX; was -28 / +448), ulink_n23__0 /
  n23__1 loops 204 / 183 ps (was 448 / 906); xorshift x4 s5 luts 3288 (v24u4r's final route 3677), worst internal
  +430 / +1235, its 12 literal links' loops 158-229 ps, margins +747 .. +1204.
- **Routed A/B filed:** srclit_u4r (v24u4r's 9 touched arms x seeds 5-8, control = v24u4r's own tasks) and srclit_sl
  (sl_raw X s1-4, control = sl_cov tasks 5-8); predictions in their headers.
- **srclit_sl complete (farm, collected 2026-12-09 00:22, nextpnr 8eb763d9512916cd): 4 / 4 PASS 4/4 rule-clean EQUIVALENT,
  0 runts in all 16 draws** (narrowest pulse >= 3.2 ns on 271 nets). Against sl_cov X s1-4 (same seeds, same flow but the fix):
  luts 1865 / 1858 / 1862 / 1874 vs 1934 / 1938 / 1936 / 1935 (-69 / -80 / -74 / -61, mean -71 = 115 % of the 62 latch bits);
  call sum 3828 / 3720 / 3696 / 3828 vs 3750 / 3720 / 3744 / 3972 ns (mean -0.8 %, range -3.6 .. +2.1); worst internal
  C-element return +691 / +452 / +515 / +438 ps FAST_MIN (control s1 -28); ulink_n23__* absent from ceret_low.txt (s1 and
  s3 have no row under 500 ps at all). Prediction: PASS, the n23 links and runts as predicted; luts **missed on s2 and s3**
  (-80, -74 against the -40 .. -70 I wrote): the fix saves more than the latch bits, as on xorshift (106 %) -- synthesis now
  sees constants downstream. Not shown: anything about silicon (H_RUNT is board item 2); the control's runts were in GLS.

## srclit_u4r complete (farm, collected 2026-12-09 06:53 UTC; nextpnr 8eb763d9512916cd; control suite13t_s5a_v24u4r)
srclit_u4r_pairs.txt (per task, tools/srclit_cmp.sh), srclit_u4r_arms.tsv (per arm, tools/srclit_arms.py).
| arm (bits removed) | n | luts, mean | % of bits | call sum | P |
|---|---|---|---|---|---|
| countloop x4 (62) | 4 | -62.5 | 101 % | +1.1 % | +1.9 % |
| xorshift x4 (372) | 4 | -394.5 | 106 % | -1.8 % | -1.6 % |
| twoloops x4 (434) | 4 | -413.5 | 95 % | -4.7 % | -8.8 % |
| quadrec x4 (124) | 4 | -151.2 | **122 %** | +3.0 % | +3.4 % |
| varshift x4 (310) | 4 | -294.8 | 95 % | +4.2 % | +4.9 % |
| xorshift x2 (186) | 4 | -192.2 | 103 % | -3.7 % | -4.0 % |
| twoloops x2 (186) | 4 | -200.5 | 108 % | -0.6 % | -1.3 % |
| quadrec x2 (62) | 4 | -15.5 | **25 %** | **-9.5 %** | -12.1 % |
| varshift x2 (124) | 4 | -130.0 | 105 % | -2.2 % | -3.0 % |
All 36 pairs (task 30 from srclit_u4r_r30b): call sum geomean -1.6 %, P geomean -2.3 %. Against the header's prediction:
1. **35 / 36 PASS 4/4 rule-clean EQUIVALENT, 0 runts; 1 PNR-TIMEOUT (miss):** quadrec x2 s6, its first route's in-place
   sizing past 6 h (rule 83 % of the task on 2 cores; its siblings sized in 211-672 s) -- the flow's known resource
   failure (twoloops s1 on v19u, isprime s3 on v18), not a wrong answer. **srclit_u4r_r30b (cores 4, PNR_TIMEOUT 9 h;
   r30 was rejected for time=900): PASS 4/4 rule-clean EQUIVALENT in 2.1 h, 0 runts**, luts 6436 (-40), call sum 3828 vs
   3984 ns (-3.9 %), worst internal +313 ps -- its own prediction held. So 36 / 36 PASS with that re-run.
2. **luts: 7 / 9 arms inside 60-110 % of the bits.** quadrec x4 saves more (122 %); quadrec x2 misses (-15.5 of 62 on
   4 seeds). Not a measured cause: s5 kept the search's it 1 (more fork-out links) where its control kept it 0, and the
   sizer built +17 / +8 / +2 more delay elements than the controls -- the luts figure mixes the fix with what the loop
   kept. The per-arm control scatter is +-30-40 cells.
3. **Holds:** the lowest source-fed link in any ceret_low.txt is +371 ps FAST_MIN (countloop x4 s6); worst internal >= 0
   on 34 / 35 (twoloops x4 s5 -21, a pipe stage, below).
4. **8 / 9 arms inside -8 .. +5 %;** quadrec x2 -9.5 % (faster than the band) rests on its s5 control's 5070 ns, the
   slowest call sum of that arm's 4 controls by 1100 ns; the other three pairs +4.0 / -6.4 / -3.9 %.
Not shown: silicon; the fix's effect on the H_RUNT question (it removes a class of short returns, not the mechanism).

## The general class is still there (srclit_u4r task 9, twoloops x4 s5, 2026-12-08 22:33)
ce_return -21 ps FAST_MIN (+136 SLOW_MAX) on `ulink_n_falseResult_61.many.stage[1].u.ctl.u.u` -- a pipe stage's C-element
(loop 663 ps: it drives its stage's latch array) whose reader, umux24's input join, answers through two LUTs (uj0, ua0;
return 642). No literal link is involved: the literal-link fix removes the one class whose return is shortest, not the
mechanism (a wide enable net lengthens the C-element's own feedback). 0 runts in that route's 4 draws. The general fix is
the router's (research/FOR-NPNR.md 2026-12-08) or a route check that re-places; neither is built.

### With the guardband (2026-12-09 00:40; /tmp script over every route that reports ceret_low.txt)
CLAUDE.md quotes margins with skew.py's guardband: guarded = 0.772 x return - 1.155 x loop (the return must be late,
the loop early). Over the 32 finished routes with the literal links (srclit_u4r 29, srclit_sl 2 + 4, sl_cov3r 1 -- 4 of
them have no row under 500 ps at all), 3 are negative guarded, all one shape (`ulink_*Result_N.many.stage[1]`, a pipe
stage whose C-element drives its latch array, read by a mux's join):
| route | cell | loop | return | raw | guarded |
|---|---|---|---|---|---|
| srclit_u4r t9 twoloops x4 s5 | ulink_n_falseResult_61.many.stage[1] | 663 | 642 | -21 | -270 |
| srclit_u4r t11 twoloops x4 s7 | ulink_n_falseResult_107.many.stage[1] | 546 | 739 | +193 | -60 |
| srclit_u4r t4 countloop x4 s8 | ulink_n_falseResult_57.many.stage[1] | 469 | 689 | +220 | -10 |
The next lowest are +6 (t32) and +56 (t1). Every one of the 3 routes PASSES 4/4 with 0 runts (the draws sample the
delay band, not FAST_MIN with the guard). The trims do not hide anything here: ce_return's paths are structural, so a
delay line's side input (the path a trim makes the entry) is already the shortest way through it.

### The gate built for it (AUTO_CERET_GATE, A/B knob; commit 1671607de7)
research/tools/ceret_gate.py (the guarded figure above; exit 1 on any internal C-element below 0) and auto_size.sh
build(): a fresh route that fails it is built again on S+100, S+200; the last kept if both fail too; a recorded route is
never gated; if no re-seed builds, the first route is built again and kept. Negative control: sl_xb s1's route with one
C-element's own feedback wire raised by 3 ns -> NEG (guarded -3311), exit 1; the real route ok (+154). Routed A/B:
research/cluster/requests/ceretgate.sh (12 tasks of srclit_u4r's arms, its prediction in the header).

### ceretgate: the gate's routed A/B (farm, collected 2026-12-09 08:48 UTC; control srclit_u4r's tasks) -- ADOPTED
12 tasks: countloop x4 s5-8, twoloops x4 s5-8, xorshift x2 s5-8, srclit_u4r's env + AUTO_CERET_GATE=1 at f9d45ec26a
(the first form: re-seeds on S + 100 / S + 200). Every prediction in the request's header held:
1. 12 / 12 PASS 4/4 rule-clean EQUIVALENT, 0 runts in 48 draws.
2. Final route guarded >= 0 on 11 / 12; the 12th (countloop x4 s8, -60) is the seed collision: the gate's "seed 108"
   and "seed 208" gave one route to the ps, on the farm as in the local check (nextpnr's in-process re-place walks
   S + 100 k). Fixed before adoption: the gate's seeds are S + 1000 c (commit ea6ef645d1).
3. The 7 tasks it never refused end on the control's route byte for byte (sdf, P, luts, call sum).
4. It refused on tasks 4, 5, 7 (the controls' negative finals: the same cells, to the ps) and on 8, 9: 9 of 27 fresh
   builds (33 %).
5. Cost per arm: luts +0.02 / -0.01 / +0.10 %, call sum -0.1 / +1.2 / -0.5 %, P +0.0 / +2.7 / -0.9 % (countloop x4 /
   twoloops x4 / xorshift x2); all 12: call sum geomean +0.2 %, P +0.6 %. A re-seed is another draw of the route:
   twoloops x4 s5 P -8.6 %, s7 +28 % (its control, 14900, was the arm's luckiest route).
**Adopted (no knob, auto_size.sh build()), 2026-12-09:** the next flow version carries it. Not shown: that a negative
guarded return fails on silicon -- that is H_RUNT (board list item 2); if H_RUNT shows LUT C-elements hold through such
reversals, the gate costs only its re-seeds and can go.
