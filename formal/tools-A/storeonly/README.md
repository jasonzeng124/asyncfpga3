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

## A111: the LANDED assert (`_so_completion_feedback`, bdc/emit.py at research e16fce0a4e; emit.py last changed de379f3545)

    BDC_* = flow v30's (sofuse_all.sh sets them, as research's em_land.sh)
    bash sofuse_all.sh RESEARCH_TREE OUTDIR [JOBS]        # bdc/auto.py on every fixture, then sofuse.py in both forms
    SOFUSE_MUT=feedback BDC_AUTO=1 BDC_HOST_MEM=1 python3 sofuse.py RESEARCH_TREE AUTO.mlir:TAG ...   # negative control

`sofuse.py` builds bdc's own Emitter on each input (in process) and, for every controller whose only kernel accessor
is one store with a `_stdone` completion, recomputes the walk: as landed (bdc's own function), as socheck's `cycle`
(A108), with only the controller's own `slt_exit_<mc>` exempt, and on the graph after compute_fusion with each fused
region taken as one node. Results: `sofuse_f.out` / `sofuse_h.out` (263 inputs: 217 built, 46 refused by bdc for
other reasons; 25 store-only stores each form, 7 of them linked; landed = socheck = own on all 25; the 7 linked:
no path, and no fusable op on the completion's forward walk), `sofuse_h_mutfeedback.out` (the control: a path on 25 / 25).
