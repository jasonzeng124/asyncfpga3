#!/usr/bin/env python3
"""scan_ours.py OUT.tsv OUTCALLS.tsv -- every route of the kwin re-time requests the table builder reads
(research/tools/static/mk_kernel_table.sh at origin/claude/research), with the result source the table uses
(reruns replace, kwin_hr last), its spec's SDF / FASM, and the kwin result's per-call figures."""
import re, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from gitcat import Cat
RES = "origin/claude/research"; CL = "origin/claude/cluster"
cat = Cat()
K = "research/data/kwin"
def rows_of(req):
    t = cat.show(RES, f"research/cluster/requests/{req}.sh") or ""
    m = re.search(r'\bROWS="([0-9,]*)"', t)
    return m.group(1).split(",") if m else []
HR = {"kw": "-,-,41,148,149,-", "x8": "12,-,-,-,-,-", "cpl": "-,-,-,-,-,5"}
def kv(t):
    ls = [l for l in (t or "").splitlines() if "status=" in l]
    return dict(re.findall(r"(\w+)=(\S+)", ls[-1])) if ls else None
srcs = [("kwin_ship", "kw", "routes_kw.tsv", ["kwin_ship_r30"]), ("kwin_ship_x8", "x8", "routes_x8.tsv", ["kwin_ship_x8r"]),
        ("kwin_ship_cmp", "cmp", "routes_cmp.tsv", ["kwin_ship_cmpr"]), ("kwin_ship_cpl", "cpl", "routes_cpl.tsv", ["kwin_ship_cplr"])]
out = open(sys.argv[1], "w"); oc = open(sys.argv[2], "w")
H = ["label", "line", "set", "kernel", "seed", "form", "spec", "spec_sdf", "spec_fasm", "spec_npnr", "res_src", "status",
     "kwin_meas_ps", "lat_meas_ns", "kwin_smax_ps", "lat_smax_ns", "lat_rec_ns", "lat_repro", "nextpnr", "rebuild_sdf", "rebuild_fasm", "sim", "calls_meas"]
out.write("\t".join(H) + "\n")
oc.write("res_src\tcorner\tbatch\top0\top1\tkwin_run1_ps\tlatmin_x12_ns\tsig\todata\n")
for lab, q, rf, reruns in srcs:
    rer = {}
    for rq in reruns:
        for i, n in enumerate(rows_of(rq), 1):
            if n:
                rer[n] = (rq, i)
    for i, n in enumerate(HR.get(q, "").split(","), 1):
        if n != "-" and q in HR:
            rer[n] = ("kwin_hr", i)
    t = cat.show(RES, f"{K}/{rf}") or ""
    for l in t.splitlines():
        if l.startswith("#") or not l.strip():
            continue
        f = l.split("\t")
        n, st_, k, s, fm, spec = f[0], f[1], f[2], f[3], f[4], f[5]
        if n == "-":
            continue
        src = (lab, n); d = None
        if n in rer:
            d = kv(cat.show(CL, f"results/{rer[n][0]}/{rer[n][1]}/result.txt"))
            if d is not None:
                src = rer[n]
        if d is None:
            d = kv(cat.show(CL, f"results/{lab}/{n}/result.txt"))
        d = d or {}
        sp = cat.show(RES, spec) or ""
        g = dict(re.findall(r"^(SDF|FASM|PIN)=(.*)$", sp, re.M))
        npnr = re.search(r"npnr:([0-9a-f]+)", g.get("PIN", "")); npnr = npnr.group(1) if npnr else "NA"
        rsrc = f"{src[0]}/{src[1]}"
        rb = cat.show(CL, f"results/{rsrc}/rebuild.txt") or ""
        m = re.search(r"sdf ([0-9a-f]{8}), trimmed fasm ([0-9a-f]{8})", rb)
        nc = 0
        brs = {c: cat.show(CL, f"results/{rsrc}/{x}") for c, x in (("meas", "ship_m0/benchres.txt"), ("smax", "benchres_smax.txt"))}
        for cor, path in (("meas", "kwin_meas.tsv"), ("smax", "kwin_smax.tsv")):
            kt = cat.show(CL, f"results/{rsrc}/{path}") or ""
            br = brs[cor] or brs["meas"] or brs["smax"] or ""
            ops = {}
            for b in br.splitlines():
                if b.startswith("BENCHRES"):
                    gg = dict(re.findall(r"(\w+)=(\S+)", b)); ops[gg.get("batch")] = (gg.get("op0", "NA"), gg.get("op1", "NA"), gg.get("sig", "NA"), gg.get("odata", "NA"))
            for kl in kt.splitlines():
                if kl.startswith("#") or not kl.strip():
                    continue
                x = kl.split("\t")
                if len(x) < 8:
                    continue
                o = ops.get(x[0], ("NA", "NA", "NA", "NA"))
                oc.write("\t".join([rsrc, cor, x[0], o[0], o[1], x[3], x[6], o[2], o[3]]) + "\n")
                nc += cor == "meas"
        out.write("\t".join([lab, n, st_, k, s, fm, spec, g.get("SDF", "NA"), g.get("FASM", "NA"), npnr, rsrc,
                             d.get("status", "MISSING"), d.get("kwin_meas_ps", "NA"), d.get("lat_meas_ns", "NA"),
                             d.get("kwin_smax_ps", "NA"), d.get("lat_smax_ns", "NA"), d.get("lat_rec_ns", "NA"),
                             d.get("lat_repro", "NA"), d.get("nextpnr", "NA"), m.group(1) if m else "NA", m.group(2) if m else "NA",
                             d.get("sim", "NA"), str(nc)]) + "\n")
