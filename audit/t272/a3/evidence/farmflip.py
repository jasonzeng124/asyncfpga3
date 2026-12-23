import os, re, sys, glob, collections
V = "/tmp/bot/t272/a3/vec77"; R = "/tmp/bot/t272/cl/results"
def ini_at(d, j, g, ew, i):
    v = 0
    for s in range((ew + 15) // 16):
        f = os.path.join(d, "mem", "in_%d_%s_%d.hex" % (j, g, s))
        v |= (int(open(f).read().split()[i], 16) & 0xFFFF) << (16 * s)
    return v
cnt = collections.Counter(); per = collections.Counter()
for c in sorted(glob.glob(R + "/dynbuf_*/*/ctl/ctl.txt")):
    d = os.path.dirname(os.path.dirname(c)); res = open(os.path.join(d, "result.txt")).read()
    k = re.search(r"kernel=(\S+)", res).group(1); fr = re.search(r"front=(\S+)", res).group(1)
    base = fr.split("/")[-1].split("__")[0]
    m = re.search(r"flip: (\S+) (\d+) (\S+)", open(c).readline())
    ok = re.search(r"ctl_flip=(\S+)", res); ok = ok.group(1) if ok else "?"
    if not m: cnt["no-flip-line"] += 1; continue
    t, j, w = m.group(1), int(m.group(2)), m.group(3)
    if not w.startswith("mem:"): cnt["result"] += 1; continue
    _, g, i = w.split(":"); i = int(i); vd = os.path.join(V, "%s@%s" % (k, base))
    if not os.path.isdir(vd): cnt["no-vecdir(%s@%s)" % (k, base)] += 1; continue
    geo = {x.split(":")[0]: int(x.split(":")[2]) for x in open(os.path.join(vd, "memgeo")).read().strip().split(",") if x}
    ew = geo[g]; mk = (1 << ew) - 1
    e = int(open(os.path.join(vd, "mem", "exp_%d_%s.hex" % (j, g))).read().split()[i], 16)
    ch = (e & mk) != (ini_at(vd, j, g, ew, i) & mk)
    key = "array-element CHANGED by the call" if ch else "array-element NOT changed by the call"
    cnt[key + (" [fallback]" if "fallback" in open(c).readline() else " [main choice]")] += 1
    if not ch: per["%s@%s %s %s ctl_flip=%s" % (k, base, t, g, ok[:3])] += 1
print("farm rows with ctl/ctl.txt:", sum(cnt.values()))
for x, n in sorted(cnt.items()): print("  %4d %s" % (n, x))
print("not-changed rows by kernel/front:")
for x, n in sorted(per.items()): print("  %4d %s" % (n, x))
