# divack: the divider's acknowledge through its hold cell (helper divack, 2026-12-22 03:3x-05:00 UTC; NOT filed)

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
with a divider: digitdiv, digitsum, divmods, divmodu, test_divui (5 of the 37), if_loop_3 (cloud and validation copies),
prime, expint (refused at P&R in the validation table). covariance, path_profiling and trisolv have dividers but are
refused by both trees (LSQ / memory size). Each changed netlist differs in exactly the uhold line, the bd_join ack and
one wire declaration per divider (if_loop_3: 7 diff lines).

## 4. The rule exception (divack.patch, part 2: research/tools/corner_audit.py, ack_cut() and install_ackcut())

In every LONGEST (data / select) walk skew.walk makes from a link L's C node -- rule E's select walks in skew.main and
the A' / A'm data walks in rule_a_from_link -- (install_ackcut wraps skew.walk inside corner_audit's worker after tighten
has run, so skew.py itself is unchanged): scan every arc from one of L's own pins (reached
from c without crossing storage) into a pin outside L that reaches L's D pins without crossing storage (the (M) sites).
Leave those arcs out of the data walk ONLY IF:
1. there is at least one, and every one enters `<unit>.uhold$LUT5` (the O5 half of the new uhold);
2. the ack's source pin has no reader outside L but `<unit>.uhold$LUT5` and `<unit>.uhold$LUT6` (so the senders read it
   through O6 and nothing else reads it raw);
3. the routed JSON places both halves in one site (same SLICE and letter; cells/verify/fracture.py's test);
4. rule H has a row at L with margin >= 0 (tighten's H rows parsed in the same run).
Otherwise today's walk is kept (an old LUT2 uhold has no `$LUT5` half: refused). CA_ACKCUT=0 restores the old walks.
CA_DEBUG_FOREIGN logs `ACKCUT <site> at <c>: <reason>` (A' / A'm) and `ACKCUT-walk at <c>: <reason>` (every wrapped
walk) lines. Earliest (request) walks are never cut. Cut walks bypass CA_FAST's walk memo (computed fresh).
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
  - The flow had not finished at 04:36 UTC (the job ends 05:31 and /tmp is wiped): status, EQUIVALENT, rule, every
    audit, lat_call_sum_ns, the corner GLS and draws are NOT yet measured. See the helper's REPORT.md STATE.
- **Positive test and hand-edited control on that round-1 route** (poscheck_il3_r1.txt): as built, the cut applies
  ("cut 1 arc(s) into udivsi0.uhold$LUT5"), A'm data 2155 ps; with the routed JSON hand-edited to put uhold$LUT5 in
  another slice, the cut is refused and the row is back to data 107377 ps, margin -108223 (the line would keep today's
  size).
- bdc/test_compute.py's divider cases (divsi / divui / remsi / remui, widths 1-32) pass with the new uhold (the
  combinational half only).

## 6. The A/B (prepared, NOT filed): divack_ab.sh (body), tasks.txt, request research/cluster/requests/divack_ab.sh

- **Kernels, chosen before any arm result:** every kernel whose emission changes and that the flow builds: digitdiv,
  digitsum, divmods, divmodu, test_divui (set h), if_loop_3, prime (set v). 7 is few: no sampling. Seeds 1-4: 28 arm
  tasks; 7 ctl tasks (seed 1, no patch: does today's checkout rebuild v30's recorded build?).
- **Arm:** flow v30's per-kernel step (suite_x4.sh) with divack.patch COMMITTED in a private worktree of the task
  (ffm_ab.sh's mechanism); built_from.txt records the lane head, the uhold / ack_cut lines and the LUT6_2 uhold count.
- **Control figure:** lat_call_sum_ns of the v30 build task each shipped spec's header names (as ffm_ab2 pinned it).
- **Interaction:** ffm_ab2 (memory fast fall) also changes if_loop_3. Each A/B is judged against v30; whichever is
  adopted second re-times if_loop_3 on top of the first.

### PREDICTION (2026-12-22 04:0x UTC, before any arm result; ratio = arm / control lat_call_sum_ns, per kernel the geomean
over 4 seeds)

| kernels | ratio predicted (range) | why |
|---|---|---|
| if_loop_3 | 0.30 (0.15-0.60) | mux3's A'm row through n30's ack is cut; mux3 is then sized by its other rows (rule A ~1 element, E). vtrace's estimate (b): no-divide trip ~37 ns, divide trip ~125 ns, against ~250 ns today; call overhead and re-placement not in it |
| prime | 0.65 (0.50-0.95) | UCMPI4 (493-525 elements, ~50 % of the period) is E-bound through n46's ack into the divider's uhold, which the cut removes from rule E's select walk; what binds UCMPI4 next is not known (wider range) |
| digitdiv, digitsum, divmods, divmodu, test_divui | 1.00 (0.99-1.01) each | their dividers feed forks / links, not a mux's data (amscan divmux); the senders' ack gains one LUT + one net (~0.3-0.6 ns) of a ~100+ ns divide |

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
- Rule E's walk (section 4), other forms than x2 for the rule cut, and kernels whose ack sites are not this uhold.
