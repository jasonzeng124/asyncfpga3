#!/usr/bin/env python3
"""sweep.py SCOPE RUNS NWORKERS -- the local part of dynbuf_all: per (kernel, front) of SCOPE (scope.tsv), mkfreq.py on
the staged front's vectors, front_milp.sh on-merges (must equal the staged front's hw.mlir), then fpga20 and fpl22 at the
CP grid, extended at the low edge until Dynamatic reports the model infeasible and at the high edge while the placement
still changes in kind (cycles over the call set or buffer census by type; not hw md5, which a non-binding period
constraint changes at random among equal-cost placements). Resumable: a job whose line.txt exists is not run again. Finished kernel/front dirs are packed to
RUNS_tar/ (and restored from there on start). Log: RUNS/sweep.log (one line per job)."""
import os, re, subprocess, sys, threading, time, tarfile, heapq

SCOPE, RUNS, NW = sys.argv[1], sys.argv[2], int(sys.argv[3])
R = os.environ["R"]
SH = os.environ["SHARED"]
TAR = os.path.normpath(RUNS) + "_tar"   # finished kernel/fronts packed here
FM = os.path.join(R, "research", "tools", "dynbuf", "front_milp.sh")
MK = os.path.join(R, "research", "tools", "dynbuf", "mkfreq.py")
GRID = ["3", "6", "16", "32", "100", "2", "4", "8", "64", "2.5", "5"]
LOW = ["1.5", "1.25", "1", "0.75", "0.5", "0.25"]
HIGH = ["150", "225", "340", "500", "750", "1000"]
ALGOS = ["fpga20", "fpl22"]
os.makedirs(TAR, exist_ok=True)
os.makedirs(RUNS, exist_ok=True)
lock = threading.Lock()
loglock = threading.Lock()
LOG = open(os.path.join(RUNS, "sweep.log"), "a")
STOP = os.path.join(RUNS, "STOP")


def log(s):
    with loglock:
        LOG.write(time.strftime("%Y-%m-%dT%H:%M:%SZ ", time.gmtime()) + s + "\n")
        LOG.flush()


scope = []
for l in open(SCOPE):
    if l.startswith("#") or not l.strip():
        continue
    kf, k, form, front, fx, mf, env, st = l.rstrip("\n").split("\t")
    scope.append(dict(kf=kf, k=k, form=form, front=front, fx=os.path.join(R, fx), ref=os.path.join(SH, "dyn38", front, k)))
for s in scope:   # restore packed kernel/front dirs
    d = os.path.join(RUNS, s["kf"])
    t = os.path.join(TAR, s["kf"] + ".tar.gz")
    if not os.path.isdir(d) and os.path.exists(t):
        with tarfile.open(t) as tf:
            tf.extractall(RUNS)
        log("restored %s from %s" % (s["kf"], t))


def line(kf, arm):
    p = os.path.join(RUNS, kf, arm, "line.txt")
    return open(p).read().strip() if os.path.exists(p) else None


def status(ln):
    if ln is None:
        return None
    if "| ok |" in ln:
        return "ok"
    if "INFEASIBLE" in ln:
        return "infeasible"
    return "fail"


def hwmd5(ln):
    m = re.search(r"\| hw (\w+)", ln or "")
    return m.group(1) if m else None


def mkind(ln):
    """what the placement does in the model: cycles over the call set and the buffer census (a MILP whose period
    constraint no longer binds returns one of many equal-cost placements: hw md5 changes, this does not)"""
    m = re.search(r"\| buffers (\d+) \[([^]]*)\] \| cycles_sum (\d+)", ln or "")
    return m.groups() if m else None


def armname(a, cp):
    return "om" if a == "on-merges" else "%s_%s" % (a, cp)


# job = (priority tuple, kf index, kind, algo, cp)
heap, queued, running, done_kf = [], set(), set(), set()
cv = threading.Condition(lock)


def push(prio, i, kind, a=None, cp=None):
    key = (i, kind, a or "", cp or "")
    if key in queued:
        return
    queued.add(key)
    heapq.heappush(heap, (prio, i, kind, a or "", cp or ""))


def next_jobs(i):
    """the jobs of scope[i] that can be queued now (called with lock held, after any job of i finishes)."""
    s = scope[i]
    kf = s["kf"]
    fq = os.path.join(RUNS, kf, "freq_vec.csv")
    om = line(kf, "om")
    if om is None:
        push((0, 0), i, "arm", "on-merges", "")
        return
    if not os.path.exists(fq) and not os.path.exists(os.path.join(RUNS, kf, "mkfreq.failed")):
        push((0, 1), i, "mkfreq")
        return
    if status(om) != "ok" or not os.path.exists(fq):
        return   # refused: no MILP on a kernel/front whose on-merges does not reproduce, or without frequencies
    for ai, a in enumerate(ALGOS):
        for gi, cp in enumerate(GRID):
            if line(kf, armname(a, cp)) is None:
                push((1 + ai, gi), i, "arm", a, cp)
        # low edge: from 2 down until infeasible (or anything else not ok)
        prev = "2"
        for cp in LOW:
            st = status(line(kf, armname(a, prev)))
            if st != "ok":
                break
            if line(kf, armname(a, cp)) is None:
                push((0, 5), i, "arm", a, cp)
                break
            prev = cp
        # high edge: from 100 up while the placement changes
        prev, cur = "64", "100"
        for cp in HIGH:
            lp, lc = line(kf, armname(a, prev)), line(kf, armname(a, cur))
            if status(lp) != "ok" or status(lc) != "ok" or mkind(lp) == mkind(lc):
                break
            if line(kf, armname(a, cp)) is None:
                push((0, 6), i, "arm", a, cp)
                break
            prev, cur = cur, cp


def run(i, kind, a, cp):
    s = scope[i]
    kf = s["kf"]
    d = os.path.join(RUNS, kf)
    os.makedirs(d, exist_ok=True)
    t0 = time.time()
    if kind == "mkfreq":
        p = subprocess.run(["python3", MK, s["k"], s["fx"], os.path.join(d, "freq_vec.csv.tmp"), os.path.join(s["ref"], "vec.hex")],
                           capture_output=True, text=True, timeout=7200)
        open(os.path.join(d, "mkfreq.txt"), "w").write(p.stdout + p.stderr)
        if p.returncode == 0:
            os.rename(os.path.join(d, "freq_vec.csv.tmp"), os.path.join(d, "freq_vec.csv"))
        else:
            open(os.path.join(d, "mkfreq.failed"), "w").write(p.stdout + p.stderr)
        log("%s mkfreq rc=%d %.0fs %s" % (kf, p.returncode, time.time() - t0, (p.stdout + p.stderr).strip().splitlines()[-1:]))
        return
    arm = armname(a, cp)
    w = os.path.join(d, arm)
    args = ["bash", FM, s["k"], s["fx"], w, a, cp, os.path.join(d, "freq_vec.csv") if a != "on-merges" else "", s["ref"]]
    try:
        p = subprocess.run(args, capture_output=True, text=True, timeout=4 * 3600)
        out = (p.stdout.strip().splitlines() or ["%s | %s %s | NO OUTPUT rc=%d %s" % (s["k"], a, cp, p.returncode, p.stderr[-200:])])[-1]
    except subprocess.TimeoutExpired:
        out = "%s | %s %s | front_milp TIMEOUT 4h" % (s["k"], a, cp)
    os.makedirs(w, exist_ok=True)
    open(os.path.join(w, "line.txt"), "w").write(out + " | wall_s %.0f\n" % (time.time() - t0))
    log("%s %s %.0fs %s" % (kf, arm, time.time() - t0, out))


def pack(i):
    kf = scope[i]["kf"]
    t = os.path.join(TAR, kf + ".tar.gz")
    with tarfile.open(t + ".tmp", "w:gz", compresslevel=6) as tf:
        tf.add(os.path.join(RUNS, kf), arcname=kf)
    os.rename(t + ".tmp", t)
    log("%s packed -> %s" % (kf, t))


def active():
    try:
        return int(open(os.path.join(RUNS, "NW")).read().strip())
    except Exception:
        return NW


def worker(idx):
    while True:
        if idx >= active():   # RUNS/NW: how many workers may run jobs now (the core budget, changed on the fly)
            with cv:
                if os.path.exists(STOP) or (not heap and not running):
                    return
            time.sleep(10)
            continue
        with cv:
            while not heap and running:
                if os.path.exists(STOP):
                    return
                cv.wait(5)
            if not heap or os.path.exists(STOP):
                cv.notify_all()
                return
            prio, i, kind, a, cp = heapq.heappop(heap)
            running.add((i, kind, a, cp))
        try:
            run(i, kind, a, cp)
        except Exception as e:
            log("%s %s %s %s EXCEPTION %r" % (scope[i]["kf"], kind, a, cp, e))
        topack = False
        with cv:
            running.discard((i, kind, a, cp))
            queued.discard((i, kind, a or "", cp or ""))
            next_jobs(i)
            if not any(j[1] == i for j in heap) and not any(r[0] == i for r in running) and i not in done_kf:
                done_kf.add(i)
                topack = True
            cv.notify_all()
        if topack:   # outside the lock (compression is slow)
            try:
                pack(i)
            except Exception as e:
                log("%s pack EXCEPTION %r" % (scope[i]["kf"], e))


def all_done():
    return len(done_kf) == len(scope)


with cv:
    for i in range(len(scope)):
        next_jobs(i)
        if not any(j[1] == i for j in heap):
            done_kf.add(i)
log("start: %d kernel/fronts, %d queued, %d already complete, %d workers" % (len(scope), len(heap), len(done_kf), NW))
ts = [threading.Thread(target=worker, args=(j,)) for j in range(max(NW, 6))]
for t in ts:
    t.start()
for t in ts:
    t.join()
log("stop: %d of %d kernel/fronts complete" % (len(done_kf), len(scope)))
