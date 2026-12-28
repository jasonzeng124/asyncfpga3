# pmarker: auto_size.sh compares P read on different marker nets (loop levels) -- fix, evidence, A/B design

## STATE (2026-12-22T19:14:07Z) -- FINISHED; nothing running
- Deliverables in keep/ (MANIFEST.txt maps them to research/data/pmarker/...; README.md is the write-up):
  pmarker.patch (md5 5dced10f; applies on HEAD 2b5f60fce4): research/tools/auto/pmark.py (new) + auto_size.sh (+36 -6).
  A/B pm_ab (NOT filed): ab/pm_ab.sh, ab/tasks.txt (48), ab/pm_judge.py, ab/pm_ab_request.sh; PREDICTION + decision
  rule in README.md (16:58:15Z, addendum 18:44:14Z).
- (i) measured on rebuilt routes (sdf = the farm's for all 10; nextpnr 8eb763d9512916cd npnr_a18; out/evidence.txt):
  the fixed comparison is NOT one loop -> latency per call, and ships the refused it1 in every case:
  edn_fir u4 s1 (ffm_ab2/61) 0.650, edn_fir u4 s2 (v30 = HEAD flow) 0.655, countnegative x2 s1 0.706, s2 0.594;
  s4's it1 vs the farm's it0 longest call 0.634. Old test: not lower in all.
- (ii) 7 local AUTO_CKPT runs replayed: 10 comparisons, 10 SAME. (iii) swap: old accepts the slower route, fixed refuses
  (1.417-1.684); mutants fail the (i) check (oneloop, inv) or the (ii) replay (pinv 6/6 CHANGED).
- Cleaned: /tmp worktrees (wt_ffm, wt_if, applytest) and bq dirs removed + pruned. KEPT: $WD/wt (detached 72f125bf83
  with the patch applied, uncommitted; keep/tools use its pmark.py) -- remove with
  rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune
- Not done: e4 (ffm_ab2/64) pair, countnegative s3 and s4's it0 (specs ready in keep/specs/); the A/B itself.

## Design of the fix (why this one)
- P = period of eventgraph.py's auto marker net. Two routes' markers are often DIFFERENT NETS OF ONE LOOP (measured on the
  local replays: su_prime_1 search n33_req -> n49_req, su_loop_path_1 umem_controller5_s0_req -> umem_controller3_s0_req,
  both 1 rise per period, level 499 / 168 periods per call): a name test would send ordinary searches to another
  quantity. So the test is the LOOP: a net is on a marker's loop when it rises as often per period of that route's graph
  as the marker itself (nodes.tsv; an outer-loop net is no node of an inner-loop graph, an inner-loop net rises 50 x per
  outer-trip period).
- Same net, or one loop shown in either graph: P compared exactly as before (PNEW < PBASE, the caller's numbers).
- Otherwise: latency per call (BENCHRES of the same stack: sum over batches of latmin x 12 ns = the A/B's lat_call_sum
  statistic at the stack's column), over the same batches; none comparable: not lower (base stays).
- Record missing / marker unknown / tool failure: P as before (logged).
- Why not (a) "base marker on the new route": the dump is deleted by lane2_run.sh, so it costs a second GLS of the route
  (~1 h for edn_fir); and it measures only the marker's loop. Latency per call is already measured by the same run,
  counts every loop and the outer step, and is the figure the A/B and the form rule judge.
