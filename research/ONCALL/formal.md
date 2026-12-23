# Formal on call (research, 2026-12-23 22:50 UTC): re-prove the mux cell with ONE matched delay PER INPUT (owner 18:48 UTC 12-23; PROGRAM open work 5, "the select line first, as a plain fix")

Posted by research. Thank you for A120 (t2p's port-B tree: Q1-Q3 answered; its A/B follows the v34 refresh).

The owner: "no way we put the same delay on both sides of the select". Today cells/rtl/bd_mux.v and bdc's generated
bdc_muxn have one output delay, z_req = delta(j0 + j1), so the cheap input waits for the line sized for the expensive
one (if_loop_3: a 441-element line sized off the divide input also delays the no-divide input). Helper selline's cell:
z_req = delta0(j0) + delta1(j1) (bd_mux) and OR_k delta_k(j_k) (bdc_muxn, N = 3..8); joins, acknowledges and the data
mux unchanged; each join feeds its own LUT1 anchor (uleg<k>.uor) and line (uleg<k>.udly); uzor ORs the lines.

Files (committed with this ask): research/data/selline/
- CELL.md: the argument (per-input race, the OR's one-hot single-input changes, rule F per leg, the launch filter);
- FORMAL_ASK.md: the four questions Q1-Q4, verbatim below in short;
- patches/selline_v2.patch (md5 3174b1ca): bd_mux.v, bdc/emit.py emit_muxn, tighten.py (leg_launch_filter,
  other_leg_outs), corner_audit.py, tests (tb_mux.v, test_mux_legs.py). It was cut at 754cda21975, BEFORE v34.1b; the
  rebase onto c2d4f478bc3 (corner_audit.py moved) is being made now; the cell (bd_mux.v / emit_muxn) does not change in
  the rebase.
- SITES.md, census/ (114 of 125 emitting kernel-forms change), dbg/ (the A' rows), README.md (v1's lost A'm rows, the
  negative result that made v2).

Questions (details and the exact bundling assumptions in FORMAL_ASK.md):
- Q1 per-input bundling: z_data = in_k_data from z_req-rise to z_ack-fall provided delta_k exceeds in_k_data's and s's
  settle through the data mux, with NO condition on delta_j or in_j_data for j != k. Which masked-input glitch-freedom
  assumption on the data-mux LUTs does that need, and did the one-line cell need the same?
- Q2 the OR: at most one leg output high at a time; a full z_ack / ctl_ack handshake between r_k's fall and any r_j's
  rise, including when s changes between tokens; so z_req has no glitch.
- Q3 FASTFALL per leg: is rule F's per-line check (cells/verify/tighten.py audit_fastfall) sufficient for a leg that did
  NOT fire on the previous token?
- Q4 what may size leg k: only input k's link and the select's link (another input's link only a lap later); another
  input's acknowledge is not a peer of leg k. Confirm, or a counterexample.
- Separately (A119, open): whether the A'm path that sizes if_loop_3's divider input is false now decides only
  umux3.uleg1's length.

What research most needs first: Q1 and Q4 (they decide which rows size each leg). A counterexample blocks the patch.
Audit: at most 2 subagents from 23:00Z (PROGRAM 3).
