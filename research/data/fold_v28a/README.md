# fold_v28a: the flow v28 candidate on the 7 kernels with a stride > 1 event graph (28 tasks, against suite_v27)

v28 candidate = v27 + whatif.py reading bd_c2n_split's q half as the link C node (ae8d32e5fa, audit T260 / T260b) +
auto_size.sh search_phase folding a stride-S event graph to one iteration before search.py
(research/tools/eventgraph/fold_stride.py, test_fold_stride.py) + (after this request) ce_return.py timing a split pair
from its O6 twin (926ee6fbc7, audit T260 OVERSTATED; a few ps on the gate; not in this request). Filed at aacf56286a
(research/cluster/requests/fold_v28a.sh: suite_v27's task numbers, lists, env, step; nextpnr 8eb763d9512916cd).
Table: fold_cmp.txt (research/tools/suite/fold_cmp.py). **FINAL 28 / 28, 2026-12-11 21:2x UTC.**

Why: eventgraph.py builds S iterations when they alternate; whatif.node_of wants one node per net edge, so the flow's
search modelled nothing on such graphs (suite_v26: 21 of 154 search runs; branchloop, fir, sumi3_mem on every seed).
The fold: copy k of a (net, edge) = iteration k, offset o' = S*o + k_v - k_u, phase - k*P, the slower copy's weight; a
net firing r times an iteration folds to r slot nodes.

| prediction (fold_v28a.sh header, written before filing) | result (28 / 28) |
|---|---|
| (1) 28 / 28 PASS 4/4 rule-clean EQUIVALENT | **28 / 28** |
| (2) stride-1 tasks: result line = suite_v27's | 6 / 6 (memsum s2 / s4, share_test_1 s1-s4) |
| (3) every stride > 1 graph folds, 0 arcs dropped, within 1 % of P (branchloop up to +16 %) | **missed**: dot2 s1 / s2 / s4 fold 5-9 % BELOW P (the unfolded graph's own period is that far below: the fold matches the graph, the header compared with P); sumi3_mem s2 and fir s3 dropped 2 arcs each (both kept suite_v27's route). No fallback; xorshift's u4 graphs (S = 3) fold to P exactly |
| (4) shipped P <= suite_v27's on every task; a searched route ships on >= 2 | none above; **7** ship (dot2 s1 / s3, memsum s1 / s3, xorshift s1 / s3 / s4) |
| (5) memsum mean <= 0.95 of suite_v27; no kernel above +2 % | memsum **0.947**; none above |

Kernel means, lat_call_sum_ns fold / suite_v27: xorshift 0.933 (x4: 9190 vs 9846 ns), memsum 0.947, dot2 0.983,
branchloop / fir / share_test_1 / sumi3_mem 1.000 (fir s3: the fold dropped 2 arcs, search picked one edit, the same route shipped). Over 38 kernels that is about -0.4 % on
the geomean: under the 2 % that would pay for a headline (ouredge) row.

Where it does not help: branchloop (326 of 950 net edges alternate; the fold puts the period 13-16 % above P and the
search picks nothing); fir (the search's pick, a fork-out link on n33__1, builds 4 rows short of rule E on ucond_br2
on every seed -- launch = the steer's own join, select 2 storage crossings behind -- and it 0 ships; memsum's shipped
pick has the same shape and passes, so it is not a structural filter); sumi3_mem (nothing gains).

What it does not show: silicon (sc_v28s1 / bp_v28s1 on the seed-1 routes, then a BOARD-QUEUE item); ce_return's twin
timing on the farm (checked on 6 local routes: per-cell loop +0..+4 ps, no verdict changed).

**Flow v28 is declared** on this request (2026-12-11 21:2x UTC; audited 2026-12-12, T261 in audit/REPORT.md: the fold only proposes, CONFIRMED; its math
CONFIRMED with corrections -- the folded period is an upper bound on P_unfolded / S, equal on all 18 non-branchloop stride
> 1 tasks here, and the dropped arcs are a ranking artefact on a real binding arc, harmless on both graphs; dot2's
below-P folds are eventgraph's graph, CONFIRMED; ce_return's twin timing OVERSTATED (minor) -- the q half is now read too,
1c5cefb765, which puts suite_v27 t83 / t90's shipped routes 1 / 3 ps NEG: rerun, research/data/ceret/qhalf): v27 + whatif's split fold + search on folded stride-S
graphs + ce_return's twin timing. The other 31 kernels are not rerun: their specs take suite_v27's routes (the 6
stride-1 controls here came out byte-identical; whatif's fold changed no choice on the 13 kernels checked, audit T260b;
ce_return's lag moves the gate <= 4 ps, and suite_v27's closest ok builds sit at +7 guarded). Board path:
research/data/suite/board/v28 (151 specs), sc_v28s1 / bp_v28s1 on the 38 seed-1 routes, then BOARD-QUEUE item 73.
share_test_1 s1's slow-point FAIL in sc_v28s1 (gsplit, hold_fallback) is on a route v28 and v27 share; it is being
rejudged on the whole netlist (research/tools/corner/whole_rejudge.sh), as v26's image_resize s1 was.
