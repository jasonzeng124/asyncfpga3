import sys
# shadow.py SKEW_PY: adds the SHADOW walk (temporary, never shipped): the compiled loop and the Python loop on every call, compared as
# ordered item lists (tables, predecessors, fhit); one line per call (same / DIFF / none) in $WSHADOW.PID
p = sys.argv[1]; s = open(p).read()
a = '''

if __name__ == "__main__":
    sys.exit(main())'''
assert a in s
s = s.replace(a, '''


_walk_real = walk
_SH = None


def walk(walked_edges, stops, binc, feed, launch, longest, term=None, floor=None, fhit=None, _resume=None):
    """SHADOW (local check, never shipped): the compiled walk and the Python loop on every call, compared in order."""
    global _WALKC, _SH
    fh = dict(fhit) if fhit is not None else None
    w = _WALKC
    rc = w.walk(walked_edges, stops, binc, feed, _feed_srcs(feed), AND_NODES, launch, longest, term, floor, fh,
                _resume, K, len(walked_edges) + 1) if w else None
    _WALKC = None
    try:
        rp = _walk_real(walked_edges, stops, binc, feed, launch, longest, term, floor, fhit, _resume)
    finally:
        _WALKC = w
    if rc is None:
        tag = "none"
    else:
        same = ([list(t.items()) for t in rc[0]] == [list(t.items()) for t in rp[0]]
                and [list(t.items()) for t in rc[1]] == [list(t.items()) for t in rp[1]]
                and (fhit is None or list(fh.items()) == list(fhit.items())))
        tag = "same" if same else "DIFF"
    if _SH is None or _SH[0] != os.getpid():
        _SH = (os.getpid(), open(os.environ["WSHADOW"] + ".%d" % os.getpid(), "a"))
    _SH[1].write("%s %d %d\\n" % (tag, -1 if _resume is None else len(_resume[0]), 0 if floor is None else 1))
    _SH[1].flush()
    return rp''' + a)
open(p, 'w').write(s)
