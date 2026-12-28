"""ftsum.py LOG... -- summarize forktrace.py logs: parent serial phases, fork counts / CPU by kind, and a 1-band
critical-path model at J workers (list scheduling of the sens forks in order; verify forks serial as today, or as given)."""
import json, sys
for fn in sys.argv[1:]:
    rows = [json.loads(l) for l in open(fn)]
    end = [r for r in rows if r["k"] == "end"]
    fk = [r for r in rows if r["k"] != "end"]
    if not end:
        print(fn, "(unfinished)"); continue
    e = end[0]
    par = e["pu"] + e["ps"]; ch = e["cu"] + e["cs"]
    sens = [r for r in fk if r["k"] == "sens"]; ver = [r for r in fk if r["k"] == "verify"]
    c = lambda r: r["u"] + r["s"]
    first = min((r["pc"] for r in fk), default=par)
    lastpc = max((r["pc"] for r in fk), default=par)
    print("%s: wall %.0f s (load %.0f); CPU parent %.1f + children %.1f = %.1f" % (fn, e["t1"], e["load"], par, ch, par + ch))
    print("  parent CPU before the first fork (corner_sdf + base run) %.1f s; between forks / after %.1f s" % (first, par - first))
    for name, L in (("sens", sens), ("verify", ver)):
        if L:
            cs = sorted(c(r) for r in L)
            print("  %-6s forks %4d  CPU %7.1f s (user %.1f sys %.1f)  per fork median %.2f max %.2f  minflt/fork median %d" % (
                name, len(L), sum(cs), sum(r["u"] for r in L), sum(r["s"] for r in L), cs[len(cs) // 2], cs[-1],
                sorted(r["mf"] for r in L)[len(L) // 2]))
    for J in (1, 2):
        w = [0.0] * J
        for r in sens:
            i = w.index(min(w)); w[i] += c(r)
        cp = first + max(w) + sum(c(r) for r in ver) + (par - first)
        print("  model J=%d: base %.1f + sens %.1f + verify %.1f (serial) + parent rest %.1f = %.1f s" % (
            J, first, max(w), sum(c(r) for r in ver), par - first, cp))
