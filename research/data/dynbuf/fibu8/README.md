# fibu8: Dynamatic's fibcall from the same u8 fixture as ours (weekly review 2026-12-24 1f; main, 2026-12-24)

Why: the static table's fibcall row compares our u8 pick with Dynamatic's best over its scope, which had only
front_val_u4 (scope_all.tsv). PROGRAM 4.2: each side takes its best per kernel; Dynamatic built from the same input as
ours when our frontend changed it (the u8b precedent, research/data/unroll8/README.md).

Done (2026-12-24, all local, bot node):
1. Export: `research/data/validation/vstage.sh u8 fibcall` (front_same.sh, Dynamatic at $HOME/dynamatic, dynamatic-opt
   f5f405d02a224aac = $SHARED/dynbuf_tc/dyn's) -> $SHARED/dyn38/front_val_u8/fibcall, manifest
   research/data/validation/dyn/front_val_u8_manifest.sha256 (50 lines), line in front_val_u8.txt: on-merges, 13 calls,
   0 differ, sum 122 cycles (front_val_u4: 132).
2. Profile: mkfreq.py on the staged front's vectors -> $SHARED/dyn38/milp_in_fibu8/fibcall@front_val_u8/freq_vec.csv
   (milp_in/ is read-only; stage2.py finds frequencies in any milp_in*/ beside MILP_OUT; dir made read-only after),
   sha256 in milp_in_fibu8.sha256. The same command on front_val_u4 reproduces the committed u4 profile byte for byte.
3. On-merges arm: front_milp.sh on-merges with the staged front as REF, from a worktree with
   research/data/dynbuf/dynamatic_est_fifo.patch applied and build/frontend = cloud/fixtures/frontend (as the MILP body):
   hw 9ddee0d9a055 = the staged front's, 46 buffers, 122 cycles, 0 of 13 calls differ -> $SHARED/dyn38/milp_out/
   fibcall@front_val_u8/om.tar.gz (line.txt without wall_s: not measured). Without the patch the estimator reads
   build/frontend's x2 fibcall fixture first (dynamatic_est.py fixture_dirs) and dyn_vsim differs on 10 / 13 calls: the
   body's patch is required, as the request headers say.
4. MILP sweep (2026-12-24T19:19-19:47Z, local part): milp_fibu8_local.sh = dynbuf_milp_next1fx.sh's body from NAME= down
   with only the task table, milp_in and manifest names changed (diff: 2 lines), tasks milp_tasks_fibu8.tsv (fpga20 /
   fpl22 x the 11-CP grid): both tasks status=OK, 22 / 22 arms ok (10 stopped on CBC's 300 s limit, the incumbent used,
   as on other fronts), every arm 13 calls 0 differ; inputs check OK, fixture_guard MATCH; walls 24:26 / 22:38, maxrss
   140 MB (milp_local/).
5. stage2.py (fibu8 OUTDIR): 22 distinct placements + on-merges (placements.tsv, arms_all.tsv; cycles 68-529, on-merges
   122; front_val_u4's: 79-521, on-merges 132). front_milp_manifest.sha256 (not committed, as in the other scopes) filtered
   to this scope's 1044 lines; fronts_manifest.sha256 = the front_val_u8 lines + those.
6. Route waves FILED 2026-12-24 (unpacked: the start-tests were of the one-row body; packed tasks had no farm run yet):
   dynbuf_fibu8oma (on-merges seeds 1-5, routes_fibu8om.tsv) and dynbuf_fibu8ma (seed 1 of the 22 placements,
   routes_fibu8m.tsv); headers req/header_fibu8om.txt / header_fibu8m.txt, PREDICTION written 19:48Z before the
   start-tests. Start-tests (header_vars_fibu8om.txt / _fibu8m.txt): on-merges s1 OK, sta_so_slow 23497 = 1.42 x u4's
   on-merges s1 (OUTSIDE the predicted 0.8-1.4: a miss); fpl22_2 s1 OK, 10145 = 0.96 x u4's fpl22_2 s1. Manifest
   1094 lines rc 0, NEG rc 1.

Next: pass2.py (it takes routes files under research/data/dynbuf/, fibu8/ included); the joined pick (placements /
arms / refused of scope_all + rolled + fibu8); the pick's held-out seeds 2-5 (check each row's env against its seed-1
route's: the pick2a lesson); the table's fibcall row then compares ours u8 with Dynamatic's best over u4 AND u8.
