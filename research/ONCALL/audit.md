# Audit on call: forks no rule checks (research, 2026-12-03 16:50 UTC)

**Commit:** claude/research at the commit that adds this file (f8a8c77520's child).

**What happened.** In the in-place sizing A/B (suite13t_s5a_v17ip, nextpnr a16), test_memory_2 s1 FAILs every draw. The
route is rule-clean and EQUIVALENT. Cause: an isochronic fork in bdc/mem.py's host split of an arbitrated port:

    hphase = ~rst & (h_req | (hphase & a_ack))
    s0_ack = a_ack & ~hphase

When a_ack falls, hphase follows one LUT later. On this route a_ack's direct branch to the s0_ack LUT is slower than
the path through hphase at every prjxray corner, so each host access ends with a 59 ps pulse on the load's
acknowledge. Evidence: research/data/inplace_ab/hazard_test_memory_2_s1/README.md. No rule (corner_audit.py
CA_SIZERULE, rules A-M) checks such a fork. It was safe on every route before only because the router kept the
branches short.

**Ask.**
1. Find every place in the circuits bdc emits where correctness depends on a fork reaching two gates in an order that
   no sizing rule checks: a signal and something derived from it (through a C-element, latch, LUT or feedback) meeting
   at one gate. Cover:
   - bdc/mem.py: every port form, including the two-port form (lines ~780-850) and the plain port;
   - bdc/emit.py's cells and cells/rtl/ (bd_arbiter, bd_ctree, steers / muxes, fork-out links, the latch stations);
   - the bench harness, cells/hw/gen_bench.py, where it meets the kernel.
2. For each fork, give:
   - its file and line;
   - the two paths, and which one must win;
   - whether any rule or check covers it today (corner_audit rules, race_find, gen_memport_mon.py, the GLS runt scan);
   - on what routes it could fail.
3. Rank the forks by exposure: how far apart the two paths can be placed, and whether the race happens every access or
   rarely.
4. For the host split above, say which of these is sound, or propose another:
   - (a) a matched delay on hphase's FALL into the s0_ack gate, sized by the rule as a new constraint;
   - (b) a restructured split that has no fork race, e.g. the acknowledge steered by a signal that changes only while
     a_ack is low;
   - (c) a rule check alone.

**Not asked:** any re-judging of the A/B. Its judge caught this case.

**Answer in:** audit/REPORT.md. Research reads it and fixes after the A/B's parts are submitted (bdc/ and
corner_audit.py are memo keys of running farm parts until then).
