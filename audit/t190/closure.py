import sys, os, re
root = sys.argv[1]; mods = sys.argv[2:]
order = []; seen = set()
def path(m): return os.path.join(root, *m.split('.')) + '.lean'
def deps(m):
    out = []
    for line in open(path(m)):
        mm = re.match(r'^\s*import\s+(.*)$', line)
        if mm:
            for d in mm.group(1).split():
                out.append(d)
    return out
def visit(m):
    if m in seen: return
    seen.add(m)
    p = path(m)
    if not os.path.exists(p):
        order.append('EXTERNAL:' + m); return
    for d in deps(m): visit(d)
    order.append(m)
for m in mods: visit(m)
print('\n'.join(order))
