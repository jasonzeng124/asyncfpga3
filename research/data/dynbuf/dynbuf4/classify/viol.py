import re, sys, os, glob
base = "/tmp/bot/tmp/ccg/results"
RE = re.compile(r"RAMB18 (SETUP|HOLD) VIOLATION tb_ps\.dut\.(\S+) (\S+) at (\d+) \(input moved (\d+) ps (?:before|after) the edge, needs (\d+) ps\)")
for r in sys.argv[1:]:
    d = "%s/dynbuf_%s" % (base, r)
    sw = d + "/ctl/sweep"
    ps = sorted(int(m.group(1)) for f in os.listdir(sw) for m in [re.match(r"p(\d+)_m0\.log$", f)] if m)
    P = ps[-1]
    v = [m.groups() for l in open("%s/p%d_m0.log" % (sw, P)) for m in [RE.search(l)] if m]
    sta = open(d + "/sta_meas.txt").read().split("\n")
    per = re.search(r"period_ps (\S+)", sta[0]).group(1)
    end = [l for l in sta if re.search(r"^\s+\S+\s+\S+\s+setup\s", l)]
    endp = end[-1].split()[3:] if end else ["?"]
    hold = open(d + "/hold.txt").read()
    hv = re.search(r"hold_verdict (\S+)", hold); hv = hv.group(1) if hv else "-"
    nr = re.search(r"(\d+) not reached by any launch", hold); nr = nr.group(1) if nr else "-"
    ramb_hold = len(re.findall(r"RAMB18", hold))
    out = "%s P=%d sta=%s end=%s hold=%s notreached=%s RAMB_in_hold=%d | %d viol" % (r, P, per, " ".join(endp), hv, nr, ramb_hold, len(v))
    by = {}
    for k, cell, cls, t, mv, nd in v:
        key = (k, cls)
        t, mv, nd = int(t), int(mv), int(nd)
        e = by.setdefault(key, [0, 10**9, 0, 10**15, 0, nd, 0])
        e[0] += 1; e[1] = min(e[1], mv); e[2] = max(e[2], mv); e[3] = min(e[3], t); e[4] = max(e[4], t)
        e[6] += t < 100000
    for (k, cls), e in sorted(by.items(), key=lambda x: -x[1][0]):
        out += "; %s %s n=%d moved %d-%d need %d short_by_max %d t %.1f-%.1f ns early(<100ns) %d" % (k, cls, e[0], e[1], e[2], e[5], e[5] - e[1], e[3] / 1000, e[4] / 1000, e[6])
    print(out)
