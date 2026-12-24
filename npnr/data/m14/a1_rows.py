#!/usr/bin/env python3
"""a1_rows.py REFDIR -- the backslash fixture's umux11 rows in the patched Python's base run (so_dump.py's dump with
"base": true), per corner: rule W rows and the rows that name a backslash pin, with (b) and the how text."""
import glob, json, os, sys
R = sys.argv[1]
for c in ("slow", "fast"):
    base = [json.load(open(p)) for p in glob.glob(os.path.join(R, "dump_" + c, "*.json"))]
    base = [d for d in base if d["base"]]
    assert len(base) == 1, len(base)
    rows = base[0]["rows"]
    w = {k: v for k, v in rows.items() if k.startswith("W ")}
    w11 = {k: v for k, v in w.items() if "umux11" in k}
    bs = {k: v for k, v in rows.items() if "\\" in k}
    print("%s: base run %d rows; W rows %d (umux11: %d); rows naming a backslash pin %d (families %s)" % (
        c, len(rows), len(w), len(w11), len(bs), " ".join(sorted({k.split(" ")[0] for k in bs}))))
    for k, v in sorted(w11.items()):
        print("  %s  b=%s  how=%s" % (k, v[2], (v[3] or "")[:150]))
    for k, v in sorted(bs.items()):
        if not k.startswith("W "):
            print("  [%s] %s  b=%s" % (k.split(" ")[0], k[:150], v[2]))
