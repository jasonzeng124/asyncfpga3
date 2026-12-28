import re, sys
# rungs_from_ladder.py LADDER SHIP_TRIMS OUTDIR NAME...: a rung's trims file (as ladder.py writes it) from ladder.txt's
# line for it: ship's trims, then every "LINE a->b" change; keys = BD_SZ_BRIDGE_I_UDUT_ + LINE
lad, ship, out = sys.argv[1:4]
st = dict(t.split("=") for t in open(ship).read().split())
lines = {l.split()[0]: l for l in open(lad)}
for n in sys.argv[4:]:
    e = {k: int(v) for k, v in st.items()}
    body = lines[n].split("; ", 1)[1].strip()
    if body != "-":
        for ch in body.split(", "):
            m = re.match(r"(\S+) (\d+)->(\d+)$", ch); k = "BD_SZ_BRIDGE_I_UDUT_" + m.group(1)
            if k in e: assert e[k] == int(m.group(2)), (k, e[k], m.group(2))
            e[k] = int(m.group(3))
    with open("%s/%s.txt" % (out, n), "w") as f:
        for k in sorted(e): f.write("%s=%d\n" % (k, e[k]))
    print(n, len(e))
