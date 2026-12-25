#!/usr/bin/env python3
"""collect_v34.py [--code CODE] [--tasks TASKS] [--requests DIR] [--rerun REQ]... [--routes OUT] [--picks OUT] [--area OUT]
                 [--wave2] RESULTDIR... -- flow v34's refresh, from its farm results to the table's rows
(research/data/v34/README.md sec. 5; read by research/tools/static/mk_kernel_table.sh, kernel_table.py --v34).

RESULTDIR = results/<request> as the farm returns it (TASK/result.txt, TASK/task.txt), in the order the requests were filed.
A task's row of research/data/v34/tasks_v34.txt is its result.txt's row= token, else its task.txt's "(row N)", else the
request file's ROWS (--requests DIR/<request>.sh: ROWS="..." , task i = the i-th) .

ONE row per tasks_v34.txt line (audit T274 C1-11: a route measured twice is replaced only by a stated rule):
  - a later request's task replaces an earlier one's for the same line only when the earlier task left NO result.txt (it ran
    out of time: a resume part), or when the later request is declared a rerun (--rerun REQ, in the order given);
  - any other duplicate (two result.txt for one line, the later not declared) stops here: exit 1, nothing written.
The verdict is re-derived from the result tokens, fail-closed (audit T273 B2-8: never one corner alone):
  CLEAN = status=PASS, clean=CLEAN, so_slow and so_fast CLEAN(...), rj=CLEAN with rj_code = rule_code, verdict_smax and
  verdict_meas PASS with kwin_status ok at both, nextpnr e5015ac1c00ecc25, code_dirty=0 and flow_dirty=0; a result that says
  CLEAN and fails any of these is NOT-CLEAN (why: collect:<what>).  status FLOW-FAILED: clean=FLOW-FAILED (a tool failure:
  rerun it).  No result.txt: WAITING.  A wave-1 line no request has reached yet: WAITING.
THE PICK (dynfair item 6; PROGRAM 4.2): a one-form kernel reports its seeds 1-4; a several-form kernel picks, among its forms
whose SEED-1 route is CLEAN, the one with the smallest kwin_smax_ps, and reports that form's seeds 2-5.  The pick waits for
EVERY form's seed 1 to have a verdict (CLEAN or NOT-CLEAN) under --code: while any is WAITING, FLOW-FAILED or judged under another
rule code (STALE) the kernel's pick is WAITING
(table3 18:55: a pick made while another form's seed 1 is still out can change).  No CLEAN seed-1 form: pick NONE (the kernel
ships nothing; NOT-CLEAN in the table).  Rows of the picked form's seeds 2-5 with no result are WAITING.
--wave2: print the request rows (tasks_v34.txt line numbers) of the picked forms' seeds 2-5 that have no task yet, one kernel
per line ("kernel form rows"), and the kernels whose pick is still WAITING on stderr.
--code CODE: the rule code the table counts (rule_code.sh of the checkout); rows under another code are kept (the table calls
them stale) and counted on stderr.
"""
import argparse
import collections
import os
import re
import sys

NPNR = ("e5015ac1c00ecc25", "2dc4edc13efbf58f", "9bddef0ae9102339", "45dd5ccbebff744a")   # npnr_a21 + size_step.sh (wave 1), npnr m11 + the C++ round (from the m11 switch), npnr m13 (v34.1c), npnr m15 (v34.1d)
ap = argparse.ArgumentParser()
ap.add_argument("dirs", nargs="*")
ap.add_argument("--code", default=None)
ap.add_argument("--tasks", default=None)
ap.add_argument("--requests", default=None)
ap.add_argument("--rerun", action="append", default=[])
ap.add_argument("--routes", default=None)
ap.add_argument("--picks", default=None)
ap.add_argument("--area", default=None)
ap.add_argument("--wave2", action="store_true")
a = ap.parse_args()
here = os.path.dirname(os.path.abspath(__file__))
TASKS = a.tasks or os.path.join(here, "tasks_v34.txt")
REQD = a.requests or os.path.join(here, "..", "..", "cluster", "requests")


def die(msg):
    print("collect_v34.py: " + msg, file=sys.stderr)
    sys.exit(1)


lines = collections.OrderedDict()     # n -> dict(kernel, seed, form, wave, expect)
for l in open(TASKS):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    if len(f) < 6:
        die("%s: bad line %r" % (TASKS, l))
    lines[f[0]] = dict(n=f[0], kernel=f[1], seed=f[2], form=f[3], wave=f[4], expect=f[5])
forms = collections.defaultdict(list)
for n, d in lines.items():
    if d["seed"] == "1" and d["form"] not in forms[d["kernel"]]:
        forms[d["kernel"]].append(d["form"])
kv = lambda s: dict(re.findall(r"(\w+)=(\S+)", s))


def req_rows(q):
    p = os.path.join(REQD, q + ".sh")
    try:
        m = re.search(r'^ROWS="([0-9,]*)"', open(p).read(), re.M)
    except OSError:
        return None
    return m.group(1).split(",") if m and m.group(1) else None


for q in a.rerun:
    if q not in [os.path.basename(os.path.normpath(d)) for d in a.dirs]:
        die("--rerun %s names no RESULTDIR" % q)
got = {}            # n -> row dict (with "has_result")
replaced = []
for d in a.dirs:
    q = os.path.basename(os.path.normpath(d))
    rows = req_rows(q)
    if not os.path.isdir(d):
        die("no RESULTDIR %s" % d)
    for t in sorted((x for x in os.listdir(d) if x.isdigit()), key=int):
        rp, tp = os.path.join(d, t, "result.txt"), os.path.join(d, t, "task.txt")
        res = open(rp).read().strip().splitlines()[-1] if os.path.isfile(rp) and open(rp).read().strip() else None
        tsk = open(tp).read() if os.path.isfile(tp) else ""
        n = None
        if res:
            n = kv(res).get("row")
        if (not n or n == "NA") and tsk:
            m = re.search(r"\(row (\d+)\)", tsk)
            n = m.group(1) if m else None
        if (not n or n == "NA") and rows and int(t) <= len(rows):
            n = rows[int(t) - 1]
        if not n or n not in lines:
            die("%s task %s: no tasks_v34.txt line (row %s)" % (q, t, n))
        new = dict(req=q, task=t, res=res, has_result=res is not None)
        old = got.get(n)
        if old is not None:
            if not old["has_result"] or q in a.rerun:
                if old["has_result"] and old["req"] in a.rerun and q in a.rerun and a.rerun.index(old["req"]) > a.rerun.index(q):
                    continue          # declared reruns apply in the declared order
                replaced.append("%s/%s -> %s/%s (line %s%s)" % (old["req"], old["task"], q, t, n,
                                                                ", declared rerun" if q in a.rerun else ", no result before"))
            else:
                die("line %s (%s s%s %s) has a result in %s task %s and again in %s task %s, and %s is not a declared rerun "
                    "(--rerun %s): refused (audit T274 C1-11)" % (n, lines[n]["kernel"], lines[n]["seed"], lines[n]["form"],
                                                                  old["req"], old["task"], q, t, q, q))
        got[n] = new
if replaced:
    print("collect_v34.py: %d row(s) replaced: %s" % (len(replaced), "; ".join(replaced)), file=sys.stderr)


def verdict(r):
    """clean, why from one result line, fail-closed"""
    k = kv(r)
    st = k.get("status", "NONE")
    if st == "FLOW-FAILED":
        return "FLOW-FAILED", "flow-failed:" + r.split("status=FLOW-FAILED", 1)[-1].strip()[:100].replace("\t", " ")
    why = [] if k.get("clean") == "CLEAN" else [k.get("why", "-")]
    chk = [("status", st == "PASS"), ("clean", k.get("clean") == "CLEAN"),
           ("so_slow", k.get("so_slow", "").startswith("CLEAN(")), ("so_fast", k.get("so_fast", "").startswith("CLEAN(")),
           ("rj", k.get("rj") == "CLEAN"), ("rj_code", k.get("rj_code") == k.get("rule_code") and k.get("rule_code") not in (None, "NA")),
           ("verdict_smax", k.get("verdict_smax", "").startswith("PASS")), ("kwin_smax", k.get("kwin_smax_status") == "ok"),
           ("verdict_meas", k.get("verdict_meas", "").startswith("PASS")), ("kwin_meas", k.get("kwin_meas_status") == "ok"),
           ("nextpnr", k.get("nextpnr") in NPNR), ("code_dirty", k.get("code_dirty") == "0"), ("flow_dirty", k.get("flow_dirty") == "0")]
    bad = [c for c, ok in chk if not ok]
    if not bad:
        return "CLEAN", "-"
    if k.get("clean") == "CLEAN":
        why = ["collect:" + ",".join(bad)]
    return "NOT-CLEAN", ";".join(w for w in why if w and w != "-") or ",".join(bad)


COLS = ["task", "set", "kernel", "seed", "form", "clean", "why", "status", "rj", "kwin_smax_ps", "kwin_smax_status",
        "verdict_smax", "rtz_smax_ps", "kwin_meas_ps", "kwin_meas_status", "verdict_meas", "rtz_meas_ps", "rule_code",
        "code_dirty", "src", "row", "wave", "nextpnr", "sizer", "sdf", "fasm", "classes", "flow_code", "it", "so_slow", "so_fast"]
out = collections.OrderedDict()
for n, L in lines.items():
    g = got.get(n)
    base = dict(task="-", set="f", kernel=L["kernel"], seed=L["seed"], form=L["form"], row=n, wave=L["wave"], src="-")
    if g is None:
        if L["wave"] != "1":
            continue                 # wave 2: only once picked (below)
        base.update(clean="WAITING", why="not run yet", status="WAITING")
    elif not g["has_result"]:
        base.update(task=g["task"], src=g["req"], clean="WAITING", why="no result.txt (running, or out of time: resume part)",
                    status="WAITING")
    else:
        k = kv(g["res"])
        c, w = verdict(g["res"])
        base.update(task=g["task"], src=g["req"], clean=c, why=w)
        for col in COLS:
            if col not in base and col in k:
                base[col] = k[col]
        base.setdefault("status", k.get("status", "NONE"))
    out[n] = base

# the pick
picks = collections.OrderedDict()
for K, fl in forms.items():
    if len(fl) == 1:
        picks[K] = dict(forms=fl[0], seed1="-", pick=fl[0], why="one form: seeds 1-4 reported")
        continue
    st, ok, wait = [], [], []
    for f in fl:
        n = next(x for x, L in lines.items() if L["kernel"] == K and L["form"] == f and L["seed"] == "1")
        r = out.get(n, {})
        c = r.get("clean", "WAITING")
        if a.code and c in ("CLEAN", "NOT-CLEAN") and r.get("rule_code") != a.code:
            c = "STALE"              # judged under another rule code: no verdict for this checkout's pick
        st.append("%s:%s" % (f, c))
        if c == "CLEAN":
            try:
                ok.append((float(r.get("kwin_smax_ps")), f))
            except (TypeError, ValueError):
                wait.append(f)       # cannot happen for a re-derived CLEAN (kwin_smax ok); fail closed
        elif c != "NOT-CLEAN":
            wait.append(f)
    if wait:
        picks[K] = dict(forms=",".join(fl), seed1=",".join(st), pick="WAITING", why="seed 1 not decided on " + ",".join(wait))
    elif not ok:
        picks[K] = dict(forms=",".join(fl), seed1=",".join(st), pick="NONE", why="no CLEAN seed-1 form")
    else:
        f = min(ok)[1]
        picks[K] = dict(forms=",".join(fl), seed1=",".join(st), pick=f,
                        why="fastest CLEAN seed-1 kwin_smax %d ps of %d CLEAN" % (min(ok)[0], len(ok)))
wave2 = collections.OrderedDict()
for K, p in picks.items():
    if "," not in p["forms"] or p["pick"] in ("WAITING", "NONE"):
        continue
    todo = []
    for n, L in lines.items():
        if L["kernel"] == K and L["form"] == p["pick"] and L["wave"] == "2":
            if n not in out:
                out[n] = dict(task="-", set="f", kernel=K, seed=L["seed"], form=L["form"], row=n, wave="2", src="-",
                              clean="WAITING", why="wave 2 (the picked form's seeds 2-5) not run yet", status="WAITING")
            if n not in got:
                todo.append(n)
    if todo:
        wave2[K] = (p["pick"], todo)

if a.code:
    stale = sum(1 for r in out.values() if r.get("rule_code") not in (None, a.code) and r["clean"] in ("CLEAN", "NOT-CLEAN"))
    if stale:
        print("collect_v34.py: %d row(s) under a rule code other than %s (the table calls them stale)" % (stale, a.code), file=sys.stderr)
if a.routes:
    with open(a.routes, "w") as fo:
        fo.write("\t".join(COLS) + "\n")
        for r in out.values():
            fo.write("\t".join(str(r.get(c, "NA")) for c in COLS) + "\n")
if a.picks:
    with open(a.picks, "w") as fo:
        fo.write("kernel\tforms\tseed1\tpick\twhy\n")
        for K, p in picks.items():
            fo.write("%s\t%s\t%s\t%s\t%s\n" % (K, p["forms"], p["seed1"], p["pick"], p["why"]))
if a.area:
    AREA = ("lut", "ff", "carry4", "dsp", "ramb18", "slices", "dline_lut", "k_lut", "k_ff", "k_carry4", "k_dsp", "k_ramb18",
            "k_slices", "k_dline_lut", "unattr")
    with open(a.area, "w") as fo:
        fo.write("\t".join(("req", "task", "route", "status", "set", "kernel", "seed", "form") + AREA) + "\n")
        for n, r in out.items():
            g = got.get(n)
            if not g or not g["has_result"]:
                continue
            ar = kv(g["res"]).get("area", "NA")
            if ar == "NA":
                continue
            d = dict(x.split(":", 1) for x in ar.split(",") if ":" in x)
            fo.write("\t".join([g["req"], g["task"], n, "OK", "f", r["kernel"], r["seed"], r["form"]] + [d.get(c, "NA") for c in AREA]) + "\n")
if a.wave2:
    for K, (f, todo) in wave2.items():
        print("%s\t%s\t%s" % (K, f, ",".join(todo)))
    w = [K for K, p in picks.items() if p["pick"] == "WAITING"]
    if w:
        print("collect_v34.py: pick still WAITING (not in wave 2 yet): " + " ".join(w), file=sys.stderr)
n_by = collections.Counter(r["clean"] for r in out.values())
print("collect_v34.py: %d rows (%s); picks: %s" % (len(out), ", ".join("%s %d" % kv_ for kv_ in sorted(n_by.items())),
      ", ".join("%s %d" % c for c in sorted(collections.Counter(
          "WAITING" if p["pick"] == "WAITING" else ("NONE" if p["pick"] == "NONE" else "made") for p in picks.values()).items()))),
      file=sys.stderr)
