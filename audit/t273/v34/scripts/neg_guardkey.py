#!/usr/bin/env python3
"""neg_guardkey.py TREE -- a constructed input on which part 3's check() memo (ca_fast.install: T.check = memo_weight(
"check", ..., ck_key)) is NOT the function it memoizes: guard_key keys a guard by its code and its closure's VALUES,
and Python's == / hash make 0 == 0.0 == False and an object key compares by identity.  Two cases, each = two calls on one
Timing with guards that compute different things but share a key: (A) closures over (0, 200) vs (0, 200.0) (the same
lambda text as corner_audit's T.req_guard): unmemoized the margins are int vs float; (B) a closure over a mutable object
whose attribute changes between the calls (the guard reads it): unmemoized the margins differ by 50 ps.
Runs the calls with the memo installed (CA_FAST) and with the original T.check, prints both."""
import os, sys
TR = sys.argv[1]
os.environ["CA_FAST"] = "1"; os.environ.setdefault("PYTHONHASHSEED", "1")
sys.argv = ["x", "/nonexistent.sdf"]
sys.path.insert(0, TR + "/cells/verify"); sys.path.insert(0, TR + "/research/tools")
import tighten as T, skew
orig_check = T.check
import corner_audit as CA
import ca_fast
ca_fast.install(T, skew, CA)
print("memo installed:", T.check is not orig_check, getattr(T.check, "__wrapped__", None) is orig_check)
G = ca_fast.G
e = G(list)
for k, v in {"s/O": [("a/I", 100), ("b/I", 300)], "a/I": [("a/O", 50)], "b/I": [("b/O", 20)]}.items():
    dict.__setitem__(e, k, v)
e._tfp = ca_fast._graph_fp(e)
tm = T.Timing(e, set())
def mk(a_frac, a_min):
    return lambda p, t: max(int(a_frac * t), a_min) + T.SLACK
class Knob:
    pass
def mk_obj(o):
    return lambda p, t: o.g + T.SLACK
def run(chk):
    r = {}
    r["A_int"] = chk(tm, {"s/O"}, ["b/O"], "a/O", mk(0, 200))
    r["A_float"] = chk(tm, {"s/O"}, ["b/O"], "a/O", mk(0, 200.0))
    k = Knob(); k.g = 0; f = mk_obj(k)
    r["B_g0"] = chk(tm, {"s/O"}, ["b/O"], "a/O", f)
    k.g = 50
    r["B_g50"] = chk(tm, {"s/O"}, ["b/O"], "a/O", f)
    return r
plain, memo = run(orig_check), run(T.check)
for k in plain:
    print("%-8s original %-40r memoized %-40r %s" % (k, plain[k], memo[k], "SAME" if repr(plain[k]) == repr(memo[k]) else "DIFFERENT"))
