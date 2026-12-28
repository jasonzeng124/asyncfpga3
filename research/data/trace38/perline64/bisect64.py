#!/usr/bin/env python3
"""bisect64.py -- fold64 s1's per-line run on UXORI7 (keep/perline64.sh: rung d4, UXORI7 alone at LEN, judged as
edge_task.sh judges a rung).  Up to MAXJ judges at once.
  control: LEN 81 (= d4) at META 0 must PASS with cycles 788, lat_sum 4128, fasm 0adfa88f (the edge task's d4), else
           every judge is stopped and nothing below is reported.
  META 0 search (edge_task.sh's walk): sort the finished META-0 runs by LEN, longest first; HI = the shortest PASS above
           the first FAIL, LO = that first FAIL (0 = none yet).  New lengths split the largest gap between LO, the
           running lengths inside (LO, HI) and HI, at its midpoint, until every gap is 1.  Running META-0 judges BELOW LO
           are stopped (edge_task.sh's batch(): their verdicts cannot move the result).  A run whose run.log already
           shows a wrong batch (odata != the C's, an incomplete batch, runs that disagree, x in sig) counts as LO for
           the search (EARLY) and is left to finish for its verdict line.
  META 1/2: at HI once the gaps are closed (also launched early into idle slots); if either fails, the next PASS above.
  A tool error (a verdict that is neither PASS nor FAIL) stops the search for a look by hand.
No new judge after STOP (2026-12-23T04:30Z).  State in sched.log."""
import os, re, signal, subprocess, sys, time, datetime as dt
WD = os.environ["SHARED"] + "/helpers/perline64"
PL = WD + "/keep/perline64.sh"; LOG = WD + "/perline64.log"; SL = WD + "/sched.log"
EXP = open(WD + "/task/exp.txt").read().split()
MAXJ = int(os.environ.get("MAXJ", "3")); CTRL = 81
STOP = dt.datetime(2026, 12, 23, 4, 30, tzinfo=dt.timezone.utc)
def now(): return dt.datetime.now(dt.timezone.utc)
def slog(s):
    with open(SL, "a") as f: f.write("%s %s\n" % (now().strftime("%FT%TZ"), s))
def results():
    r = {}
    if os.path.exists(LOG):
        for l in open(LOG):
            m = re.search(r" UXORI7=(\d+) META (\d+): (\S+)", l)
            if m:
                L, mt, v = int(m.group(1)), int(m.group(2)), m.group(3)
                k = "PASS" if v == "PASS" else "FAIL" if v == "FAIL" else "STOP" if v == "STOPPED" else "ERR"
                # a judge that ran nothing (no BENCHRES: a build / decode failure) or whose decoded netlist is not
                # EQUIVALENT is a tool error, not a verdict on the line
                if k in ("PASS", "FAIL"):
                    br = "%s/perline/fold64_s1/d4_UXORI7_%d/g_m%d/benchres.txt" % (WD, L, mt)
                    nb = sum(1 for x in open(br) if x.startswith("BENCHRES")) if os.path.exists(br) else 0
                    if nb == 0 or "VERDICT: EQUIVALENT" not in l: k = "ERR"
                # bench_gate.sh's verdict printer crashes (ValueError on int(mism_st, 16)) when a batch's mism_st is x:
                # the run returned x, which edge_task.sh's pass() counts as a failure (its verdict is not PASS); so
                # does this search, when the run's own BENCHRES shows the x (2026-12-22, UXORI7=30 batch 2)
                if k == "ERR" and "ValueError: invalid literal for int() with base 16: 'X'" in l:
                    br = "%s/perline/fold64_s1/d4_UXORI7_%d/g_m%d/benchres.txt" % (WD, L, mt)
                    if os.path.exists(br) and any(x.startswith("BENCHRES") and re.search(r"mism_st=[0-9a-fA-F]*[xXzZ]", x)
                                                  for x in open(br)):
                        k = "FAIL"
                r[(L, mt)] = (k, l.strip())
    return r
def early_bad(L):   # a batch already wrong in a running META-0 judge
    p = "%s/perline/fold64_s1/d4_UXORI7_%d/g_m0/meas/env/run.log" % (WD, L)
    try:
        for l in open(p, errors="replace"):
            if not l.startswith("BENCHRES"): continue
            d = dict(re.findall(r"(\w+)=(\S+)", l)); j = int(d["batch"])
            if (j < len(EXP) and d.get("odata") != EXP[j]) or d.get("completed") != d.get("n") \
               or re.search(r"[xXzZ]", d.get("mism_st", "0") + d.get("sig", "")) or int(d.get("mism_st", "0"), 16) & 5:
                return "batch %d odata=%s exp=%s completed=%s/%s mism_st=%s sig=%s" % (
                    j, d.get("odata"), EXP[j] if j < len(EXP) else "?", d.get("completed"), d.get("n"), d.get("mism_st"), d.get("sig"))
    except OSError: pass
    return None
def descendants(pid):
    out = subprocess.run(["ps", "-eo", "pid=,ppid="], capture_output=True, text=True).stdout.split()
    kids = {}
    for a, b in zip(out[::2], out[1::2]): kids.setdefault(int(b), []).append(int(a))
    res, st = [], [pid]
    while st:
        p = st.pop(); res.append(p); st += kids.get(p, [])
    return res
run = {}   # (L, META) -> Popen
def launch(L, m):
    p = subprocess.Popen([PL, str(L), str(m)], stdin=subprocess.DEVNULL, stdout=open("%s/perline_%d_m%d.out" % (WD, L, m), "w"),
                         stderr=subprocess.STDOUT, start_new_session=True)
    run[(L, m)] = p; slog("launch UXORI7=%d META %d pid %d" % (L, m, p.pid))
def stop(k, why):
    p = run.pop(k)
    if p.poll() is not None: slog("done UXORI7=%d META %d rc %s (before a stop)" % (k[0], k[1], p.returncode)); return
    ps = descendants(p.pid)
    for q in reversed(ps):
        try: os.kill(q, signal.SIGTERM)
        except ProcessLookupError: pass
    try: os.killpg(p.pid, signal.SIGTERM)
    except ProcessLookupError: pass
    time.sleep(2)
    for q in ps:
        try: os.kill(q, signal.SIGKILL)
        except ProcessLookupError: pass
    p.wait()
    with open(LOG, "a") as f:
        f.write("%s fold64 s1 d4 UXORI7=%d META %d: STOPPED (%s)\n" % (now().strftime("%FT%TZ"), k[0], k[1], why))
    slog("stopped UXORI7=%d META %d pid %d (%s)" % (k[0], k[1], p.pid, why))
def stop_all(why):
    for k in list(run): stop(k, why)
last = None
while True:
    for k in list(run):
        if run[k].poll() is not None: slog("done UXORI7=%d META %d rc %s" % (k[0], k[1], run[k].returncode)); run.pop(k)
    R = results()
    c = R.get((CTRL, 0))
    if c:
        ok = c[0] == "PASS" and " cycles 788 " in c[1] and "lat_sum=4128 " in c[1] and c[1].endswith("fasm=0adfa88f")
        if not ok:
            stop_all("control did not reproduce d4"); slog("CONTROL FAILED: %s" % c[1]); sys.exit(1)
    errs = [k for k, v in R.items() if v[0] == "ERR"]
    if errs:
        stop_all("tool error at %s" % errs); slog("TOOL ERROR, search stopped: %s" % [R[k][1] for k in errs]); sys.exit(2)
    # META-0 walk, longest first; a running judge with a wrong batch already counts as a FAIL for the search
    m0 = {L: v[0] for (L, m), v in R.items() if m == 0 and v[0] in ("PASS", "FAIL")}
    if (CTRL, 0) not in R: m0.setdefault(CTRL, "PASS?")   # provisional until the control is in
    eb = {}
    for (L, m) in run:
        if m == 0 and L not in m0:
            b = early_bad(L)
            if b: m0[L] = "FAIL"; eb[L] = b
    hi, lo = None, 0
    for L in sorted(m0, reverse=True):
        if m0[L] == "FAIL": lo = L; break
        hi = L
    for (L, m) in list(run):   # stop judges below the first failure (META 0, and META 1/2 of a HI that is no longer one)
        if L < lo: stop((L, m), "below UXORI7=%d, which %s" % (lo, "failed" if lo not in eb else "has a wrong batch already: " + eb[lo]))
    st = "hi=%s lo=%s running=%s early=%s" % (hi, lo, sorted(run), eb)
    if st != last: slog("state " + st); last = st
    late = now() >= STOP
    if (CTRL, 0) not in R and (CTRL, 0) not in run and not late: launch(CTRL, 0)   # the control first
    # META-0 candidates
    pts = sorted({lo, hi} | {L for (L, m) in run if m == 0 and lo < L < hi})
    while not late and len(run) < MAXJ:
        gaps = [(b - a, a, b) for a, b in zip(pts, pts[1:]) if b - a > 1]
        if not gaps: break
        g, a, b = max(gaps, key=lambda t: (t[0], -t[1]))
        n = (a + b) // 2
        if (n, 0) in R: pts = sorted(set(pts) | {n}); continue
        launch(n, 0); pts = sorted(set(pts) | {n})
    m0_open = any(m == 0 for (L, m) in run) or any(b - a > 1 for a, b in zip(pts, pts[1:]))
    # META 1/2: walk down from HI; the confirmed edge is the shortest META-0 PASS (above LO) passing META 1 and 2
    passes = sorted([L for L in m0 if m0[L] in ("PASS", "PASS?") and L > lo])
    edge = None
    for L in passes:
        r1, r2 = R.get((L, 1), ("",))[0], R.get((L, 2), ("",))[0]
        if r1 == "FAIL" or r2 == "FAIL": continue
        if r1 == "PASS" and r2 == "PASS": edge = L
        else:
            for m in (1, 2):
                if (L, m) not in R and (L, m) not in run and not late and len(run) < MAXJ and (L, 0) in R:
                    launch(L, m)
        break
    if edge is not None and not m0_open and not run:
        slog("DONE: lowest UXORI7 passing META 0, 1, 2 = %d; first fail below = %s" % (edge, lo or "none (floor)")); break
    if not run and (late or not m0_open):
        slog("END: no judge running, %s; edge %s" % ("past STOP" if late else "nothing to launch", edge)); break
    time.sleep(20)
