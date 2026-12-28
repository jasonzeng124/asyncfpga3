## Q-POLF (helper polf, 2026-12-24): is rule F's polarity-aware t_back a lower bound? (for research/ONCALL/formal.md)

**Rule F** (cells/verify/tighten.py audit_fastfall) gates every FASTFALL line X on

    t_flush + guard <= t_exit + t_back

- t_back must be a LOWER BOUND on the time from the FALL of X's tail to the next RISE of X's input `src`.
- HEAD computes t_back = shortest_to(edges, tail, src): the shortest path over every arc of the routed graph, with no
  transition polarity, through state nodes and cycles.
- The patch (patches/polf_rule_f_polarity.patch) computes t_back = shortest_to_pol(edges, back, tail, FALL, src, RISE,
  unate), a Dijkstra over (pin, polarity) states.
  - **Wire arc:** keeps the polarity.
  - **LUT arc:** maps the polarity by the cell's unateness in that input (`arc_unateness`). The unateness is read from
    the routed JSON's INIT through X_ORIG_PORT_A<k>. A binate or unknown input, or a cell with no INIT, yields both
    polarities, and the min is taken over both.
  - **FASTFALL side tap** (into g[i>=1] of a bd_delay FASTFALL / bd_delay_gated: g = s AND tap): relaxed only on a FALL.
  - **FASTRISE side tap** (a Muller link's `.uack`: g = s OR tap): relaxed only on a RISE.
  - **Delay element on the polarity its tap does not carry** (the transition comes down the chain): the element's own
    arc is read as the min over its live input arcs.
  - **Every arc** is read through tighten.arc_later. That is the corner's MIN in the sign-off (signoff_audit.install_twin).

The argument is in ARGUMENT.md. Its premises:

- **P1** (rule F's own, shared with HEAD): src cannot rise again unless the tail's fall has propagated through a chain
  of dependent transitions to src.
- **P2** (unateness): along such a chain, a hop through a LUT input on which the cell's function is positive (negative)
  unate keeps (flips) the polarity. A wire keeps it.
- **P3** (FASTRISE filled): when a FASTRISE line's input falls, every element's chain input is already high.
- **P3'** (FASTFALL drained): when a FASTFALL line's input rises, every element's chain input is already low. This is
  rule F for that line, by induction on the first violation in time.
- **P4** (no hazards): every transition on the chain is a protocol transition. No opposite-polarity glitch of a unate
  LUT is part of the chain.
- **P5** (arcs): every arc read is at most the real delay at the corner. This is shared with every walk of the
  sign-off.

**QUESTIONS**

1. Are P1-P5 enough for shortest_to_pol(tail FALL -> src RISE) to be a lower bound on the time from the tail's fall to
   src's next rise, in every structure bdc emits? In particular, is the element-arc rule (min over live input arcs on
   the chain-forced polarity) sufficient for both delay semantics:
   - the per-input port delay before the function (a LUT mux tree);
   - SDF IOPATH per-cause scheduling (the simulator)?

2. **P3 is checked by no rule today.** Timing.early_fall already assumes it, and through it rules I, Ix, A's t_exit and
   F's t_exit do too. The patch makes rule F's t_back rely on it as well, wherever the walk crosses an ack line on its
   fall. That includes the case that motivated it: if_loop_3's n30.uack, crossed by the divider's F row.
   - The census measures P3 as rule F's mirror on every route. For each FASTRISE line: every element's latest rise
     (and the ripple-in-flight term) against t_exit_R + shortest_to_pol(tail RISE -> src FALL). Results are in
     census/CENSUS.txt section P3.
   - Results: on 128 rcache routes, 834 of 915 lines are measured at SLOW, min +1038 ps; 759 at FAST, min +474 ps.
     None is below 0.
   - 81 lines are "no path back", even blind. These are entry links fed by the clocked bridge. ARGUMENT.md 4(e)
     shows that no rule F walk can cross such a line: if one did, the line's tail would reach its own src through
     F's line.
   - Is that mirror the right statement of P3? Should it become a gating row (rule F', sized like F, with the same
     code and the polarities swapped) before the patch gates?
   - Is the cycle argument of ARGUMENT.md 4(e) right? It says that no F walk crosses a line whose P3 cannot be
     measured ("no path back": an ack line whose sender is the clocked bridge). If it is wrong, the patch credits the
     full chain at such a line on a premise that is not established there.

3. **P4.** Is "no hazard on the handshake's dependency chain" already implied by the library's existing assumptions?
   Those are the C-elements' and delay lines' single-input-change behaviour, and the four-phase protocol's
   correctness. If not, which cells can produce an opposite-polarity pulse on a request or acknowledge, and does any
   such pulse reach a FASTRISE or FASTFALL line? Note that a FASTRISE line filters any low pulse shorter than its
   ripple, given P3.

4. **Unknown polarity.** Is it safe that an arc missing from the unate map yields BOTH polarities? Is anything lost
   where the routed JSON is absent? (The walk is then polarity-blind past the first cell, so it is never longer than
   HEAD by more than the forced-element re-pricing, which only lowers it.)

5. **The other blind must-be-later walks** (ARGUMENT.md section 5). Is it right to leave each of them polarity-blind?
   - corner_audit _ackcut_checks R's L and A's tail -> C (A119);
   - hold_delta (A115 Q3 / A116, raw arcs);
   - early_any.

**What to prove:** for every routed netlist built from cells/rtl and bdc's emitted cells, under P1-P5, the following
holds for every causal chain c of transitions from (tail, FALL) to (src, RISE):

    shortest_to_pol(tail, FALL, src, RISE) <= delay(c)

And the refinement claim: the patched value is at least HEAD's shortest_to on the same arcs, except at forced delay
elements, where it is lower by at most the spread of that element's live input arcs.
