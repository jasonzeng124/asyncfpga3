# rawphi: the predicated form's loop-carried phis take the raw value of the last copy (2026-12-06)

**Why.** bdc/frontend.sh step 4e (bdc/fe_predicate.py) runs K = 4 copies of a while loop per trip. Each copy k is guarded
by the chain "still going": H_k(V) = go_{k-1} ? V_k : H_{k-1}(V). Today both the back edge (the loop's phis) and the
uses after the loop read the held value H_K. On fill's x2 form (research/data/deadsel) the hold of x was 5.4 ns of
matched delay on the critical cycle, and removing the holds of values dead on exit gave local s1 -19.9 %. This is
the same idea in the generator, for all 9 predicated kernels.

**The change (opt-in: FE_PRED_RAWPHI=1).** The phis take V_K, the raw back-edge value of copy K. Only values used after
the loop are held, and only those uses read H_K.

**Exactness.** A trip either continues or stops.
- Continues (go_K true): every copy was on the path, so H_K(V) = V_K, and the phi gets the same value either way.
- Stops: the loop exits and the back edge is never taken, so its value is dead. The uses after the loop read H_K, which
  is the value at the copy where the source loop stopped, as before.

**Negative control (FE_PRED_RAWPHI=neg).** Nothing is held and the uses after the loop read V_K too. This is wrong
whenever the source loop stops inside a trip and a later copy changes a value used after the loop.

**Fixtures** (fe_rawphi.sh, census.txt; fixtures/ with md5.txt; neg/). All 9 predicated kernels change (DIFF from
cloud/fixtures/frontend) and lose 3 to 9 selects each: collatz 10 -> 7, gcd 29 -> 20, ipow 13 -> 7, sqrtsub 9 -> 3, ...
The knob unset reproduces every flow fixture byte for byte (same-as-flow, 9 of 9). No LSQ.

**RTL** (rtl_rawphi.sh, rtl/results.txt; rtl_bench against the C with the flow's own vectors and oracle per kernel;
while_loop_3 with the memory oracle): 9 / 9 PASS in plain, flow (v21's BDC_ knobs, 0 ps) and flow500.

**Negative control** (rtl/neg.txt, flow knobs at 0 ps): FAILS on collatz (4 / 17), sqrtsub (6 / 13) and gcd (2 / 8).
ipow PASSES, and structurally cannot fail: its only value used after the loop is r, and once e reaches 0 (the exit)
the later copies see (e & 1) == 0 and leave r unchanged, so V_K = H_K there. The control fails where it can.

**Predictor** (pred_rtl500.txt: call cycles at 500 ps per arc, raw over the K = 4 flow fixture; crude, one delay per arc,
and known to understate structural gains: unroll x4 predicted xorshift 0.975, routed -34 %): geomean 1.063.
- isprime 0.942; collatz, collatz64, gcd, iterative_division, branchloop 1.000 .. 1.004.
- Slower: ipow 1.369, sqrtsub 1.165, while_loop_3 1.144.

The RTL-500 bench charges one fixed delay per arc and nothing sized to the path, so it does not see the matched delay a
hold put on fill's critical cycle (5.4 ns routed). It does see structure, and by it three kernels are slower; why is not explained
yet. The routed A/B decides.

## Local probes and the decision (2026-12-06): NOT FILED
The A/B request, written but not filed: the farm's 36 tasks went to work with a better outlook (u4, um, p8). Two local
whole tasks, run through the request's body in a worktree at 4ba7cdb713 (flow v21, nextpnr a18 8eb763d9512916cd):
- collatz64 s1: PASS 4/4 rule-CLEAN, EQUIVALENT, call latency 49482 ns against v20's 52308 (-5.4 %); P 45864 against
  48872.
- collatz s1: PASS 4/4 rule-CLEAN, 15768 ns against v20's 15318 (+2.9 %).

One seed each, mixed; with the RTL predictor at 1.063, a 36-task A/B is not the best use of the farm. The rawphi
form stays opt-in. Two things still use the idea:
- deadsel's routed -18 % on fill (where the hold sat on the critical cycle);
- research/data/storegen, where FE_PRED_STORE uses raw phis.

research/data/exithold, the holds moved after the loop on these 9 kernels, is slower again (RTL-500 1.140).

## Not shown yet
Any route at 4 seeds; whether the three RTL-slower kernels are slower routed; the draws; silicon.
