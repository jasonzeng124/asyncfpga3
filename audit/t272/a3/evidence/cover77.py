import os, sys, hashlib
# per kernel/front: memgeo arrays, missing exp files, and where dyn_ctl's choice (main or fallback; route.txt r1/r2/r3) lands:
# in an element the call changes (exp != loaded) or not
def ini_of(d, j, g, ew, size):
    ini = [0] * size
    for s in range((ew + 15) // 16):
        f = os.path.join(d, "mem", "in_%d_%s_%d.hex" % (j, g, s))
        if os.path.exists(f):
            for q, y in enumerate(open(f).read().split()[:size]): ini[q] |= (int(y, 16) & 0xFFFF) << (16 * s)
    return ini
root = sys.argv[1]; choice = {}
for l in open(sys.argv[2]):
    kf, r, o, n = l.rstrip("\n").split("\t"); choice.setdefault(kf, []).append(n)
for kf in sorted(os.listdir(root)):
    d = os.path.join(root, kf)
    if not os.path.isdir(d) or not os.path.exists(os.path.join(d, "vec.exp")): continue
    exp = open(os.path.join(d, "vec.exp")).read().split()
    geo = [t.split(":") for t in open(os.path.join(d, "memgeo")).read().strip().split(",") if t]
    miss = [(j, g[0]) for j in range(len(exp)) for g in geo if not os.path.exists(os.path.join(d, "mem", "exp_%d_%s.hex" % (j, g[0])))]
    lands = set()
    for c in set(choice.get(kf, [])):
        t = c.split()
        if t[0] == "J" and t[2] == "result": lands.add("result"); continue
        if t[0] in ("J", "E"):
            j = int(t[1]); _, g, i = t[2].split(":"); i = int(i)
            size, ew = [(int(x[1]), int(x[2])) for x in geo if x[0] == g][0]
            e = [int(x, 16) for x in open(os.path.join(d, "mem", "exp_%d_%s.hex" % (j, g))).read().split()]
            ch = (e[i] & ((1 << ew) - 1)) != (ini_of(d, j, g, ew, size)[i] & ((1 << ew) - 1))
            lands.add("%s %s[%d] %s" % (t[0], g, i, "CHANGED-by-call" if ch else "NOT-changed-by-call"))
        else: lands.add(c)
    print("%-34s calls %3d arrays %-28s missing_exp %d  choice-> %s" % (kf, len(exp), ",".join(g[0] for g in geo) or "-", len(miss), "; ".join(sorted(lands))))
