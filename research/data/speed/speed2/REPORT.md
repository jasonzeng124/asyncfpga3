I finished the speed-up on its first measurements, and then it was overtaken upstream. Your commit 94f45315d6 already makes BUILD-pinned specs rebuild at HEAD and fill the cache, which is the speed-up I proposed. So the patch I deliver saves no time: it fixes a correctness bug that 94f45315d6 made live, and $SHARED/rcache already holds 50 entries carrying it.

`$SHARED/helpers/speed2/REPORT.md` is the stale 12:29Z version (it says "read before filing rj_ship_a", and the patch it describes is gone); the harness blocked me from rewriting it, so this message replaces it. `keep/` is complete; `keep/MANIFEST.txt` lists every file with its md5.

**Profile** (2540 tasks finished 12-22 12:00Z to 12-23 10:55Z, 3574 core-h, plus at least 175 core-h of killed attempts):
- By kind: flow A/B arms 46 %, npnr runs 12 %, gensuite (vvp, before the switch) 10 %, Dynamatic edges 9 %.
- By phase: rule 38 %, unseen 18 % (about 3/4 of it rule forks), simulation 17 %, idle 12 %. Since the simulator switch, rule plus forks is 66 %.
- Biggest share outside the rule: rebuilding the same shipped specs, 887 core-h.
- rj_ship_a on the farm (215 of 221 tasks, old rj_task.sh): 75.5 core-h, not the ~120 I projected. 133 rebuilds took 73.1 core-h and filled nothing, and every one was a pinned spec. A cache hit cost 0.068 core-h against 0.55 for a rebuild (12 %). So the next wave over these routes pays about 73 core-h once to fill, then about 9 per wave.

**The bug:**
- After a BUILD build, `r/xray.sdf` is made by the BUILD commit's prjxray-delay code. Every BUILD commit in use predates 0647ce6577, so the file has no `FAST_MAX` comments.
- `board_rebuild.sh` stamps it with HEAD's code md5 (ea6410d1b51a93e5) and fills it. Every later hit then keeps it as HEAD's.
- The 50 entries were filled by farm nodes between 10:19Z and 13:26Z, mostly by rj_ship_ar, which is running now. The others are tripfuse/board_cutall, unroll8, u8s1 and kwin/cpl pins.
- Verdicts do not move (4 routes, byte-identical): the rule and ce_return's gate read no `FAST_MAX`. But on a hit, ce_return's "fast" corner sign-off silently falls back to SLOW_MAX (conservative), and signoff_audit stops at the first missing comment.

**The change:** `keep/speed2.patch`, 7 lines in `board_rebuild.sh` only. When the build tree's prjxray-delay code differs from HEAD's, it makes `r/xray.sdf` again with HEAD's code, as a hit with other code already does. It is not a memo key and not in the rule-code paths, and `git apply --check` passes at 4117be6343. I dropped my `rj_task.sh` change as superseded; it is kept as `results/speed2_v1_superseded.patch`.

**Measured** (one core, CPU 55, npnr_a18 8eb763d9512916cd, `toolchain.sh` rc 0): `tests/test_xray_build.sh` at 4117be6343 on rj_ar task 27 (crcu8 s3 u4) says TEST PASS.
- Verdict files are identical in all 5 arms: miss and hit without the patch, miss and hit with it, and a hit on a repaired entry.
- Without the patch: `xray.sdf` has 0 comments and the result says "kept".
- With the patch: `xray.sdf` equals the earlier reference made through built_at (39237 comments).
- Cost: +8.8 s CPU per pinned miss (+3 %), nothing on a hit.
- Earlier, at 1bc7e86ca7, 3 routes (memsum, lfsrfind, crcu8): building at HEAD with BUILD's code gave the same verdicts and inputs as built_at, which also checks 94f45315d6's path. A hit cost 8.6-16 % of a miss.
- The negative controls fail when they should: inputs differ without the fix, and the comparator exits 1 on a one-line change.

**Not shown:** no farm run of the patch; one route at the new head plus 3 at the old one, all INPLACE, no p8/x4/x8. I don't know which sign-off results since 10:19Z read a bad entry. Repair mode was tested on one private entry, not on the shared cache. CPU times come from a loaded shared node.

**To land:**
1. `git apply keep/speed2.patch`, then commit.
2. Decision for you: once rj_ship_ar finishes (its tasks run 4117be6343's code, so it keeps adding bad entries until then), run `keep/tools/xray_restamp.sh` from a checkout at the landed head to list them, then `--fix`. That re-stamps each entry, and its next hit remakes `xray.sdf` (about 10 s once) and updates the entry. I only scanned the shared cache read-only; I did not run `--fix` on it.

My worktrees and run trees are removed and pruned. I used one core at a time throughout.