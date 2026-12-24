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
4. MILP sweep (running): milp_fibu8_local.sh = dynbuf_milp_next1fx.sh's body from NAME= down with only the task table,
   milp_in and manifest names changed (diff: 2 lines), tasks milp_tasks_fibu8.tsv (fpga20 / fpl22 x the 11-CP grid),
   inputs check OK, fixture_guard MATCH.

Next: stage2.py research/data/dynbuf/fibu8/scope_fibu8.tsv $SHARED/dyn38/milp_out $SHARED/dyn38/front_milp
research/data/dynbuf/fibu8; route waves (on-merges seeds 1-5, seed 1 of every placement) on the farm; the joined pick;
the pick's held-out seeds 2-5.
