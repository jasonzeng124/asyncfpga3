#!/usr/bin/env python3
"""pickhunks.py FILE REGEX [--invert] < git-diff -- the hunks of FILE's diff whose added / removed lines match REGEX
(--invert: those that do not), with every other file's diff left out; for `git apply --cached` (one commit per part)."""
import re
import sys

path, rx = sys.argv[1], re.compile(sys.argv[2])
inv = "--invert" in sys.argv
text = sys.stdin.read()
files = re.split(r"(?m)^(?=diff --git )", text)
out = []
for f in files:
    if not f.startswith("diff --git a/%s " % path):
        continue
    parts = re.split(r"(?m)^(?=@@ )", f)
    head, hunks = parts[0], parts[1:]
    keep = []
    for h in hunks:
        body = [ln for ln in h.splitlines()[1:] if ln[:1] in "+-"]
        hit = any(rx.search(ln) for ln in body)
        if hit != inv:
            keep.append(h)
    if keep:
        out.append(head + "".join(keep))
sys.stdout.write("".join(out))
