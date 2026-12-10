# xblock: the cross-block memory-order token (BDC_MEM_XBLOCK, on by default since 2d1b88e2a7) as board_rebuild.sh specs

15 force-mc LSQ tests x placer seeds 1-4 = 60 routes: xblock_cov's 8 (tasks 14 / 15 from xblock_cov_r1) and xblock_cov2's 7.
Every one PASSED 4 / 4 m50 draws with every array right after every call, rule-CLEAN, bits EQUIVALENT, ffmux-clean, on
nextpnr a18 (8eb763d9512916cd), sized in place (research/data/memorder/xblock/README.md, routed_cov.txt).
Without the token bdc refuses all 15 ("a token across blocks pairs executions that need not alternate"), so these have no
routed baseline: on silicon they test correctness only.

Made with `mk_board_specs.py OUT results/xblock_cov results/xblock_cov_r1 results/xblock_cov2 --all --inplace --stagefix
--part-env research/cluster/requests/xblock_cov2.sh` (the two requests' bodies and export lines are the same; the later part
supersedes an earlier one for the same seed). Then MLIR=research/data/memorder/xblock/fixtures/K.mlir was written into each
spec: the routes were built from the force-mc fixture copied over build/frontend/K (rw=none), which mk_board_specs.py reads
as "no override" (MLIR=-), as for research/data/suite/board/tree. The ENV keeps AUTO_PROVED_RW=cache from the export line
(the requests unset it after); board_rebuild.sh hands MLIR to lane2.sh as MLIR_OVERRIDE, so the memo is not consulted, as
for the tree's specs, whose rebuilds all hit their farm sdf. The sdf check is what says it.

BDC_STORE_LOOPTOKEN_MC=1 (flow v24) changes none of these emits (research/data/memorder/xblock/mc_identity.txt), so these are
flow v24's routes too. FASM: every spec now carries the trimmed fasm md5 of a rebuild that hit its farm sdf (bqfill_xb, 58 / 58 OK on the farm,
2026-12-08; test_memory_14 s1 and wrap_if s1 earlier), so board_rebuild.sh refuses any route the farm did not judge.
The 58 lines as the farm wrote them: bqfill_xb_fill.txt.
