"""shadow_acc.py TREE: instrument TREE's ca_fast.py (a throwaway worktree, never committed) so that the old read-set
accumulators (every note to every composite on the stack, each touch noting levels 0..k afresh) run beside rule4's,
and every composite's read set is compared when it ends.  A difference raises (a fork's failure stops the run).
Counts go to $CA_SHADOW_LOG: "pid gen compared"."""
import sys
p = sys.argv[1] + "/research/tools/ca_fast.py"
s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, a
    s = s.replace(a, b)
rep("        self.nacc = 0\n", "        self.nacc = 0\n        self.acco = []\n        self.shn = 0\n")
rep('''    if rs and M.acc:
        M.acc[-1].update(rs)
''', '''    if rs and M.acc:
        M.acc[-1].update(rs)
    if rs:
        for _a in M.acco:
            _a.update(rs)
''')
rep('''    M.accn.append(M.nacc)
    return acc
''', '''    M.accn.append(M.nacc)
    M.acco.append(set())
    return acc
''')
rep('''    M.acc.pop()
    M.accn.pop()
''', '''    M.acc.pop()
    M.accn.pop()
    _o = M.acco.pop()
    if ok:
        if set(acc) != _o:
            raise AssertionError("shadow_acc: read sets differ: %d new vs %d old, %d only new, %d only old"
                                 % (len(acc), len(_o), len(set(acc) - _o), len(_o - set(acc))))
        M.shn += 1
''')
rep('''        if M.acc:
            # Levels 0..k''', '''        if M.acco:
            _rs = set()
            for _t in self.out[:k + 1]:
                _rs.update(_t)
            for _a in M.acco:
                _a.update(_rs)
        if M.acc:
            # Levels 0..k''')
rep('''                    finally:
                        os._exit(code)''', '''                    finally:
                        _shdump()
                        os._exit(code)''')
s += '''

def _shdump():
    with open(os.environ["CA_SHADOW_LOG"], "a") as f:
        f.write("%d %d %d\\n" % (os.getpid(), M.gen, M.shn))


import atexit as _ae
_ae.register(_shdump)
'''
open(p, "w").write(s)
print("instrumented", p)
