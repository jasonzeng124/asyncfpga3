# divack: the divider's acknowledge through its hold cell (helper divack, 2026-12-22 03:3x-10:3x UTC; NOT filed)

**Problem.** if_loop_3's mux3 line is 441 elements (~120 ns, crossed on both edges, 96 % of every trip) because rule A'm
sizes it from a path out of link n30's node, through n30's own acknowledge (the divider udivsi0's z_ack), uhold, the
264-link enable chain, the datapath and back into n30's latch (research/data/validation/trace/if_loop_3/REPORT.md).
formal A103: that path is false if and only if the "uhold race" holds (z_ack's rise reaches uhold before the joined
fall it causes, through bd_join returning z_ack to both senders). No rule times it; it held by +606..+2218 ps guarded
at meas on the 4 routes, and -297 ps under FAST_MIN loop / SLOW_MAX wire on one die.

## 1. The change (divack.patch, part 1: bdc/compute.py, div_datapath and emit_unit)

`uhold` becomes ONE fractured LUT6_2 (I5 tied high, I2-I4 tied low, as every fractured cell in cells/rtl):
- O5 = I0 | I1 = joined | z_ack = tp[0], the hold (the old LUT2's function, INIT 4'he);
- O6 = I1 = z_ack, named `join_ack`, which bd_join now returns to the senders (`.ack(join_ack)`) instead of z_ack.

INIT 64'hCCCC_CCCC_EEEE_EEEE (O5 = INIT[31:0] = EEEE_EEEE, O6 = INIT[63:32] = CCCC_CCCC, cells/docs/LIBRARY.md's
convention). The divider is the only unit that changes; every other unit's bd_join still reads z_ack.

**Why the race now holds by construction.** The two halves read the site's SAME input pins. The senders see the ack's
rise only through O6, i.e. after it is at uhold's own I1 pin; joined can fall only after both senders' controllers saw
it (C(req_in, ~ack)). So when joined's fall reaches I0, I1 is already 1 at the same physical pin and O5 = I0 | I1 holds.
No wire is raced against a loop any more. What remains is the intra-site fork (one pin, two LUT halves): the same
assumption the library's link controller (bd_c2n_split, the hold loop on O5) and every fractured cell already makes,
and O5 switching between two equal entries when I0 falls (a single-input change that leaves the output at 1).

**Why every other property is kept.**
- *The enable chain.* tp[0] is the same function of the same two nets (joined | z_ack); tp[i] = tp[i-1] & tp[0] still
  rises one link at a time from the join's rise and falls all at once when the acknowledge falls.
- *The hold of the operands.* The senders hold their data from req-rise until THEIR ack falls. Their ack is now z_ack
  one LUT (O6 IOPATH, ~124 ps at meas on xc7z010) and one net later, on both edges: the window only gets longer; the
  four-phase order is unchanged (O6 = I1).
- *The return to zero.* tp[0] still falls only when both joined and z_ack are 0 at uhold's pins, i.e. after the
  acknowledge falls, which follows the consumer's node falling; rule H at the consumer still times the zeroing path
  (the model needs RT_H_N30 still, below). The dip that A103's counterexample shows (joined's fall first) cannot occur.
- *Rule A at the divider.* The data cone still starts at the join; O5's IOPATH is up to ~30 ps slower than a LUT's O6
  (tighten.py's bd_c2n_split note), which rule A measures on the route as before. No line is sized on a premise.
- *Area.* The LUT2 site becomes one fractured LUT6_2 site: still one site.

## 2. The check (il3_ackhold.py; outputs il3_ackhold_{lut2,lut62,lut3z}.out)

formal's il3_ackpath.py (origin/claude/formal formal/tools-A/falsepath/, exhaustive interleaving search, unbounded delay
on every element and wire branch, no isochronic fork except one element reading another directly), copied unchanged
except for a UHOLD variant switch:

| variant | run | states | result |
|---|---|---|---|
| lut62 (this change) | RT_A_DIV + RT_H_N30, **without RT_UHOLD** | 66624 | **clean**; no deadlock; n30's c rises and falls from every state |
| lut62 | without RT_H_N30 | 86656 | P1 (rule H still needed: the hold race at c = 0) |
| lut62 | negative control, without RT_A_DIV | 5636096 | P1, P2 (the model can fail) |
| lut2 (today) | A103's six runs | as A103 | without RT_UHOLD: P1, P2 (29-firing counterexample); all six as A103 |
| lut3z (formal's LUT3 option on today's line) | without RT_UHOLD | 618112 | **P1, P2**: z_req's gated fall (BDC_FASTFALL=1, bd_delay_gated, gate = joined) and z_req's own wire into uhold are a race too |

So formal's LUT3 option is not by construction in a fast-fall build (z_req falls one LUT after joined); it would be
only with an ungated divider line, which pays the line on the return (~100 ns a divide). The LUT6_2 needs neither.

## 3. Which kernels change (emission; em_divack.sh, the flow's bdc env, line 1 of kernel.v ignored)

All 162 fixtures (cloud/fixtures frontend / _u4 / _p8; validation frontend / _u4 / _p8 / _u8): **9 change, 110 are
byte-identical, 43 are refused by both trees** (none newly refused or newly emitted). The 9 are exactly the fixtures
with a divider: digitdiv, digitsum, divmods, divmodu, test_divui (5 suite kernels; only digitdiv and digitsum are in the 37-kernel headline), if_loop_3 (cloud and validation copies),
prime, expint (refused at P&R in the validation table). covariance, path_profiling and trisolv have dividers but are
refused by both trees (LSQ / memory size). Each changed netlist differs in exactly the uhold line, the bd_join ack and
one wire declaration per divider (if_loop_3: 7 diff lines).

## 4. The rule exception (divack.patch, part 2: research/tools/corner_audit.py, ack_cut() and install_ackcut())

In every LONGEST (data / select) walk made from a link L's C node -- rule E's select walks in skew.main and the A' / A'm
data walks in rule_a_from_link (both skew.walk), and rule A'j's walks in rule_a_joined (walk_floor, which runs skew's
compiled loop or its own and never calls skew.walk) -- (install_ackcut wraps skew.walk AND walk_floor inside
corner_audit's worker after tighten has run, so skew.py itself is unchanged; the walk_floor half is formal's finding and
fix, A105 Q7, origin/claude/formal formal/tools-A/divack/aj_cut.diff: with skew.walk alone wrapped, prime's UCMPI4 was
still A'j-bound through n46's ack at 424 elements): scan every arc from one of L's own pins (reached
from c without crossing storage) into a pin outside L that reaches L's D pins without crossing storage (the (M) sites).
Leave those arcs out of the data walk ONLY IF:
1. there is at least one, and every one enters `<unit>.uhold$LUT5` (the O5 half of the new uhold);
2. the ack's source pin has no reader outside L but `<unit>.uhold$LUT5` and `<unit>.uhold$LUT6` (so the senders read it
   through O6 and nothing else reads it raw);
3. the routed JSON places both halves in one site (same SLICE and letter; cells/verify/fracture.py's test), and the ack
   enters both halves on ONE A-pin: the walk graph's sink pins into the two halves are the same pin name, and in the
   routed JSON that port of both halves carries the same net (formal A105 Q6, uhold_pins.py: so on 8/8 patched routes;
   checked so that the cut does not depend on nextpnr's pin fixups staying as read);
4. rule H has a row at L with margin >= 0 (tighten's H rows parsed in the same run).
Otherwise today's walk is kept (an old LUT2 uhold has no `$LUT5` half: refused). CA_ACKCUT=0 restores the old walks.
CA_DEBUG_FOREIGN logs `ACKCUT <site> at <c>: <reason>` (A' / A'm) and `ACKCUT-walk at <c>: <reason>` (every wrapped
walk; `ACKCUT-walk_floor at <c>` for A'j's) lines. Earliest (request) walks are never cut. Cut skew.walks bypass
CA_FAST's walk memo (computed fresh); cut walk_floors go through it under the cut graph's own fingerprint (fp_graph is
the walked graph's topology), with `_resume` dropped; A' / A'm's and A'j's per-site memo keys include which links the cut
may apply at (the H rows >= 0). **So the cut covers A' / A'm / A'j and E.**
Why rule E too (amscan, relayed 04:0x UTC): the shape appears in exactly two kernels over 235 shipped routes --
if_loop_3 n30 -> mux3 (rule A'm, UMUX3) and prime n46 -> muli1 / subi0 / cmpi4 -> the cond_br selects (rule E at
cond_br12..15, launch ulink_n46, select 106377 ps against request 13462 ps on prime s1 round 1; UCMPI4 shipped at
493-525 elements, 128-135 ns, half the period on all 4 seeds). digitdiv / digitsum feed fork7, whose outputs are links:
the ack crosses storage there and (M) holds automatically.

## 5. Local checks (2026-12-22 03:44-04:36 UTC; nextpnr 8eb763d9512916cd = npnr_a18, toolchain.sh run by vbuild.sh)

- **The rule on an OLD-uhold route does nothing** (negctl_oldhold.txt): if_loop_3 s1 x2 round-1 route of another arm
  (LUT2 uhold), 0.31 corner SDF: the scan finds exactly one ack site in the design (n30 -> udivsi0.uhold/A5), refuses
  it ("not a proven-masked cell"); mux3's A'm row is unchanged, data 105109 ps, margin -105476 (= that sizer's own
  row). Every other launch: "no ack site (through storage only)".
- **Rule E, OLD uhold** (negctl_prime_ruleE.txt): prime s1 x2 round 1 (amscan's route), 0.31: the wrapped walk from
  ulink_n46 is refused at udivui0.uhold/A5; cond_br12..15's E rows stay at -95 ns; with CA_ACKCUT=0 all 157 margins are
  identical.
- **The full flow with divack.patch, if_loop_3 s1 x2** (vbuild.sh's path from a private worktree with the patch
  COMMITTED locally; task.txt: "flow v30 at a64f373787", nextpnr 8eb763d9512916cd; corner_audit read from that
  worktree, which held the final patch 0805b05ea3 from before round 1's audit; bdc identical in all three commits):
  - routed uhold halves in one site (SLICE_X33Y34 A6LUT / A5LUT), INITs CCCC_CCCC / EEEE_EEEE;
  - round 1 (il3_s1_r1/): mux3's A'm row from ulink_n30: **data 2155 ps** at 0.31 (1907 at 0.20), margin +156 / +305 at
    6 links (formal A103 predicted 1.9-2.2 ns with the uack cut); mux3's E rows +587 / +590;
  - rounds 2-3: mux3 stays at **6 links, bound by A'm (the ~2 ns path)**, 151 / 45 ps left; UDIVSI0 by its own rule A
    at 409 (v30 shipped 406); kernel elements 901 -> 658 -> 661 (v30's shipped route: 1125).
  - result (06:03 UTC; local wall 2:09): `status=PASS draws=4/4 P=38882 trims=0 sdf=3665a806 rule=clean
    bits=EQUIVALENT ffmux-clean lat_call_sum_ns=24678 nvec=10 P_slowmax=74047 P_meas=38250`; against v30's build
    (val_build_s1/17: P=244378, lat_call_sum_ns=146376, P_slowmax=496628, P_meas=249868): **lat_call_sum_ns 0.169**,
    P 0.159, P_slowmax 0.149, P_meas 0.153. Final UMUX3 6 (v30 441), A'm-bound (151 / 45 ps left at 0.31 / 0.20);
    UDIVSI0 409 (v30 406), own rule A. Draws (v30's 4 draw seeds, m50): PASS 10/10 each, cycles 4206 / 4402 / 3980 /
    4220 (v30 24458 / 26056 / 23180 / 24836), no runts.
  - corner GLS of the shipped route (fidelity netlist from the bitstream, 10 vectors, every odata = the C's): FAST_MIN
    (p_corner.sh B:x:0,c:0,f:0,ff:0,r:0,ch:0) P=27589 EQUIVALENT; meas P=38250 and slowmax P=74047 EQUIVALENT (the flow's).
  - rule margins at FAST_MIN / meas / slowmax with every arc at the corner, the flow's rule knobs and GUARD_LO / GUARD_HI
    (0.772 / 1.155) for E / J: the changed line's own row (A'm umux3 via the cut) +161 / +318 / +821 ps; the first to
    fail on mux3 is rule E at umux3.uj0 (mux3's select from link n38__0 against its request, upstream of UMUX3's line)
    at FAST_MIN, **+3 ps** (+337 unguarded); then uj1 +25. Elsewhere on the route (not mux3, the divider or n30) E rows
    at ucond_br3/4/6, umux0/2/4/6 are already negative under these guards (down to -231 ps at slowmax), and at FAST_MIN
    the memory rows C (uco, -587..-517) and B (uram, -323..-192): the flow sizes E to 0.90 / 1.10, and v30's route of
    the same kernel has the same E-bound select lines with 1-261 ps left at that guard (the patched route: 14-264),
    so the same rows are expected negative on v30's route too -- not measured (no v30 route on disk).
- **Positive test and hand-edited control on that round-1 route** (poscheck_il3_r1.txt): as built, the cut applies
  ("cut 1 arc(s) into udivsi0.uhold$LUT5"), A'm data 2155 ps; with the routed JSON hand-edited to put uhold$LUT5 in
  another slice, the cut is refused and the row is back to data 107377 ps, margin -108223 (the line would keep today's
  size).
- bdc/test_compute.py's divider cases (divsi / divui / remsi / remui, widths 1-32) pass with the new uhold (the
  combinational half only).
- **The walk_floor (A'j) half and the one-A-pin check (06:2x-06:5x UTC, aj/ scripts: auto_size.sh rule()'s
  corner_audit command with prime_s1.spec's ENV, CA_FAST memo on):**
  - prime s1 x2, my patched route built with UCMPI4 424 (first patch): first patch vs this one differ in exactly ONE
    line: UCMPI4 at 0.20 367 (A'j ucmpi4) -> 46 (E ucond_br14), at 0.31 418 (A'j, 101 ps left) -> 50 (E ucond_br14,
    219 ps left); kernel links proposed 962 -> 594 (0.31). The A'j row it removes: launch ulink_n46, data 104514 ps
    through n46's ack, the divider array and n46's latch to ucond_br14's select. CA_DEBUG_FOREIGN: "ACKCUT-walk_floor at
    ulink_n46...: cut 1 arc(s) into udivui0.uhold$LUT5" in the base run and its 70 sensitivity runs.
  - OLD uhold (amscan's v30 prime s1 round-1 route), ACKCUT on vs CA_ACKCUT=0: lines.tsv and negative_sized.tsv
    byte-identical; UCMPI4 31 -> 926 for E ucond_br12 (v30's own round 1).
  - the one-A-pin condition (formal's uhold_pins.py): if_loop_3 s1 (udivsi0, SLICE_X33Y34, ack n29_ack on A5 of
    both halves), prime s1 (udivui0, SLICE_X16Y50, A5), test_divui s1 (udivui0, SLICE_X18Y41, A4): same slot, one
    shared A-pin, one routed pin wire.
- **The full flow with divack.patch v2, prime s1 x2** (06:45-10:30 UTC, local wall 3:49, v30 farm 5:05; private
  worktree at 12ea26fb68 = flow v30 + this patch committed locally; task.txt "flow v30 at 12ea26fb68", nextpnr
  8eb763d9512916cd, toolchain.sh all ok):
  - result: `status=PASS draws=4/4 P=142330 P_untrimmed=143959 trims=4 luts=4082 sdf=cce83a25 rule=clean
    bits=EQUIVALENT ffmux-clean lat_call_sum_ns=286350 nvec=12 P_slowmax=286652 P_meas=144651`; against v30's build
    (val_build_s1/2: lat_call_sum_ns 522762, P 258355, P_slowmax 524300, P_meas 263564, luts 4556): **lat_call_sum_ns
    0.548**, P 0.551, P_slowmax 0.547, P_meas 0.549. pc_meas / pc_slowmax odata 12/12 = exp.txt.
  - sizer: UCMPI4 31 -> 70 -> 47 -> 50, bound by E ucond_br14 (launch ulink_n36__1; 204 / 127 ps left at 0.31 / 0.20);
    UDIVUI0 372 (own rule A; v30 371); built sizes sum 601 (v30's shipped route 1070). v30 shipped UCMPI4 515.
  - final it-0 route su_prime_1_0 (sdf cce83a25): P=142330 EQUIVALENT (v30 258355: **0.551**); untrimmed 143959 (v30
    263059: 0.547). FAST_MIN GLS (p_corner.sh B:x:0,...): P=102271 EQUIVALENT, 12/12 odata = the C's (trial division).
  - draws (v30's 4 draw seeds, m50): PASS 12/12 EQUIVALENT each, cycles 48999 / 46692 / 44822 / 51797 (mean 48078,
    -6.8 % / +7.7 %), v30 88677 / 85820 / 81360 / 93596: per draw 0.553 / 0.544 / 0.551 / 0.553; no runts (narrowest
    pulse 4214 ps).
  - rule margins at FAST_MIN / meas / slowmax (every arc at the corner, the flow's knobs, E / J at GUARD_LO / GUARD_HI):
    no row is launched at ulink_n46 at any corner (the cut acts). UCMPI4's bound, E ucond_br14: **-1493** / -989 /
    +1289 ps (raw +2540 at FAST_MIN); A'j ucmpi4 +2270 / +4200 / +11195; H n46 +361 / +671 / +1696; A udivui0 +7415 /
    +12727 / +30631. So the shortened line's first failing margin is E ucond_br14 at FAST_MIN, -1493 ps under
    GUARD_LO / GUARD_HI (the flow sizes E at 0.90 / 1.10, where it has 127-204 ps). ucond_br12..15 (same launch, request
    through UCMPI4's line) are -1251..-1493: in v30 these rows had UCMPI4's 515 elements in the request, so **the arm
    adds 4 rows** to the class of flow-guard-sized E rows that go negative under GUARD_LO / GUARD_HI. That class exists
    without divack on the same route: ucond_br9..11 (launch ulink_n31__2, line UCMPI3, 41 here, 39 in v30) -1376..
    -1542 at FAST_MIN (the route's worst, ucond_br11), -806..-1051 at meas; ucond_br4/6/7/8 and umux0/1 -16..-413 at
    every corner. Not measured on v30's route (no v30 SDF on disk). The FAST_MIN GLS above passes with them.

## 6. The A/B (prepared, NOT filed): divack_ab.sh (body), tasks.txt, request research/cluster/requests/divack_ab.sh

- **Kernels, chosen before any arm result:** every kernel whose emission changes and that the flow builds: digitdiv,
  digitsum, divmods, divmodu, test_divui (set h), if_loop_3, prime (set v). 7 is few: no sampling. Seeds 1-4: 28 arm
  tasks (1-28) and 28 ctl tasks (29-56; first 7 = seed 1, then 36-44 and 45-56 added 06:1x / 08:2x UTC). divmods, divmodu and
  test_divui are suite kernels but NOT in the 37-kernel headline (no row in headline38/ours_v30.tsv; newest farm results
  flow v18, suite13t_s5a_v18_1a): no v30 record, so tasks 36-44 (added 06:1x UTC, before any A/B result) build their ctl on seeds 2-4 too and
  their ratio is arm / ctl of this request.
- **Arm:** the checkout's per-kernel step (suite_x4.sh) with divack.patch COMMITTED in a private worktree of the task
  (ffm_ab.sh's mechanism); built_from.txt records the lane head, the uhold / ack_cut lines and the LUT6_2 uhold count.
- **Control (changed 08:2x UTC, before any A/B result): every (kernel, seed) has a ctl task built from the SAME checkout
  without the patch** (tasks 29-56: 28 ctl for 28 dvk), and the ratio is dvk / ctl of this request. Why: HEAD already
  has M3 (fcb428e871) and will likely have ffm (memory fast fall) when this is filed; ffm alone takes if_loop_3 to
  0.553 / 0.591 of v30 (ffm_ab2 s1 / s4), so against v30's records divack would be credited with ffm's gain. v30's
  records stay a secondary reference (does a ctl reproduce v30 where nothing it builds changed?).
- **Emission check (08:2x UTC, em_divack.sh, the flow's BDC env; em_ffm.txt):** v30 (00e44cfee0) vs HEAD 83e469f2db
  (M3): all 7 kernels byte-identical. HEAD vs HEAD + ffm.patch: only **if_loop_3** changes (prime and the five suite
  dividers have no memory port, so they already had the fast fall). HEAD + ffm vs HEAD + ffm + divack.patch v2: all 7
  change, as many LUT6_2 uholds as dividers (divmods 2); divack.patch applies cleanly on HEAD and on HEAD + ffm (ffm
  touches bdc/emit.py only). So the same-checkout ctl is needed for if_loop_3 for certain; the other 6 have it too
  (simpler, and it also covers non-bdc flow changes since v30). Minimal alternative if farm time matters: drop tasks
  45-50 and 54-56 and judge digitdiv / digitsum / prime s2-4 against v30's records (their emission is v30's).
- The body accepts either fast-fall line in bdc/emit.py (v30's `not _auto.has_memory(func)` or ffm's `True`) and
  writes which one into task.txt ("bdc fast fall v30 / ffm"); every other flow-v30 code check is unchanged.

### PREDICTION (2026-12-22 04:0x UTC, before any arm result; ratio = arm / control lat_call_sum_ns, per kernel the geomean
over 4 seeds)

| kernels | ratio predicted (range) | why |
|---|---|---|
| if_loop_3 | 0.30 (0.15-0.60) vs v30; vs an ffm ctl see RESTATED below | mux3's A'm row through n30's ack is cut; mux3 is then sized by its other rows (rule A ~1 element, E). vtrace's estimate (b): no-divide trip ~37 ns, divide trip ~125 ns, against ~250 ns today; call overhead and re-placement not in it |
| prime | ~~0.65 (0.50-0.95)~~ superseded, see AMENDED below | UCMPI4 (493-525 elements, ~50 % of the period) is E-bound through n46's ack into the divider's uhold, which the cut removes from rule E's select walk; what binds UCMPI4 next is not known (wider range) |
| digitdiv, digitsum, divmods, divmodu, test_divui | 1.00 (0.99-1.01) each | their dividers feed forks / links, not a mux's data (amscan divmux); the senders' ack gains one LUT + one net (~0.3-0.6 ns) of a ~100+ ns divide |

**AMENDED for prime (2026-12-22 06:4x UTC, before any build with the corrected patch; the if_loop_3 row and the five
are unchanged):** prime **0.55 (0.40-0.80)**. Why changed: the first patch (skew.walk only) left UCMPI4 A'j-bound through
n46's ack (my prime s1 x2 sizer rounds with it: 31 -> 777 -> 424 -> 418, v30 shipped 515; formal A105: 424 / 423 / 433
on s1 / s2 / s4 round 2), i.e. ~0.9. With the walk_floor cut the rule step on that route gives UCMPI4 50 (E-bound at
cond_br14), 515 -> ~50 elements, ~115 ns off a ~258 ns period whose divider line (UDIVUI0 ~371, ~98 ns) and UCMPI4 sit in
series on the loop (n46 is the divider's output link and cmpi4's operand), so ~0.55 if nothing else binds after
re-placement; wide range because what binds next is not known. The 0.65 row above is the superseded prediction.

**RESTATED for if_loop_3 against a same-checkout ctl (2026-12-22 08:2x UTC; NOT blind: made after the s1 pilot on v30's
base, lat_call_sum_ns 24678 = 0.169 of v30's 146376):** with ffm landed, **0.30 (0.20-0.45)**; without ffm (ctl = v30's
flow), **0.17 (0.12-0.30)**. Why: the cut takes UMUX3 itself from ~441 to ~6 elements; ffm's gain on if_loop_3 is that
the critical cycle crosses umux3's chain once instead of twice (882 -> 453 elements on the cycle), which is worth almost
nothing once the chain is 6 elements, so the arm with ffm should land near the pilot's ~24.7 us (maybe a little lower,
if ffm's fast falls help elsewhere on the cycle) against an ffm ctl of ~81-86 us (ffm_ab2 s1 80988, s4 86142):
24.7 / 81-86 ~ 0.29-0.30. Seeds 2-4 have no pilot; the range is wide for them.

Correctness, every task: status PASS, bits EQUIVALENT, rule clean wherever the control is.

**Decision rule (fixed now):** adopted if (1) no (kernel, seed) loses PASS, EQUIVALENT or a clean rule against its
control, and (2) no kernel's 4-seed geomean ratio is above 1.03. A gain is not required (owner 02:00: the change
removes a race no rule times and a line paid on every trip for a path that cannot occur). If adopted, if_loop_3's
shortened mux3 line also needs the routed GLS at the slow and fast corners with scatter and the draws (CLAUDE.md
"Delays") on the shipped routes before any number is quoted; and the board (a divider kernel on silicon) before the
"by construction" claim is called anything more than a model result.

## Not shown
- The board. The intra-site fork is assumed, as for every fractured cell in the library.
- Lean: nothing here is proved; il3_ackhold.py is an untrusted Python search over a 2-link, 1-stage model (A103's scope
  argument: every enable is a function of tp[0] alone).
- Other forms than x2 for the rule cut, and kernels whose ack sites are not this uhold.
- Whether any OTHER walk launched at a link's C node (outside skew.walk / walk_floor) crosses an ack into a uhold:
  found by hand twice (rule E, then A'j by formal). The walks in corner_audit / skew are skew.walk and walk_floor (both
  wrapped); tighten.py has its own walk() (its rows at these cells -- A as 'a', D -- are superseded by A' / A'j / E;
  H, F, B, C, ... are not data walks from a link's C node), not wrapped and not checked row by row.

## 7. RESULT (divack_ab 52 / 56 back, 2026-12-22 14:46 UTC): NOT ADOPTED as is -- both decision tests already fail
ab_pair_divack_ab_1446Z.txt = research/tools/ab_pair_ctl.py divack_ab research/data/divack (arm / same-checkout ctl;
every ctl that has a v30 record reproduces it: ab_judge.py REPRODUCES on 15 / 15). Submitted 10:41 at 2775b11804,
nextpnr 8eb763d9512916cd (task.txt). Still missing: prime s1 arm (task 25, restarted), prime s2-s4 ctl (54-56), and
divmods s3 arm (task 11 FAILED after 1 h 32 in the rule phase with no exit line: killed, a tool failure, not a result).
| kernel | arm / ctl per seed (s1-s4) | geomean | predicted |
|---|---|---|---|
| if_loop_3 | 0.169 / 0.162 / 0.163 / 0.171 | **0.166** | 0.17 (0.12-0.30) without ffm |
| prime | s2-s4 arm 287070 / 296532 / 286764 ns = 0.514 / 0.531 / 0.532 of v30 (their ctls running) | - | 0.55 (0.40-0.80) |
| digitdiv | 1.063 / 0.957 / 0.999 / 1.006 | 1.005 | 1.00 (0.99-1.01) |
| digitsum | 1.068 / 0.958 / 1.002 / 1.016 | 1.010 | 1.00 |
| divmods | 0.949 / 1.026 / - / 0.999 | 0.991 (3 seeds) | 1.00 |
| divmodu | 1.000 / 0.944 / 1.000 / 1.059 | 1.000 | 1.00 |
| test_divui | 1.080 / 1.000 / 1.083 / 1.033 | **1.049: ABOVE 1.03** | 1.00 (0.99-1.01) |
- **Test 1 fails: if_loop_3 s3 (task 23) ships rule=not-clean-unfixable**; its ctl (task 52) is clean. neg_1.txt:
  `A -120 bridge_i.udut.udivsi0 unfixable`. ca_1_0.31.txt: 377 links 107013 ps, req 108692, peak 105643, guard 3169.
  lines_1_0.31.txt: "PAD 377->378 ... STALL: bought +2 ps, undone": the data peak moves with the divider's own line.
  At it 0 the same row was -80 at 420 links. On every other arm and ctl route that row binds the line with 1-270 ps
  left and a pad that works.
- **A divack-only signature at the divider's join:** CERET_GATE NEG at udiv*0.ujoin's C-element on 4 / 28 arm
  placements and 0 / 28 ctl placements:
  - tasks 2 / 6 (digitdiv / digitsum s2): raw -33, guarded -576;
  - task 16 (divmodu s4): raw 56, guarded -657;
  - task 23: raw 473, guarded -104.
  The flow reseeded each time, so the shipped routes pass that gate. divack returns join_ack (O6 of the uhold
  LUT6_2) to the join's senders instead of z_ack. The join's return path now runs through the uhold site.
- **Test 2 fails: test_divui 1.049.** Its calls are ~1.8 us and the arm is 0 or +72 ns per seed. Not yet known
  whether that is quantization or the senders' later ack on every divide.
- **What this does NOT show:** the mechanism of either failure (helper divack3 is on it, launched 14:46 UTC). The if_loop_3
  gain is real on 4 / 4 seeds, but it is not shippable with an unfixable rule A row. No routed GLS of the shortened
  mux3 line at the slow / fast corners was run, and no board.

## 8. Why both tests failed (helper divack3, 2026-12-22 16:1x; research/data/divack3/README.md): tool artefacts and placement, not the circuit
- **Test 1 (if_loop_3 s3, rule A at udivsi0, "unfixable"):** this is tighten's own rule A; the ack cut does not
  touch it.
  - The latest data path is joined -> uhold O5 -> the 264-link chain -> mux8 (~105 ns).
  - corner_audit's verify step re-times the padded line arc by arc with `int(round(w*f))`. On a line this long, a
    1-link pad is credited +2 ps instead of ~+130. The stall rule (CA_PAD_STALL_PS=10) then undoes it and reports
    "unfixable".
  - The ctl has the same row: tasks 47 / 50, A -111 at udivui0, "+9 ps".
  - Fix: scale_exact.patch carries the rounding residual along the line. On a route that reproduces the failure, the
    pad verifies +72 ps and passes; every other line's proposal is unchanged there.
- **CERET NEG at the divider's join (arm 4/28):** ce_return times a joined -> O6 arc of the uhold LUT6_2 that does not
  exist, since O6 does not depend on that pin. Pruning such false arcs removes the 1748 ps "return" (il3 s1). On
  test_divui s1 the real return is 7061 ps, margin 6669. So raw -33 ps is not a race. This is inferred for the 4
  farm routes, which were not rebuilt. Fix: ceret_dead.patch.
- **Test 2 (test_divui 1.049):** real on those 4 routes. The cause is the divider line placed longer (+4.8 to +7.1 ns
  per seed), not the ack. Over 22 arm / ctl divider pairs the line is +1.3 ns (se 1.3), with no mechanism. The 1.03
  bar is ~1.3 sd on this tiny kernel: a ~20 % chance of a false fail.
- **The verdict stands:** NOT adopted as filed. Both decision tests failed, and the rule was fixed before the data. A
  new design is needed rather than a re-reading of this one.
- **v3** = divack v2 + the two tool fixes. The A/B is designed and NOT filed:
  - research/data/divack3/ (97 tasks: arms base / tools-only / dv3, seeds 5-8, test_divui 9-12, a replay of task 23);
  - PREDICTION written 15:22 UTC, before any v3 build;
  - the one local v3 task (test_divui s1): PASS, clean, EQUIVALENT, 1944 ns, the same as v2.
  - The tool fixes are opt-in env vars in the patches. Owner: no knobs. They are tool corrections, so they should
    land unconditionally, which is the point of the tools-only arm.
  - Held behind gendyn_a1 / a2 on the farm.
- **Scope of the rounding bug (research agent, git grep over every farm lines_*.txt, 16:2x):**
  - 1210 STALL undo lines in all, every one buying < 20 ps.
  - Only 16 are on lines of >= 200 elements, where `int(round(w*f))` per arc can swallow a 1-link pad: 15 at a
    divider's rule A row (udivui0 / udivsi0, 350-423 links) and 1 at a memory port's rule F (220 -> 280).
  - So the bug's reach is the dividers' long lines, plus one memory port.
  - The short-line stalls are not shown to be this bug: there the per-arc rounding is small against a link.

## 9. divack_ab done (18:10 UTC): final pairs, decision unchanged (NOT ADOPTED as is; divack3's v3 A/B is held)
- 55 of 56 tasks back. divmods s3's arm (task 11) FAILED in the 12:32Z preemption wave and is not rerun: v3 re-measures
  every kernel.
- All 4 prime seeds are now judged against same-checkout ctls (tasks 35, 54-56). Those ctls reproduce v30's
  val_build latencies.

  | prime seed | arm | ctl | ratio |
  |---|---|---|---|
  | s1 | 286350 | 522762 | 0.548 |
  | s2 | 287070 | 558708 | 0.514 |
  | s3 | 296532 | 558282 | 0.531 |
  | s4 | 286764 | 538662 | 0.532 |
  | geomean | | | 0.531 |

  The amended prediction was 0.55 (0.40-0.80).
- The other kernels, geomean over the seeds back (unchanged from section 7):

  | kernel | seeds | geomean | note |
  |---|---|---|---|
  | if_loop_3 | 4 | 0.166 | |
  | digitdiv | 4 | 1.005 | |
  | digitsum | 4 | 1.010 | |
  | divmods | 3 | 0.991 | |
  | divmodu | 4 | 1.000 | |
  | test_divui | 4 | 1.049 | above 1.03 |

- The two failed tests stand as in sections 7-8: if_loop_3 s3's rule is not clean (unfixable), and test_divui is at
  1.049. Section 8 traces both to tool artefacts and placement.
- The fix is divack3 (research/data/divack3), filed after gendyn_a2 / v are submitted.
- Pairs: ab_pair_divack_ab_done_1810Z.txt.
