# test_memory_2 s1 in place (suite13t_s5a_v17ip_1b task 14): an isochronic-fork hazard in the arbitrated port's host split

The route (sdf ff0ed9a6, a16 sizer, reproduced locally byte for byte) FAILs every draw: memory wrong in every batch,
with 65 runts of 59 ps on ONE net, `umem_controller1_s0_ack`. That net is bdc/mem.py's host split of port A's
acknowledge (HOST ARB, `_emit_port_arb_host` and the two-port form):

    hphase = ~rst & (h_req | (hphase & a_ack))    (uhphase, a C-element)
    s0_ack = a_ack & ~hphase                       (the kernel load's acknowledge; loads uload0.uhold / udone)

At the end of a host access a_ack falls, then hphase falls one LUT later. That is safe only if a_ack's fall reaches the
s0_ack LUT before hphase's fall does: an isochronic fork (a_ack -> {s0_ack LUT, uhphase}) that no rule checks.
On this route (fork_arcs_xray.txt, prjxray SDF, min:typ:max ps):

| path to the s0_ack LUT | min | typ | max |
|---|---|---|---|
| a_ack (uackj O6) direct -> A4 | 212 | 486 | 691 |
| a_ack -> uhphase A5 (103 / 248 / 298) + LUT (45 / 100 / 124) + hphase -> A6 (52 / 132 / 171) | 200 | 480 | 593 |

The direct branch is the slower one at every corner (by 12 / 6 / 98 ps), so every host access ends with a pulse on
s0_ack; the load takes it as an acknowledge. Not the sizer's edit: the cut setup line is wired as bd_delay's fast-fall
form (g[0] buffer, g[1] = s[1] & req). The in-place re-route left a_ack's branch to s0_ack long (691 ps max); v17's route
of the same kernel / seed has no runt (draws runts 0/0/0). Any route can do this; the rule would call it clean.

Fix (research's, not npnr's): the port's split must not depend on the fork. Options: a matched delay on hphase's FALL
into the s0_ack gate, sized by the rule as a new constraint (a_ack's fall at the gate vs hphase's fall); or a rule
check that flags the fork, which no line can fix. bdc/mem.py and corner_audit.py are memo-key paths, frozen until the
in-place A/B's parts are submitted. The judge (GLS draws + runt scan) caught it: nothing ships, a PASS is lost.
