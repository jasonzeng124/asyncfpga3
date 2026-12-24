#!/usr/bin/env python3
"""pick_table.py PLACEMENTS NAME=DECISION:COLS[,COLS]:PBCOLS[,PBCOLS] ... -- one row per kernel: each config's seed-1 pick (pick.py
pick's stderr decision line), its form / arm / cycles and figures from the pick's seed-1 cols row: fig = cycles_sum x sta_so_slow
/ 1000 (pick.py's figure, ns per suite call set; SLOW_MAX setup sign-off, no CRPR, before U) and fig_u = cycles_sum x
sta_so_crpr_u / 1000 (CRPR + U 3 %), the best on-merges seed-1 figure and factor = pick / on-merges (helper dyncol 12-24)."""
import sys, re, collections
PLC = sys.argv[1]
plc = {}
for l in open(PLC):
    if l.startswith("#") or not l.strip(): continue
    k, front, form, env, mf, staged, name, alg, cp, arms, cyc, nbuf, census, kg, rep, h = l.rstrip("\n").split("\t")
    col = front if rep == "om" else "front_milp/" + staged
    plc[(k, col)] = dict(form=form, alg=alg, cp=cp, cycles=int(cyc), rep=rep, env=env)
def tsv(f):
    L = [l.rstrip("\n").split("\t") for l in open(f) if l.strip()]
    return [dict(zip(L[0], r)) for r in L[1:]]
R = re.compile(r"^(\S+): pick (\S+) \((\S+) (\S+), (\S+)\) seed-1 figure ([0-9.]+) ns; best on-merges (\S+) ([0-9.]+); (\d+) candidates, missing (\d+)(?: \(([^)]*)\))?")
cfg = []
for a in sys.argv[2:]:
    name, rest = a.split("=", 1); dec, cols, pbc = rest.split(":")
    per = {}
    for f in cols.split(","):
        for d in tsv(f): per[(d["kernel"], d["front"], d["seed"])] = d
    for f in [x for x in pbc.split(",") if x]:
        for d in tsv(f): per[(d["kernel"], d["front"] + "+portb", d["seed"])] = d
    picks = {}
    for l in open(dec):
        m = R.match(l)
        if not m:
            k = l.split(":")[0]
            if k != "-": picks[k] = None
            continue
        k, col = m.group(1), m.group(2); base = col[:-6] if col.endswith("+portb") else col
        p = plc[(k, base)]; d = per[(k, col, "1")]
        omcol = m.group(7); omd = per.get((k, omcol, "1")); omp = plc[(k, omcol[:-6] if omcol.endswith("+portb") else omcol)]
        picks[k] = dict(col=col, form=p["form"], arm=("on-merges" if p["rep"] == "om" else p["alg"] + "_" + p["cp"]) + ("+portb" if col.endswith("+portb") else ""),
                        cycles=p["cycles"], so=float(d["sta_so_slow"]), fig=p["cycles"] * float(d["sta_so_slow"]) / 1000,
                        figu=p["cycles"] * float(d["sta_so_crpr_u"]) / 1000, figd=float(m.group(6)), om=omcol,
                        omfig=float(m.group(8)), omfigu=omp["cycles"] * float(omd["sta_so_crpr_u"]) / 1000 if omd else None,
                        ncand=int(m.group(9)), miss=int(m.group(10)), misslist=m.group(11) or "", fasm=d.get("fasm_md5", "-"))
        assert abs(picks[k]["fig"] - picks[k]["figd"]) < 0.2, (name, k, picks[k])
    cfg.append((name, picks))
ks = sorted(set(k for _, p in cfg for k in p))
hdr = ["kernel"]
for n, _ in cfg: hdr += [n + x for x in ("_pick", "_form", "_arm", "_cycles", "_so_slow_ps", "_fig_ns", "_figU_ns", "_om", "_om_fig_ns", "_factor", "_missing")]
print("\t".join(hdr))
for k in ks:
    row = [k]
    for n, p in cfg:
        x = p.get(k)
        if not x: row += ["NONE"] + ["-"] * 10; continue
        row += [x["col"], x["form"], x["arm"], str(x["cycles"]), "%.1f" % x["so"], "%.1f" % x["fig"], "%.1f" % x["figu"], x["om"],
                "%.1f" % x["omfig"], "%.3f" % (x["fig"] / x["omfig"]), (str(x["miss"]) + ":" + x["misslist"].replace(" ", ",")) if x["miss"] else "0"]
    print("\t".join(row))
