"""chkhooks.py TREE -- self-check hooks for a tree carrying rulefast8 (TWALK_CHECK=FILE at run time): every call of the
new code is compared with the code it replaces, in the base run and in every fork; a difference writes FILE.MISMATCH
and raises.  FILE gets per-process counts (parent at exit; forks per call for median_hop / lap_cut)."""
import sys
t = sys.argv[1]
p = t + '/cells/verify/tighten.py'
s = open(p).read()
old = '''    if _WALKC is not None:
        r = _WALKC.twalk(edges, start, stops, longest, confine)
        if r is not None:
            return r'''
new = '''    global _WALKC
    if _WALKC is not None:
        r = _WALKC.twalk(edges, start, stops, longest, confine)
        if r is not None:
            if __import__("os").environ.get("TWALK_CHECK"):
                m, _WALKC = _WALKC, None
                try:
                    py = _walk_orig(edges, start, stops, longest, confine)
                finally:
                    _WALKC = m
                _CHK[0] += 1
                if list(py.items()) != list(r.items()) or type(py) is not type(r):
                    open(__import__("os").environ["TWALK_CHECK"] + ".MISMATCH", "a").write("twalk %r %r %r\\n" % (start, longest, confine))
                    raise AssertionError("twalk mismatch")
            return r'''
assert old in s; s = s.replace(old, new, 1)
old = '''def shortest_to(edges, start, target, limit=200000):'''
new = '''_walk_orig = walk
_CHK = [0]
if __import__("os").environ.get("TWALK_CHECK"):
    import atexit
    _PID = __import__("os").getpid()
    atexit.register(lambda: __import__("os").getpid() == _PID and open(__import__("os").environ["TWALK_CHECK"], "a").write("parent twalk checks %d\\n" % _CHK[0]))


def shortest_to(edges, start, target, limit=200000):'''
assert old in s; s = s.replace(old, new, 1)
open(p, 'w').write(s)
p = t + '/research/tools/ca_fast.py'
s = open(p).read()
old = '''    skew.path_to = fine_path_to(skew.path_to)
'''
new = '''    _fp = fine_path_to(skew.path_to)
    _po = skew.path_to

    def _pchk(pred_out, level, node):
        a = _fp(pred_out, level, node)
        b = _po(pred_out, level, node)
        _PCHK[M.gen] += 1
        if a != b:
            open(os.environ["TWALK_CHECK"] + ".MISMATCH", "a").write("path_to %r %r\\n" % (level, node))
            raise AssertionError("path_to mismatch")
        if M.gen and _PCHK[1] % 200 == 1:
            open(os.environ["TWALK_CHECK"], "a").write("fork %d path_to checks %d\\n" % (os.getpid(), _PCHK[1]))
        return a
    skew.path_to = _pchk if os.environ.get("TWALK_CHECK") else _fp
    if os.environ.get("TWALK_CHECK"):
        import atexit
        _pid = os.getpid()
        atexit.register(lambda: os.getpid() == _pid and open(os.environ["TWALK_CHECK"], "a").write("parent path_to checks %d\\n" % _PCHK[0]))
'''
assert old in s; s = s.replace(old, new, 1)
s = s.replace('''_ORIG_LEVEL = []
''', '''_ORIG_LEVEL = []
_PCHK = [0, 0]
''', 1)
old = '''    median_hop.__wrapped__ = orig
    return median_hop
'''
new = '''    median_hop.__wrapped__ = orig

    def mh_chk(edges):
        a, b = median_hop(edges), orig(edges)
        open(os.environ["TWALK_CHECK"], "a").write("median_hop gen %d %r %r\\n" % (M.gen, a, b))
        if a != b or type(a) is not type(b):
            open(os.environ["TWALK_CHECK"] + ".MISMATCH", "a").write("median_hop %r %r\\n" % (a, b))
            raise AssertionError("median_hop mismatch")
        return a
    return mh_chk if os.environ.get("TWALK_CHECK") else median_hop
'''
assert old in s; s = s.replace(old, new, 1)
old = '''        elif d is not None:
            _IDFP[id(r)] = (r, len(r), "g", d)
        return r, sel'''
new = '''        elif d is not None:
            _IDFP[id(r)] = (r, len(r), "g", d)
            if os.environ.get("TWALK_CHECK"):
                ok = _graph_fp(r) == d
                open(os.environ["TWALK_CHECK"], "a").write("lap_cut fp gen %d %s\\n" % (M.gen, ok))
                if not ok:
                    open(os.environ["TWALK_CHECK"] + ".MISMATCH", "a").write("lap_cut fp\\n")
                    raise AssertionError("lap_cut fp mismatch")
        return r, sel'''
assert old in s; s = s.replace(old, new, 1)
open(p, 'w').write(s)
print("hooks in", t)
