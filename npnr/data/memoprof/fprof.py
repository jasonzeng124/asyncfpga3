#!/usr/bin/env python3
"""fprof.py OUTDIR SCRIPT ARGS...: run SCRIPT with a cProfile in the parent and in every forked child (os.fork wrapped;
each child dumps OUTDIR/c<pid>.prof at os._exit), parent's to OUTDIR/parent.prof."""
import os, sys, cProfile, runpy
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
_fork, _exit = os.fork, os._exit
pp = None
def fork():
    pid = _fork()
    if pid == 0:
        if pp is not None:
            pp.disable()
        p = cProfile.Profile()
        def ex(code, p=p):
            p.disable(); p.dump_stats(os.path.join(out, "c%d.prof" % os.getpid())); _exit(code)
        os._exit = ex
        p.enable()
    return pid
os.fork = fork
sys.argv = sys.argv[2:]
pp = cProfile.Profile(); pp.enable()
try:
    runpy.run_path(sys.argv[0], run_name="__main__")
finally:
    pp.disable(); pp.dump_stats(os.path.join(out, "parent.prof"))
