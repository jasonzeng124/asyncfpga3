# storeonly: research's store-only operand links (research/data/storeonly, bdc/emit.py `so_link`; FOR-RESEARCH A108)

Lean: `formal/lean/Formal/Rewrite/StoreOnly.lean` (order and pairing through links of any depth; memEnd after every
write landed, nothing pending, claim down, host window; liveness of the store-only shape for any link depths; controls).

    python3 formal/tools-A/storeonly/socheck.py --bdc RESEARCH_TREE [--require-link] [--env K=V ...] [--mutate order|feedback] AUTO.mlir...

Runs bdc's own `emit.generate` (through `../storetoken/ptcheck.py`'s `run_bdc`) and, for every controller whose only
kernel accessor is one store, checks in the Verilog that the station's a / d pins are each driven by one bd_pipe /
bd_link whose output nets go nowhere else (the Lean's `Link` and `Station.OK.join`), that its completion goes only
into one bd_pipe ending in the `_stdone` channel, and in bdc's graph whether the completion reaches the store's own
operand producers (a cycle through the new links) other than through the ring's exit join `slt_exit_*`. The
docstring has the details.

Run as in A108 (research 42f9e2f848; the fixtures are `bdc/auto.py` outputs made by research's
`research/data/storeonly/scripts/em_so.sh`, flow v30's bdc ENV):

    ENVS="--env BDC_AUTO_REWRITES=0 --env BDC_MEM_FASTFALL=2 --env BDC_SHIFT_MASK=1 --env BDC_MEM_TOKLINK=1 \
      --env BDC_STORE_LOOPTOKEN_FIFO=3 --env BDC_MEM_2PORT=1 --env BDC_STORE_OPLINK=2 --env BDC_MEM_TOKLINK_DEPTH=2 \
      --env BDC_STORE_LOOPTOKEN_MC=1"
    socheck.py --bdc PATCHED_TREE --require-link $ENVS loop_path.mlir single_loop.mlir nested_loop.mlir if_convert.mlir

Results: `results_42f9e2f848.txt` (patched: all OK; base: OK, but FAIL under --require-link (direct address pins);
mutants order and feedback: FAIL 4 / 4), `results_ring_42f9e2f848.txt` (A70's ptcheck on base and patched: PATTERN
4 / 4; its nojoin mutant FAIL 4 / 4; A76's tokcheck on the patched tree: 0 violations; its NOJOIN control: violations
in all 4).
