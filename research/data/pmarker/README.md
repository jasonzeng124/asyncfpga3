# pmarker: auto_size.sh compared P read on different loops as one number (fix, evidence, A/B design)

Helper pmarker, 2026-12-22 (from firffm's finding, research/data/ffmem/firffm/REPORT.md section 3). Nothing here is
committed to the flow by the helper; the fix is `pmarker.patch` (`git apply --check` passes on HEAD 2b5f60fce4,
the checkout of 18:44Z; the HEAD-side rebuilds ran at 158076c8dd: research/tools/auto is the same at both, and bdc's
emission of edn_fir u4 / x2 and countnegative x2 too, storeonly's landing (de379f3545) notwithstanding).

## The flaw
research/tools/auto/auto_size.sh compares two routes by P in two places: the search phase ships its route only if
`P3 < P0`, a trim round is kept only if `pnow < pprev`. P is the period of the net eventgraph.py's auto marker picks
(the kernel request net with the longest run of equal rise intervals). In a nest that net can sit on either loop: with
the search's 2-deep load-result links edn_fir u4's inner trips alternate, no inner net keeps a run of equal single
intervals, the marker moves to an outer-loop net and P is one OUTER trip (886707 ps) against the base's one INNER trip
(26796 ps). The faster route was refused (firffm: bench latency per call 0.884 / 0.784 of v30's shipped route, meas).

## The fix (pmarker.patch: research/tools/auto/pmark.py new, auto_size.sh +36 -6)
- After every stack whose P enters a comparison (final it I, it I untrimmed, the trim-back, each trim round) auto_size.sh
  writes a record `pm_TAG.txt` (pmark.py rec): P (the line's), the marker net (check.txt's net id named by nodes.tsv),
  stride, level (marker periods in the longest call), latency per call (benchres.txt of the same run: sum over batches of
  latmin x fclk_ps, the A/B's lat_call_sum statistic at the stack's column), and every request net's rises per graph
  period. The stack memo (AUTO_CKPT) restores the graph files, so a memo hit gives the same record.
- `pm_lower NEW BASE PNEW PBASE` decides the search's ship (`P3 < P0` before) and each trim round (`pnow >= pprev`
  reverted before):
  1. same marker net, or ONE LOOP shown: the new marker rises as often per period of the base route's graph as the
     base marker (or the converse) -> `PNEW < PBASE`, the caller's numbers: exactly the old test;
  2. otherwise -> latency per call over the same batches (lower iff strictly lower); none comparable -> not lower;
  3. record missing / marker unknown / tool failure (exit status not 10 / 11) -> `PNEW < PBASE` as before, logged.
- log.txt gets one line per comparison: "search: P markers: new P=.. on NET (stride S, L per longest call) vs base P=..
  on NET (...): same marker | one loop (...) | NOT one loop (...): P compared | latency per call compared ...: lower |
  not lower". The old lines ("search: ... P=a vs ... P=b", "trim: it I round R: P=a (before the round: b)", "ships ...
  (P not lower)") are unchanged.
- Why the loop test and not the net name: on ordinary searches the auto marker moves between nets of ONE loop (a new
  structure moves the tie): su_prime_1 n33_req -> n49_req, su_loop_path_1 umem_controller5_s0_req ->
  umem_controller3_s0_req (both 1 rise per period, the same level). A name test would send those to the latency.
- Why latency and not "the base marker on the new route" (candidate a): lane2_run.sh deletes dump.vcd, so (a) costs a
  second GLS of the route (about 1 h on edn_fir) per such comparison, and it times only the marker's loop (not the
  outer step, the loop entry, the call). The latency per call is already measured by the same run, is one quantity
  whatever the markers, and is the figure the A/B and the form rule judge. Its 12 ns grain makes it a poor everyday
  criterion (negctl/: a latency-always variant changes 1 of 10 ordinary decisions -- su_loop_path t1's trim round,
  P 24936 < 24990 with equal latency), so it is used only where P is not one quantity.
- No knob. eventgraph, lane2_run.sh, cells/gls, corner_audit.py and rule() are untouched: no memo key moves (stk_key,
  rck_key, suite_one's dck_key read none of the changed text).

## (i) The refused routes, rebuilt and measured: the fixed comparison ships them
Each route rebuilt from the farm's auto dir (tools/mkspec.sh: start_IT.vh, trim_IT.txt, seed, INPLACE; tools/rbstack.sh =
research/tools/eventgraph/board_rebuild.sh as firffm's rebuild.sh, nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh
passed: out/toolchain_wtffm.txt), its sdf checked against the farm's it_IT.txt (every one MATCH: out/rbstack.log), then
the stack auto_size.sh runs on it (research/tools/fifteen/lane2_run.sh: routed-delay GLS, eventgraph auto marker,
BENCHRES) -> graph files (out/graphs/NAME, nodes.tsv kept in the helper's dir only) -> `pmark.py rec` (out/records/) ->
`pmark.py cmp` as the search phase calls it (tools/fixcheck.sh, tools/evidence.sh -> out/evidence.txt). Every P below
equals the farm's to the ps; every stack VERDICT EQUIVALENT, ffmux-clean.

| pair (checkout) | base it0: sdf, P on marker (periods per longest call), lat | search's it1 | old | fixed |
|---|---|---|---|---|
| edn_fir u4 s1, ffm_ab2/61 (8b5a9d81c4 + ffm.patch) | 2914c162, 26796 on ucond_br2_req (2550), 546624 ns | fc25023a, 886707 on umem_controller3_s0_req (50), 355092 ns | not lower | NOT one loop -> latency 0.650: lower |
| countnegative x2 s1, if_ab/1 (de03e52cde + ifconv.patch; = HEAD's emission) | ed18d4ce, 31657 on n44__4_req (404), 127908 ns | 1ee2ddae, 445396 on n14__3_req (20), 90240 ns | not lower | NOT one loop -> latency 0.706: lower |
| edn_fir u4 s2, v30 val_build_s2/79 (rebuilt at 158076c8dd = HEAD's flow code) | e6e2804c, 26221 on umem_controller5_s0_req (2554), 535680 ns | a723ff5f, 876475 on umem_controller3_s0_req (50), 350976 ns | not lower | NOT one loop -> latency 0.655: lower |
| countnegative x2 s2, if_ab/2 (as s1) | b45e895c, 33421 on n44__5_req (404), 135000 ns | 290e02ad, 395457 on n21_req (20), 80160 ns | not lower | NOT one loop -> latency 0.594: lower |
| countnegative x2 s4, if_ab/4 (as s1) | not rebuilt; the farm's: e072240a, 34310, longest call 1153 cycles (lat_max_cyc, which equals the stack's own on s1 and s2) | 6482864d, 432969 on n21_req (20), 87720 ns (731 cycles every call) | not lower | latency only, against the farm's it0: 731 / 1153 = 0.634 (loop test not run: no it0 graph) |


The loop test on these pairs: the base marker rises 50 x (edn_fir) / 20 x (countnegative) per period of the it1 graph,
where it1's own marker rises once; it1's marker is no node of the it0 graph (0 x). So the two P's are an inner and an
outer trip; the latency per call of the same stacks (lat = sum over the bench's batches of latmin x 12 ns) decides.
lat is the stack's own column (the routed sdf's delays, as auto_size.sh sees it), not the meas / slowmax corners the
suite reports (c1_it0: 127908 ns here, 129360 ns the farm's lat_call_sum_ns; its longest call 1066 cycles = the farm's
lat_max_cyc).

## (iii) Negative controls (out/evidence.txt; mutants in negctl/)
- The swap, on the same records: the slower it0 offered as the new route against it1. Its P reads lower, so the OLD test
  accepts it ("lower"); the fixed comparison refuses it (latency 1.539 / 1.526 edn_fir s1 / s2, 1.417 / 1.684
  countnegative s1 / s2). The check "the
  fixed comparison ships the faster route and refuses the slower" fails on the old code.
- negctl/pmark_mut_oneloop.py (the loop test always says one loop = the old comparison with the new log): refuses it1 on
  all four pairs -- the flaw reproduced, the (i) check fails. negctl/pmark_mut_inv.py (latency order inverted): refuses it1,
  (i) fails.
- negctl/pmark_mut_pinv.py (P order inverted where P is compared): (i) cannot see it (no P comparison in (i)); the (ii)
  replay does: all 6 comparisons of su_prime_1 and su_loop_path_1 t17 CHANGED (negctl/out_replay_mut_pinv.txt).
  negctl/pmark_mut_latalways.py (latency everywhere, candidate (b) alone): 1 of 10 CHANGED
  (negctl/out_replay_mut_latalways.txt).

## (ii) What it does not change: where the two P's are periods of one loop, the same branch, byte for byte
From the code (pmarker.patch):
- pm_rec only writes `$O/pm_TAG.txt` (`|| :`, never fails the run) and reads only the graph files and the stack line.
- The search: `lw` is computed only when both P's are non-empty; the condition goes from
  `[ -n "$P3" ] && { RC != 0 || -z P0 || P3 -lt P0; }` to `[ -n "$P3" ] && { RC != 0 || -z P0 || lw = 0; }`, and on
  one loop `lw = 0` iff pmark.py's `int(P3) < int(P0)` -- the same digits bash compared. The trim: revert iff
  `-n pnow && -n pprev && ! pm_lower`, on one loop iff `pnow >= pprev`, as before; pprev moves as before (ptag beside).
- pmark.py exit status other than 10 / 11 (a crash exits 1): `[ PNEW -lt PBASE ]` in bash, as before (tested with a
  pmark.py that exits 1: both orders give the old answers; out/out_glue.txt).
- Only new lines are added to log.txt ("... P markers: ..."); no reader of log.txt (auto_size.sh's resume greps
  '^late-after-search:' / '^phase 2', finish_state.sh, fold_cmp.py's "search: ... Error") matches them. No memo key reads
  the changed text: stk_key (eventgraph, lane2_run.sh, ffmux_scan.py, cells/gls), rck_key (declare -f rule: rule() is
  unchanged), suite_one.sh's dck key (declare -f draw).
- Checked on the logs of 7 local AUTO_CKPT runs, the only ones with stack memos (the farm returns no graph files):
  replay.py rebuilds each stack's graph files from its memo, makes the record, and replays every comparison the log made
  with the fixed code: su_prime_1 (divack4: trim r2, r3, search), su_loop_path_1 (storeonly t17: two trims, search;
  t1: trim), su_if_loop_3_1 (trim, equal P), su_fibcall_1, su_collatz64_2 (trims), su_fill_1 (none): 10 comparisons,
  10 SAME branch (out/out_replay_local.txt, out/out_replay_local2.txt). Both searches had DIFFERENT marker nets on
  one loop (n33 -> n49; umem_controller5 -> 3), shown by the loop test and compared on P.
- The scan's history (research/data/ffmem/firffm/out/scan_pjumps.txt): of 2215 search acceptances 2205 are within 0.4-2.5x; the level
  jumps are 10 (edn_fir u4 4, countnegative x2 4, atax x2 1, fold64 x2 1); of 7196 trim rounds 30 (branchloop x2,
  image_resize x2, flows v10-v17). The fix can change a decision only where the loop test fails AND the latency order
  differs from the P order.

## The A/B (designed, NOT filed): pm_ab
- Body research/data/pmarker/pm_ab.sh (em_ab.sh / if_ab.sh's checks and export line; arm pm = HEAD + pmarker.patch
  committed in a private worktree $RUNS/wt_pm, every lane at that commit; ctl = the checkout; the kernel's fixtures are
  the checkout's in both arms), tasks research/data/pmarker/tasks.txt (48: 1-24 arm, task N + 24 its ctl), request draft
  research/data/pmarker/pm_ab_request.sh (array=1-48 cores=2 mem=16G time=720; to file, copy it to
  research/cluster/requests/pm_ab.sh).
- Kernels = those whose search / trim decision can change: a decision changes only where the loop test fails (the two
  P's are not shown to be periods of one loop) AND the latency order differs from the P order. Named by the farm's
  history (firffm scan_pjumps.txt, every search and trim comparison of every result): edn_fir (u4 s1 s2 s4 in ffm_ab2,
  s2 in v30's val_build), countnegative (x2, if_ab 4/4), fold64 (x2, a v14 search 4.7x), branchloop and image_resize
  (x2 trim rounds, v10-v17; image_resize's one KEPT round, np_np_v14ab_patd/15, took a marker change as a 35x gain); by
  reasoning: twoloops (two loops in sequence: a marker switch between them leaves the P ratio near 1, invisible to the
  scan). Not included: atax (memorder_cov s2, 43.8x) is outside the table (not in kernels.txt, not a validation kernel);
  nested_loop / video_filter (nests: a level switch there makes a big ratio, and none was ever seen).
- time=720: 3x the longest history is above the cap (edn_fir ffm_ab2 61-64 6.9-8.3 h; countnegative if_ab 1-4 2.3-3.5 h;
  twoloops 1.7-3.9 h; fold64 0.8-1.3 h, branchloop 0.4-0.5 h, image_resize 0.7-1.7 h in tripfuse_a / tripcut_a / ffm_ab2).
- Judge: research/tools/ab_pair_ctl.py pm_ab research/data/pmarker (tests 1, 2) and research/data/pmarker/pm_judge.py
  pm_ab research/data/pmarker (test 3 and the arm's comparison lines).

## PREDICTION (written 2026-12-22T16:58:15Z, before any pm_ab route exists and before the v2 (edn_fir s2) and c2 / c4 rebuilds below finished)
Ctl (task N + 24) is known by determinism (the farm gives the same sdf and lat for the same flow code and fixture across
checkouts: if_ab ctl 21-23 = val_build countnegative s1-s3): edn_fir = v30 val_build (s1 u4 403968, s2 x2 426288 with u4
529488, s3 u4 381216, s4 u4 424848 ns); countnegative = if_ab's arm (x2: 129360 / 134106 / 133080 / 139980 ns); the h
kernels = their v30 / HEAD results.
1. Changed decisions: exactly 5 pairs, edn_fir s2 (the u4 search) and countnegative s1-s4 (the x2 search); each logs
   one "NOT one loop ... latency per call compared ...: lower" line and ships the search's it1 where the ctl kept it0.
   Every other pair (edn_fir s1 s3 s4; fold64, branchloop, image_resize, twoloops s1-s4: 19 pairs) logs only
   "same marker" / "one loop" lines and is the same task twice: same sdf, x4_sdf, form, lat (ratio 1.000).
   A NOT-one-loop line in one of those 19 is a miss of this prediction (the arm then says what it measured).
2. edn_fir s2: u4 ships it1 at 0.60-0.72 of u4 it0 (e1 measured 0.650), u4 lat 320000-380000 ns < x2 426288, form u4;
   ratio arm / ctl 0.75-0.90 (point 0.82). edn_fir geomean over s1-s4 0.93-0.97 (point 0.95).
3. countnegative s1-s4: x2 ships it1, ratio 0.62-0.78 each (point 0.70: c1 measured 752 vs 1066 cycles per longest
   call); geomean 0.66-0.75.
4. Tests 1-3 below pass; no "marker unknown" or "pmark.py failed" line in any arm log.

Addendum 2026-12-22T18:44:14Z (not a change of the prediction): HEAD moved to 2b5f60fce4, which landed storeonly in bdc/emit.py
(de379f3545). bdc/auto.py + bdc/emit.py with the flow's BDC_* settings give the same it0 Verilog for edn_fir u4, edn_fir
x2 and countnegative x2 at 2b5f60fce4 as at 158076c8dd (only the header's path differs), so the ctl expectations above
stand for the it0 routes; the h kernels' ctl is whatever the filing checkout builds (the prediction for them is the
same task twice, which does not depend on it). pmarker.patch applies on 2b5f60fce4; pm_ab.sh's checkout checks pass there.

## Decision rule (fixed before the run)
ADOPT pmarker.patch iff (1) research/tools/ab_pair_ctl.py pm_ab research/data/pmarker: no PASS / EQUIVALENT / clean
lost against the ctl; (2) the same: no kernel's geomean (arm / ctl lat_call_sum_ns over its seeds) above 1.03; (3)
research/data/pmarker/pm_judge.py pm_ab research/data/pmarker: every pair whose arm logged no CHANGED comparison is
identical to its ctl (sdf, x4_sdf, form, lat_call_sum_ns), and no "pmark.py failed" line. (1) or (2) failing: REJECT
(the patch stays out; the A/B says which route lost). (3) failing: HOLD until explained (the patch changed something
besides the comparison). A missing task is rerun before the rule is read. Misses of the PREDICTION's numbers do not
decide; they are reported beside the rule.

## What this does NOT show
- No auto_size.sh run with the patch: shown are the comparison itself on rebuilt routes ((i), (iii)), the shell glue
  (out_glue.txt: a pmark.py that fails gives the old decisions) and the replay of 7 local runs' logs ((ii)). The flow
  end to end with the patch is the A/B's to show (pm_ab, designed, not filed).
- The trim path on a real level change: no trim round with a marker on another loop was rebuilt (the history scan's 30
  trim jumps are branchloop / image_resize x2 in flows v10-v17); the trim calls the same pm_lower.
- The latency compared is the stack's (routed sdf, the auto flow's own column, 12 ns grain), not the meas / slowmax
  corners the suite reports, and not the board.
- Rebuilt: edn_fir u4 s1 of ffm_ab2 (ffm arm) and u4 s2 of v30 (HEAD's flow), countnegative x2 s1 and s2 (pairs), s4's
  it1 (against the farm's it0). Not rebuilt (specs in specs/): edn_fir ffm_ab2 s4 (e4_*), countnegative s3 (c3_*) and
  s4's it0 (c4_it0); ffm_ab2 s2 had no spec made. Each comparison is one route per side, as the flow makes it (the
  routes are the farm's, byte for byte by sdf), not a seed sample of the change's effect: that is the A/B's. atax x2 (memorder_cov s2) is outside the table and outside the A/B.
- (ii) at the farm's scale: farm results return no graph files, so only the 7 local AUTO_CKPT runs could be replayed
  (10 comparisons). The A/B's test 3 checks it on the 19 pairs predicted unchanged.
- The final lat of a changed pair (after the phases that follow the search) is PREDICTED, not measured.

## Research, 19:17 UTC: committed; pm_ab HELD with fofall / divack3 (filed once gendyn_a2 / v are submitted)
- pm_ab.sh's set-v block is changed from the helper's draft so that it works both before and after the validation
  join (research/data/validation/merge, suitejoin2.patch). The "is a suite kernel" refusal is gone. A u4 / p8 fixture
  already committed in cloud/fixtures must be byte-identical; otherwise it is copied as before. This is the same edit
  as suitejoin2_abguards.patch makes to fofall / divack3.
- Dry run (dryrun/dry.sh, dryrun/dry_h0_hj.txt), suite_x4.sh stubbed, tasks 1 / 25 / 5 / 29 (edn_fir s1 and
  countnegative s1, arm and ctl):
  - At 1a392909a5 (h0) and at h0 + suitejoin2.patch (hj), the records are identical:
    - each arm's head is its local pmarker commit with pmark.py present;
    - each ctl has pmark.py absent;
    - the fixture md5s (edn_fir 9dc336b9 with u4 7af68adb; countnegative 92623676) are equal across arms and heads.
  - NEG: the helper's unmodified body at hj FLOW-FAILs "edn_fir is a suite kernel".
- It must be SUBMITTED BEFORE THE x8 LANDING: its v30-code check greps suite_x4.sh for 'for f in u4:x4 p8:p8', which
  u8_landing.patch changes. That is why it is held with fofall / divack3: file them together once gendyn_a2 / v are
  submitted, and land x8 after all three are submitted.
