import os, sys
# per vecdir: for each call j and array: n elements, how many the call changes (exp != initial), first flippable (fallback skip list)
for d in sys.argv[1:]:
    geo = [t.split(":") for t in open(os.path.join(d, "memgeo")).read().strip().split(",") if t]
    exp = open(os.path.join(d, "vec.exp")).read().split()
    print("==", os.path.basename(d), "calls", len(exp), "geo", ",".join(":".join(g) for g in geo))
    for j in range(len(exp)):
        for name, size, ew in geo:
            size, ew = int(size), int(ew); m = (1 << ew) - 1
            ef = os.path.join(d, "mem", "exp_%d_%s.hex" % (j, name))
            if not os.path.exists(ef):
                print("  call %d %s: NO exp file" % (j, name)); continue
            e = [int(x, 16) for x in open(ef).read().split()]
            ini = [0] * size
            for s in range((ew + 15) // 16):
                w = [int(x, 16) for x in open(os.path.join(d, "mem", "in_%d_%s_%d.hex" % (j, name, s))).read().split()][:size]
                for i, x in enumerate(w): ini[i] |= (x & 0xFFFF) << (16 * s)
            ch = [i for i in range(size) if (e[i] & m) != (ini[i] & m)]
            skip = (0, m, 0x5A5A5A5A & m, 0xA5A5A5A5 & m)
            fl = [i for i in range(size) if (e[i] & m) not in skip]
            flch = [i for i in ch if (e[i] & m) not in skip]
            hi = sum(1 for x in e if (x & m) >> 16) if ew > 16 else "-"
            print("  call %d %s: size %d, changed by call %d, flippable %d (first %s), flippable AND changed %d (first %s), nonzero high-16 %s, e[0]=%08x" % (
                j, name, size, len(ch), len(fl), fl[0] if fl else None, len(flch), flch[0] if flch else None, hi, e[0]))
