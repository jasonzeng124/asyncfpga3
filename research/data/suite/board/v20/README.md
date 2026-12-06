# v20: flow v20's routes of the whole suite as board_rebuild.sh specs (62 kernels x seeds 1-4)

Flow v20 = v19 + the predicated form (bdc/frontend.sh steps 4e / 9); v19 = v18 + exact speed-ups + counted-loop unrolling.
Its route for each (kernel, seed), all PASS 4 / 4 m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean on nextpnr a18
(8eb763d9512916cd), sized in place (INPLACE=1):
- the 41 kernels neither unrolling nor predication touches: flow v18's (parts 1a-4b and their resumes; v19 reproduces v18's
  result lines, sdf included: v19x), sobel s1 from v19x (v18 never finished it);
- the 12 counted-loop kernels (brhash countloop fold64 horner iterative_sqrt lfsrfind nest3 nested quadrec twoloops varshift
  xorshift): v19u_1-4 (twoloops s1 PNR-TIMEOUT there: suite13t_s5a_v20_tl1);
- the 9 predicated kernels (gcd isprime collatz64 collatz iterative_division sqrtsub ipow branchloop while_loop_3): v18pr's
  arm (v18 + the predicate transform, the same fixtures v20 ships) and v20pr_r (gcd s3, isprime s1, while_loop_3 s1).
Made 2026-12-05 by `research/tools/suite/mk_board_specs.py research/data/suite/board/v20 <parts> --all --inplace --stagefix
--part-env <the group's request>`, one call per group (v18_1a's export line for the first, v19u_1's, v18pr's with
--cache research/data/predicate/cache_pr.tsv, v20pr_r's), the 21 changed kernels removed from the first group's output.
246 of 248: twoloops s1 and sobel s4 (v18's 4b_r1) still running.
FASM: 60 filled from local rebuilds of the same routes (same K, seed, sdf, start sizes, trims, MLIR, ENV: ../v18s1,
../v18mem, the sizer-reach rebuilds); the rest by the farm request bqfill_v20.
**All 246 filled (2026-12-05 20:02 UTC):** bqfill_v20 rebuilt the other 186 byte for byte (each line `board_rebuild: K seed S
OK -- sdf <the spec's>`, 186 / 186 OK) and its trimmed fasm md5s were written in with `mk_board_specs.py --fill` after
checking each sdf against the spec. Left: twoloops s1 (suite13t_s5a_v20_tl1b) and sobel s4 (suite13t_s5a_v18_4b_r1_r1).
**twoloops s1 (2026-12-05 21:25 UTC):** from suite13t_s5a_v20_tl1b/1 (PASS 4/4 rule-CLEAN EQUIVALENT ffmux-clean, P 14600;
search-phase structure BDC_FORK_OUT_LINK in its ENV) by `mk_board_specs.py research/data/suite/board/v20
<tl1b results> --all --inplace --stagefix --part-env research/cluster/requests/suite13t_s5a_v20_tl1b.sh` (tl1b's export
line = v19u_1's but PNR_TIMEOUT 30000); rebuilt here at ceff3badca on npnr_a18 with build/frontend = cloud/fixtures/frontend:
`board_rebuild: twoloops seed 1 OK -- sdf f410d590, trimmed fasm bdda74ed`, filled. **247 of 248; sobel s4 still running.**
Board item 67 filed (BOARD-QUEUE run order 1w).
**sobel s4 (2026-12-06 09:3x UTC):** from suite13t_s5a_v18_4b_r1_r2/21 (v18's trim-only resume of 4b_r1_r1, which was
preempted; PASS 4/4 rule-CLEAN EQUIVALENT ffmux-clean, sdf b761e09b, call latency 223956 ns) by `mk_board_specs.py OUT
<r1_r2 results> --all --inplace --stagefix --part-env research/cluster/requests/suite13t_s5a_v18_4b_r1_r2.sh`; rebuilt at
item 67's commit 663de931cf (a worktree with build/frontend = its cloud/fixtures/frontend, dynamatic linked) on npnr_a18:
`board_rebuild: sobel seed 4 OK -- sdf b761e09b, trimmed fasm 4bddc193`, filled. **248 of 248.**
bdc/, cells/ and research/tools/ have changed since 663de931cf (flow v21 and later), so the board's tree for item 67
stays 663de931cf, with sobel_s4.spec and sobel_s4_start.vh copied in from this commit (BOARD-QUEUE item 67).
