#!/usr/bin/env python3
"""hunks.py list DIFF | pick DIFF IDS... > PATCH -- split a unified diff into numbered hunks (file:n) and emit a patch
with only the chosen ones (to stage one commit's hunks with git apply --cached)."""
import sys, re
def parse(p):
    files, cur = [], None
    for ln in open(p).read().splitlines(keepends=True):
        if ln.startswith("diff --git"):
            cur = {"head": [ln], "hunks": []}; files.append(cur)
        elif cur is not None and not cur["hunks"] and not ln.startswith("@@"):
            cur["head"].append(ln)
        elif ln.startswith("@@"):
            cur["hunks"].append([ln])
        else:
            cur["hunks"][-1].append(ln)
    return files
fs = parse(sys.argv[2])
if sys.argv[1] == "list":
    for f in fs:
        name = f["head"][0].split(" b/")[-1].strip()
        for i, h in enumerate(f["hunks"]):
            ch = [l.rstrip()[:110] for l in h[1:] if l[0] in "+-"]
            print("%s:%d %s" % (name, i, h[0].strip()[:40]))
            for l in ch[:6]: print("     " + l)
else:
    want = set(sys.argv[3:])
    out = []
    for f in fs:
        name = f["head"][0].split(" b/")[-1].strip()
        base = name.split("/")[-1]
        hs = [h for i, h in enumerate(f["hunks"]) if "%s:%d" % (base, i) in want or "%s:*" % base in want]
        if hs:
            out += f["head"]
            for h in hs: out += h
    sys.stdout.write("".join(out))
