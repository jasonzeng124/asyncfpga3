import re, os, collections
base = "/tmp/bot/tmp/ccg/results"
RE = re.compile(r"RAMB18 SETUP VIOLATION tb_ps\.dut\.(\S+) ADDR at (\d+) \(input moved (\d+) ps before the edge, needs (\d+) ps\)")
out = []
for w in sorted(os.listdir(base)):
    for n in os.listdir(base + "/" + w):
        d = "%s/%s/%s" % (base, w, n); sw = d + "/ctl/sweep"
        if not os.path.isdir(sw) or not os.path.exists(d + "/sta_meas.txt"): continue
        ps = sorted(int(m.group(1)) for f in os.listdir(sw) for m in [re.match(r"p(\d+)_m0\.log$", f)] if m)
        if not ps: continue
        P = ps[-1]
        sta = open(d + "/sta_meas.txt").read().split("\n")
        per = float(re.search(r"period_ps (\S+)", sta[0]).group(1))
        end = [l for l in sta if re.search(r"^\s+\S+\s+\S+\s+setup\s", l)]
        if not end or "RAMB18" not in end[-1] or "ADDRARDADDR" not in end[-1]: continue
        j = open("%s/p%d_m0.judge" % (sw, P)).read()
        v = re.search(r"VERDICT (\S+)", j).group(1)
        L = open("%s/p%d_m0.log" % (sw, P), errors="replace").read()
        st = [(int(t), int(mv), int(nd)) for c, t, mv, nd in RE.findall(L) if int(t) > 100000]
        defi = max((nd - mv for t, mv, nd in st), default=None)
        out.append((w, n, P, per, v, len(st), defi, None if defi is None else defi + (P - per)))
print("wave n P sta_meas P-sta verdict n_steady_ADDR_viol deficit implied_gap(=deficit+P-sta)")
for r in sorted(out, key=lambda r: (r[4], r[6] is None, r[6] or 0)):
    print(r[0], r[1], r[2], r[3], round(r[2] - r[3], 1), r[4], r[5], r[6], None if r[7] is None else round(r[7], 1))
