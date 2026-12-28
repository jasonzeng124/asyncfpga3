#!/usr/bin/env python3
"""readscan.py ROOT FILE... -- follow the scripts a request body runs (bash / source / exec / python3 / . of a repo path,
plus $VAR/... paths whose prefix is a repo dir) from FILE, depth-first within ROOT, and print every line of every reached
script that names a path or word the validation join touches. Static: a call built at run time is not followed (listed as
UNRESOLVED when a line runs a variable)."""
import os, re, sys
ROOT = sys.argv[1]
PAT = re.compile(r"kernels\.txt|suite_full|cache_v11|cache_val|cloud/fixtures|frontend_u4|frontend_p8|frontend_u8|"
                 r"build/frontend|suite/vec|if_loop_3\.hex|vbuild\.sh|vedge\.sh|ffm_ab\.sh|is a suite kernel|"
                 r"validation/fixtures|assemble_full|kernels/README|SUITE\.md|headline38/README|validation/README")
CALL = re.compile(r"(?:^|[\s;&|(`$\"'])(?:bash|sh|source|exec|python3|\.)\s+(?:-\w+\s+)*\"?([\w./${}-]+\.(?:sh|py))")
PATHREF = re.compile(r"((?:research|cells|bdc|cloud)/[\w./-]+\.(?:sh|py))")
seen, out = set(), []
def norm(p):
    p = re.sub(r"^\$\{?R\}?/|^\$ROOT/|^\./", "", p)
    return p if os.path.isfile(os.path.join(ROOT, p)) else None
def walk(p, depth, via):
    if p in seen or depth > 6: return
    seen.add(p)
    try: L = open(os.path.join(ROOT, p), errors="replace").read().split("\n")
    except OSError: return
    hits = [(i + 1, l) for i, l in enumerate(L) if PAT.search(l) and not l.lstrip().startswith("#")]
    out.append((depth, p, via, hits))
    for l in L:
        if l.lstrip().startswith("#"): continue
        for m in list(CALL.finditer(l)) + list(PATHREF.finditer(l)):
            q = norm(m.group(1))
            if q and q.endswith((".sh", ".py")): walk(q, depth + 1, p)
for f in sys.argv[2:]:
    walk(f, 0, "-")
for depth, p, via, hits in out:
    print("%s%s%s" % ("  " * depth, p, "" if not hits else "  [%d line(s) naming a joined path]" % len(hits)))
    for i, l in hits[:12]:
        print("%s    %d: %s" % ("  " * depth, i, l.strip()[:170]))
    if len(hits) > 12: print("%s    ... %d more" % ("  " * depth, len(hits) - 12))
