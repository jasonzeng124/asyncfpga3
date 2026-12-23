#!/usr/bin/env python3
"""own_summary.py ROUTE_DIR... -- auditor's own per-route bench timing summary (FF sync pins + PS7 with functional 2-cycle)"""
import sys, math, os, re
print("route\tcorner\tFF_setup_fail@12000\tFF_worst_req\tFF_worst_reg\tPS7_fail(2cyc functional)\tPS7_worst_req\town_req\town_period\thold_fail\tworst_hold\tworst_hold_reg\tasync_tainted_sync_worst_req\tSRasync_worst_req")
for d in sys.argv[1:]:
    for C in ("smax", "min"):
        f = os.path.join(d, "aud_%s.endpoints.tsv" % C)
        if not os.path.exists(f): continue
        ff = []; hold = []; asy = []; sra = []
        for l in open(f):
            if l.startswith("#"): continue
            x = l.rstrip("\n").split("\t")
            if x[0] != "FF" or x[4] in ("CONST", "UNDRIVEN", "CYCLE") or x[6] == "None": continue
            req, hs = int(x[6]), (int(x[8]) if x[8] != "None" else None)
            if x[2] == "SRasync": sra.append((req, x[3])); continue
            if x[11] != "-": asy.append((req, x[3])); continue
            ff.append((req, x[3]));
            if hs is not None: hold.append((hs, x[3]))
        ps = []
        for l in open(os.path.join(d, "aud_%s_ps7req.tsv" % C)):
            if l.startswith("#"): continue
            x = l.rstrip("\n").split("\t")
            if x[6] != "None": ps.append((float(x[6]), x[0], x[7]))
        ps_sync = [p for p in ps if p[2] == "-"]
        ffw = max(ff); psw = max(ps_sync) if ps_sync else (0, "-", "-")
        R = max(ffw[0], psw[0]); P = 12000 if R <= 12000 else int(1000 * math.ceil(1.1 * R / 1000.0))
        hw = min(hold)
        print("\t".join(map(str, (os.path.basename(d.rstrip("/")), C, sum(1 for r in ff if r[0] > 12000), ffw[0], ffw[1],
              sum(1 for p in ps_sync if p[0] > 12000), int(psw[0]), int(R), P, sum(1 for h in hold if h[0] < 0), hw[0], hw[1],
              "%d %s" % max(asy) if asy else "-", "%d %s" % max(sra) if sra else "-"))))
