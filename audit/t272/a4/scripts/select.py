# Independent recompute of the f20/f22/alt row sets from arms_raw.tsv (my extraction of milp_out tarballs).
# Rule (PROGRAM 4.2 as stated by research for these waves): one row per distinct MILP placement (hw.mlir md5) that is
# not on-merges' own; per kernel/front and algorithm, model-kind group = (algorithm, cycles_sum, buffer census);
# 'rep' = the group's smallest-CP member, 'alt' = the rest.
# Two variants of the dedupe across algorithms:
#   A (research's stage2 reading): a placement belongs to the algorithm of its first arm (fpga20 before fpl22, CP asc).
#   B (per-algorithm, mine): each algorithm groups its own arms; a placement reached by both algorithms counts in both.
import re, sys, collections
raw, cutoff = sys.argv[1], sys.argv[2]   # cutoff: ignore arms whose tar is newer (post-filing re-runs)
arms = collections.defaultdict(dict)
late = []
for l in open(raw):
    kf, a, mt, hw, line = l.rstrip("\n").split("\t")
    if mt > cutoff:
        late.append((kf, a, mt)); continue
    m = re.search(r"\| ok \| buffers (\d+) \[([^]]*)\] \| cycles_sum (\d+) \|", line)
    if m:
        arms[kf][a] = dict(hw=hw, nbuf=int(m.group(1)), census=",".join(sorted(m.group(2).split())), cyc=int(m.group(3)), st="ok")
    else:
        arms[kf][a] = dict(hw=hw, st="notok", line=line[:120])
def algcp(a):
    if a == "om": return ("on-merges", 0.0)
    x, c = a.split("_", 1); return (x, float(c))
outA = collections.defaultdict(set); outB = collections.defaultdict(set)
info = {}
for kf in sorted(arms):
    A = arms[kf]
    om = A.get("om")
    omhw = om["hw"] if om and om["st"] == "ok" else None
    if omhw is None:
        print("NO-OM\t%s" % kf, file=sys.stderr)
    ok = sorted([a for a in A if a != "om" and A[a]["st"] == "ok"], key=lambda a: ({"fpga20": 1, "fpl22": 2}[algcp(a)[0]], algcp(a)[1]))
    # variant A
    first = {}
    for a in ok:
        first.setdefault(A[a]["hw"], a)
    kinds = collections.defaultdict(list)
    for h, a in first.items():
        if h == omhw: continue
        alg, cp = algcp(a)
        kinds[(alg, A[a]["cyc"], A[a]["census"])].append((cp, a))
    for g, v in kinds.items():
        v.sort()
        outA[(kf, "rep", g[0])].add(v[0][1])
        for _, a in v[1:]:
            outA[(kf, "alt", g[0])].add(a)
        for cp, a in v: info[(kf, a)] = (g, A[a]["nbuf"])
    # variant B: per algorithm
    for alg in ("fpga20", "fpl22"):
        fa = {}
        for a in ok:
            if algcp(a)[0] == alg: fa.setdefault(A[a]["hw"], a)
        kb = collections.defaultdict(list)
        for h, a in fa.items():
            if h == omhw: continue
            kb[(alg, A[a]["cyc"], A[a]["census"])].append((algcp(a)[1], a, h))
        for g, v in kb.items():
            v.sort()
            outB[(kf, "rep", alg)].add((v[0][1], v[0][2]))
            for _, a, h in v[1:]:
                outB[(kf, "alt", alg)].add((a, h))
with open(sys.argv[3], "w") as fo:
    for (kf, kind, alg), s in sorted(outA.items()):
        for a in sorted(s):
            fo.write("%s\t%s\t%s\t%s\t%s\n" % (kf, kind, alg, a, arms[kf][a]["hw"]))
with open(sys.argv[4], "w") as fo:
    for (kf, kind, alg), s in sorted(outB.items()):
        for a, h in sorted(s):
            fo.write("%s\t%s\t%s\t%s\t%s\n" % (kf, kind, alg, a, h))
print("late arms ignored: %d %s" % (len(late), sorted({x[0] for x in late})), file=sys.stderr)
