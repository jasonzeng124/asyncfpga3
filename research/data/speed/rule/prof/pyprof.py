"""pyprof.py OUTDIR SCRIPT ARGS... -- run SCRIPT under cProfile, and every os.fork() child under its own cProfile
(dumped at os._exit). Writes OUTDIR/parent.prof, OUTDIR/child_<pid>.prof, OUTDIR/times.txt (wall, parent CPU,
reaped-children CPU)."""
import cProfile, os, resource, runpy, sys, time
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
script = sys.argv[2]; sys.argv = sys.argv[2:]
sys.path.insert(0, os.path.dirname(os.path.abspath(script)))
P = cProfile.Profile()
_fork, _exit = os.fork, os._exit
state = {"child": False, "n": 0}
EVERY = int(os.environ.get("PYPROF_EVERY", "1"))   # profile every EVERY-th fork only (the rest run unprofiled)

def fork():
    state["n"] += 1
    pid = _fork()
    if pid == 0:
        P.disable()
        state["child"] = (state["n"] - 1) % EVERY == 0
        if state["child"]:
            state["prof"] = cProfile.Profile()
            state["prof"].enable()
    return pid

def exit_(code):
    if state.get("child"):
        state["prof"].disable()
        state["prof"].dump_stats(os.path.join(out, "child_%d.prof" % os.getpid()))
    _exit(code)

os.fork, os._exit = fork, exit_
t0 = time.time()
P.enable()
rc = 0
try:
    runpy.run_path(script, run_name="__main__")
except SystemExit as e:
    rc = e.code
finally:
    P.disable()
    P.dump_stats(os.path.join(out, "parent.prof"))
    ru, rc_ = resource.getrusage(resource.RUSAGE_SELF), resource.getrusage(resource.RUSAGE_CHILDREN)
    with open(os.path.join(out, "times.txt"), "w") as f:
        f.write("wall %.2f parent_cpu %.2f children_cpu %.2f\n" % (time.time() - t0, ru.ru_utime + ru.ru_stime,
                                                                 rc_.ru_utime + rc_.ru_stime))
sys.exit(rc)
