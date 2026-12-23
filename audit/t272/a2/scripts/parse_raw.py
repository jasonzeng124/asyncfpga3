#!/usr/bin/env python3
"""parse_raw.py CLDIR ROUTES_DIR OUT.tsv -- auditor's own parse of the rj_ship_{a,ar,x8} farm results.
For every task dir: result.txt fields, task.txt header (spec, kernel, seed, form as rj_task.sh saw them), the
routes tsv row at the checkout, code.txt detail md5, consistency flags."""
import os, re, sys, hashlib

CL, RD, OUT = sys.argv[1:4]
REQS = [("rj_ship_a", "routes_rj_a.tsv"), ("rj_ship_ar", "routes_rj_ar.tsv"), ("rj_ship_x8", "routes_rj_x8.tsv")]


def kv(line):
    d = {}
    for m in re.finditer(r"(?:^| )([a-z_0-9]+)=(\S*)", line):
        d.setdefault(m.group(1), m.group(2))   # first occurrence
    return d


def routes(p):
    r = {}
    for l in open(p):
        if l.startswith("#"):
            continue
        f = l.rstrip("\n").split("\t")
        if len(f) > 4:
            r[f[0]] = f
    return r


cols = ["req", "task", "status", "set_rt", "kernel_rt", "seed_rt", "form_rt", "spec_rt", "kernel_res", "seed_res",
        "set_res", "form_res", "task_res", "spec_tasktxt", "head_tasktxt", "rule_code", "code_head", "code_dirty",
        "nextpnr", "sdf", "fasm", "bits", "rebuild", "xray", "build_tree", "tries", "rows", "worst", "v020", "v031",
        "ceret", "reason", "files", "verdict020_md5", "verdict031_md5", "gating_md5", "code_txt_md5", "flags"]
out = ["\t".join(cols)]
for req, rf in REQS:
    rt = routes(os.path.join(RD, rf))
    base = os.path.join(CL, "results", req)
    tasks = sorted((x for x in os.listdir(base) if x.isdigit()), key=int)
    seen = set()
    for t in tasks:
        seen.add(t)
        d = os.path.join(base, t)
        rp = os.path.join(d, "result.txt")
        res = open(rp).read() if os.path.exists(rp) else ""
        lines = [l for l in res.splitlines() if l.strip()]
        flags = []
        if len(lines) != 1:
            flags.append("result_lines=%d" % len(lines))
        line = lines[-1] if lines else ""
        r = kv(line)
        tt = open(os.path.join(d, "task.txt")).read() if os.path.exists(os.path.join(d, "task.txt")) else ""
        m = re.match(r"rj_task (\d+): (\S+) (\S+) s(\S+) (\S+) (\S+) ref (\S+) src (\S+) mem (\S+) built_at (\S+); HEAD (\S+);", tt)
        spec_t = m.group(6) if m else "NA"
        head_t = m.group(11) if m else "NA"
        if tt and line and tt.strip().splitlines()[-1] != line:
            flags.append("task.txt_last!=result")
        f = rt.get(t)
        if f is None:
            flags.append("no_route_row")
            f = ["NA"] * 11
        if m:
            if (m.group(1), m.group(2), m.group(3), m.group(4), m.group(5), m.group(6)) != (t, f[1], f[2], f[3], f[4], f[5]):
                flags.append("tasktxt!=routes_tsv")
        if r.get("kernel") and r.get("kernel") != f[2]:
            flags.append("res_kernel!=routes")
        if r.get("seed") and r.get("seed") != f[3]:
            flags.append("res_seed!=routes")
        if r.get("form") and r.get("form") != f[4]:
            flags.append("res_form!=routes")
        if r.get("set") and r.get("set") != f[1]:
            flags.append("res_set!=routes")
        if r.get("task") and r.get("task") != t:
            flags.append("res_task!=dir")

        def md5(n):
            p = os.path.join(d, n)
            return hashlib.md5(open(p, "rb").read()).hexdigest()[:12] if os.path.exists(p) else "-"
        out.append("\t".join([req, t, r.get("status", "NONE")] + f[1:6] +
                             [r.get(k, "-") for k in ("kernel", "seed", "set", "form", "task")] + [spec_t, head_t] +
                             [r.get(k, "-") for k in ("rule_code", "code_head", "code_dirty", "nextpnr", "sdf", "fasm",
                                                      "bits", "rebuild", "xray", "build_tree", "tries", "rows", "worst",
                                                      "v020", "v031", "ceret")] + [r.get("reason", "-")[:150]] +
                             [str(len(os.listdir(d))), md5("verdict_0.20.tsv"), md5("verdict_0.31.tsv"), md5("gating.tsv"),
                              md5("code.txt"), ",".join(flags) or "-"]))
    for t in rt:
        if t not in seen:
            out.append("\t".join([req, t, "NO-RESULT-DIR"] + rt[t][1:6] + ["-"] * (len(cols) - 8)))
open(OUT, "w").write("\n".join(out) + "\n")
