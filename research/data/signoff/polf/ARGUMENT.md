# Rule F's back walk by polarity: the argument (helper polf, 2026-12-24)

Patch: `patches/polf_rule_f_polarity.patch` (cells/verify/tighten.py only). It adds `arc_unateness()` and
`shortest_to_pol()`. In `audit_fastfall`, `t_back = shortest_to(edges, tail, src)` becomes
`shortest_to_pol(edges, back, tail, FALL, src, RISE, unate)`. Nothing else changes.

## 1. What rule F bounds

For a FASTFALL line X with input `src` (the net that drives every side tap) and tail `tail`:

    t_flush + guard <= t_reuse = t_exit + t_back

- `t_exit` is the tail's earliest fall after src falls. It is measured on early_fall, through X's own tap.
- `t_back` must be a LOWER BOUND on the time from that fall of the tail to the next RISE of src. It is a must-be-later
  term, so the sign-off reads it at the corner's MIN.
- HEAD computes t_back as the shortest path over every arc of the graph, with no polarity.

## 2. Which transition each hop of the back walk carries

The walk starts at the tail's FALL and ends at src's RISE. Between those, the polarity at a pin is fixed by how the
chain got there:

- **Wire** (net driver to sink): the polarity is kept. FPGA routing does not invert, and LUT inputs have no site
  inverters.
- **LUT arc** (input pin to output): the polarity follows the cell's unateness in that input. It is read from the
  routed netlist's INIT through the packer's X_ORIG_PORT_A<k> record, the same decode that false_arcs() uses for dead
  pins.
  - If f is positive unate in k, a rise of k can only raise the output. A dependency hop through k keeps the polarity.
  - If f is negative unate in k, the hop flips the polarity.
  - Examples from if_loop_3's r1 route: the Muller C-element is + on req_in and - on c_next. The station's done
    LUT5 half is - on its pin. A delay element (LUT1 2'h2, LUT2 4'h8 AND, 4'hE OR, trimmed 4'hC / 4'hA) is + on
    every live pin.
- **Anything else carries both polarities**, so the walk keeps both states and the min over them is taken. This
  covers:
  - a binate input (a latch enable, a mux select, an arbiter state, an XOR);
  - a physical pin whose X_ORIG_PORT record names no single logical port;
  - a cell with no INIT (FF, CARRY4, RAMB18E1, DSP48E1, MUXF7/8);
  - no routed netlist at all.
- **One-sided delay-line taps** (bd_latch.v bd_delay, bd_delay_gated):
  - A FASTFALL element is g[i] = s[i] AND tap. Its tap carries a fall. A rise must come down the chain (s[i]).
  - A FASTRISE element (a Muller link's `.uack`) is g[i] = s[i] OR tap. Its tap carries a rise. A fall must come down
    the chain.
  - On the chain-forced polarity, the element moves on its LAST input. The walk therefore reads that element's own arc
    as the SMALLEST of its live input arcs, not the chain pin's arc.
  - These are the same arc sets that Timing's early / early_fall tables already drop (fastfall_side_arcs /
    fastrise_side_arcs). Rules I, Ix, A's t_exit and F's own t_exit rely on them today.

**The finding (v341c part 3).** On if_loop_3 x2 s1, the divider line's tail falls. ulink_n30's C node falls (+ on
req_in). n30.uack must then FALL (that ack goes to the divider). Then udivsi0.uhold (+) and ulink_n27's c_next (-)
make n27's node RISE, then ujoin (+), then src RISES.
- Read on the r1 route with the patched code (`pathpol`, evidence/if3_r1/).
- HEAD's walk crosses n30.uack by its rise-only tap.
- The patched walk crosses it through every element.

**The RAM port's uco rows.** The uco tail falls. The ack join uackj (+) and the station's udone LUT6 (+) keep the fall.
udone's LUT5 half (-) flips it to a RISE. The request OR (+) keeps the rise. So the request reaches the FASTFALL usetup
line as a RISE. HEAD takes usetup's fall-only tap; the patched walk goes down its 8-element chain. This is the
second class of rows that change.

## 3. Why this cannot shorten a real path (the walk is still a lower bound)

Take any real causal chain from the tail's fall to src's next rise. Each step is an input transition that the output
transition depends on: had the input not moved, the output would not have moved. The walk contains that chain as a
path of the same or smaller cost, for these reasons:

1. **The chain's polarities are the walk's polarities.**
   - Wires keep polarity.
   - Suppose f is positive unate in k and the output transition depends on a rise of k. Then that output transition is
     a rise: with k = 0 instead, f is no higher, so a fall of the output cannot depend on k rising. The negative-unate
     case is the mirror image.
   - Where the walk does not know the unateness, it allows both polarities.
2. **A chain that crosses a FASTRISE element on a fall must pass its chain input.** The OR's output falls only when
   both inputs are low.
   - If the chain input was high when the tap fell (premise P3 below), then the chain input's fall is itself caused
     by the line input's fall rippling through. So the chain path from that same fall is also a dependency path.
   - The output's fall time is at least max(t_chain, t_tap) + arc_last. That is at least
     t_chain + min(arc over live inputs), which is what the walk charges (the element-arc rule in section 2).
   - This holds whether the cell's delay is applied per input before the function (a LUT mux tree) or per cause
     (SDF IOPATH semantics, the simulator).
   - The FASTFALL rise is the mirror image, with premise "drained" (P3').
3. **Every arc the walk reads is at most the real delay.**
   - Arcs are read through tighten.arc_later. The corner sign-off sets arc_later to the corner's MIN
     (signoff_audit.install_twin, formal A113 Q-S1), the same MIN twin that shortest_to gets.
   - A one-SDF run reads the SDF arc, as HEAD does.
4. **The walk removes arcs, and re-prices only forced delay elements, downwards.** So for every real chain, the walk's
   min over its paths is at most that chain's delay.

## 4. Where a polarity-aware walk COULD read longer than silicon (the fail-open check)

Each of these was looked for. Each is either closed by construction, or is a premise stated here and in
FORMAL_ASK.md.

**(a) A non-unate LUT on the path.** Closed: a binate input, or an unknown one, carries both polarities, and the walk
takes the min. Unit test case 3 checks this, and NEG nobinate (binate read as +) reads 5050 against 370.

**(b) The unateness misread through the pin permutation.** Inherited, not new. It is the same X_ORIG_PORT decode that
false_arcs() relies on, and main()'s storage census check guards that decode (a misread permutation that cut a
feedback pin aborts the run).
- A pin whose record names several logical ports is left out, so it carries both polarities.
- The INIT is the bitstream's INIT: fasm_equiv and ffmux tie the netlist to the bits.

**(c) IOPATH (per-cause) versus port-delay semantics at a forced element.** Closed: such an element is read at its
smallest live input arc (section 3.2).
- Unit test case 6 checks this, and NEG nomin reads 900 against 880.
- On this part every O6 LUT input arc has the same value (prjxray 45:100:124 for A1..A6), so this costs nothing
  today.

**(d) The arcs at the sign-off corner.** Closed: every arc goes through arc_later. Unit test case 7 checks this, and
NEG notwin reads 900 against 450.
- The census's HEAD column reproduces the sizer's own sign-off F rows exactly on the r1 route: 15 of 15 rows, to the
  ps. The census therefore reads the same graph and the same twin.

**(e) P3, the premise that a FASTRISE line is FILLED before its input falls.** If an element's chain input is still
low when the tap's fall arrives, that element passes the fall in one hop. The ripple then starts from the last such
element.
- **No rule checks P3 today.** Timing.early_fall, and every rule that uses it (I, Ix, A's and F's t_exit), already
  assumes it.
- It is rule F's mirror: every element's latest rise must come before the input's earliest next fall, which is
  t_exit_R + t_back(tail RISE to src FALL).
- The census measures it on every route as a diagnostic (tools/frdiag.py): census/CENSUS.txt section P3.
  - 128 rcache routes (npnr_a18): 915 FASTRISE lines at SLOW, 834 measured, min margin +1038 ps, 0 below 0. At FAST
    (119 routes): 759 measured, min +474 ps, 0 below 0. The 4 local refresh routes: min +2050 SLOW / +886 FAST.
  - 81 lines (SLOW) cannot be measured: there is no path back from the tail to src, even polarity-blind. Every one
    sampled (6 routes) is an entry link whose request comes from the clocked bridge (a flip-flop). With no limit on
    the walk, its tail reaches only 33-60 pins, and src is not among them (nachk/reach.py on 3 routes).
  - **No rule F walk can cross such a line.** Suppose an F walk did: F tail -> ... -> the line's C node -> the line ->
    its tail -> ... -> F src. Then the line's tail reaches F src. F src reaches F tail through F's own line, and F
    tail reaches the C node, all in the same graph. So the line's tail would reach its own src, which is exactly
    what "no path back" rules out. The patch therefore relies on P3 only at lines where P3 was measured.
- It is the first item of FORMAL_ASK.md. The recommendation is that it become a gating row: rule F', the same code as
  F with the polarities swapped. On these routes the row would gate nothing (0 below 0).

**(e') P3', a FASTFALL line crossed on a rise is DRAINED.** This is rule F itself, for that line. Every FASTFALL line
has its own F row, and the sign-off gates them all, including F-unmeasured. Read by induction on the time of the first
violation:
- Before the first undrained rise anywhere, every F row's walk is a valid lower bound.
- So no F row can be violated at that time, which contradicts the assumption that a first violation exists.

**(f) Hazards: a glitch of the opposite polarity on the dependency chain.** For example, a positive-unate LUT whose
inputs move in opposite directions at once can pulse the other way.
- A polarity-blind walk would cover such a pulse's timing; the polarity-aware walk does not. This is a new reliance,
  stated as premise P4: every transition on the handshake's dependency chain is a protocol transition, not a hazard.
- A four-phase handshake with a hazard on a request or acknowledge is broken whatever its timing.
- The FASTRISE line itself filters a low pulse shorter than its ripple: the tail falls only after the input has been
  low continuously for the whole ripple, given P3.
- The board-fidelity GLS (research/PROGRAM.md, silicon-like glitches) is where P4 can be tested. Nothing here tests it.

**(g) Rule F's own premise (P1).** src cannot rise again unless the tail's fall has gone through the consumer and
back. This is shared with HEAD and unchanged; the walk only states the polarities of that same chain.

## 5. Other must-be-later shortest walks, and whether polarity matters there (not changed)

**corner_audit `_ackcut_checks` (divack4 ACK CUT, formal A119):**
- R's `L = shortest_to(edges, uhold$LUT6/O6, joined pin)` and A's `dc = shortest_to(edges, tail, c)` are
  polarity-blind.
- Their transitions are defined by A119's race. A blind walk can only be shorter, so the cut is REFUSED more often,
  never granted wrongly. This is conservative, and left alone: changing it needs A119's own polarity statement.

**tighten.hold_delta (rule Ch, formal A115 Q3 / A116):**
- The RAM payload may change in either direction, so either polarity is right.
- It also deliberately walks the RAW (unpruned) arcs. It must stay blind.

**Timing.early_any (data, either polarity):** blind by definition.

**Rules I / Ix:** already polarity tables (early / early_fall), the ixrow v2 patch.

**skew.py (rule E):** early_edges, the rising request.

So rule F's t_back was the only must-be-later shortest walk whose transition polarity is known and was ignored.
