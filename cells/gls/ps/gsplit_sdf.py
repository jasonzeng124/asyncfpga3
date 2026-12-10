#!/usr/bin/env python3
"""gsplit_sdf.py ANNOT.sdf SPLIT_NETLIST.v OUT.sdf -- annot.sdf cut to the CELLs that gsplit.py keeps at gate level (the
split netlist's c_* / ic_* instances), so iverilog's annotator can be run on the netlist the GLS actually simulates
(CLAUDE.md: ANNOTATE_DONE with no SDF warning or error).  The UNCUT annot.sdf on the split netlist gives one warning per
arc of a replaced cell: the check can fail."""
import sys, re
keep = set(re.findall(r"^  \w+\s+(?:#\(.*?\)\s+)?((?:c|ic)_\d+) \(", open(sys.argv[2]).read(), re.M))
txt = open(sys.argv[1]).read()
i = txt.index("  (CELL")
head, body = txt[:i], txt[i:]
cells = re.split(r"(?m)^(?=  \(CELL )", body)
tail = ""
if cells and not cells[-1].rstrip().endswith(")"):
    pass
out, n_in, n_out = [], 0, 0
last = cells[-1]
# the last chunk carries the file's closing paren
m = re.search(r"\n\)\s*$", last)
closing = ""
if m:
    closing = last[m.start():]; cells[-1] = last[:m.start()] + "\n"
for c in cells:
    if not c.strip():
        continue
    n_in += 1
    inst = re.search(r"\(INSTANCE (\S+?)\)", c).group(1)
    if inst in keep:
        out.append(c); n_out += 1
open(sys.argv[3], "w").write(head + "".join(out) + closing.lstrip("\n") + ("\n" if not closing.endswith("\n") else ""))
print("annot.sdf: %d CELLs, %d kept (gate level)" % (n_in, n_out))
