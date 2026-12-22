#!/usr/bin/env python3
"""recompute_val.py CLUSTER_RESULTS VALIDATION_DIR [--asof ISO] [--out DIR]

Independent recompute of research/data/validation's table from the raw farm rows (audit T267).
Written from the definitions only (README "Method"/"Our edge", table38.py's docstring); assemble_val.sh is NOT imported.

Ours: edge_tasks.txt N-th non-comment line = (form, kernel, seed); the val_edge_* request whose farm status.txt 'tasks'
      lists N; results/REQ/N/result.txt, last 'status=' line; usable if status in EDGE / EDGE-AT-FLOOR; per-call-set time
      = lat_edge (ns).
Dyn:  tasks_dyn.txt N-th non-comment line = (kernel, seed, form); every val_dyn_* request whose status.txt lists N and
      that has results/REQ/N/result.txt; the latest-submitted request with a status= line wins (README: later requests
      replace earlier ones); usable if status=OK; time = edge_ps * cycles / 1000 (ns).
Form-matched: Dynamatic's row of the (kernel, seed, form) ours ships.  Faster form: Dynamatic's OK row of that
      (kernel, seed) with the smallest edge_ps*cycles (any form); if none OK, the form-matched row.
Pairing: a (kernel, seed) with NO landed row on one side (missing / still running / never filed) is dropped on the other
      side too; a landed non-usable row (BUILD-FAILED etc.) is a lost route on its side only.
Per kernel: mean over usable routes on each side, ratio = mean(ours) / mean(dyn); set: geomean, median, count < 1 / > 1,
      count > 1.5, geomean without the 4 smallest ratios.
--asof: ignore result files whose landing commit on origin/claude/cluster is after this time (uses /tmp/bot/repo git log,
      read-only) -- to reproduce what research could see at its table's time.
"""
import math, os, re, statistics as st, subprocess, sys, json

args = sys.argv[1:]
asof = None; out = None
if "--asof" in args:
    i = args.index("--asof"); asof = args[i + 1]; del args[i:i + 2]
if "--out" in args:
    i = args.index("--out"); out = args[i + 1]; del args[i:i + 2]
RES, VAL = args[0], args[1]
REPO = "/tmp/bot/repo"


def noncomment(p):
    return [l.split() for l in open(p) if l.strip() and not l.lstrip().startswith("#")]


def parse_tasks(spec):
    s = set()
    for part in spec.split(","):
        a, _, b = part.partition("-")
        s.update(range(int(a), int(b or a) + 1))
    return s


def status_info(req):
    p = os.path.join(RES, req, "status.txt")
    d = {}
    for l in open(p):
        f = l.split(None, 1)
        if len(f) == 2 and f[0] in ("commit", "state", "tasks", "submitted", "finished", "since"):
            d[f[0]] = f[1].strip()
    if "tasks" in d:
        d["taskset"] = parse_tasks(d["tasks"].split()[0])
    else:
        d["taskset"] = set()
    return d


_land = {}


def landed_at(path_rel):
    """commit time (UTC ISO) at which results/... first appeared on origin/claude/cluster"""
    if path_rel in _land:
        return _land[path_rel]
    r = subprocess.run(["git", "-C", REPO, "log", "--format=%cI", "--diff-filter=A", "origin/claude/cluster", "--", path_rel],
                       capture_output=True, text=True)
    ts = [x for x in r.stdout.split() if x]
    v = None
    if ts:
        import datetime
        v = min(datetime.datetime.fromisoformat(t).astimezone(datetime.timezone.utc) for t in ts)
    _land[path_rel] = v
    return v


def visible(req, n, fname="result.txt"):
    p = os.path.join(RES, req, str(n), fname)
    if not os.path.exists(p):
        return False
    if asof is None:
        return True
    import datetime
    t = landed_at("results/%s/%d/%s" % (req, n, fname))
    lim = datetime.datetime.fromisoformat(asof.replace("Z", "+00:00"))
    return t is not None and t <= lim


def last_status(req, n):
    p = os.path.join(RES, req, str(n), "result.txt")
    L = [l.strip() for l in open(p) if "status=" in l]
    return L


def kv(line):
    return dict(re.findall(r"(\w+)=(\S+)", line))


def starts(req, n):
    p = os.path.join(RES, req, str(n), "log.txt")
    if not os.path.exists(p):
        return 0, []
    S = [l.strip() for l in open(p) if re.match(r"^== \S+ job \S+ on ", l)]
    return len(S), S


reqs = sorted(d for d in os.listdir(RES) if d.startswith("val_"))
info = {q: status_info(q) for q in reqs}
flags = []

# ---- ours
E = noncomment(os.path.join(VAL, "edge_tasks.txt"))
ours = {}  # (k, s) -> dict
for n, (form, k, s) in enumerate(E, 1):
    hold = [q for q in reqs if q.startswith("val_edge_") and n in info[q]["taskset"]]
    row = dict(task=n, form=form, kernel=k, seed=s, req=",".join(hold) or "-", status="NOT-FILED")
    if len(hold) > 1:
        flags.append("ours task %d held by several requests: %s" % (n, hold))
    for q in hold:
        if visible(q, n):
            L = last_status(q, n)
            if not L:
                row["status"] = "NO-STATUS-LINE"; continue
            if len(set(L)) > 1:
                flags.append("ours %s/%d: %d distinct status lines" % (q, n, len(set(L))))
            d = kv(L[-1])
            if d.get("kernel") != k or d.get("seed") != s:
                flags.append("ours %s/%d: result says %s s%s, edge_tasks says %s s%s" % (q, n, d.get("kernel"), d.get("seed"), k, s))
            tt = open(os.path.join(RES, q, str(n), "task.txt")).read() if os.path.exists(os.path.join(RES, q, str(n), "task.txt")) else ""
            if ("form %s" % form) not in tt or ("/%s_s%s.spec" % (k, s)) not in tt:
                flags.append("ours %s/%d: task.txt does not name form %s %s s%s: %r" % (q, n, form, k, s, tt[:120]))
            row.update(d); row["req"] = q
            ns_, S = starts(q, n)
            row["starts"] = ns_
            row["resume_tok"] = any("resume" in x for x in L)
        else:
            row["status"] = "NOT-LANDED"
            row["starts"] = starts(q, n)[0]
    ours[(k, s)] = row

# ---- Dynamatic
D = noncomment(os.path.join(VAL, "tasks_dyn.txt"))
dreqs = sorted([q for q in reqs if q.startswith("val_dyn_")], key=lambda q: info[q].get("submitted", info[q].get("since", "")))
dyn = {}  # (k, s, form) -> dict
dyn_hist = {}
for n, (k, s, form) in enumerate(D, 1):
    row = dict(task=n, kernel=k, seed=s, form=form, status="NOT-FILED", req="-")
    hist = []
    for q in dreqs:
        if n not in info[q]["taskset"]:
            continue
        if row["status"] == "NOT-FILED":
            row["status"] = "NOT-LANDED"; row["req"] = q
        if not visible(q, n):
            ns_ = starts(q, n)[0]
            hist.append("%s:%s(starts=%d)" % (q, "no-result" if not os.path.exists(os.path.join(RES, q, str(n), "result.txt")) else "after-asof", ns_))
            continue
        L = last_status(q, n)
        if not L:
            hist.append("%s:no-status-line" % q); continue
        d = kv(L[-1])
        if d.get("kernel") != k or d.get("seed") != s:
            flags.append("dyn %s/%d: result says %s s%s, tasks_dyn says %s s%s" % (q, n, d.get("kernel"), d.get("seed"), k, s))
        tp = os.path.join(RES, q, str(n), "task.txt")
        tt = open(tp).read() if os.path.exists(tp) else ""
        if tt and not re.search(r"kernel %s seed %s form %s\b" % (re.escape(k), s, form), tt):
            flags.append("dyn %s/%d: task.txt %r vs %s s%s %s" % (q, n, tt.strip()[:100], k, s, form))
        ns_, S = starts(q, n)
        hist.append("%s:%s(starts=%d)" % (q, d.get("status"), ns_))
        row = dict(row); row.update(d); row["req"] = q; row["starts"] = ns_
        row["resume_tok"] = any("resume" in x for x in L)
        rp = os.path.join(RES, q, str(n), "resume.txt")
        row["resume_txt"] = open(rp).read().strip().replace("\n", " | ")[:200] if os.path.exists(rp) else ""
    row["hist"] = " ".join(hist)
    dyn[(k, s, form)] = row


def ours_t(r):
    return float(r["lat_edge"]) if r.get("status") in ("EDGE", "EDGE-AT-FLOOR") else None


def dyn_t(r):
    return float(r["edge_ps"]) * float(r["cycles"]) / 1000.0 if r and r.get("status") == "OK" else None


landed = lambda r: r is not None and r.get("status") not in ("NOT-FILED", "NOT-LANDED", "MISSING")
kernels = sorted({k for (k, s) in ours})
res = {}
for col in ("matched", "faster"):
    per = {}
    for k in kernels:
        O, Dv, notes = [], [], []
        for s in sorted({s for (kk, s) in ours if kk == k}):
            o = ours[(k, s)]
            dm = dyn.get((k, s, o["form"]))
            if col == "matched":
                d = dm
            else:
                cands = [x for (kk, ss, ff), x in dyn.items() if kk == k and ss == s and dyn_t(x) is not None]
                d = min(cands, key=dyn_t) if cands else dm
            if not landed(o) or not landed(d):
                notes.append("s%s unpaired (ours %s, dyn %s)" % (s, o["status"], d["status"] if d else "none"))
                continue
            if ours_t(o) is not None:
                O.append((s, ours_t(o)))
            else:
                notes.append("s%s ours lost route %s" % (s, o["status"]))
            if dyn_t(d) is not None:
                Dv.append((s, dyn_t(d), d["form"]))
            else:
                notes.append("s%s dyn lost route %s" % (s, d["status"]))
        per[k] = dict(O=O, D=Dv, notes=notes)
        if O and Dv:
            mo, md = st.mean(x[1] for x in O), st.mean(x[1] for x in Dv)
            per[k].update(mo=mo, md=md, r=mo / md,
                          lo=min(x[1] for x in O) / max(x[1] for x in Dv), hi=max(x[1] for x in O) / min(x[1] for x in Dv))
    res[col] = per


def stats(per):
    R = {k: v["r"] for k, v in per.items() if "r" in v}
    v = sorted(R.values())
    g = lambda x: math.exp(sum(map(math.log, x)) / len(x)) if x else float("nan")
    return dict(n=len(v), geo=g(v), med=st.median(v), faster=sum(x < 1 for x in v), slower=sum(x > 1 for x in v),
                above=sorted(k for k in R if R[k] > 1.5), geo_wo4=g(v[4:]),
                wins4=sorted(R, key=R.get)[:4])


PRED = {  # README PREDICTION table at cda31b6ec1 (point, lo, hi); names as the farm rows spell them
    "fibcall": (1.55, 1.30, 1.85), "prime": (0.50, 0.35, 0.75), "usqrt": (1.30, 1.05, 1.60), "bit_count": (1.40, 1.15, 1.70),
    "modul64": (1.50, 1.25, 1.80), "xbingcd": (1.50, 1.25, 1.80), "crcu8": (1.40, 1.10, 1.80), "expint": (0.40, 0.25, 0.65),
    "test_constant_array": (0.65, 0.45, 0.95), "test_memory_10": (1.30, 1.00, 1.60), "test_memory_12": (1.30, 0.95, 1.70),
    "test_memory_18": (0.50, 0.35, 0.75), "matrix": (0.55, 0.40, 0.80), "matvec": (0.55, 0.40, 0.80),
    "if_loop_3": (0.35, 0.20, 0.60), "crc32buf": (1.00, 0.70, 1.30), "edn_fir": (0.70, 0.50, 0.90),
    "ns_search": (1.10, 0.85, 1.40), "countnegative": (1.15, 0.90, 1.45)}

O = []
w = O.append
w("# recompute_val.py (audit T267), asof=%s" % (asof or "cluster checkout"))
w("## ours: per (kernel, seed)")
w("task\treq\tform\tkernel\tseed\tstatus\tlat_edge\tlat_ship\tstarts\tresume_tok")
for (k, s), r in sorted(ours.items(), key=lambda x: x[1]["task"]):
    w("%d\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s" % (r["task"], r["req"], r["form"], k, s, r["status"], r.get("lat_edge", "-"),
                                              r.get("lat_ship", "-"), r.get("starts", "-"), r.get("resume_tok", "-")))
w("## Dynamatic: per task (winning request; history of every request holding it)")
w("task\tkernel\tseed\tform\tstatus\tedge_ps\tcycles\tcalls\tns\tstarts\treq\thistory\tresume.txt")
for key, r in sorted(dyn.items(), key=lambda x: x[1]["task"]):
    t = dyn_t(r)
    w("%d\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s" % (r["task"], r["kernel"], r["seed"], r["form"], r["status"], r.get("edge_ps", "-"),
                                                         r.get("cycles", "-"), r.get("calls", "-"), "%.1f" % t if t else "-",
                                                         r.get("starts", "-"), r["req"], r["hist"], r.get("resume_txt", "")))
for col in ("matched", "faster"):
    per = res[col]
    w("## per kernel, %s" % col)
    w("kernel\tours_n\tdyn_n\tours_mean_ns\tdyn_mean_ns\tratio\tlo\thi\tdyn_forms\tpredicted\tin_range\tnotes")
    for k in kernels:
        v = per[k]
        p = PRED.get(k)
        if "r" in v:
            inr = "-" if not p else ("in" if p[1] <= round(v["r"], 3) <= p[2] else ("below" if v["r"] < p[1] else "above"))
            w("%s\t%d\t%d\t%.1f\t%.1f\t%.4f\t%.3f\t%.3f\t%s\t%s\t%s\t%s" % (k, len(v["O"]), len(v["D"]), v["mo"], v["md"], v["r"], v["lo"], v["hi"],
                                                                     ",".join("s%s:%s" % (x[0], x[2]) for x in v["D"]),
                                                                     "%.2f (%.2f-%.2f)" % p if p else "-", inr, "; ".join(v["notes"])))
        else:
            w("%s\t%d\t%d\t-\t-\t-\t-\t-\t-\t%s\t-\t%s" % (k, len(v["O"]), len(v["D"]), "%.2f (%.2f-%.2f)" % p if p else "-", "; ".join(v["notes"])))
    s_ = stats(per)
    w("SET %s: n=%d geomean=%.4f median=%.4f faster/slower=%d/%d above1.5=%d (%s) geomean_without_4_smallest=%.4f (dropped %s)" % (
        col, s_["n"], s_["geo"], s_["med"], s_["faster"], s_["slower"], len(s_["above"]), ", ".join(s_["above"]), s_["geo_wo4"],
        ", ".join(s_["wins4"])))
    if col == "matched":
        inr = [k for k in kernels if "r" in per[k] and k in PRED and PRED[k][1] <= per[k]["r"] <= PRED[k][2]]
        w("PREDICTION scoring: %d of %d kernels with a ratio inside their predicted range: %s" % (len(inr), s_["n"], ", ".join(inr)))
w("## flags")
for f in flags:
    w(f)
txt = "\n".join(O) + "\n"
if out:
    open(out, "w").write(txt)
print(txt)
