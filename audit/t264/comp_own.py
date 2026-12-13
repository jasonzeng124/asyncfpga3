#!/usr/bin/env python3
"""T264: the audit's own recomputation of research's comp_ab.py table (the flow v29 candidate composition vs tripcut_a,
the arm and flow v28), from the raw result lines on origin/claude/cluster and the local result files research names.
usage: comp_own.py RS_WORKTREE AUDIT_REPO -> per-kernel table + geomeans; and the same under variants."""
import math, os, re, statistics as st, subprocess, sys
RS, AR = sys.argv[1], sys.argv[2]
body = open(RS + "/research/cluster/requests/x4all_a.sh").read()
KS = re.search(r"^KS=\((.*?)\)", body, re.M).group(1).split(); SS = re.search(r"^SS=\((.*?)\)", body, re.M).group(1).split()
assert len(KS) == len(SS) == 152
def show(p):
    r = subprocess.run(["git", "-C", AR, "show", "origin/claude/cluster:" + p], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
def line(txt):
    for l in (txt or "").splitlines():
        if "status=" in l:
            return l
def kv(l, k):
    m = re.search(r"(?:^| )%s=(\S+)" % k, l or "")
    return m.group(1) if m else None
def row(l, t, src):
    if not l: return None
    m = re.match(r"^(\S+) (\d+) status=", l)
    if m: assert (m.group(1), m.group(2)) == (KS[t-1], SS[t-1]), (src, t, l[:60])   # the task number maps to its kernel / seed
    lat = kv(l, "lat_call_sum_ns")
    return dict(st=kv(l, "status"), lat=int(lat) if lat and lat.isdigit() else None, form=kv(l, "form"),
                ok=kv(l, "status") == "PASS" and kv(l, "rule") == "clean" and kv(l, "bits") == "EQUIVALENT" and lat and lat.isdigit(),
                sdf=kv(l, "sdf"), src=src, ceret=kv(l, "ceret_int_ps"))
farm = lambda rq, t: row(line(show("results/%s/%d/result.txt" % (rq, t))), t, rq)
local = lambda p, t, src: row(line(open(p).read()) if os.path.exists(p) else None, t, src)
X4 = {"countloop", "fold64", "horner", "iterative_sqrt", "lfsrfind", "quadrec", "twoloops", "varshift", "xorshift"}
S3 = {"image_resize", "share_test_2"}
FOLD = set(range(5, 9)) | set(range(29, 33)) | set(range(37, 41)) | set(range(93, 97)) | set(range(109, 113)) | set(range(125, 129)) | set(range(149, 153))
def comp(t, k):
    if k in X4: return farm("x4all_a", t) or farm("x4all_b", t)
    if k in S3:
        r = farm("tripsplit3_a", t)
        if (not r or r["st"] != "PASS") and t in (72, 113):
            return local(RS + "/research/data/tripfuse/local_split3/t%d_tripsplit3_result.txt" % t, t, "local_split3")
        return r
    return farm("tripcut_a", t)
def arm(t):
    if 9 <= t <= 16: return local(RS + "/research/data/tripfuse/local_a/t%d_result.txt" % t, t, "local_a")
    return farm("tripfuse_a_r1" if t == 84 else "tripfuse_a", t)
def v28(t):
    if t in (83, 90): return local(RS + "/research/data/ceret/qhalf/t%d_result.txt" % t, t, "qhalf")
    return farm("fold_v28a" if t in FOLD else "suite_v27", t)
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
per = {}
for t in range(1, 153):
    k = KS[t-1]
    if k in ("digitdiv", "digitsum", "single_loop"): continue
    per.setdefault(k, []).append((t, comp(t, k), farm("tripcut_a", t), arm(t), v28(t)))
OK = lambda d: bool(d) and bool(d["ok"])
print("%-18s %5s %7s %7s %7s  %s" % ("kernel", "n", "c/v28", "c/cut", "cut/v28", "comp src / forms / not-ok"))
G = {"cv": [], "cu": [], "uv": []}; Gpart = {"cv": [], "cu": []}; notok = []
for k, lst in per.items():
    got = [x for x in lst if x[1]]
    notok += ["%s t%d %s" % (k, x[0], x[1]["st"]) for x in got if not OK(x[1])]
    both = [x for x in got if all(OK(x[i]) for i in (1, 2, 3, 4))]
    srcs = ",".join(sorted({x[1]["src"] for x in got})); forms = "".join((x[1]["form"] or "?")[-1] for x in got)
    if not both:
        print("%-18s %d/%d   %s %s" % (k, len(got), len(lst), srcs, forms)); continue
    m = lambda i: st.mean(x[i]["lat"] for x in both)
    cv, cu, uv = m(1) / m(4), m(1) / m(2), m(2) / m(4)
    if len(both) == 4: G["cv"].append(cv); G["cu"].append(cu); G["uv"].append(uv)
    Gpart["cv"].append(cv); Gpart["cu"].append(cu)
    print("%-18s %d/%d   %.3f   %.3f   %.3f  %s %s" % (k, len(both), len(lst), cv, cu, uv, srcs, forms))
print("not PASS-clean composition rows:", notok or "none")
print("4/4 kernels: %d  geomean comp/v28 %.3f  comp/cut %.3f  cut/v28 %.3f" % (len(G["cv"]), gm(G["cv"]), gm(G["cu"]), gm(G["uv"])))
print("all kernels with >=1 seed: %d  geomean comp/v28 %.3f  comp/cut %.3f" % (len(Gpart["cv"]), gm(Gpart["cv"]), gm(Gpart["cu"])))
