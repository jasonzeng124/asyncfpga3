"""poison8.py TREE: as poison5.py, for rule5's tree (stores go through _put): a forked run's entries get a read set
that raises on any read instead of None; a run that completes shows nothing read one."""
import sys
p = sys.argv[1] + "/research/tools/ca_fast.py"
s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a, s.count(a))
    s = s.replace(a, b)
rep("            _put(key, (M.gen, None, r, txt or None))\n            return r\n",
    "            _put(key, (M.gen, _POISON, r, txt or None))\n            return r\n")
rep("        _put(key, (M.gen, None, r, None))\n        return r\n    acc = _push()\n",
    "        _put(key, (M.gen, _POISON, r, None))\n        return r\n    acc = _push()\n")
rep("class Memo:", '''class _Poison:
    def _no(self, *a, **k):
        raise AssertionError("poison8: a forked run's read set was read")
    def __bool__(self):
        return True
    def __getattr__(self, n):
        raise AssertionError("poison8: a forked run's read set was read (.%s)" % n)
    __iter__ = __contains__ = __len__ = __eq__ = __ne__ = __hash__ = __or__ = __and__ = __sub__ = __ror__ = \\
        __rand__ = __rsub__ = __lt__ = __le__ = __gt__ = __ge__ = _no


_POISON = _Poison()


class Memo:''')
open(p, "w").write(s)
print("poisoned", p)
