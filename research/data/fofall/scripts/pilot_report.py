#!/usr/bin/env python3
"""pilot_report.py PILOTS_DIR -- one block per local pilot (tN/): its shipped line against v30's build figures (the
farm tasks the shipped specs name, README "Local pilots"), every form's line, the longest lines of each route's final
sizes (runaway screen: any _RLINK / _FOLINK and the longest line), and rule F's rows for the fork-output links (fcheck.py
on every route's rule_<band>/soak.sdf; the min margin per folink over all routes and both bands, both guards)."""
import glob, os, re, sys
P = sys.argv[1]
V30 = {"19": ("collatz64", 2, {"p8": (24462, "6cb6f116", "pred8c128/10 (local part)", 42364), "x2": (29760, "f3fbe879", "tripcut_a/14", 26439)}),
       "113": ("twoloops", 1, {"x4": (3666, "e91d136a", "x4all_b/129", 14674), "x2": (5592, "10f2dc0c", "x4all_b/129 x2", None)}),
       "153": ("fibcall", 1, {"u4": (2280, "48b7d9e7", "val_build_s1/69", None), "x2": (3012, "39f8e22e", "val_build_s1/1", 16084)})}
SZ = re.compile(r"`define BD_SZ_BRIDGE_I_UDUT_(\S+)\s+(\d+)")
fields = lambda l: dict(re.findall(r"(\w+)=(\S+)", l or ""))
for t in sorted(glob.glob(f"{P}/t*"), key=lambda x: int(re.sub(r"\D", "", os.path.basename(x)) or 0)):
    n = os.path.basename(t)[1:]
    if n not in V30 or not os.path.exists(f"{t}/result.txt"):
        continue
    k, s, ctl = V30[n]
    res = open(f"{t}/result.txt").read().strip().splitlines()[0]
    a = fields(res)
    print(f"=== task {n}: {k} s{s}\n{res}")
    form = {"x4": "x4", "p8": "p8", "x2": "x2"}.get(a.get("form"), a.get("form"))
    ck = "u4" if (form == "x4" and "u4" in ctl) else form
    if ck in ctl and a.get("lat_call_sum_ns", "NA") != "NA":
        lc, sdf, src, pc = ctl[ck]
        la = float(a["lat_call_sum_ns"])
        print(f"shipped {form}: lat_call_sum_ns {la:.0f} vs v30 {lc} ({src}, sdf {sdf}): ratio {la / lc:.3f}"
              + (f"; P {a.get('P')} vs {pc}: {float(a['P']) / pc:.3f}" if pc and a.get("P", "NA") != "NA" else ""))
    for f in ("x2", "u4", "p8"):
        p = f"{t}/result_x2.txt" if f == "x2" else f"{t}/{f}/result.txt"
        if os.path.exists(p):
            b = fields(open(p).read().strip().splitlines()[0] if open(p).read().strip() else "")
            fk = "u4" if f == "u4" else f
            extra = ""
            if fk in ctl and b.get("lat_call_sum_ns", "NA") not in ("NA", None):
                extra = f"  vs v30 {ctl[fk][0]}: {float(b['lat_call_sum_ns']) / ctl[fk][0]:.3f}"
            print(f"  form {f}: status {b.get('status')} draws {b.get('draws')} bits {b.get('bits')} rule {b.get('rule')} "
                  f"P {b.get('P')} lat {b.get('lat_call_sum_ns')} sdf {b.get('sdf')}{extra}")
    for sz in sorted(glob.glob(f"{t}/runs_text/*_sizes_final.vh")) or sorted(glob.glob(f"{t}/auto/*/sizes_final.vh")):
        d = {x: int(y) for x, y in SZ.findall(open(sz).read()) if not x.endswith(("_UACK", "_SDELAY"))}
        ln = {x: y for x, y in d.items() if "LINK" in x or "MUX" in x}
        mx = max(ln, key=ln.get) if ln else "-"
        rl = {x: y for x, y in ln.items() if x.endswith("_RLINK")}
        fl = {x: y for x, y in ln.items() if x.endswith("_FOLINK")}
        print(f"  sizes {os.path.relpath(sz, t)}: longest {mx} {ln.get(mx)}; rlinks {rl}; folinks {fl}")
    for sz in sorted(glob.glob(f"{t}/runs_text/*_sizer_0.txt")):
        r1 = open(sz).read().splitlines()[:1]
        print(f"  {os.path.basename(sz)}: {r1[0] if r1 else '-'}")
    rows = {}
    for fc in sorted(glob.glob(f"{t}/runs_text/fcheck_*.txt")):
        for l in open(fc):
            f = l.rstrip("\n").split("\t")
            if len(f) == 8 and "_folink" in f[0] and f[2].lstrip("-").isdigit():
                key = f[0]
                v = (int(f[5]), int(f[7]), int(f[2]), int(f[3]), int(f[4]), os.path.basename(fc)[7:-4], f[1])
                if key not in rows or v[0] < rows[key][0]:
                    rows[key] = v
            elif len(f) >= 3 and "_folink" in f[0] and "NOT AUDITED" in l:
                rows[f[0] + " NOT AUDITED"] = (None,) * 7
    nfc = len(glob.glob(f"{t}/runs_text/fcheck_*.txt"))
    print(f"  rule F on fork-output links, worst over {nfc} corner SDFs (routes x bands): line links t_flush t_reuse "
          f"guard(rule) -> margin(rule) / margin(tighten 0.2t,200ps) [where]")
    for key, v in sorted(rows.items(), key=lambda kv: (kv[1][0] is None, kv[1][0] or 0)):
        print(f"    {key}: {v[6]} links flushed {v[2]} reusable {v[3]} guard {v[4]} -> margin {v[0]} / {v[1]} [{v[5]}]" if v[0] is not None else f"    {key}")
