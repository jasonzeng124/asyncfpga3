#!/usr/bin/env python3
"""split_parts.py FULL.patch OUTDIR -- v341d_rule.patch split by concern into five parts (each applies alone at
69707e22fee; in any order together they make the full patch; part 5, the tests, passes only with parts 1-4): hunks classified by file and by the function their
header names (git diff's @@ ... @@ <context>)."""
import re, sys, pathlib
full, out = sys.argv[1], pathlib.Path(sys.argv[2])
text = pathlib.Path(full).read_text()
files = re.split(r"(?m)^(?=diff --git )", text)
parts = {1: [], 2: [], 3: [], 4: [], 5: []}
UNESC_FILES = {"cells/verify/arb_fork.py", "research/tools/corner_sdf.py", "research/tools/ce_return.py",
               "cells/verify/rloc_dist.py", "cells/gls/fid/arb_holdreach.py", "cells/gls/fid/arb_roundtrip.py"}
for f in files:
    if not f.strip():
        continue
    name = re.match(r"diff --git a/(\S+)", f).group(1)
    head, *hunks = re.split(r"(?m)^(?=@@ )", f)
    for h in hunks:
        if name.startswith("research/data/signoff/v341d/"):
            p = 5
        elif name == "cells/verify/skew.py":
            p = 1
        elif name in UNESC_FILES:
            p = 3
        elif name == "research/tools/static/hold_fast.py":
            p = 4
        elif name == "cells/verify/tighten.py":
            if "def unescape" in h:
                p = 3
            elif "def find_chains" in h or ("check_bundled" in h.splitlines()[0] and "find_chains" in h):
                p = 1
            else:
                p = 2
        elif name == "research/tools/corner_audit.py":
            p = 1 if "def walk_floor" in h.splitlines()[0] else 2
        else:
            sys.exit("unclassified file " + name)
        parts[p].append((name, head, h))
names = {1: "part1_tie.patch", 2: "part2_polf_fprime_elemarc.patch", 3: "part3_unescape_npnr.patch", 4: "part4_hold_fast.patch",
         5: "part5_tests.patch"}
for p, lst in parts.items():
    s, last = "", None
    for name, head, h in lst:
        if name != last:
            s += head
            last = name
        s += h
    (out / names[p]).write_text(s)
    print(names[p], len(lst), "hunks", sorted({n for n, _, _ in lst}))
