#!/usr/bin/env python3
"""T264: which fixtures BDC_TRIP_SPLIT=3 can change: per auto.mlir, bdc/emit.py's Emitter (the arm's env, read at import)
built up to its compute_fusion call -- the same rewrites (pstore, store completion, xblock, sources, auto) and its own
mem_chain -- with the split OFF and ON (the module's three split switches set in-process); the plan is captured and the
Emitter stopped there (the costly emission after it is skipped).  A fresh parse per arm (the rewrites mutate the graph).  Prints "FILE same|CHANGED|ERR regions_off regions_on fallback_off fallback_on".
usage: part_diff.py RS AUTO_MLIR...   (run with the flow's BDC_* env and BDC_TRIP_FUSE=1, BDC_TRIP_SPLIT unset)"""
import contextlib, io, sys
sys.path.insert(0, sys.argv[1] + "/bdc"); sys.path.insert(0, sys.argv[1])
import emit
from hs import parse
assert emit.TRIP_FUSE and not emit.TRIP_SPLIT
class _Stop(Exception):
    pass
_real = emit.compute_fusion
def part(path, on):
    emit.TRIP_SPLIT, emit.TRIP_SPLIT_EDGE, emit.TRIP_SPLIT_OFFCYCLE = on, on, on
    f = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration][0]
    got = {}
    def cap(*a, **k):
        got["plan"] = _real(*a, **k); raise _Stop()
    emit.compute_fusion = cap
    err = io.StringIO()
    try:
        with contextlib.redirect_stderr(err):
            emit.Emitter(f)
    except _Stop:
        pass
    finally:
        emit.compute_fusion = _real
    plan = got["plan"]
    names = lambda r: tuple(sorted(f.nodes[i].results[0] if f.nodes[i].results else str(i) for i in r.node_ids))
    regs = sorted(names(r) for r in plan.anchor_region.values())
    return regs, int("fused as without the knob" in err.getvalue())
for path in sys.argv[2:]:
    try:
        a, fa = part(path, False); b, fb = part(path, True)
        print(path, "same" if a == b else "CHANGED", len(a), len(b), fa, fb)
    except Exception as e:
        print(path, "ERR", type(e).__name__, str(e)[:100])
