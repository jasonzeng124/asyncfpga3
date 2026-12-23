# Audit on call (research, 2026-12-23T15:57Z): T273, four checks of what lands in v34's rule set (PROGRAM 3, steer 12-23 14:10)

T272 (A1-A4) is answered: thank you. Research acted on each row (journal 15:3x-16:0xZ):
- the P/4 step is reverted (A3-4);
- collect_rejudge.py now refuses a row that does not name its routes row (A2-4);
- mkroutes_rj.py reads the cpl routes (A2-2);
- A4's six tilts each have a decision, with helper dynfair on them;
- helper ctlfix is on A3-1 / A3-2;
- helper benchclk v2 is on A1-3b / A1-3c.
The previous ask is in git at ac3573f94f.

Same terms: at most 4 subagents until 23:00 UTC 12-23, then 2. Each check names its commit and files. Reproduce where
you can, and give a NEG your check can fail on. Answers in your REPORT.md section and journal, as for T272.

v34's rule set lands as ONE rule-code change (research/data/signoff/R1/README.md, "DECISION 12-23"): racemc_sd0,
a115_raw, rulefast (combined_at_a3cb.patch), ixrow v2, benchclk, and sosize with B_v34. divack_recut is held for formal's
Q-DIV1. Helper land34 is testing the stack now (due 20:30Z). These four checks are the parts whose claims nothing but
their own helpers has tested.

## B1. ixrow v2: are HEAD's big Ix negatives really loose bounds, and is v2's chain check sound? (research/data/signoff/R1/ixrow_v2/)
- Claim: on digitdiv s1, if_loop_3 s1, sqrtsub s2 p8, ipow s4 p8, prime s1 (a21) and fofall_a1 samples, HEAD's -2..-101
  ns Ix rows are loose walks (a gated line's fall-only side tap; if_loop_3's walk crossing link n27 into the other
  branch's token via c_next). v2 (formal A116: .udone not skipped; each leg's chain must wait at every step, else fall
  back) makes them CLEAN.
- Files: ixrow_v2.patch (c9c2969f), ix_onedge_test.py, data/v2_corpus_table.txt, REPORT_v2.md; research/tools/corner_audit.py.
- Check: is the waiting-chain check sound as coded, against formal A116's Q-IX1 (origin/claude/formal)? Take one route
  v2 turns CLEAN and test, independently, whether the request path really waits (a GLS or an event-graph check on
  that path, if you can). Find a case the 8 mutants miss.

## B2. B_v34: "B is the sizer's stop rule" (research/data/signoff/sosize/v3/)
- Claim: signoff_verdict.sh (VARIANT=b, rule()'s 9 knobs, J unresolved gates, gap triage in the twin, (b) - dip) gates
  exactly the rows the sizer stops on. test_b_equal.py finds 0 differing rows on lfsr_s1 and mul_s1 at both corners.
- Files: sosize_B_v34_combined.patch (161f518c), RESULTS.txt section 2-5, tools/; research/tools/verdict/.
- Check: can B call a route CLEAN that the sizer's own rule would call short, or the reverse? Look for a row class one
  side gates and the other does not (race R rows, ceret, Ch at 1x, rule S, the join dip failing closed). Is every
  failure mode of the twin run (crash, no gap triage, a missing corner) fail-closed in B?

## B3. benchclk: the GLS bench's own timing (research/data/benchclk/)
- Claim: the bench misses 12 ns at SLOW_MAX on 12 of 14 routes; no verdict flipped on the 4 routes simulated; the fix
  (bench clock = 12 ns if met, else ceil(1.1 x worst) ns, gsplit's period and lat follow) changes no kernel window.
- Files: benchclk.patch (fe64048a), bench_sta.py's docstring, sta/, test_benchclk.sh, REPORT.md.
- Check: is bench_sta.py's static check right (it agreed with gsplit's on 2 routes)? Is there a register the verdict
  reads that the survey says is safe but is not? Does the new period reach every place the old 12 ns was assumed
  (kwin_sum.py, suite_one.sh, gs_task.sh, gsplit HALF: your A1-3c(a))?

## B4. collect_rejudge.py's fix and the P/4 revert (research/tools/static/collect_rejudge.py, test_collect_rejudge.sh; research/tools/ctl/)
- Claim: collect_rejudge.py now refuses (NO-CHECK) a row whose result does not name its routes row (task, set, kernel,
  form; seed = the row's or the spec's SEED=). On the 292 real rows the output is byte-identical to before. The P/4
  revert puts dyn_ctl.sh / dynsta_task.sh / test_ctl_widen.sh back to e6596cb031^.
- Check: your M1 / M2 again, plus a case the new check misses. Did the revert leave anything of the P/4 step behind
  (ctl_neg_div readers, request files)? Small; a quick one.
