# FORMAL_ASK (for main to post to formal): re-prove the mux cell with one matched delay per input

Context: research/PROGRAM.md open work 5; owner 18:48 UTC 12-23 ("no way we put the same delay on both sides of the
select"). Patch: $SHARED/helpers/selline/keep/patches/ (cells/rtl/bd_mux.v, bdc/emit.py emit_muxn). Argument:
keep/CELL.md. The old cell had z_req = delta(j0 + j1); the new one has z_req = delta0(j0) + delta1(j1) (and
OR_k delta_k(j_k) for bdc_muxn N), joins / acknowledges / data mux unchanged.

Please prove, for bd_mux (N = 2) and bdc_muxn (N = 3..8), four-phase, under the bundling assumptions of the cell's
inputs (each input channel's data stable from its req-rise to its ack-fall; the control channel's s stable from
ctl_req-rise to ctl_ack-fall), with delta_k an arbitrary positive inertial-free delay (and with FASTFALL: rise delayed,
fall within one gate of the leg's input):

Q1 (per-input bundling). For every token through input k: z_data equals in_k_data at every instant from
  z_req-rise to z_ack-fall, PROVIDED delta_k exceeds (i) the settle time of in_k_data through the data mux after
  in_k_req's rise and (ii) the settle time of s through the data mux after ctl_req's rise -- and with NO condition on
  delta_j or on in_j_data for j != k (in_j_data may change at any time while s = k: a masked input of the data mux).
  State the exact assumption on the data-mux LUTs this needs (masked-input glitch freedom) and whether the one-line
  cell needed the same one (we believe it did: an input without a token may move while another input's token is out).

Q2 (the OR behind the lines). At most one of r_0..r_{N-1} (the legs' outputs) is high at any instant, and between
  r_k's fall and any r_j's rise (j != k) there is at least one full z_ack / ctl_ack handshake, so every change at the
  OR is a single-input change with the others low: z_req has no glitch -- including when s changes between tokens.

Q3 (per-leg drain, FASTFALL). The next rise of leg k is safe (no shortened pulse, no stale 1 inside the chain passing
  a re-rise) iff leg k's chain has drained (its last element low) before a_k's next rise; and a_k's next rise needs a
  new token on input k AND a select naming k, i.e. at least the cycle tail_k -> OR -> z_req -> consumer -> z_ack ->
  in_k_ack / ctl_ack -> upstream -> in_k_req / ctl_req -> j_k. Is rule F's per-line check (t_flush of the line vs
  t_reuse = fall to its tail + the shortest path from its tail back to its own tap source; cells/verify/tighten.py
  audit_fastfall) sufficient for a leg that did NOT fire on the previous token (we argue it is: its drain started at
  its own last fall, at least one handshake before the other leg's token)?

Q4 (what may size leg k). Which launches can make a leg-k request race data at z_data: we keep only the upstream links
  whose request reaches j_k without crossing storage (input k's link, the select's link; tighten.leg_launch_filter)
  and drop another input's link, whose request reaches leg k only a lap later. Confirm that no path from input j's
  link (j != k) can change z_data inside leg k's window -- or give the counterexample.
  Likewise we drop another input's acknowledge in_j_ack = C(j_j, z_ack) from leg k's peers (tighten.other_leg_outs):
  it can move only with a token through input j, so it is constant (0) from j_k's rise to z_ack's fall. Confirm.

Separately (already open, A119): whether the A'm path that sizes if_loop_3's divider input (link n30's C node ->
z_ack -> uhold -> enable chain -> divider datapath -> n30's latch -> mux3's z_data) is false. With per-input lines it
sizes only umux3.uleg1 (the divide input), so its answer decides how long that ONE leg must be; the no-divide leg no
longer depends on it.

## Q5 (round 2, patch v4; same premise as Q2 / Q4)
May a must-be-later (request) walk of leg k's token, from a launch both legs share (the select's link), drop every path
through another leg's anchor (tighten.leg_request_graph)? The claim: while leg k's token is out, j_m (m != k) holds 0, so
no event of this token crosses leg m; the walk's earliest arrival at a capture behind the OR (z_req, the consumer, the
bench's clocked capture) is therefore the one through leg k. A counterexample would be a token whose request reaches the
OR through a leg other than its own (a mis-decoded select, which rule E excludes).
