# Dynamatic held-out table at v34.1b, config C (main, 2026-12-24 ~12:3xZ; results at origin/claude/cluster of that time)
Inputs: every dynrj341b_* / dynbuf_* results dir (71) archived from origin/claude/cluster into a scratch worktree at
c03380572cf; `python3 research/tools/dynbuf/pass2.py research/data/dynbuf` (p1: 37 dirs incl. the 6 reruns
dynrj341b_1om_r1 / _2f20_r1 / _2f20t_r1 / _2f22_r1 / _2f22t_r1 / _2f22_r2; p2: dynbuf_picka / _pickb; pb: 7 dirs incl.
dynbuf_pball_r1). Seed-1 picks re-run with the reruns in: `pick.py pick` = research/data/dynbuf/picks.txt byte for byte
(PLC md5 4297ae77766a, ARMS eb4ee866fdc2, as dyncol round 2), so the pick wave measured the right picks.
**Gap found (pass2.py / pick.py table):** pick.py reads a port-B candidate only from --portb-cols, but pass2.py puts every
pick-wave row in cols_p2; the 4 port-B picks (if_convert, loop_path, matrix, single_loop: picks.txt lines ending 'portb')
then show n_pick = 0. Here cols_p2.tsv was split by (kernel, front) of those 4 picks into heldout/cols_p2_pb.tsv (16 rows)
and heldout/cols_p2_def.tsv (181 rows), and the table run as
    pick.py table PLC cols_p1.tsv heldout/cols_p2_def.tsv --refused refused_p1.tsv --refused refused_p2.tsv --arms ARMS \
        --portb-cols cols_pb.tsv --portb-cols heldout/cols_p2_pb.tsv --portb-refused refused_pb.tsv > table_all.tsv
(5 kernels routed with WRAP38_PORTB=1 on their default wrapper -- image_resize, mul_example, share_test_2, vector_rescale,
video_filter -- were checked: their seed-1 rows carry the same env, so their held-out seeds are the same circuit.)
The tool fix (pass2.py writing a port-B held-out file, with a test that fails on today's behaviour) is still to do.
[Tool fix, helper dynedge 2026-12-24: pass2.py writes cols_p2_pb.tsv / refused_p2_pb.tsv by each pick-wave row's
wrapper; on these results its cols_p2 / cols_p2_pb are cmp-equal to cols_p2_def.tsv / cols_p2_pb.tsv here and README_all's
table command gives table_all.tsv byte for byte; test_pass2.sh `before` mode FAILS on the earlier pass2.py.]
**Result:** 54 kernels; 52 with 4 held-out seeds, fold64 1 (pick s2 / s3 / s5 refused), expint no pick (every route
REBUILD-FAILED). factor_so_slow (pick / on-merges in the pick's form, held-out means) geomean 0.512 over 53. The edge
rule flags 16 kernels "may improve" (another CP could beat the pick: PROGRAM 4.2's CP sweep is not finished) and 32
"refine"; the rolled MILP placements (f20r / f22r) are unrouted, so the 23 rolled kernels' picks are provisional.
**Not shown:** our side's ratio (the v34 refresh table is collected separately); Dynamatic at the CPs the edge rule asks
for; any board run.
