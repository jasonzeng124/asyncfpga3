# prefetch helper REPORT (loop-load prefetch, valslow2 F1 on ns_search)

## FINDINGS (details: wt/research/data/prefetch/README.md; deliverables keep/, MANIFEST.txt)
- Step 4g (bdc/fe_prefetch.py, opt-in FE_PREFETCH=1): trip l loads a[row][l+1 < N ? l+1 : l] and carries it in a phi;
  the first element is preloaded; the found path's reload reuses it. Condition K0 (read-only, no calls), L1-L4 (two-block
  counted loop, one load in H on an argument, last index l), B (C array extents, N <= dk). 1 of 125 kernels changes:
  ns_search. Fixture e278385d; knob off = control c8f42261.
- RTL (expected values from the C): arm PASS 13/13 + 15/15 extreme calls, no address >= 625; negative controls fail as
  they must (NEG=1 wrong answers; noguard right answers but keys address 625, caught only by the address monitor).
- Routed GLS of the pilot's route vs v30's s1 ship (call 6, one route each): window 0.908; back-edge trip 34.81 vs
  36.76 ns; row advance 34.0 vs 44.9 ns. The compare leaves the cycle, the load does not: the found / latch tests
  also steer the prefetched word, and bdc's 4-phase forks / joins / half-token links hold them (and the header's select
  fork, through the steers joined with them) until that word arrives. The RTL counterfactuals show both couplings must be cut.
- PREDICTION 0.88 (0.78-0.98) of lat_call_sum_ns: the pilot's result decides (out1/result.txt vs 178620).

## STATE (2026-12-22T14:28Z, times from date -u) -- FINAL REPORT SENT; only the pilot is still running
- Done: step 4g (bdc/fe_prefetch.py + frontend.sh, opt-in FE_PREFETCH=1), fe_prefetch.patch e91ca190 (final: + the N >= 1
  refusal, unit-checked; gen_fx re-run: arm e278385d SAME, knob off c8f42261 SAME). Scan 1 of 125. RTL 8 checks
  (arm / control PASS, 0 out of range; NEG=1 FAIL; noguard caught by the monitor only). PREDICTION 10:58Z 0.88
  (0.78-0.98). Routed GLS of the pilot's route vs v30 s1 ship (call 6): 0.908 window, trip 34.81 vs 36.76, the load on
  the cycle through the f / c steers of the prefetched word (keep/gls_pf_s1_r0). RTL counterfactuals. Formal question.
  A/B prepared (keep/pf_ab_request.sh, not filed). README assembled (assemble_readme.py + mk_correct.py from readme_*.md).
- Running: pilot PID 2405079 (CPUs 14,15), in its 4 delay-model draws since 14:12Z (~80 min each, 2 at a time):
  result due ~17:00Z in /tmp/bot/tmp/prefetch/pilot/out1/result.txt. Collector PID 3065371 (collect_pilot.sh) copies
  out1 + the draws to keep/pilot/ when the pilot exits and appends "PILOT DONE ... ratio" below.
- Next (for whoever reads this): ratio = lat_call_sum_ns / 178620 (v30 val_build_s1 task 11); check PASS 4/4, rule
  clean, bits EQUIVALENT in result.txt; add it to research/data/prefetch/README.md's "Local pilot" (edit readme_pilot.md,
  run assemble_readme.py). Then `rm -rf /tmp/bot/tmp/prefetch/pilot; git -C /tmp/bot/repo worktree prune` (its worktrees:
  pilot/wt 730b405362 local only, runs/wt_pf, runs/wt/sl_ns_search_1).
