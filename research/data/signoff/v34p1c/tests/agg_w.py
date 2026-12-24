#!/usr/bin/env python3
"""agg_w.py CEN_DIR OUT_PREFIX -- rule W census from rejudge_static reports (report_{slow,fast}.txt, the
"every constraint" section; the W summary row "N mux(es), M ordered pair(s) audited" is read for the counts only)."""
import os, re, sys, statistics as st

cen, outp = sys.argv[1], sys.argv[2]
per, rows = [], {"slow": [], "fast": []}
for d in sorted(os.listdir(cen)):
    p = os.path.join(cen, d)
    if not os.path.isfile(os.path.join(p, "result.txt")):
        continue
    res = open(os.path.join(p, "result.txt")).read().split()
    kv = dict(x.split("=", 1) for x in res if "=" in x)
    rec = {"route": d, "status": kv.get("status", "?"), "sdf": kv.get("sdf", "?"), "fasm": kv.get("fasm", "?")}
    for c in ("slow", "fast"):
        f = os.path.join(p, "report_%s.txt" % c)
        txt = open(f).read().splitlines() if os.path.exists(f) else []
        sec, ws, nmux, npair, gaps = False, [], None, None, 0
        for ln in txt:
            if ln.startswith("every constraint"):
                sec = True
                continue
            if sec and ln.startswith("gaps the audits report"):
                sec = False
            if "W-unmeasured" in ln:
                gaps += 1
            if not sec:
                continue
            m = re.match(r"^  W\s+([+-]?\d+)\s+(\S+)\s+(.*)$", ln)
            if not m:
                continue
            mm = re.match(r"(\d+) mux\(es\), (\d+) ordered pair", m.group(2) + " " + m.group(3))
            if mm:
                nmux, npair = int(mm.group(1)), int(mm.group(2))
                continue
            kind = "bdc_muxn" if "(bdc_muxn" in ln else ("bd_mux" if "(bd_mux)" in ln else "?")
            ws.append((int(m.group(1)), m.group(2), kind))
        rec[c] = (nmux, npair, ws, gaps)
        rows[c] += [(w[0], d, w[1], w[2]) for w in ws]
    per.append(rec)

def q(v, f):
    v = sorted(v)
    return v[min(len(v) - 1, int(f * (len(v) - 1) + 0.5))] if v else None

with open(outp + "_routes.tsv", "w") as o:
    o.write("route\tstatus\tsdf\tfasm\tmuxes\tpairs\tW_rows_slow\tmin_slow\tW_rows_fast\tmin_fast\tneg_slow\tneg_fast"
            "\tgaps_slow\tgaps_fast\n")
    for r in per:
        s, f = r["slow"], r["fast"]
        ms = min((w[0] for w in s[2]), default=None)
        mf = min((w[0] for w in f[2]), default=None)
        o.write("\t".join(str(x) for x in (r["route"], r["status"], r["sdf"], r["fasm"], s[0], s[1], len(s[2]), ms,
                                             len(f[2]), mf, sum(w[0] < 0 for w in s[2]), sum(w[0] < 0 for w in f[2]),
                                             s[3], f[3])) + "\n")
with open(outp + "_rows.tsv", "w") as o:
    o.write("corner\tmargin_ps\troute\tlabel\tkind\n")
    for c in ("slow", "fast"):
        for m, d, lab, k in sorted(rows[c]):
            o.write("%s\t%d\t%s\t%s\t%s\n" % (c, m, d, lab, k))
with open(outp + "_summary.txt", "w") as o:
    o.write("routes judged: %d\n" % len(per))
    for c in ("slow", "fast"):
        for kind in ("all", "bd_mux", "bdc_muxn"):
            v = [r[0] for r in rows[c] if kind == "all" or r[3] == kind]
            if not v:
                o.write("%-5s %-8s rows 0\n" % (c, kind))
                continue
            o.write("%-5s %-8s rows %5d  min %6d  p5 %6d  median %6d  p95 %6d  max %6d  <0: %d\n" % (
                c, kind, len(v), min(v), q(v, .05), int(st.median(v)), q(v, .95), max(v), sum(x < 0 for x in v)))
        pm = [min(w[0] for w in r[c][2]) for r in per if r[c][2]]
        if pm:
            o.write("%-5s per-route minimum: n %d  min %d  median %d  max %d\n" % (c, len(pm), min(pm), int(st.median(pm)),
                                                                              max(pm)))
        o.write("%-5s W-unmeasured gaps: %d (routes %d)\n" % (c, sum(r[c][3] for r in per),
                                                         sum(1 for r in per if r[c][3])))
        o.write("%-5s worst 5: %s\n" % (c, "; ".join("%d %s %s" % (m, d, lab) for m, d, lab, k in sorted(rows[c])[:5])))
    nos = [r["route"] for r in per if r["slow"][0] is None or r["fast"][0] is None]
    o.write("routes with no W summary at a corner: %d %s\n" % (len(nos), " ".join(nos[:10])))
print(open(outp + "_summary.txt").read())
