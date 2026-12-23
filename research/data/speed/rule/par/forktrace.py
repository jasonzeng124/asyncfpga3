"""forktrace.py LOG SCRIPT ARGS... -- run SCRIPT (corner_audit.py) with os.fork / os.wait3 wrapped: for each fork its
kind (the rule's caller: 'verify' if a frame named verify is on the stack, else 'sens'), the parent's wall and CPU at
the fork, and at reaping the child's user / sys / minflt and wall. Also the parent's CPU at exit. Writes JSON lines to
LOG. Profiling only: the rule's outputs are unchanged (nothing it computes is touched)."""
import json, os, resource, runpy, sys, time
log = open(sys.argv[1], "w"); script = sys.argv[2]; sys.argv = sys.argv[2:]
sys.path.insert(0, os.path.dirname(os.path.abspath(script)))
_fork, _wait3 = os.fork, os.wait3
T0 = time.time(); live = {}
def pcpu():
    r = resource.getrusage(resource.RUSAGE_SELF); return r.ru_utime + r.ru_stime
def fork():
    f = sys._getframe(1); kind = "sens"
    while f is not None:
        if f.f_code.co_name == "verify":
            kind = "verify"; break
        f = f.f_back
    t = time.time() - T0; c = pcpu()
    pid = _fork()
    if pid:
        live[pid] = (kind, t, c)
    return pid
def wait3(opt):
    pid, st, ru = _wait3(opt)
    if pid in live:
        kind, t, c = live.pop(pid)
        log.write(json.dumps({"k": kind, "t0": round(t, 3), "t1": round(time.time() - T0, 3), "pc": round(c, 3),
                              "u": ru.ru_utime, "s": ru.ru_stime, "mf": ru.ru_minflt}) + "\n")
    return pid, st, ru
os.fork, os.wait3 = fork, wait3
rc = 0
try:
    runpy.run_path(script, run_name="__main__")
except SystemExit as e:
    rc = e.code
finally:
    rs, rc_ = resource.getrusage(resource.RUSAGE_SELF), resource.getrusage(resource.RUSAGE_CHILDREN)
    log.write(json.dumps({"k": "end", "t1": round(time.time() - T0, 3), "pu": rs.ru_utime, "ps": rs.ru_stime,
                          "cu": rc_.ru_utime, "cs": rc_.ru_stime, "load": os.getloadavg()[0]}) + "\n")
    log.close()
sys.exit(rc)
