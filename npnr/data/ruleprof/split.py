import sys, os, glob, re
# split.py SIZERDIR...: per sized nextpnr run, from file mtimes: rule time per round (routed.json written -> the
# rule's last output) split into xray_delay / audits / corner_audit+rest, and nextpnr's own time between rounds (status.txt
# of round r -> routed.json of round r+1: edits + re-route)
def mt(p):
    try: return os.path.getmtime(p)
    except OSError: return None
tot = {"xray": 0, "audit": 0, "ca": 0, "npnr": 0}
for d in sys.argv[1:]:
    rs = sorted(glob.glob(d + "/r[0-9]*"), key=lambda p: int(re.sub(r'.*/r', '', p)))
    x = a = c = n = 0
    for i, r in enumerate(rs):
        t0 = mt(r + "/routed.json"); tx = mt(r + "/xray.log"); ta = mt(r + "/ca/rule_0.20/tighten.log") or mt(r + "/ca/rule_0.31/tighten.log")
        te = mt(r + "/status.txt")
        if None in (t0, tx, ta, te): continue
        x += tx - t0; a += ta - tx; c += te - ta
        if i + 1 < len(rs):
            t1 = mt(rs[i + 1] + "/routed.json")
            if t1: n += t1 - te
    s = x + a + c + n
    for k, v in zip(("xray", "audit", "ca", "npnr"), (x, a, c, n)): tot[k] += v
    print("%-30s rounds %d  xray %4.0fs  audits %4.0fs  rule(ca+race) %5.0fs  nextpnr edits+re-routes %4.0fs  | rule share %3.0f %%" % (
        os.path.basename(d).replace("sizer_", ""), len(rs), x, a, c, n, 100 * (x + a + c) / max(s, 1)))
S = sum(tot.values())
print("ALL: xray %.0f%%, audits %.0f%%, corner_audit+race %.0f%%, nextpnr between rounds %.0f%% (of the time after the first route)" % tuple(100 * tot[k] / S for k in ("xray", "audit", "ca", "npnr")))
