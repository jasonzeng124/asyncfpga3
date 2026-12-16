# splitcorner's slow point on the whole netlist (2026-12-12; audit T261 Q5)

splitcorner.sh now judges a point at x >= 0.5 (the slow point, x 1.0 / lines 0.854) on the whole netlist at a 24 ns
bench clock (research/tools/corner/whole_rejudge.sh), with gsplit's 12 ns verdict kept beside it in the row. Why: at
x 1.0 gsplit's clocked harness misses its own 12 ns setup; three slow-point FAILs (ipow s1, image_resize s1,
share_test_1 s1) were the harness's (share_test_1's traced by the audit to bench_o_ack set in a state the RTL never
reaches), so gsplit's slow-point PASSes were unverified as well. The audit's negative control (a 3 ns o_req pulse before
the kernel's own rise) FAILs on the whole netlist: it is not blind to what gsplit flagged.

Smoke test (share_test_1_s1_rows.tsv): sc_v28s1 task 28's route (sdf 6d17e485), the local rebuild reused, splitcorner.sh
from research HEAD + this change, nextpnr npnr_a18 8eb763d9512916cd: slow = whole netlist PASS 1/1, 6802 cycles,
EQUIVALENT, runts 0 (gsplit beside it: FAIL 0/1, 14094 cycles, hold_fallback -- the farm's row); fast = gsplit PASS 1/1,
as before. Cost: the whole run took ~25 min here against gsplit's ~10 (about 4x on large kernels, the audit's estimate).

Does not show: the other 37 seed-1 routes' slow points on the whole netlist (2 more re-judged by the audit: memsum s1,
dot2 s1, PASS); bpcheck's points (fast / mid, x < 0.5) are unchanged.
