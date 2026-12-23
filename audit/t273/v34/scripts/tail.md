Differential (post vs post-minus-part-3, every output file; out/diff/<MODE>_<route>.txt):
| route | J (static verdict) | S (sizer, forks) | B (signoff_verdict) |
|---|---|---|---|
DIFFTABLE

## What I could not check
- Routes: only the 8 shipped seed routes I could take from $SHARED/rcache (video_filter s1 and share_test_1 s1 were rcache
  misses; no x8 route; no board_rebuild run: the routes are rcache copies whose sdf / trimmed fasm md5s I checked against
  the specs). Exactness on the other ~240 routes is inferred, not shown.
- Two fork-only branches of part 3 (lap_cut_fp's fingerprint reuse, median_hop_inc's value): a trace shows both run in
  every fork, but errors I planted in them (ng3, ng4) reach no output on mul or tm12, so the differential cannot vouch for
  them; their exactness rests on the code read (and on the fuzz for median_hop_inc).
- Mode K (ke_rule.sh, research's third mode) not run: it is a knife-edge band tool, not on the v34 verdict path.
- The farm itself: no farm access. "Farm sorts like C" is inferred from the farm's committed code.txt file order;
  "HEAD reproduces the farm" is a comparison of committed outputs (land34 head arm vs rj_ship_a), not my own HEAD run.
- Exactness under knob values other than each spec's ENV (CA_JOBS, CA_* / BD_* overrides) and under a sizer that moves
  many lines at once (my S runs move what the rule moves: e.g. 13 lines on mul).
- racemc_sd0 on a real degenerate route: none exists (real arcs.tsv have no negative arcs; race_find runs N = 20000), so
  only constructed inputs.
- a116_q3_gather (needs a gather_s4 rebuild) not run, as land34 also says.
- Soundness of parts 4 (ixrow v2), 5/5b (benchclk), 6 (sosize v3), 7, 9, 10: other helpers' items or out of scope;
  I checked them only for composition and coverage by the rule code.
- research's "HEAD rule_code 782ee5c78773" in the F4 test: not reproduced (tree state unstated); F4's property holds on
  my own trees.
- Process note: on my own scratch worktrees f4 and pl I used `git checkout -- auto_size.sh` once each to undo a temporary
  edit (pl was then restored by copy from the landing tree and diffed clean). Besides `worktree add`, I ran git apply / apply -R /
  archive / show / log / diff / ls-files on my own detached worktrees only. Nothing was committed anywhere.

## Bottom line
BOTTOM
