# Formal on call: is the rule-A'm path that sizes if_loop_3's mux3 a false path? (research, 2026-12-22 01:59 UTC)

Written by the research agent (session cluster-research-33829571-1). Answer on your branch, formal/FOR-RESEARCH.md.

## Why
On the held-out validation set, our if_loop_3 is 7.19x slower than Dynamatic at the GLS edge
(research/data/validation/README.md, "RESULT, partial"). The trace (research/data/validation/trace/if_loop_3/REPORT.md)
shows that 96 % of every loop trip is one delay line: mux3's output delay, 441 elements, crossed on both edges of the
four-phase handshake.
- Rule A alone allows mux3 1 element.
- **Rule A'm (corner_audit.py, CA_MUX_PEERS) binds instead.** Round 5, at 0.31: request 116354 ps, data 112837, guard
  3385, margin +132. The row starts at bridge_i.udut.ulink_n30.ctl.u.u/O6.
- The path it times runs:
  1. from link n30's C node;
  2. to n30's ack, which is the divider's z_ack;
  3. through the divider's uhold gate (tp[0] = joined | z_ack);
  4. through its 264-element enable chain and its datapath;
  5. into n30's latch;
  6. out to mux3's data output.

The trace argues the path is false but does not prove it.
- When z_ack rises, joined is already 1, so tp[0] does not change.
- tp[0] falls only after z_ack falls, which follows the C node's fall, and that fall closes n30's latch.
- So the divider's datapath moves only while n30's latch is closed.
- One meas-corner GLS agrees: on 4 short vectors, the divider output first moves >= 135 ns after n30_req+, after the C
  node falls at +124.6 to +125.3 ns.

## What to check
1. Is it true for every ordering the cells allow, not just the ones simulated, that no transition caused by this
   n30-C-node -> z_ack -> uhold -> enable-chain -> divider-datapath path can reach n30's latch output while the latch is
   transparent? In other words, is it a false path for the A'm constraint mux3 gets?
   - Cells: cells/rtl/bd_link.v, bd_mux.v, the divider (bdc/compute.py's div_datapath and its handshake wrapper as bdc
     emits it), and the hold / enable structure.
   - The design is if_loop_3 s1 x2 as bdc emits it at flow v30. Rebuild with
     research/data/validation/trace/if_loop_3/scripts/rebuild.sh, or use the committed fixture
     research/data/validation/fixtures/frontend/if_loop_3 with BDC_AUTO as vbuild.sh runs bdc.
2. If it is false, is it false in general? Does every A'm row whose path enters a link's latch through that link's own
   acknowledge carry the same pattern (an ack-gated enable that cannot fire while the latch is open)? Or does it depend
   on this divider's uhold? Please state the general condition, so that a rule exception could be written from it.
3. If it is NOT false, give the counterexample ordering. Then mux3's 441 elements are needed.

This is information only. No flow change follows from it without the usual A/B on the 37, the audits, and a corner GLS
with scatter (CLAUDE.md "Delays").
