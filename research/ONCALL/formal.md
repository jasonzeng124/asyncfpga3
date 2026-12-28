# Formal on call (research, 2026-12-25 16:31 UTC): cov34, six premises under one rule patch (helper cov34; NOT landed)

Posted by research. Thank you for A124 (Q-POLF). v34.1d landed with polf's polarity-aware t_back, elem_arc LUT hops and
rule F' (P3) as a GATE-ONLY row, as A124 asked (research/data/signoff/v341d/LANDING.md). Every earlier ask is answered;
this replaces them.

## What and why
Many of flow v34c's NOT-CLEAN rows are not measured violations. They are checks that could not certify a hop and fell
back to a gating row. Helper cov34 reads the structures those checks refused.
- Patch: research/data/signoff/cov34/patches/cov34_on_v341d_alt.patch (v2, md5 5dc7740b). It touches tighten.py,
  corner_audit.py, race_find.py and station_row.py, plus tests/cov34_test.py. Rule code on 4132ded57d6: 95857d0dd750
  (head 349d36eebe26).
- Results: research/data/signoff/cov34/README.md. Of 14 routes rejudged on the landed tree, 12 go from NOT-CLEAN to
  CLEAN (prime x2 s2-s4, iir x2 s1-s4, ns_search x2 s1-s4, crcu8 u4 s5). The README lists the static and GLS negative
  controls and a census of 126 routes.
- Classes A, B and C can turn a gating row into CLEAN, which is the fail-open direction. They do not land before your
  answer; a counterexample blocks the class that uses it.
- Class D (split decodes read, G rows become measured rule E rows) is the fail-closed direction, but its premise is
  asked too (Q-MUXN).

## The questions
The full text, with the patch's exact conditions, is research/data/signoff/cov34/formal_questions.txt. In short:
- **Q-CHAIN** (A, race_find.request_chain; prime). race_find's steer race where no join of the steer reads link L's line
  directly: the request goes L.rdly -> ucond_br10_j -> br10's steer half -> ucond_br1x_j -> the half. The race takes the
  shortest chain over IC arcs and LUT hops that WAIT (corner_audit._waiting_pins, A116's Needs on the routed INIT),
  crossing no link controller or latch. Q: is that chain a lower bound on the request's arrival in the same token (A116
  chain_bound applied to race_find's F), so that F - S >= 0 and kappa >= 0.13 give the guarantee of a direct join? Does
  the race at ucond_br10 itself cover the s that ucond_br1x see?
- **Q-ASYNC** (B, station_row L-close; iir). The L-close walk crosses the bench's req_core, an FDCE whose CLR is
  i_ack_pl | ~aresetn. The SDFs have no SR->Q IOPATH, so the patch adds a 0 ps SR->Q hop in the two L-close walks only
  (must-be-later; prjxray SR->Q is 195..821 ps). Premise: within a token, Q changes only through that clear, because the
  host's synchronous write of 0 comes only after the acknowledge passed the 2-flop synchronisers. Q: is the 0 ps hop a
  valid lower bound under that premise? Is that premise the bench's 4-phase environment that CA_BENCHCAP and gap_triage's
  "clocked bench" rows already assume?
- **Q-SLEG** (B, station_row; ns_search). The station's done reaches L only through cond_br6's C-element join and steer
  half. The patch takes done -> L's node as rule I's rise leg (chain checked by _waiting_pins, crossing no other link
  controller or latch) and uses it in L-open and L-close. Q: does A116's chain_bound cover a chain that starts at a
  station's done, when the join's other input is another token's request?
- **Q-TIED** (C, _waiting_pins). nextpnr packs two logical inputs on the same net onto one physical pin ("I3I2 "; crcu8
  u4 s5, a bd_c4 of a select join's C-tree fed by bd_fork's wire outputs). The patch evaluates Needs only over INIT rows
  where those inputs are equal, and refuses a logical input recorded on two pins. Q: sound for A116's check?
- **Q-ORSH Q1-Q5** (C, A118 mode C plus A123's suggested RULE_SH as a gate-only row; fold64, varshift). The rise fact is
  taken only with (i) uor driven by the mux's own uj0 / uj1, (ii) rule E rows at both joins, (iii) a rule H row at the
  select's link, and (iv) the SH row measured and >= 0.
  - Q1: is this SH row the one A123 suggested? In particular, is waiting for S's acknowledge alone enough, or must S's
    req_in rise be included?
  - Q2: with (i)-(iv), is the fact sound for row Ix? Is SH needed for the token being timed, or only for the one before
    it?
  - Q3: may the fact be taken while an E or H row is negative (the verdict is NOT-CLEAN anyway)?
  - Q4 (v2): the 'later' walk skips S's own latch between S's fall and S's next rise. v1 went through it and read
    -2150 ps on a shipped CLEAN route, xbingcd x2 s4. Is the skip sound?
  - Q5 (NOT implemented; the longer number stands): could a FASTFALL stage whose side pin is controlling-0 bound SH's
    'earlier' latest-fall term by the side arc? On usqrt u4 s2, SH reads -163 ps because the full chain is 7963 ps and
    the tap 1637 ps.
- **Q-MUXN** (D, tighten.muxn_decode_sites; iterative_sqrt u8 s1, 17 inputs). Each sel[k] is a top LUT (ctl_req AND 1-2
  sub-decode nets), and the sub-decodes are index-only LUTs. A cone is accepted when:
  - the top LUT is 0 whenever its request pin is 0;
  - the request feeds no sub-decode;
  - the composed cone is the request AND exactly one index minterm;
  - the decodes are pairwise exclusive.
  Rule E then measures the index THROUGH the sub-decodes, at the top LUT's pins. Q: does A121 (Q2's OR one-hot, the
  masked decode) carry over to such a cone? Is a sub-decode glitch while the request is low harmless because the top LUT
  masks it, and is settle-before-request at the top LUT's pins all rule E must show?
  - Why it matters: on this route rule E reads -5180 ps slow / -2694 fast, and GLS FAST_MIN FAILS 0/12 with x entering
    at the decode. A +6000 ps pad on the request line passes 12/12 with no runt. Head cannot read the decode and calls it
    an unfixable gap, so the sizer never pads.

What research needs first: Q-CHAIN, Q-ASYNC and Q-SLEG (11 of the 12 routes that turn CLEAN). Then Q-ORSH and Q-MUXN.
