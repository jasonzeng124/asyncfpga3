import sys
# shadow_wf.py CORNER_AUDIT_PY: adds the SHADOW walk_floor (temporary, never shipped): the compiled loop (slot 1) and the
# Python loop on every call, compared as ordered item lists; one line per call (same / DIFF / none) in $WSHADOW.wf.PID
p = sys.argv[1]; s = open(p).read()
a = '\n\nif __name__ == "__main__":\n'
assert s.count(a) == 1
s = s.replace(a, '''


_wf_real = walk_floor
_WSH = None


def walk_floor(skew, walked_edges, stops, binc, feed, launch, longest, and_nodes, floor=None, req_only=None,
               _resume=None):
    """SHADOW (local check, never shipped)."""
    global _WSH
    w = skew._WALKC
    fl, ro = floor or {}, req_only or {}
    rc = w.walk(walked_edges, stops, binc, feed, skew._feed_srcs(feed), and_nodes, launch, longest, None,
                {o: (t, None) for o, t in fl.items()} if fl else None, {} if fl else None, _resume,
                skew.K, len(walked_edges) + 1, ro or None, 1) if w else None
    skew._WALKC = None
    try:
        rp = _wf_real(skew, walked_edges, stops, binc, feed, launch, longest, and_nodes, floor, req_only)
    finally:
        skew._WALKC = w
    if rc is None:
        tag = "none"
    else:
        same = ([list(t.items()) for t in rc[0]] == [list(t.items()) for t in rp[0]]
                and [list(t.items()) for t in rc[1]] == [list(t.items()) for t in rp[1]])
        tag = "same" if same else "DIFF"
    if _WSH is None or _WSH[0] != os.getpid():
        _WSH = (os.getpid(), open(os.environ["WSHADOW"] + ".wf.%d" % os.getpid(), "a"))
    _WSH[1].write("%s %d %d %d\\n" % (tag, -1 if _resume is None else len(_resume[0]), 1 if fl else 0, 1 if ro else 0))
    _WSH[1].flush()
    return rp''' + a, 1)
open(p, 'w').write(s)
