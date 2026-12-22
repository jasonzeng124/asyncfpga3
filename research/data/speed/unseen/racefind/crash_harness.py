"""harness.py TOOLS K ARGS...: race_find.py (from TOOLS) with an injected error at its K-th spec name (re.sub with
race_find's name pattern), to compare the error path's output old vs new"""
import re, runpy, sys
tools, k = sys.argv[1], int(sys.argv[2])
sys.argv = [tools + "/race_find.py"] + sys.argv[3:]
sys.path.insert(0, tools)
_sub, cnt = re.sub, [0]
def sub(p, *a, **kw):
    if p == r"[^\w]+":
        cnt[0] += 1
        if cnt[0] == k:
            raise ValueError("injected at spec name %d" % k)
    return _sub(p, *a, **kw)
re.sub = sub
runpy.run_path(sys.argv[0], run_name="__main__")
