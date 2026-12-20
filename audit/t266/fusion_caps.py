#!/usr/bin/env python3
"""T266: does a fusion-affecting knob set exist under which caps 64 and 128 fuse a fixture differently?
compute_fusion's closure (ast walk, audit/JOURNAL T266) reads only these module values: BDC_CONST_DATA, BDC_FORK_FUSION,
CAST_FUSE, FORK_DEDUP, FUSABLE_OPS (from CAST_FUSE), MAX_FUSE_NODES, RING_FUSE, RING_FUSE_MAX, SIBLING_FUSE, TRIP_FUSE
(and BDC_OP_FUSION gates it); no link knob (BDC_LINK_DEPTHS, BDC_FORK_OUT_LINK, merge links) and nothing outside the
closure reads the caps.  So equal fusion at 64 and 128 => equal netlist under every other knob.
One run = one fixture (bdc/auto.py's output) under one environment (flow env + a combo of the six flags), in one fresh
process of the tree WT: emit.compute_fusion is wrapped so that each top-level call computes the fusion at the module caps
64 AND 128 (module assignment; nested calls from _base_fusion go straight through, so the fallback keeps its 4 / 8),
compares them (anchor regions' members, skip, dead values, trip flag = fallback), and returns the 128 one; then
emit.generate runs as main() would.  usage: fusion_caps.py WT AUTO_MLIR TAG  -> one line on stdout:
TAG | ok|ERR | calls N | same S | diff D | fb64 a | fb128 b | regions64/128 sizes of the largest region"""
import os, sys
WT, A, TAG = sys.argv[1:4]
sys.path.insert(0, os.path.join(WT, "bdc"))
import emit  # noqa: E402
orig = emit.compute_fusion
depth = [0]; rec = []
def canon(fu):
    return (tuple(sorted((a, tuple(sorted(r.node_ids))) for a, r in fu.anchor_region.items())),
            tuple(sorted(fu.skip)), tuple(sorted(map(str, fu.dead_values))), fu.trip)
def wrap(func, **kw):
    if depth[0]:
        return orig(func, **kw)
    depth[0] += 1
    try:
        res = {}
        for cap in (64, 128):
            emit.MAX_FUSE_NODES = cap; emit.RING_FUSE_MAX = cap
            res[cap] = orig(func, **kw)
        emit.MAX_FUSE_NODES = 128; emit.RING_FUSE_MAX = 128
        c64, c128 = canon(res[64]), canon(res[128])
        big = lambda c: max([len(m) for a, m in c[0]] or [0])
        rec.append((getattr(func, "name", "?"), c64 == c128, not res[64].trip, not res[128].trip, big(c64), big(c128)))
        return res[128]
    finally:
        depth[0] -= 1
emit.compute_fusion = wrap
emit.HOST_MEM = True
try:
    with open(os.devnull, "w") as dn:
        so = sys.stdout; sys.stdout = dn
        try:
            emit.generate(A, top=False)
        finally:
            sys.stdout = so
    st = "ok"
except SystemExit as e:
    st = "EXIT %s" % str(e)[:80]
except Exception as e:  # a refusal (lsq, ram, ...) is a refusal on both sides: the fusion before it was compared
    st = "ERR %s" % (type(e).__name__ + ": " + str(e).replace("\n", " ")[:100])
n = len(rec); s = sum(r[1] for r in rec)
print(f"{TAG} | {st} | calls {n} | same {s} | diff {n - s} | fb64 {sum(r[2] for r in rec)} | fb128 {sum(r[3] for r in rec)} | "
      f"big {','.join('%d/%d' % (r[4], r[5]) for r in rec)}" + ("".join(f" | DIFF {r[0]}" for r in rec if not r[1])))
