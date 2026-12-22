#!/usr/bin/env python3
"""collect.py -- gather the sizer's per-line binding (lines_<it>_<corner>.txt) and the event graph's critical cycle
(cyc_<it>.txt) for every shipped route of: the v30 headline (research/data/headline38/ours_v30.tsv, spec column),
the u8m x8 specs (research/data/unroll8/specs/*.spec) and the validation set (research/data/validation/table/ours_val.tsv).

Sources, read only: the spec's header names the build ("farm results PART/TASK", "local part ...").
  farm:  git show origin/claude/cluster:results/<part>/<task>/auto/...
  u8m:   research/data/unroll8/{local,farm}/<t>/auto/...  ("part/5" = farm results/u8_v30/5)
  val:   "part_x2/val_build_s1_17" = farm results/val_build_s1/17
Writes raw/<set>/<kernel>_s<seed>/ (lines_0.20.txt, lines_0.31.txt, cyc.txt, summary.txt) and routes.tsv.
usage: collect.py REPO OUTDIR"""
import os, re, subprocess, sys, glob

REPO, OUT = sys.argv[1], sys.argv[2]
REF = "origin/claude/cluster"


def gshow(path):
    r = subprocess.run(["git", "-C", REPO, "show", "%s:%s" % (REF, path)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def rshow(path):
    p = os.path.join(REPO, path)
    return open(p).read() if os.path.exists(p) else None


def spec_info(spec):
    txt = open(os.path.join(REPO, spec)).read()
    hdr = txt.splitlines()[0]
    m = re.search(r"shipped route (\S+)", hdr)
    route = m.group(1) if m else ""
    it = route.rsplit("_", 1)[1] if route else "0"
    src = re.search(r"\((farm results [^)]*|local [^)]*)\)", hdr)
    src = src.group(1) if src else ""
    sdf = re.search(r"^SDF=(\S+)", txt, re.M)
    return route, it, src, sdf.group(1) if sdf else ""


def locate(src, setname):
    """-> (fetch function, base path) or (None, why)"""
    m = re.match(r"farm results (\S+)", src)
    if not m:
        return None, "local part (no lines files recorded)"
    loc = m.group(1)
    mv = re.match(r"part_\w+/(val_build_\w+?)_(\d+)$", loc)
    if mv:
        return gshow, "results/%s/%s" % (mv.group(1), mv.group(2))
    if setname == "u8m":
        if loc.startswith("part/"):
            return gshow, "results/u8_v30/%s" % loc.split("/")[1]
        return rshow, "research/data/unroll8/%s" % loc
    return gshow, "results/%s" % loc


_PX = {}


def proxy():
    """(kernel, seed) -> results/tripcut_a/<task>, from the tasks' summary.txt (first two words)"""
    if not _PX:
        r = subprocess.run(["git", "-C", REPO, "ls-tree", "--name-only", REF, "results/tripcut_a/"], capture_output=True,
                           text=True)
        for t in r.stdout.split():
            sm = gshow(t + "/summary.txt")
            if sm and len(sm.split()) >= 2:
                _PX.setdefault((sm.split()[0], sm.split()[1]), t)
    return _PX


def routes():
    rows = []
    hl = open(os.path.join(REPO, "research/data/headline38/ours_v30.tsv")).read().splitlines()
    h = hl[0].split("\t")
    for ln in hl[1:]:
        r = dict(zip(h, ln.split("\t")))
        rows.append(("hl37", r["kernel"], r["seed"], r["form"], r["spec"], r["edge"], r["part"], r["task"]))
    for sp in sorted(glob.glob(os.path.join(REPO, "research/data/unroll8/specs/*.spec"))):
        k, s = re.match(r"(.*)_s(\d+)\.spec", os.path.basename(sp)).groups()
        rows.append(("u8m", k, s, "x8", os.path.relpath(sp, REPO), "", "", ""))
    vl = open(os.path.join(REPO, "research/data/validation/table/ours_val.tsv")).read().splitlines()
    h = vl[0].split("\t")
    for ln in vl[1:]:
        r = dict(zip(h, ln.split("\t")))
        rows.append(("val", r["kernel"], r["seed"], r["form"], r["spec"], r["edge"], r["part"], r["task"]))
    return rows


def main():
    out = []
    for st, k, s, form, spec, edge, epart, etask in routes():
        route, it, src, sdf = spec_info(spec)
        fn, base = locate(src, st)
        d = os.path.join(OUT, "raw", st, "%s_s%s" % (k, s))
        os.makedirs(d, exist_ok=True)
        got = []
        build_sdf = ""
        auto_dir, it_sdf = "auto", ""
        if fn is not None:
            # the auto dir whose it_<it>.txt names the shipped route (x4 tasks keep the u4 build under u4/auto, the
            # x2 build under auto); its sdf is compared with the spec's SDF= below
            for cand in ("auto", "u4/auto"):
                t = fn("%s/%s/it_%s.txt" % (base, cand, it))
                if t and t.split() and t.split()[0] == route:
                    auto_dir, it_sdf = cand, t.split()[1]
                    break
            for corner in ("0.20", "0.31"):
                t = fn("%s/%s/lines_%s_%s.txt" % (base, auto_dir, it, corner))
                if t:
                    open(os.path.join(d, "lines_%s.txt" % corner), "w").write(t)
                    got.append("lines_" + corner)
            t = fn("%s/%s/cyc_%s.txt" % (base, auto_dir, it))
            if t:
                open(os.path.join(d, "cyc.txt"), "w").write(t)
                got.append("cyc")
            for f in ("summary.txt", auto_dir + "/result.txt", "task.txt"):
                t = fn("%s/%s" % (base, f))
                if t:
                    open(os.path.join(d, os.path.basename(f)), "w").write(t)
                    m = re.search(r"\bsdf=([0-9a-f]{8})", t)
                    if m and not build_sdf:
                        build_sdf = m.group(1)
        else:
            base = "-"
        if fn is None and st == "hl37":            # proxy: the farm's x2 build of the same kernel and seed (tripcut_a)
            px = proxy().get((k, s))
            if px:
                pd = os.path.join(OUT, "raw", "hl37_x2proxy", "%s_s%s" % (k, s))
                os.makedirs(pd, exist_ok=True)
                pgot = []
                for corner in ("0.20", "0.31"):
                    t = gshow("%s/auto/lines_0_%s.txt" % (px, corner))
                    if t:
                        open(os.path.join(pd, "lines_%s.txt" % corner), "w").write(t); pgot.append("lines_" + corner)
                t = gshow("%s/auto/cyc_0.txt" % px)
                if t:
                    open(os.path.join(pd, "cyc.txt"), "w").write(t); pgot.append("cyc")
                t = gshow("%s/summary.txt" % px) or ""
                open(os.path.join(pd, "summary.txt"), "w").write(t)
                m = re.search(r"\bsdf=([0-9a-f]{8})", t)
                r0 = gshow("%s/auto/result.txt" % px) or ""
                open(os.path.join(pd, "result.txt"), "w").write(r0)
                out.append(["hl37_x2proxy", k, s, "x2", edge, epart, etask, spec, re.search(r"route=(\S+)", r0).group(1)
                            if "route=" in r0 else "", "0", "proxy for " + src, px, sdf, m.group(1) if m else "",
                            "proxy", ",".join(pgot)])
        out.append([st, k, s, form, edge, epart, etask, spec, route, it, src, base + ("/" + auto_dir if fn else ""),
                    sdf, it_sdf, "match" if sdf and sdf == it_sdf else ("NA" if not it_sdf else "DIFF"),
                    ",".join(got)])
    with open(os.path.join(OUT, "routes.tsv"), "w") as f:
        f.write("\t".join(["set", "kernel", "seed", "form", "edge", "edge_part", "edge_task", "spec", "route", "it",
                           "spec_src", "build_dir", "spec_sdf", "it_sdf", "sdf_check", "files"]) + "\n")
        for r in out:
            f.write("\t".join(r) + "\n")


main()
