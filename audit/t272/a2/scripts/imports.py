import ast, os, sys
R = sys.argv[1]
seen, todo = set(), sys.argv[2:]
while todo:
    p = todo.pop()
    if p in seen or not os.path.exists(os.path.join(R, p)):
        continue
    seen.add(p)
    try:
        t = ast.parse(open(os.path.join(R, p)).read())
    except Exception:
        continue
    d = os.path.dirname(p)
    for n in ast.walk(t):
        names = []
        if isinstance(n, ast.Import):
            names = [a.name for a in n.names]
        elif isinstance(n, ast.ImportFrom) and n.module:
            names = [n.module]
        for m in names:
            for base in [d] + ["research/tools", "cells/verify", "cells/gls/fid", "research/tools/auto", "bdc"]:
                c = os.path.join(base, m.replace(".", "/") + ".py")
                if os.path.exists(os.path.join(R, c)):
                    todo.append(c)
for p in sorted(seen):
    print(p)
