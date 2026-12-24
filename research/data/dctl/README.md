# dctl: one four-phase decoupled latch controller on varshift's x4 body stage

Brief: research/PROGRAM.md "Owner, 2026-12-22 21:55 UTC: the decoupled latch controller -- 'you can try it'"
(commit 508d5b02e6). Helper dctl, worktree at 91c8d404a9. Every number below is simulation (prjxray delays, the
fid GLS model), not silicon. Toolchain: TC=$SHARED/research_tc/npnr_a18, cells/verify/toolchain.sh OK, nextpnr
8eb763d9512916cd (keep/toolchain.txt).

## 1. What is different this time (written 22:10 UTC, before any build)

### The two earlier results, read again
- **September (bd_link_dctl, 431917a69a, still in cells/rtl/bd_link.v behind BD_LINK_DC).** A normally TRANSPARENT
  latch that closes on the request: `b` (capture; it is req_out) rises one LUT arc after req_in, `a` (the ack) one arc
  after `b`, `ld` makes the ack a one-shot, `lt = ~b.~a(.~ack_out if BROAD)` is the enable. It went on EVERY link of
  xorshift_round. It failed because closing on the request turns every link input into a setup check the Muller link
  never has (rule K: data bit -> latch D -> Q -> ~700 ps feedback wire, against req wire + b + lt + lt's wire), and
  xorshift's lines were sized for the Muller link, which closes a whole handshake later. Rule K measured short by
  100-900 ps on most links over four seeds, one routed GLS corrupted data, and the one passing route was slower than
  bd_link_ctl (13.8 vs 12.6 ns).
- **November (research/data/eventgraph/README.md, step 6).** "The decoupled controller buys almost nothing" (xorshift
  1.05x, collatz and ipow 1.00x). That graph edit (`whatif.py deco:`) models a DIFFERENT controller,
  cells/verify/attempts/bd_deco_attempt.v: normally CLOSED, the latch closes on Rin's FALL and R rises only after
  that, so the sender's return to zero moves onto the forward path. It is not September's cell.

### What the event graph says now (run on a copy; research/tools/eventgraph unedited)
trace38's own GLS dumps (seed 1 at the farm's edge rung, meas corner, nextpnr 8eb763d9512916cd), eventgraph.py ->
whatif.py. Each graph reproduces its measured period to the ps and trace.py's cycle edge for edge (keep/eg/*.log).

| kernel (rung) | period | critical cycle | two-phase bound (`nofall`) | R-only floor | `deco:` (Nov. model) on each of its link stages |
|---|---:|---|---:|---:|---|
| varshift (d3) | 24.262 | ONE channel: ulink_n60__2[1] -> uxori15 -> ucond_br16 -> ulink_n_trueResult_24[0], and its ack, both phases | 20.629 (-15.0 %) | 18.545 | 52 stages: 33 x +0, 19 worse (+0.8 .. +6.2 ns on the body's links) |
| quadrec (d1) | 19.503 | ONE channel: ulink_n64__3 -> uaddi8 -> uaddi8_fo -> ulink_n97_folink, and its ack | 18.253 (-6.4 %) | 18.253 | 54: 8 x +0, 46 worse |
| countloop (d5) | 14.102 | TWO channels coupled at ulink_n81_folink (the 7-way fork's ack) | 11.544 (-18.1 %) | 11.544 | 52: 9 x +0, 43 worse |
| fold64 (d4) | 37.189 | line-bound (uxori7 26.7 ns) | 37.064 (-0.3 %) | 37.064 | 50: 18 x +0, 32 worse |

### Reconciling November, trace38 and the owner's question
- **Why decoupling cannot help varshift (or quadrec).** The binding cycle is ONE channel's own four-phase handshake:
  A's C rises -> 15-way join -> line -> steer join -> steer -> B's C rises -> B's ack -> A's C falls -> the same hops
  falling -> B's ack falls -> A rises. It crosses no link from one side to the other (its only polarity changes are
  the ack into A). A decoupled controller removes the COUPLING between a stage's input handshake and its output
  handshake (Muller: C falls only when req_in is low AND c_next is high); it cannot remove a channel's own return to
  zero, which four-phase signalling requires on every channel. So on varshift any four-phase controller at A or B
  keeps all 6.17 ns of falls; it can only change its own arcs. trace38's lever ("a two-phase or decoupled latch
  controller on A and B (no return to zero on the iteration): -10 to -18 %") is the TWO-PHASE bound (graph: -15.0 %),
  labelled as if decoupling gave it. Two-phase is out (owner 11-12: four-phase stays).
- **Where decoupling could matter:** only where the critical cycle crosses a link from side to side. Of the four
  traced x4 kernels that is countloop alone (ulink_n81_folink, the 7-way fork's fork-out link; trace38's M6). There
  the Nov. model does not help either (it moves the sender's RTZ forward); a controller without that defect is a
  separate question, not this trial (varshift first, per the brief).
- **What September's cell would do on varshift, by its equations:** put at B (the body's capture), its forward
  request `b` is one arc from req_in (as Muller's C); its ack `a` is one arc AFTER `b` (Muller: the C itself), its ack
  fall one arc from req_in's fall (as Muller). DACK moves from the ack's fall (Muller, FASTRISE) to its rise (dctl,
  FASTFALL): same element count. Net on the binding cycle: + one LUT arc + the b -> a wire per iteration, and nothing
  removed. At A it is worse: with BROAD=1 b cannot rise for the next token before lt and ld have risen after the
  region's ack fell (two more arcs on the cycle); BROAD=0 is illegal at A (A's reader is a cone feeding a steer and
  a Muller link that is transparent until its C falls).

### 1b. September's cell itself in the graph (written 22:35 UTC, before any routed result)
`whatif.py deco:` models bd_deco_attempt, not September's cell. keep/eg/whatif_dctl.py (new file; imports whatif.py,
does not edit it) adds `dctl:CELL[:early]`: one link stage's C-element replaced by bd_link_dctl's four equations (b, a,
ld, lt; BROAD=1, or `early` = BROAD=0), external arcs keeping the C-element's wire + arc, internal arcs the median of
those (whatif.deco's rule). Scanned over every link stage of the four graphs (keep/eg/dctl_scan_*.txt):

| kernel | BROAD=1: faster / same / slower | BROAD=0 (illegal where a Muller reader follows): faster / same / slower |
|---|---|---|
| varshift | 0 / 43 / 9 (B0 = ulink_n_trueResult_24[0]: **+525 ps**; A = ulink_n60__2[1]: +1440) | 0 / 51 / 1 |
| quadrec | 0 / 30 / 24 | 0 / 50 / 4 |
| countloop | 0 / 42 / 10 (ulink_n81_folink, the coupled link: +0) | 0 / 51 / 1 |
| fold64 | 0 / 41 / 9 | 1 (ulink_n83__1: -125 ps, 0.3 %) / 47 / 2 |

So on none of the four slow x4 kernels does one September controller, on any single link, shorten the iteration by
more than 0.3 %. At countloop's coupled link the coupling is on the OUTPUT side (the fork-out link's request falls only
after the fork's acknowledge rises: b's reset is ack_out . ~ld, as Muller's), which a decoupled controller keeps; it
removes only the input-side coupling (a falls on req_in alone). **Reconciliation with November: the same verdict, now
for the right cell and on the kernels trace38 named: decoupling buys nothing here; the 47-76 % of handshake is each
body channel's own return to zero (two-phase bound: varshift -15.0 %, countloop -18.1 %, quadrec -6.4 %, fold64 -0.3
%).**

### Where the controller goes in this trial, and why September's failures should not recur
- **One stage: B = stage 0 of ulink_n_trueResult_24** (bd_pipe N=2: the loop-back steer ucond_br16's true output,
  the acc ring's capture of the fused body uxori15). Stage 1 stays bd_link_ctl. One link, not every link.
- **BROAD=1.** B's reader is stage 1, a Muller link whose latch is transparent until ITS C falls; BROAD=0 would let
  B reopen while stage 1 is still transparent (step 2 shows the ring model fails with BROAD=0 and with a single
  whole-token stage in place of the pipe).
- **Ring rule.** With BROAD=1 B releases its latch only after stage 1's C has fallen, so for the ring count it is
  not a free whole-token stage: the acc ring keeps B0 + B1 + ulink_n57 (step 2 checks both the kept ring and the
  tempting "one whole-token stage instead of the pipe", which deadlocks).
- **Capture race (rule K) is checked, not assumed.** The new demand is that B's 32 latch bits have followed D
  (through the feedback wire) before lt falls. varshift's body line has slack against it: at the d3 rung the region's
  output data settles 2.45 ns (min over 192 iterations) / 7.91 ns (median) BEFORE the request reaches the steer
  (trace38 settle.py), and the dctl adds steer + b + lt arcs after that. September's xorshift had no such slack. Step 2
  states the inequality; the build measures it per bit on every route, and GLS at the slow and fast corners judges it.
  The failing control shortens UXORI15 to where the Muller design still passes (trace38: 14-16 elements PASS at meas)
  but the capture condition does not: the dctl arm must FAIL there.
- **Speed is predicted, not hoped for (step 3):** the graph and the equations say no gain on varshift.

## 2. The capture condition, and the state-space check (written 22:35 UTC, before any build)

### The capture condition (rule K, at B = ulink_n_trueResult_24's stage 0 as bd_link_dc)
Cell facts (cells/rtl/bd_link.v, bd_latch.v, frozen): B's latch is 16 LUT6_2 pairs, bit i is
`q[i] = lt ? d[i] : q[i]` with its own output fed back to I2 (I4 for the odd bit); `lt` (one LUT6) falls one arc after
`b` rises; `b` (one LUT6) rises one arc after req_in when ld = 1 and ack_out = 0. B's req_in is ucond_br16's req1 (the
steer's AND gate over the line's end, uxori15.z_req, joined with the loop test n143__5); B's d[i] is n139_data[i], the
fused region's datapath output, wired straight through the steer.

For every bit i, at every delay corner c, with the audit's guardband g (tighten.req_guard as corner_audit patches it):

    t_close,i(c) = t_req(c) + [ub: I0->O] + w(b -> ult) + [ult: I->O, falling] + w(lt -> pair(i).I1)
    t_hold,i(c)  = t_d,i(c) + [pair(i): I0/I3 -> O5/O6] + w(q[i] -> its own feedback pin I2/I4)
    CAPTURE:  t_close,i(c) - t_hold,i(c) >= g

t_req = when B's req_in rises; t_d,i = when d[i] last changes for this token. The bundling rule (A, what the sizer
sizes UXORI15 by) already gives t_req - t_d,i >= its guard at the region's boundary; CAPTURE asks in addition that the
latch's own D -> Q -> feedback round (up to ~700 ps of wire in September) finish before b -> lt -> enable closes it.
tighten.py rule K (September's, still at HEAD and run by corner_audit.py at its corners) measures the second part with
both halves launched together from the sender's outputs (steer out, the data's last LUT): conservative by rule A's lead.
The full margin is rule K's margin + rule A's lead at that boundary; the GLS measures it directly (B's d[i] last change
vs lt's fall at its pin, per iteration).

The Muller stage that is there today has NO such condition: its latch opens on req and closes on its C's FALL, a whole
handshake later (ack -> region RTZ -> req_in falls -> C falls), so its data deadline is ~7-8 ns later at meas. That is
trace38's M10 slack (the line passes at 14 elements, 29 below the edge rung's 43, with the Muller B). The dctl gives
that slack up: on varshift it has it to give (data settles >= 2.45 ns before the steer's request at d3), September's
xorshift lines did not.

Corners: the condition is checked (i) statically by corner_audit (rule K) at the flow's corners on every route, and
(ii) dynamically by the routed GLS at FAST_MIN (bench_gate min) and SLOW_MAX (bench_gate max), expected values from the
C. Within one corner the line and the datapath scale together; the split-corner case (request fast, data slow) is
what rule K's guardband (and corner_audit's AUTO_GUARD_E split) stands for. Failing control (step 4): UXORI15 cut to
16 elements, where the Muller B still PASSES at meas (trace38 perline: 16 and 14 PASS, 12 FAILS) but the capture
condition cannot hold: the dctl arm must FAIL there.

### The state-space check, extended to this use: keep/si/dctl_ring_si.py
decoupled_si.py checks the cell against a free four-phase source and sink. Here the cell sits in a ONE-TOKEN RING, so
the new model closes the ring: ulink_n57 (Muller) -> the fused region (ghost data: token + 1; its line rises only on
valid data) -> B0 (bd_link_dctl, September's equations verbatim, or Muller) -> B1 (Muller) -> back to n57 (umux1 and
the steer are wires inside the loop). Every interleaving of every gate is explored; latch Q's follow D as their own
gates; a latch that closes holding the wrong token is a DATA error; hazards are counted on the gates' own
excitation; liveness = from every reachable state B0 can still capture. Assumptions, each a timing condition the
routed checks must cover: `bundle` (data settles before control moves: the matched delays, rules A / I / L; NOT
applied to B0's own D -> Q), `env` (decoupled_si's: lt settles before any gate outside B0 moves), `capture` (CAPTURE
above: B0's Q has followed D before lt falls).

| model (keep/si/si_runs.txt) | states | hazards | data | deadlocks | no-progress | verdict |
|---|---:|---:|---:|---:|---:|---|
| all Muller, B0 + B1 + n57 (today's ring; sanity) | 46 | 0 | 0 | 0 | 0 | PASS |
| all Muller, B0 + n57 only (two stages: the ring rule's deadlock; sanity) | 3 | 0 | 0 | 1 | 3 | FAIL (deadlock) |
| **the trial: B0 dctl BROAD=1 + B1 Muller + n57, bundle+env+capture** | 136 (M=3), 181 (M=4) | 0 | 0 | 0 | 0 | **PASS** |
| mutant: no `capture` (rule K violated) | 550 | 0 | 72 | 0 | 0 | FAIL: "B0 captured 2, expected 0" |
| mutant: no `env` (decoupled_si's assumption dropped) | 4915 | 486 | 792 | 27 | 594 | FAIL |
| mutant: BROAD=0 | 532 | 18 | 54 | 0 | 0 | FAIL: "B1 closed on 2, expected 1" (B0 reopened while B1 was transparent) |
| the tempting whole-token use: ONE dctl stage instead of the pipe, BROAD=1 | 3 | 0 | 0 | 1 | 3 | FAIL (deadlock) |
| the same, BROAD=0 | 18 | 3 | 0 | 0 | 18 | FAIL (no capture progress) |

The ring rule (owner: "storage per simple cycle changes when a stage can hold a whole token"): bd_link_dctl does NOT
let the ring drop a stage. `b` sets on `req_in . ld . ~ack_out`: it captures only after its consumer's acknowledge has
fallen, so with its consumer holding the ring's one token (n57, waiting for the region, which waits for B0) it cannot
capture -- the same deadlock as two Muller stages. It holds a whole token only toward its INPUT side (its input
handshake completes while the output one is pending, decoupled_si's "decoupled: True"). So the trial keeps the ring's
three stages and replaces only stage 0's controller; the ring count rule is unchanged for this cell.

## 3. Prediction and decision rule (PREDICTION.md)
Written 22:16 UTC before any routed result, with an addendum at 22:47 UTC in the owner's new measure (PROGRAM 22:34 /
22:38), also written before any routed metric. The speed figure is the KERNEL-ONLY time per call (GLS core request rise
to done rise, keep/kwin.py, summed over the 10 calls at the meas corner) and ns per iteration, taken on the route AS SHIPPED
(lines set by the in-place static sizing rule), against bd_link_ctl at ship on the same seeds. Predicted: per iteration
+0.6 ns (range -0.4 to +3.0); kernel-only sum +2 % (range -1.5 to +12 %). ADOPTION CANDIDATE only at a mean of -5 % or
better with every seed faster and every gate passing. REJECT at a mean above -2 %, or if any correctness gate fails.
The equal-lines A/B (both arms with s1's ship sizes, UXORI15 = 46) is a MECHANISM check only.

## 4. Build and checks (how each route is made)
- Emission: keep/bdc_dctl.patch (BDC_DCTL_LINKS=ulink_n_trueResult_24). The pipe's stage 0 becomes bd_link_dc (BROAD=1)
  and stage 1 bd_link; the cells are the frozen ones. The control's emission equals the shipped kernel.v.
- AS SHIPPED, keep/route_ship.sh ARM I. This is board_rebuild.sh's INPLACE recipe on research/data/tripfuse/board_comp/
  varshift_sI.spec: lane2.sh LANE_NORUN=1, the spec's ENV / MLIR / start sizes, nextpnr's in-place sizer
  research/tools/inplace/size_step.sh, and the arm's knob. ctl must reproduce the spec's SDF md5. ctl s1 uses
  trace38's rebuild of the shipped route (sdf fef36f96 = spec).
- EQUAL LINES, keep/route.sh ARM SEED TAG SIZES. The same build with fixed sizes and no sizer: the mechanism check
  (sizes_ship_s1.vh) and the failing control (sizes_uxori15_16.vh: UXORI15 = 16, below the M10 slack).
- Every route gets:
  - meas_dump.sh: the meas band, fid, ps7_bench FIXED, NRUNS=2; annotate DONE and the SDF warning count; answers
    against the C via oracle.sh, which equals kernels/varshift/vec.exp;
  - kwin.py;
  - bench_gate.sh at FAST_MIN and SLOW_MAX;
  - rule reports at bands 0.20 and 0.31, including rule K. For ship routes these are the sizer's last round; for
    equal-lines routes, corner_audit.py runs with the flow's knobs.
- Toolchain: npnr_a18, nextpnr sha256 8eb763d9512916cd, with toolchain.sh passing before every build (routes/*/
  toolchain.txt). NEXTPNR_SEED is pinned by lane2.sh.

## 5. Results (written 02:30 UTC; local routes; nextpnr 8eb763d9512916cd (npnr_a18), toolchain.sh passing, --freq 83)
Per-route logs: results/<route>/route.log. The table is keep/results2.py, saved as results/results2.txt. Every kernel-only
figure is kwin.py: core request rise to done rise in the meas-corner GLS (fid, band 0.2305), summed over the 10 calls of
kernels/varshift/vec.hex (run 1 of NRUNS=2). Every answer is checked against the C (oracle.sh = kernels/varshift/vec.exp).

### 5a. THE SPEED FIGURE, as shipped (owner 22:34 / 22:38): ONE seed only (s1)
The two routes compared:
- ctl: the shipped s1 route itself. This is trace38's board_rebuild, sdf fef36f96, equal to the spec, so a MATCH.
- dctl1: the same INPLACE recipe plus BDC_DCTL_LINKS and BDC_DCTL_LDN=1. Its sizer ran 5 rounds; the last was clean at
  bands 0.20 and 0.31, so the route is signed off by the rule. sdf 3ecb518f.

| s1, as shipped | UXORI15 | kernel-only sum | ns / iteration | annotate | answers | FAST_MIN | SLOW_MAX |
|---|---|---|---|---|---|---|---|
| ctl (bd_link_ctl) | 46 | 2800.8 ns | 24.822 | DONE, 0 warnings | 10/10 | PASS 10/10 | PASS 10/10 |
| dctl1 (bd_link_dc, LDN=1) | 41 | 2779.9 ns | 24.536 | DONE, 0 warnings | 10/10 | PASS 10/10 | PASS 10/10 |
| dctl1 - ctl | -5 | -0.74 % | -0.286 ns (-1.15 %) | | | | |

- This is a single seed, so it is not a result by the house rule (at least 4 seeds). s2-s4 are in the farm draft
  (keep/farm, NOT filed). Locally, ship dctl1 s2 was started at 02:29 (section 5e).
- Where the -0.29 ns comes from: route scatter in the sized line, not the cell.
  - On the dctl1 placement the rule sized uxori15's line at 41 elements, against 46 on the shipped control. Its binding
    row is A'j at another consumer's latch, ulink_n152__0, so it is not set by the dc stage.
  - Measured in the dumps (keep/linedelay.py), the line is 10.753 ns against 12.000 ns, 1.25 ns shorter.
  - The line is on the loop's cycle. With 1.25 ns of line removed, the route is only 0.29 ns faster per iteration, so
    the controller and the rest of the route cost about +0.96 ns per iteration on this pair. The equal-lines mechanism
    check gives +0.21 ns (5b).
- Against the decision rule (PREDICTION.md):
  - mean > -2 % means REJECT;
  - the one seed is -0.74 % (kernel-only) and -1.15 % (per iteration), both above -2 %;
  - adoption needed a mean of -5 % or better, with every seed faster.
  - Four seeds would have to average below -5 % for the decision to change, while the line-scatter-corrected cost is
    positive.

### 5b. Mechanism check, EQUAL LINES (both arms at s1's ship sizes, UXORI15 46; not signed off by the rule)
| equal lines | ctl s1 | dctl s1 (LDN=0) | ctl s1002 | dctl s1002 |
|---|---|---|---|---|
| kernel-only sum | 2905.6 ns | 2927.4 ns (+0.75 %) | 2759.8 ns | 3003.7 ns (+8.84 %) |
| ns / iteration | 25.810 | 26.022 (+0.21 ns, +0.82 %) | 24.356 | 26.881 (+2.53 ns, +10.4 %) |
| uxori15 line (dump, linedelay.py) | 13.180 | 13.114 | 12.702 | 12.694 |
| meas / FAST_MIN / SLOW_MAX | 10/10, PASS, PASS | 10/10, PASS, PASS | 10/10, PASS, PASS | 10/10, PASS, PASS |

- A fresh route at fixed sizes is not rule-clean for either arm. At band 0.20, ctl s1 has negatives A6, E12, I4, and
  ctl s1002 has A10, E22, H1, I4.
- Two seeds give a mean of +5.6 % per iteration (range +0.8 to +10.4 %) and +4.8 % kernel-only. The line delay is
  the same in both arms of each seed (above), so the s1002 gap of +2.5 ns lies elsewhere on the cycle. It is OUTSIDE
  the 22:16 prediction's range of -0.4 to +1.6 ns: a prediction miss, on an unsigned route. These routes are not
  rule-clean for either arm, and the two control seeds alone differ by 1.45 ns per iteration. The event graph
  (sec 1) still says decoupling cannot shorten this cycle, and no seed was faster.

### 5c. Failing control (UXORI15 16, below what the line needs; both arms on their own route, no sizer)
| UXORI15 = 16 | answers (meas) | FAST_MIN | SLOW_MAX | capture.py at B0 |
|---|---|---|---|---|
| ctl | OK 10/10 | PASS 10/10 | PASS 10/10 | (Muller: n/a) |
| dctl (LDN=0) | FAIL 6/10 (vectors 3, 4, 5, 7) | FAIL 6/10 | FAIL 6/10 | 62 of 184 closes with Q moving after the close; min margin 1 ps |

- The dc stage's capture race is real and the GLS judge catches it at every corner. The Muller arm tolerates the same
  short line in GLS, because its latch follows D until the downstream handshake.
- At UXORI15 = 46 the dc latch's dynamic margin is min 6.69 ns (dc_ship_dctl_s1), and 4.02 ns on the shipped dctl1 route.
- The static rule flags UXORI15 = 16 on both arms: uxori15 a -10999 ps, PAD to 56. Rule K alone does NOT flag it: on
  that route K is +29 ps. K pairs the request and the data at their own drivers, so data that arrives late from
  upstream is rule A's to catch, and rule A catches it.

### 5d. The dc stage's own rules on every route (tighten.py via corner_audit; margins after the audit's guard)
The guard here is max(3 % of t_data, 50 ps); the 0.90 / 1.10 guards act on rules E and J. The eq routes use my
corner_audit run with the flow's main knobs. The ship route uses the sizer's last round, with the spec's ENV.

| route (band) | K at B0 | L at B0 | H at B0 | H at B1 | I at B1 |
|---|---|---|---|---|---|
| eq s1, LDN=0 (0.20 / 0.31) | -97 / -116 | -145 / -157 | +2717 / +2984 | +222 / +241 | -108 / -246 |
| eq s1 u16, LDN=0 | +29 / +32 | +474 / +557 | +1972 / +2204 | +591 / +639 | +71 / -60 |
| ship s1 dctl1, LDN=1 | +309 / +322 | +677 / +785 | +2910 / +3209 | +864 / +946 | +396 / +195 |

- K and L change sign from route to route. September saw the same: K short on most links over 4 seeds. Neither has a
  line the sizer can move. L is fixed by LDN (a cell parameter, set by hand here). K is left to the placement; it was
  short on one of these three routes.
- formal A112:
  - B1's rule H row is priced through B0's ult (keep/hpath.py, on the ship route's last-round SDF at 0.20): B1's C fall
    -> ult/A3 671 -> ult/O6 732 -> B0's latch enable 1020 -> B0's latch O6 1081 -> B1's D 1643 ps, against t_en 729.
    That is a real margin of +864 ps (+946 at 0.31), and on the eq s1 route it is only +222.
  - LTA (B0's lt falls before B0's a falls again) is measured by NO static rule. Its dynamic margin in the meas dumps
    (keep/dcrace.py; driver times, one dump each) is min 6.50 ns (ship), 5.84 ns (eq s1) and 5.76 ns (u16).
- Not measured: PW (an enable wire delivers both edges in order; physical) and the LUT's internal glitch-freedom
  (assumed; no GLS can check it).

### 5e. Not finished when the helper stopped (03:19 UTC; coordinator: wind down, start nothing new)
- ship dctl1 s2 (seed 1002), results/ds_dctl1_s1002 = $WD/routes/ds_dctl1_s1002/. It is the in-place sizer plus the
  checks, unattended; its ETA was about 04:50 UTC (sizer r1 short 40, r2 short 3). There is no local ship ctl s2, so
  it gives sign-off and correctness on a second placement, not a speed pair. Its control at ship is the farm's (dctl_ab
  task 6) or kwin's ship re-time of varshift x4 s2, if that uses the same corner and kwin.py's window.
- eq dctl 1002: its corner_audit at 0.31 was still running; everything else in 5b is final.

### 6. What is NOT shown
- No 4-seed figure as shipped: there is one seed. The decision rule needs the farm draft (keep/farm, 18 tasks, NOT
  filed).
- Only varshift. quadrec and countloop were not tried: varshift gave no reason to.
- No board, and no Monte Carlo. The corners are GLS at meas / FAST_MIN / SLOW_MAX plus the rule at 0.20 / 0.31.
- No RTL or SI run of the LDN=1 emission (only routed GLS). LTA and PW have no static check.
- Rule K has no sizable line: its sign is the placement's.
