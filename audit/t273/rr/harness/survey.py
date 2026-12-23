"""survey.py VECROOT: per kernel/front: calls, result kinds, arrays (size:width), exp len == size?, which arrays a call changes."""
import os, sys
root = sys.argv[1]
for kf in sorted(os.listdir(root)):
    d = os.path.join(root, kf)
    if not os.path.isdir(d) or "@" not in kf: continue
    exp = open(os.path.join(d, "vec.exp")).read().split()
    geo = [t.split(":") for t in open(os.path.join(d, "memgeo")).read().strip().split(",") if t] if os.path.exists(os.path.join(d, "memgeo")) else []
    nres = sum(1 for e in exp if e != "-")
    lens, chg, none = [], {}, []
    for name, size, ew in geo:
        size, ew = int(size), int(ew)
        for j in range(len(exp)):
            ef = os.path.join(d, "mem", "exp_%d_%s.hex" % (j, name))
            if not os.path.exists(ef):
                none.append("%d:%s" % (j, name)); continue
            w = [int(x, 16) for x in open(ef).read().split()]
            if len(w) != size: lens.append("%s:j%d:%d/%d" % (name, j, len(w), size))
            ld = [0] * 1024
            for s in range((ew + 15) // 16):
                for q, y in enumerate(open(os.path.join(d, "mem", "in_%d_%s_%d.hex" % (j, name, s))).read().split()[:1024]):
                    ld[q] |= (int(y, 16) & 0xFFFF) << (16 * s)
            m = (1 << ew) - 1
            c = sum(1 for i, x in enumerate(w) if x & m != ld[i] & m)
            if c: chg.setdefault(name, []).append(j)
    print("%-32s calls %3d res %3d arrays %-40s lenmismatch %-10s none %-6s changed %s" % (kf, len(exp), nres,
          ",".join("%s:%s:%s" % tuple(g) for g in geo) or "-", ",".join(lens) or "0", ",".join(none) or "0",
          " ".join("%s@%s" % (n, ",".join(map(str, js)) if len(js) < 6 else "%d calls" % len(js)) for n, js in chg.items()) or "-"))
