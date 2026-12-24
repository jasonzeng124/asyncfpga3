#!/usr/bin/env python3
"""rows.py RESULTS ROUTES_DIR REQ... -> TSV: req rt row kernel form front env state secs status fields..."""
import re, sys, os
res, rdir, reqs = sys.argv[1], sys.argv[2], sys.argv[3:]
RT = {}
def rt_of(q):
    m = re.match(r"dyn\w*?_\d?(ompb|om|f20|f22|edn22|alt)", q); return m.group(1)
routes = {}
def route(rt):
    if rt not in routes:
        d = {}
        for l in open("%s/routes_%s.tsv" % (rdir, rt)):
            if l.startswith("#") or not l.strip(): continue
            f = l.rstrip("\n").split("\t"); d[int(f[0])] = f
        routes[rt] = d
    return routes[rt]
print("req\trt\trow\tkernel\tseed\tform\tfront\tenv\tstate\tsecs\tstatus\treason\tsta_meas\tsta_meas_old\tsta_so_slow\tsta_so_crpr_u\tfasm\tctl_neg\tctl_flip\tgls_p_ps\tgls_at_p\tgls_at_neg\thold\tnextpnr\tpatches")
for q in reqs:
    rt = rt_of(q); R = route(rt)
    st = open("%s/%s/status.txt" % (res, q)).read()
    for m in re.finditer(r"^(\d+) (\S+) (\S+) (\S+) (\S+)$", st, re.M):
        t = int(m.group(1)); f = R[t]
        p = "%s/%s/%d/result.txt" % (res, q, t)
        kv = dict(re.findall(r"(\w+)=(\S+)", open(p).readline())) if os.path.exists(p) else {}
        g = lambda k: kv.get(k, "-")
        print("\t".join(map(str, [q, rt, t, f[1], f[2], f[3], f[4], f[6], m.group(2), m.group(5), g("status") if kv else "no-result", g("reason"),
              g("sta_meas"), g("sta_meas_old"), g("sta_so_slow"), g("sta_so_crpr_u"), g("fasm_md5"), g("ctl_neg"), g("ctl_flip"),
              g("gls_p_ps"), g("gls_at_p"), g("gls_at_neg"), g("hold"), g("nextpnr"), g("patches")])))
