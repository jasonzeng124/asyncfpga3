"""gain.py SIZERDIR...: for every line that grew between round r and r+1 of an in-place sizer run, the delay it gained
to each of its sinks (slow-corner minimum, xray_delay's arcs.tsv) against its own elements' cost before the edit
(IO + the IC into it, median over g[1..]): the exit hop's change is what the placement of the new element gives back."""
import collections, glob, os, re, statistics, sys
RX = re.compile(r"^(.*)\.chain\.g\[(\d+)\]\.u/(A\d|O6)$")
def load(p):
    lines = collections.defaultdict(lambda: {"io": {}, "ic": {}, "exit": {}, "entry": None})
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if f[0] not in ("IC", "IO"): continue
        s, d, v = f[1], f[2], int(f[6])
        ms, md = RX.match(s), RX.match(d)
        if f[0] == "IO" and ms:
            lines[ms.group(1)]["io"][int(ms.group(2))] = v
        elif f[0] == "IC":
            if ms and md and ms.group(1) == md.group(1):
                lines[md.group(1)]["ic"][int(md.group(2))] = v
            elif ms and not md:
                lines[ms.group(1)]["exit"].setdefault(int(ms.group(2)), {})[d] = v
            elif md and not ms and md.group(2) == "0":
                lines[md.group(1)]["entry"] = v
    return lines
def delay(L):
    n = max(L["io"]) + 1 if L["io"] else 0
    if n == 0 or (n - 1) not in L["exit"] or L["entry"] is None: return None, None, None
    body = L["entry"] + sum(L["io"].values()) + sum(L["ic"].get(k, 0) for k in range(1, n))
    ex = L["exit"][n - 1]
    el = [L["io"][k] + L["ic"][k] for k in range(1, n) if k in L["ic"] and k in L["io"]]
    return n, {s: body + v for s, v in ex.items()}, (statistics.median(el) if el else None)
rows = []
for sd in sys.argv[1:]:
    rs = sorted(int(os.path.basename(d)[1:]) for d in glob.glob(os.path.join(sd, "r[0-9]*")) if os.path.exists(os.path.join(d, "arcs.tsv")))
    for r in rs:
        if r + 1 not in rs: continue
        a, b = load(os.path.join(sd, "r%d/arcs.tsv" % r)), load(os.path.join(sd, "r%d/arcs.tsv" % (r + 1)))
        for base in a:
            n0, d0, e0 = delay(a[base]); n1, d1, _ = delay(b.get(base, {"io": {}, "ic": {}, "exit": {}, "entry": None}))
            if not n0 or not n1 or n1 <= n0 or not e0: continue
            common = set(d0) & set(d1)
            if not common: continue
            g = min(d1[s] - d0[s] for s in common)       # the sink that gained least
            rows.append((sd, r, base.split("udut.")[-1], n0, n1, g, e0 * (n1 - n0), g / (e0 * (n1 - n0))))
for x in rows: print("%s r%d %-40s %d->%d gain %5d ps, own elements %5d ps, ratio %.2f" % (x[0].split("/k/")[-1] if "/k/" in x[0] else x[0], x[1], x[2], x[3], x[4], x[5], x[6], x[7]))
rat = [x[7] for x in rows]
if rat:
    print("lines grown %d; gain / own-element cost: median %.2f, p10 %.2f, below 0.5: %d, below 0.25: %d" % (
        len(rat), statistics.median(rat), sorted(rat)[len(rat) // 10], sum(r < 0.5 for r in rat), sum(r < 0.25 for r in rat)))
