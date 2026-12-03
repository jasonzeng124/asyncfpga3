# Second pass of in-place sizing (placement made for the final sizes), written before the runs (16:11 UTC 12-03)
Pass 1 = the sized routes of 12-03 (start: est x kind median; P from the full stack). Pass 2 = the same spec (structure,
seed, rewrite) synthesised from the sizes pass 1's route has, placed fresh, sized in place again (tc/x31).
Kernels: binary_search s3 (pass 1 = bs3_rpB, x28), memsum s1, horner s1, collatz s1, xorshift s1 (x27).
Prediction: pass 2 has fewer rule evaluations (2-3; start is near the need) and its P is a little lower: geomean
change between -5 % and +1 %, no kernel worse by more than 3 %. Route-to-route noise is ~5 % per kernel (binary_search's
4 seeds: 26164-27522), so a change inside +-3 % on one kernel says nothing; only a consistent sign across 5 would.

## 17:15 UTC: the crash (xorshift s1 pass 2, round 1 re-route: std::map::at in ripup_arc) -- fix in tc/x32
Cause: route_net marked an arc routed (keep_routed) when it was legal only through another arc's wires, without
counting its path; its rip-up then took the other arc's counts. Fix: leave such arcs unmarked (upstream's behaviour).
F: x32 on scratch/crash (round 1's edit as NEXTPNR_SIZE_SET): the re-route converges, no crash, outputs written.
G: x32, bs3 seed 3 REPLACE=2 (as C2): the same md5s 5bcac460 / 9f9c9f40 / c510828b if no arc of that run was such a
   "free rider"; a different route if one was (then not a regression by itself: judge it).

## 17:36 UTC: rerun as q2 (q2.sh: starts floored at 2, tc/x32); the prediction above stands unchanged. Pass-1 P of
binary_search s3 = bs3_rpB full stack, 26971.
