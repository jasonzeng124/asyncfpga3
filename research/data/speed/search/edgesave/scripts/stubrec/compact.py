#!/usr/bin/env python3
"""compact.py RS_DIR VARIANT... -- RS_DIR/VARIANT/TASK/{calls.txt, edge.txt, missing.txt, sweep/sweep.tsv} into
RS_DIR/VARIANT.json (the per-task dirs are then removed by the caller: thousands of small files)."""
import os, json, sys
rs = sys.argv[1]
for v in sys.argv[2:]:
    out = {}
    for t in os.listdir(os.path.join(rs, v)):
        d = os.path.join(rs, v, t)
        if not os.path.isdir(d):
            continue
        r = {}
        for f in ("calls.txt", "edge.txt", "missing.txt", "sweep/sweep.tsv", "sweep/sweep_sorted.tsv", "cache.txt"):
            p = os.path.join(d, f)
            if os.path.exists(p):
                r[os.path.basename(f) if f.startswith("sweep/") else f] = open(p).read()
        out[t] = r
    json.dump(out, open(os.path.join(rs, v + ".json"), "w"))
    print(v, len(out))
