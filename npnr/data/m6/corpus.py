#!/usr/bin/env python3
"""corpus.py [-j N] [--only SUBSTR] [--cpp-only [--bin DIR]] -- M6's port check: every corpus round where the race check ran (a race.txt in a
round dir of runs/{cyc,cyc4,m5,rcsz}), its race check re-run three ways on the round's own inputs:
  py  research's Python at f095e385ee (race_lines_f095.sh: size_step.sh:39-54 verbatim, CA_JOBS=1),
  cc  race_cli_compat check (the harness build: the Python's roundings),
  cf  race_cli check (the flow build: exact decisions),
each in its own copy runs/m6/corpus/<id>/<v>/r<k> (routed.json, arcs.tsv linked; sizes.vh copied; ca/rule rebuilt by
merge_rules.py from the round's own ca/rule_0.20 and ca/rule_0.31, i.e. the rule before race_pad; the sizer dir's
race_lines.txt rebuilt from the earlier rounds' race.txt in the same dir, as AUTO_RACE_KEEP=1 had left it).
Compares race.txt, racek.txt, race_pad.txt, specs/*, ca/rule/{sizes.vh,negative_sized.tsv}, race_lines.txt.
Writes runs/m6/corpus/result.tsv (one row per round) and prints a summary.
--cpp-only: keep each round's py run (and its time, py.time; py_rc from result.tsv) and re-run only cc and cf with the
binaries in DIR (default runs/m6/bin/final); writes result_cpp.tsv."""
import concurrent.futures as cf
import hashlib
import os
import re
import shutil
import subprocess
import sys

H = os.path.expanduser("~/dev2/proj/afpga-npnr")
RUNS = os.path.join(H, "runs")
OUT = os.path.join(RUNS, "m6/corpus")
RES = os.path.join(RUNS, "m6/res_f095")
BIN = os.path.join(RUNS, "m6/npnr/xilinx/rulec")
CPP_ONLY = False
OLD = {}
ENV = dict(os.environ, AUTO_RACE_Z="4.5", AUTO_RACE_KAPPA="0.13", AUTO_RACE_KEEP="1", CA_JOBS="1")
FILES = ["race.txt", "racek.txt", "race_pad.txt", "ca/rule/sizes.vh", "ca/rule/negative_sized.tsv"]


def rounds():
    out = []
    for top in ("cyc", "cyc4", "m5", "rcsz"):
        for dp, dn, fn in os.walk(os.path.join(RUNS, top)):
            dn[:] = [d for d in dn if d not in ("specs", "ca", "wt", "res", "npnr", "build")]
            if "race.txt" in fn and re.fullmatch(r"r\d+", os.path.basename(dp)):
                out.append(dp)
    return sorted(out)


def prior_lines(src):
    """the sizer dir's race_lines.txt before round src: the links of the earlier rounds' race.txt (sort -u)"""
    st, k = os.path.dirname(src), int(os.path.basename(src)[1:])
    got = set()
    for d in os.listdir(st):
        m = re.fullmatch(r"r(\d+)", d)
        if m and int(m.group(1)) < k and os.path.exists(os.path.join(st, d, "race.txt")):
            for ln in open(os.path.join(st, d, "race.txt")):
                for x in re.findall(r" link ([A-Za-z0-9_]+):", ln):
                    got.add("BD_SZ_BRIDGE_I_UDUT_" + x.upper())
    return got


def md5(p):
    return hashlib.md5(open(p, "rb").read()).hexdigest() if os.path.exists(p) else "-"


def setup(src, w, v, prior):
    st = os.path.join(w, v)
    rd = os.path.join(st, os.path.basename(src))
    shutil.rmtree(st, ignore_errors=True)
    os.makedirs(rd)
    for f in ("routed.json", "arcs.tsv"):
        os.symlink(os.path.join(src, f), os.path.join(rd, f))
    shutil.copy(os.path.join(src, "sizes.vh"), rd)
    subprocess.run(["python3", os.path.join(RES, "research/tools/auto/merge_rules.py"), os.path.join(rd, "ca/rule"),
                    os.path.join(src, "ca/rule_0.20"), os.path.join(src, "ca/rule_0.31")], check=True,
                   stdout=subprocess.DEVNULL)
    if prior:
        open(os.path.join(st, "race_lines.txt"), "w").write("".join(x + "\n" for x in sorted(prior)))
    return st, rd


def timed(cmd, tfile, log):
    with open(log, "w") as lg:
        r = subprocess.run(["/usr/bin/time", "-f", "%e %U %S", "-o", tfile, "nice", "-n", "10"] + cmd, env=ENV,
                           stdout=lg, stderr=subprocess.STDOUT)
    e, u, s = open(tfile).read().split()[-3:]
    return r.returncode, float(e), float(u) + float(s)


def compare(a_st, a_rd, b_st, b_rd):
    diff = []
    for f in FILES:
        if md5(os.path.join(a_rd, f)) != md5(os.path.join(b_rd, f)):
            diff.append(f)
    sa = sorted(os.listdir(os.path.join(a_rd, "specs"))) if os.path.isdir(os.path.join(a_rd, "specs")) else []
    sb = sorted(os.listdir(os.path.join(b_rd, "specs"))) if os.path.isdir(os.path.join(b_rd, "specs")) else []
    if sa != sb or any(md5(os.path.join(a_rd, "specs", x)) != md5(os.path.join(b_rd, "specs", x)) for x in sa):
        diff.append("specs/")
    if md5(os.path.join(a_st, "race_lines.txt")) != md5(os.path.join(b_st, "race_lines.txt")):
        diff.append("race_lines.txt")
    return diff


def one(src):
    rid = os.path.relpath(src, RUNS).replace("/", "__")
    w = os.path.join(OUT, rid)
    os.makedirs(w, exist_ok=True)
    prior = prior_lines(src)
    row = {"id": rid}
    st, rd = {}, {}
    for v in (("cc", "cf") if CPP_ONLY else ("py", "cc", "cf")):
        st[v], rd[v] = setup(src, w, v, prior)
    if CPP_ONLY:
        st["py"] = os.path.join(w, "py")
        rd["py"] = os.path.join(st["py"], os.path.basename(src))
        e, u, s_ = open(os.path.join(w, "py.time")).read().split()[-3:]
        row["py_rc"], row["py_wall"], row["py_cpu"] = int(OLD[rid]["py_rc"]), float(e), float(u) + float(s_)
    else:
        row["py_rc"], row["py_wall"], row["py_cpu"] = timed(["bash", os.path.join(H, "scratch/m6/race_lines_f095.sh"),
                                                             rd["py"], RES], os.path.join(w, "py.time"),
                                                            os.path.join(w, "py.log"))
    row["cc_rc"], row["cc_wall"], row["cc_cpu"] = timed([os.path.join(BIN, "race_cli_compat"), "check", rd["cc"]],
                                                        os.path.join(w, "cc.time"), os.path.join(w, "cc.log"))
    row["cf_rc"], row["cf_wall"], row["cf_cpu"] = timed([os.path.join(BIN, "race_cli"), "check", rd["cf"]],
                                                        os.path.join(w, "cf.time"), os.path.join(w, "cf.log"))
    row["cc_diff"] = ",".join(compare(st["py"], rd["py"], st["cc"], rd["cc"])) or "SAME"
    row["cf_diff"] = ",".join(compare(st["py"], rd["py"], st["cf"], rd["cf"])) or "SAME"
    row["decided"] = " || ".join(l.strip()[8:] for l in open(os.path.join(w, "cf.log")) if "DECIDED" in l) or "-"
    # the round's original files (older tools) vs this py run: informative
    row["orig"] = ",".join(f for f in ("race.txt", "racek.txt", "race_pad.txt")
                           if md5(os.path.join(src, f)) != md5(os.path.join(rd["py"], f))) or "SAME"
    row["key"] = hashlib.md5("".join(md5(os.path.join(src, f)) for f in (
        "routed.json", "arcs.tsv", "sizes.vh", "ca/rule_0.20/sizes.vh", "ca/rule_0.31/sizes.vh",
        "ca/rule_0.20/negative_sized.tsv", "ca/rule_0.31/negative_sized.tsv")).encode() +
        "".join(sorted(prior)).encode()).hexdigest()[:10]
    row["nrace"] = sum(1 for _ in open(os.path.join(rd["py"], "race.txt")))
    row["pad"] = open(os.path.join(rd["py"], "race_pad.txt")).read().strip()
    return row


def main():
    global CPP_ONLY, BIN
    j, only = 3, None
    a = sys.argv[1:]
    if "--cpp-only" in a:
        CPP_ONLY = True
        BIN = a[a.index("--bin") + 1] if "--bin" in a else os.path.join(RUNS, "m6/bin/final")
        rows0 = [l.rstrip("\n").split("\t") for l in open(os.path.join(OUT, "result.tsv"))]
        OLD.update({r[0]: dict(zip(rows0[0], r)) for r in rows0[1:]})
    if "-j" in a:
        j = int(a[a.index("-j") + 1])
    if "--only" in a:
        only = a[a.index("--only") + 1]
    rs = [r for r in rounds() if not only or only in r]
    print("%d rounds" % len(rs), flush=True)
    rows = []
    with cf.ThreadPoolExecutor(j) as ex:
        for row in ex.map(one, rs):
            rows.append(row)
            print("%-70s py %5.1fs cc %5.2fs cf %5.2fs  compat %s  flow %s" % (
                row["id"][:70], row["py_wall"], row["cc_wall"], row["cf_wall"], row["cc_diff"], row["cf_diff"]),
                flush=True)
    keys = ["id", "key", "nrace", "py_rc", "cc_rc", "cf_rc", "py_wall", "py_cpu", "cc_wall", "cc_cpu", "cf_wall",
            "cf_cpu", "cc_diff", "cf_diff", "orig", "decided", "pad"]
    name = ("result_cpp%s.tsv" if CPP_ONLY else "result%s.tsv") % ("" if not only else "_" + re.sub(r"\W+", "_", only))
    with open(os.path.join(OUT, name), "w") as f:
        f.write("\t".join(keys) + "\n")
        for r in rows:
            f.write("\t".join(str(r[k]) for k in keys) + "\n")
    n = len(rows)
    print("rounds %d (distinct inputs %d); compat SAME %d; flow SAME %d; py rc!=0 %d" % (
        n, len(set(r["key"] for r in rows)), sum(r["cc_diff"] == "SAME" for r in rows),
        sum(r["cf_diff"] == "SAME" for r in rows), sum(r["py_rc"] != 0 for r in rows)))


if __name__ == "__main__":
    main()
