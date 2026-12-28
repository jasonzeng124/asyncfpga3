#!/usr/bin/env python3
import sys, pathlib
# formal A114 (untrusted): from each uco line's X (<umemN>.gplain.ubuf/O6), the rise to the ack through the line (Timing.early) and the fall (Timing.early_fall, fast-fall side). Usage: ffpath.py SDF (SDF.stem + _routed.json beside it); tighten from /tmp/rsp/cells/verify.
sys.path.insert(0, "/tmp/rsp/cells/verify")
import tighten as T
sdf = pathlib.Path(sys.argv[1])
edges, back, stops = T.routed_graph(sdf)
tm = T.Timing(edges, stops)
ch = T.find_chains(edges)
for base in sorted(b for b in ch if b.endswith(".uco")):
    head, tail = T.chain_endpoints(edges, back, ch[base])
    X = base.rpartition(".")[0] + ".gplain.ubuf/O6"
    r, f = tm.early(X), tm.early_fall(X)
    clk = [p for p in r if p.endswith("/CLKARDCLK")]
    print(f"{base}: X->ack rise (early, line) {r.get(tail)} ps; X->ack fall (early_fall, fast-fall side) {f.get(tail)} ps; X->clk {[r[c] for c in clk]}")
