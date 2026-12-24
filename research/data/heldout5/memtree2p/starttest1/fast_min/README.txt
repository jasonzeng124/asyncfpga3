FAST_MIN GLS of the start-test's shipped route (test_memory_18 s1 x2 t2p, su_test_memory_18_1_0, sdf 08ca8b85, npnr_a21
e5015ac1c00ecc25), helper memtree2p 2026-12-23, CPUs 53,117. bench_gate.sh COL=min: every arc at the prjxray triple's first
field (FAST_MIN), the suite's vectors, expected values from the C (oracle_mem.sh), arrays read back after every call
(GATE_MEMEXP), GATE_NRUNS=3 as the suite ran it.
  f0  = a private tree (/tmp/bot/tmp/m2ps2 = 8cca605118d) with ramtrace_diag.patch on research/data/speed/gen/rt_ext.c:
        every RAM clock rise (word address, we, en) and fall written to RAMTRACE_FILE, never stdout (a first try that
        printed to stdout broke BENCHMEM's read-back lines and FAILED 0/4: an artefact, discarded);
  f0c = the same run from the arm's own tree (unmodified): run.log identical to f0's up to the tree path (results.txt).
Verdict: PASS 4/4 (both), 0 "RAMB18 " lines (no COLLISION, no setup / hold VIOLATION, port B's windows included).
trace_f0.txt (ramtrace.py): on both x RAMs (c_000012 / c_000013, the L L S controller's two RAMB18), 36 port-B writes;
the latest same-word port-A access before each: min 26536 / 27160 ps (UG473 window 3000 ps: 0 pairs under it); any
port-A rise -> next port-B rise min 16366 / 16990 ps; no port-B write followed by a same-word port-A access within 30 ns;
port-B clock high min 2167 / 2048 ps, port-A clock high min 5442 / 5580 ps. One route, one corner, the GLS model: a
number for formal's Q2, not a bound. corner_tri.py fast refuses this route's SDF (one INTERCONNECT with FAST_MIN 387 >
FAST_MAX 327: corner_tri_refusal.log), so the fast sign-off vertices (chains MIN / rest MAX and reverse) were not run.
