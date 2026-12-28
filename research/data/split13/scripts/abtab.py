#!/usr/bin/env python3
"""abtab.py KEEP -- refresh KEEP/ab_table.tsv: the base(farm) rows as kept, every split row from KEEP/runs/a_<k><s>/result.txt
(k: d = dot2, m = memsum), gains base/split on P and kwin_smax, per-kernel summary lines (n, mean, range, all PASS+CLEAN)."""
import os, sys, re
K = sys.argv[1]
T = os.path.join(K, "ab_table.tsv")
lines = [l.rstrip("\n") for l in open(T) if not l.startswith("#")]
hdr, rows = lines[0].split("\t"), [l.split("\t") for l in lines[1:]]
col = {h: i for i, h in enumerate(hdr)}
def parse(p):
    s = open(p).read().strip().splitlines()[0]
    head, _, suite = s.partition(" || suite: ")
    kv = dict(t.split("=", 1) for t in head.split() if "=" in t)
    area = dict(t.split(":", 1) for t in kv.get("area", "").split(",") if ":" in t)
    m = re.search(r"\bP=(\d+)", suite)
    return kv, area, (m.group(1) if m else "-")
base = {(r[0], r[1]): r for r in rows if r[2].startswith("base")}
out = []
for r in rows:
    if r[2] == "split":
        k, s = r[0], r[1]
        p = os.path.join(K, "runs", "a_%s%s" % (k[0], s), "result.txt")
        if os.path.exists(p):
            kv, area, P = parse(p)
            b = base[(k, s)]
            def g(bv, av):
                try: return "%.3f" % (float(bv) / float(av))
                except Exception: return "-"
            r = [k, s, "split", kv.get("status", "-"), kv.get("clean", "-"), kv.get("why", "-"), P,
                 kv.get("kwin_smax_ps", "-"), kv.get("kwin_meas_ps", "-"), area.get("k_dline_lut", "-"),
                 area.get("k_lut", "-"), area.get("k_slices", "-"), kv.get("it", "-"), kv.get("sdf", "-"),
                 kv.get("nextpnr", "-"), kv.get("rule_code", "-"), kv.get("so_slow", "-"), kv.get("so_fast", "-"),
                 g(b[col["P"]], P), g(b[col["kwin_smax"]], kv.get("kwin_smax_ps", "-"))]
    out.append(r)
with open(T, "w") as f:
    f.write("\t".join(hdr) + "\n")
    for r in out: f.write("\t".join(r) + "\n")
    for k in ("dot2", "memsum"):
        sp = [r for r in out if r[0] == k and r[2] == "split"]
        done = [r for r in sp if r[col["gain_P"]] not in ("-", "")]
        gp = [float(r[col["gain_P"]]) for r in done]; gk = [float(r[col["gain_kwin_smax"]]) for r in done]
        ok = all(r[col["status"]] == "PASS" and r[col["clean"]] == "CLEAN" for r in done) and len(done) == len(sp)
        if gp:
            f.write("# %s: n %d of %d, gain P (base/split) mean %.3f (range %.3f-%.3f); kwin_smax gain mean %.3f (range %.3f-%.3f); "
                    "all split PASS+CLEAN (and present): %s\n" % (k, len(done), len(sp), sum(gp) / len(gp), min(gp), max(gp),
                    sum(gk) / len(gk), min(gk), max(gk), ok))
