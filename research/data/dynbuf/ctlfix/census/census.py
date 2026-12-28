import os, sys
root = sys.argv[1]; tot = miss = nk = nmem = 0; rows = []
for kf in sorted(os.listdir(root)):
    d = os.path.join(root, kf)
    if not os.path.isdir(d) or not os.path.exists(os.path.join(d, "vec.exp")): continue
    nk += 1
    exp = open(os.path.join(d, "vec.exp")).read().split()
    geo = [t.split(":") for t in open(os.path.join(d, "memgeo")).read().strip().split(",") if t]
    if geo: nmem += 1
    m = [(j, g[0]) for j in range(len(exp)) for g in geo if not os.path.exists(os.path.join(d, "mem", "exp_%d_%s.hex" % (j, g[0])))]
    nn = [(j, g[0]) for j in range(len(exp)) for g in geo if os.path.exists(os.path.join(d, "mem", "none_%d_%s.txt" % (j, g[0])))]
    tot += len(exp) * len(geo); miss += len(m)
    rows.append("%-30s calls %3d arrays %-30s pairs %4d no_exp_file %d none_markers %d" % (kf, len(exp), ",".join(g[0] for g in geo) or "-", len(exp) * len(geo), len(m), len(nn)))
print("\n".join(rows))
print("TOTAL kernel/fronts %d (memory kernels %d), (call, array) pairs %d, without an expected file %d" % (nk, nmem, tot, miss))
