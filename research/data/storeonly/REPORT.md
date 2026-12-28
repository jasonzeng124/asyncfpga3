# storeonly helper REPORT
Started 2026-12-22 10:45Z. Worktree $WD/wt (detached at 2775b11804, base, clean). Patched emit tree /tmp/bot/tmp/storeonly/wtp
(HEAD + patch, uncommitted). Filing worktree /tmp/bot/tmp/storeonly/wtf (2775b11804 + local commit 1f91e44032 with
research/data/storeonly/ = keep/{storeonly.patch, so_ab.sh, tasks.txt, README.md, emdiff_so.txt}). (all these worktrees removed 13:40Z.)
## STATE (13:40Z) -- FINISHED, nothing running
- done: storeonly.patch (keep/, md5 a94fb573; on 2775b11804, applies unchanged on bdd026d7a3 and on HEAD + ffm.patch);
  emission diff keep/emdiff_so.txt (4 CHANGED: loop_path, single_loop, nested_loop, if_convert; 115 SAME; 43 refused
  by both) and keep/emdiff_ffm.txt (on top of ffm.patch: the same); keep/endchain.txt; RTL keep/rtl_results.txt + README
  table (all base/so/slowed PASS with the end monitor clean; mut_end monitor-FAILs, bench PASSES = bench blind to the
  end; mut_order_slowd bench FAIL); so_ab.sh + tasks.txt (32) + request_so_ab_NOT_FILED.sh (NOT filed);
  formal_question.md (NOT posted); README complete; MANIFEST.txt.
- PILOT so_ab task 1 (loop_path s1 x2, arm so, 10:54-12:06Z): PASS 4/4, EQUIVALENT, clean, lat 4326, sdf 11ed4ff9.
  CTL so_ab task 17 (same checkout, 12:06-13:39Z): PASS 4/4, EQUIVALENT, clean, lat 5382, sdf 438af5a8 = v30's record
  exactly. so / ctl = 0.804 (PREDICTION 0.82, 0.75-0.95, committed 10:53:55Z before launch). nextpnr 8eb763d9512916cd.
- cleanup: $WD/wt and every /tmp worktree removed + pruned; routed outputs kept (until the job ends) in
  /tmp/bot/runs/storeonly/{t1,t17} (out/t1, out/t17 copied to keep/pilot/).
- next (research agent): commit keep/ as research/data/storeonly/ (MANIFEST); post formal_question.md; file the A/B
  (copy request_so_ab_NOT_FILED.sh to research/cluster/requests/so_ab.sh) if wanted.
