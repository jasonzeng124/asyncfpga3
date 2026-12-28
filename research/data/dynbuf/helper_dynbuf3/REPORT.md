The drafts are done and nothing is filed: f20, f22, alt, ompb and the edn_fir re-run are in `$SHARED/helpers/dynbuf3/keep/drafts/`. They were regenerated at 9dd33e6c0f with my three remaining patches applied. dynsta_route_val, cbcwrap and dynbuf_tools each apply there, alone and together, and the 9 dynsta patches still apply on top.

**The 7 checks (all pass):**
1. Arms (amended): 149 OK, 3 ARMS-FAILED, 2 NO-RESULT. All 1597 farm arm lines agree with `arms_all.tsv`. NEG: a changed hw md5 gives 2 DISAGREE.
2. The 7 failed arms are listed and none is staged. The 20 missing arms are all edn_fir fpl22.
3. The manifest check (`sha256sum -c` of `fronts_manifest.sha256`) passes: 74630 files, rc 0, at 13:50Z. NEG: one changed hash character gives 1 FAILED, rc 1.
4. and 5. 1556 rows (f20, f22, alt, ompb), 0 bad; all 77 om kernel/fronts still have manifest lines. NEGs: a missing front, a dropped line, a dropped om front are each reported.
6. A stage2 re-run gives byte-identical outputs. NEGs: mkreq writes nothing when MANDATE is missing, or when `part_times.tsv` lacks a part.
7. Start-test of f22 row 670 (video_filter x2, a GLS sample row, port B): status OK, GLS PASS at 10150 ps and FAIL at 5070 ps, both controls ok, nextpnr e5015ac1c00ecc25, wall 12:39.

**Task counts and times** (no request has more than 240 tasks):

| Request | Tasks | Parts | Time limit (min) | Projected core-h | Upper bound core-h |
|---|---|---|---|---|---|
| f20 | 625 | 71 / 240 / 240 / 74 | 720 / 240 / 90 / 90 | 289 | 4566 |
| f22 | 719 | 71 / 240 / 240 / 168 | 720 / 240 / 90 / 90 | 313 | 4848 |
| alt | 128 | 4 / 124 | 60 / 150 | 37 | 628 |
| ompb | 84 | 1 | 45 | 19 | 126 |
| edn re-run | 20, 1 core each | 1 | 60 | about 3 | 20 |

- The time per part is 3x its slowest projected row: the same kernel/front's dynbuf_om route time, plus the GLS image, plus GLS runs from dynedge38's per-run history.
- Every row now runs the controls, which makes the x8 rows expensive. A quadrec u8 GLS row is projected at about 5 h, so 720 is right for x8. f22a projects to 480; I set it to 720 as well.
- There is a new optional `part_times.tsv` input to mkreq.py that carries these per-part limits.

**Other results:**
- **Your ctl_widen patch:** the real run on matrix@front_val_u4 came back ctl_flip=ok, on the same route as before.
- **ompb start-test:** status OK with the patch. Without it the run was CONTROL-FAILED only on the flip control; the route itself was fine.
- **Port B (RTL scan):** 105 of 398 store rows collide on the default wrapper and all pass with port B (f20 33, f22 51, alt 21). None were refused. I skipped the port-B pass over the 293 rows that already pass the default.
- **edn_fir:** the hang is CBC's LP reader choking on one 1024-character line, not the time limit. The wrapper fixes it without changing the model. The re-run's start-test is OK: wall 5:26, which is below my predicted 8-25 min. Its cycle count is 1.32x fpga20's at the same CP, just outside my predicted 0.7-1.3x.
- **Failures** (`failures.tsv`):
  - countnegative: deterministic infeasible.
  - expint: a real unbuffered ring at CP 8 and above; it is not the cause of its rebuild failures (those are P&R capacity).
  - ipow CP 32: the estimator deadlocks; I did not establish whether that is deterministic.
- **A side effect I fixed:** the edn start-test wrote its arm into `$SHARED/dyn38/milp_out`, and a stage2 re-run then staged it. I removed both, keeping a copy in keep/, so the farm's own arm is the one that gets staged.

**What this does not show:**
- No MILP placement has been routed except the start-tests, and each of those is a single route, not a result.
- Many MILP solutions are time-limited CBC incumbents (752 arms).
- The x8 and heavy-kernel times are projections: no x8 row has run with the controls.
- The om/port-B bias stays open until ompb runs.
- I did not inspect edn_fir's x4 MILP #4.

Everything is in `$SHARED/helpers/dynbuf3/keep/` (`MANIFEST.txt` lists 117 files with md5). The worktrees and run trees are removed.
