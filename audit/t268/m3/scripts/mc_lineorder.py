#!/usr/bin/env python3
"""Second check of 'ordered' = IR order: for every load/store in each handshake MLIR file, compare the textual order of
the defining ops (line numbers) with the numeric suffix of handshake.name, per (memref operand of the accessor's
controller is not needed: per block). Prints files where, inside one block, a store's line/name order and a load's
disagree."""
import re, sys
root, lst = sys.argv[1], sys.argv[2]
defre = re.compile(r'^\s*%[\w#:, %]+?\s*=\s*(load|store)\[.*handshake\.bb = (\d+).*handshake\.name = "([a-z]+)(\d+)"')
bad = 0; tot = 0
for rel in open(lst):
    rel = rel.strip(); per = {}
    for i, ln in enumerate(open(f"{root}/{rel}")):
        m = defre.match(ln)
        if m: per.setdefault(int(m.group(2)), []).append((i, int(m.group(4)), m.group(3)))
    for b, l in per.items():
        tot += 1
        nums = [x[1] for x in sorted(l)]
        if nums != sorted(nums):
            bad += 1; print(f"{rel} bb{b}: line order names {[x[2]+str(x[1]) for x in sorted(l)]}")
print(f"blocks checked {tot}, line order != name order in {bad}")
