# xbneg: the cross-block token's routed negative control as board_rebuild.sh specs (au_dw, au_it)

**x/** -- au_dw seeds 1-4 as the flow builds it (BDC_MEM_XBLOCK on, the default): farm xblock_neg tasks 1-4, each PASS 4/4
m50 draws with every array right after every call, rule-CLEAN, bits EQUIVALENT, ffmux-clean, nextpnr a18 8eb763d9512916cd.
**negj/** -- the same kernel, seeds 1-4, with BDC_MEM_XBLOCK_NEG=1 (each block's first access takes no token; the per-block
joins kept): farm xblock_neg tasks 5-8, each FAIL 0/4, every draw 2 of 7 calls right (wrong arrays), rule-CLEAN, bits
EQUIVALENT, no runt, no x. au_dw is the audit's (T259) do-while shape where only the token orders the exit block's load
(research/data/memorder/xblock/README.md, "xblock_neg RESULT"). On silicon the pair says whether the token is what makes
the board right: x/ must PASS, negj/ must FAIL with wrong arrays (not hang, not refuse).

Made 2026-12-08 with `mk_board_specs.py OUT PART --all --inplace --stagefix --part-env research/cluster/requests/xblock_neg.sh`
on tasks 1-4 (x/) and 5-8 (negj/). mk_board_specs.py writes specs only for PASSED routes, so for negj/ it ran on a /tmp copy
of tasks 5-8 whose result lines were marked PASS for the tool alone; each negj spec's first line was then replaced by the
farm's real result line (FAIL) and `BDC_MEM_XBLOCK_NEG=1` appended to its ENV (the request sets it for the NEGJ arm outside
its export lines). In both, MLIR=research/data/memorder/xblock/fixtures/au_dw.mlir, as for research/data/suite/board/xblock.
FASM: all 8 filled 2026-12-08 from local rebuilds that each hit the farm sdf (fill_local.txt), so the negj ENV reproduces the
farm's NEGJ routes byte for byte.

**au_it (added 2026-12-08 10:5x UTC):** x/au_it_s1-4 from farm xblock_neg2 tasks 1-4 (PASS 4/4, 5/5 calls per draw, at the
run-stable vectors), negj/au_it_s1-4 from tasks 5-8 (FAIL 0/4, wrong arrays in every batch), made the same way (--part-env
research/cluster/requests/xblock_neg2.sh; the negj specs' first line is the farm's real FAIL line). Every spec's SDF equals its
farm task's. FASM: all 8 filled 2026-12-08 ~11:55 UTC from local rebuilds (board_rebuild.sh, BQ_FASM_REPORT=1) that
each hit the farm sdf (fill_local_au_it.txt).
