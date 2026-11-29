# storetoken: research's BDC_STORE_LOOPTOKEN against Formal/Rewrite/StoreToken.lean (shard A, FOR-RESEARCH A70)

    python3 formal/tools-A/storetoken/ptcheck.py --bdc RESEARCH_TREE [--level 1|2] FIXTURE.mlir...

RESEARCH_TREE is a checkout of `claude/research` (its `bdc/` is imported, nothing is written there). For each fixture
the script runs bdc's own `emit.generate` (BDC_STORE_LOOPTOKEN=level, BDC_AUTO=1, BDC_HOST_MEM=1). It prints, for every
controller with a store, PATTERN (the Lean theorem it falls under), KEPT (the per-block join) or FAIL. Its docstring
lists what is checked against which Lean premise.

`--mutate nojoin|polarity|cond|end` puts one defect into bdc's graph before checking; each must FAIL (negative
controls). `--env BDC_STORE_NOJOIN=1 --level 0` is research's own control (FAIL). `results_ee03663254.txt` holds the
run on research head ee03663254 over all 111 `cloud/fixtures/frontend` fixtures.
