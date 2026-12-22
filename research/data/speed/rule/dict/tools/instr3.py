# instr3.py TREE: (profiling only, on top of instr2.py) for every walk a forked run makes again (memo_levels: a redo
# from level fs - 1, or a full walk of a stale key), how many of its levels equal the base run's walk's level, item
# for item in order (arrivals and predecessors).  Lines "R name kind fs nlev ncmp nident pins_ident pins_rebuilt" go
# to $RD_STATS.<pid>.r.
import sys
T = sys.argv[1]
p = T + "/research/tools/ca_fast.py"; s = open(p).read()
def rep(a, b, n=1):
    global s
    c = s.count(a)
    assert c == n, (a[:80], c)
    s = s.replace(a, b)
rep('''def _fork_walk(key, e, fs, name, fn, a, k):''', '''def _rd_cmp(name, kind, fs, base, r):
    if not os.environ.get("RD_STATS"):
        return r
    out, pred = r
    nl = len(out); ncmp = nid = pid_ = pall = 0
    for lv in range(fs, nl):
        n = len(out[lv]); pall += n
        if lv < len(base.out):
            ncmp += 1
            if (len(base.out[lv]) == n and list(out[lv].items()) == list(base.out[lv].items())
                    and list(pred[lv].items()) == list(base.pred[lv].items())):
                nid += 1; pid_ += n
    with open(os.environ["RD_STATS"] + ".%d.r" % os.getpid(), "a") as f:
        f.write("R %s %s %d %d %d %d %d %d %d\\n" % (name, kind, fs, nl, ncmp, nid, pid_, pall, len(base.out)))
    return r


def _fork_walk(key, e, fs, name, fn, a, k):''')
rep('''            W2 = _Walk((W.out, W.pred), fs - 1, lambda: fn(*a, **k, _resume=pre))''',
    '''            W2 = _Walk((W.out, W.pred), fs - 1, lambda: _rd_cmp(name, "resume", fs, W, fn(*a, **k, _resume=pre)))''')
rep('''        W = _Walk(fn(*a, **k))
        W.key = key
        if M.gen and e is not None:''', '''        W = _Walk(fn(*a, **k) if not (M.gen and e is not None) else _rd_cmp(name, "stale", 0, e[2], fn(*a, **k)))
        W.key = key
        if M.gen and e is not None:''')
open(p, "w").write(s)
print("ok")
