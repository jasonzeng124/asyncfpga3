"""shadow7.py TREE: instrument TREE (a throwaway worktree, never committed) so that rule5's two rewritten expressions
run beside the old ones on every call and raise on any difference: skew's launch candidates (the old
sorted(... set(br) & set(bs) ...) list against the new, as lists) and _ed incremental's changed list (as sets: its
order reaches no result).  Counts go to $CA_SHADOW_LOG: "pid gen skew_compares ed_compares"."""
import sys
def edit(p, pairs):
    s = open(p).read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, a, s.count(a))
        s = s.replace(a, b)
    open(p, "w").write(s)
t = sys.argv[1]
edit(t + "/cells/verify/skew.py", [(
"""                      if q in big and q in stops and not T.is_const(q))
""", """                      if q in big and q in stops and not T.is_const(q))
        _old = sorted((bs[q], br[q], q) for q in set(br) & set(bs) if q in stops and not T.is_const(q))
        if _old != cand:
            raise AssertionError("shadow7: skew launch candidates differ at %s" % rp)
        import builtins as _b
        _b._SH7[0] += 1
""")])
edit(t + "/research/tools/ca_fast.py", [(
"""        else:
            changed = [s for s in best0 if s in (ss if s == start else sf)]
""", """        else:
            changed = [s for s in best0 if s in (ss if s == start else sf)]
        _old = [s for s in best0 if s in (ss if s == start else sf)] if (sf or ss) else []
        if set(_old) != set(changed) or len(_old) != len(changed):
            raise AssertionError("shadow7: _ed changed differs at %s" % start)
        _bb._SH7[1] += 1
"""), ("""class Memo:""", """import builtins as _bb
_bb._SH7 = [0, 0]


def _sh7dump():
    with open(os.environ["CA_SHADOW_LOG"], "a") as f:
        f.write("%d %d %d %d\\n" % (os.getpid(), M.gen, _bb._SH7[0], _bb._SH7[1]))


import atexit as _ae
_ae.register(_sh7dump)


class Memo:"""), ("""                        M.gen = 1
""", """                        M.gen = 1
                        _bb._SH7[:] = [0, 0]
"""), ("""                    finally:
                        os._exit(code)""", """                    finally:
                        _sh7dump()
                        os._exit(code)""")])
print("instrumented", t)
