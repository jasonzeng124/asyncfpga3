#!/usr/bin/env python3
"""score_sel.py [REQ] (default np_np_sel_): the selecting cycle pass against np_cw's pairs. Per task (K, S): base's sdf
must equal np_cw's base; sel's sdf must be one of np_cw's (base, cw) and the one the rule picks (np_cw's P: lower P
ships, tie -> base). Prints sel/base latency and P geomeans, the exact-match count, the wall-time ratio, and the
cycle pass's selection lines (pass 1 / pass 2 P) where they differ from np_cw's measured P."""
import math, re, subprocess, sys
REQ = sys.argv[1] if len(sys.argv) > 1 else "np_np_sel_"
def sh(*a): return subprocess.run(a, capture_output=True, text=True).stdout
def show(p): return sh("git", "show", "origin/claude/cluster:" + p)
def tasks(req):
    out = {}
    for f in sh("git", "ls-tree", "-r", "--name-only", "origin/claude/cluster", "--", "results/%sa" % req, "results/%sb" % req, "results/%sc" % req).split():
        if not f.endswith("/arms.txt"): continue
        r = show(f.replace("arms.txt", "result.txt")).split()
        if len(r) < 3: continue
        a = {}
        for l in show(f).splitlines():
            m = re.match(r"(\w+) sdf=(\S+) P=(\S+) lat=(\S+) verdict=(\S+)(?: wall=(\d+)s)?", l)
            if m: a[m.group(1)] = dict(sdf=m.group(2), P=m.group(3), lat=m.group(4), v=m.group(5), wall=m.group(6), dir=f.rsplit("/", 1)[0])
        out[(r[1], int(r[2]))] = a
    return out
num = lambda x: float(x) if x not in (None, "NA") else None
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
sel, cw = tasks(REQ), tasks("np_np_cw_")
lat, P, wall, exact, notes = [], [], [], 0, []
for k in sorted(sel):
    a = sel[k]; b, s = a.get("base"), a.get("sel")
    if not b or not s: notes.append("%s %d: arms missing (%s)" % (k[0], k[1], " ".join(a))); continue
    if s["v"] != "EQUIVALENT": notes.append("%s %d: sel verdict %s" % (k[0], k[1], s["v"]))
    if num(b["lat"]) and num(s["lat"]): lat.append(num(s["lat"]) / num(b["lat"]))
    if num(b["P"]) and num(s["P"]): P.append(num(s["P"]) / num(b["P"]))
    if b["wall"] and s["wall"]: wall.append(int(s["wall"]) / int(b["wall"]))
    c = cw.get(k, {})
    cb, cc = c.get("base"), c.get("cw")
    sl = [l for l in show(s["dir"] + "/sel.pnr.txt").splitlines() if "selection" in l]
    line = sl[-1].strip()[:150] if sl else "no selection line"
    if not cb or not cc: notes.append("%s %d: no np_cw pair to check against; %s" % (k[0], k[1], line)); continue
    want = cc["sdf"] if num(cc["P"]) is not None and num(cb["P"]) is not None and num(cc["P"]) < num(cb["P"]) else cb["sdf"]
    ok = b["sdf"] == cb["sdf"] and s["sdf"] == want
    exact += ok
    if not ok:
        notes.append("%s %d: base %s (np_cw %s), sel %s, np_cw pair base %s P %s / cw %s P %s; %s" % (k[0], k[1], b["sdf"], cb["sdf"], s["sdf"], cb["sdf"], cb["P"], cc["sdf"], cc["P"], line))
n = len(sel)
print("%s: %d tasks" % (REQ, n))
print("sel / base: latency %.3f over %d (faster %d, slower %d, even %d); P %.3f; wall %.2fx (median %.2fx)" % (
    gm(lat), len(lat), sum(x < 1 for x in lat), sum(x > 1 for x in lat), sum(x == 1 for x in lat), gm(P),
    gm(wall), sorted(wall)[len(wall) // 2] if wall else float("nan")))
print("exact (base = np_cw's base, sel = the route np_cw's Ps pick): %d of %d" % (exact, n))
for l in notes: print("  " + l)
