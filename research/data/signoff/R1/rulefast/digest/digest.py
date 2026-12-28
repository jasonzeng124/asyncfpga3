# digest.py TREE -- diagnosis-only instrumentation for the R1 pass (both arms get the same): in install_ackcut's two
# wrappers, when a cut graph is walked, an md5 of the walk's whole result (every level's arrival table and predecessor map,
# read through the list's own iteration, as the consumers' at() reads it) is appended to CA_DEBUG_FOREIGN
import sys
p = sys.argv[1] + "/research/tools/corner_audit.py"
s = open(p).read()
a = """    def walk(we, stops, binc, feed, launch, longest, *a, **k):
        ecut = cut_graph(we, stops, launch, longest, "walk")
        if ecut is not None:
            return raw(ecut, stops, binc, feed, launch, longest, *a, **k)
"""
b = """    def wf(sk, we, stops, binc, feed, launch, longest, *a, **k):
        ecut = cut_graph(we, stops, launch, longest, "walk_floor")
        if ecut is not None:
            k.pop("_resume", None)
            return wf_inner(sk, ecut, stops, binc, feed, launch, longest, *a, **k)
"""
assert s.count(a) == 1 and s.count(b) == 1
dg = """    def _dg(who, launch, r):                     # R1-pass DIGEST (diagnosis only)
        if os.environ.get("CA_DEBUG_FOREIGN"):
            import hashlib
            lv, pr = r[0], r[1]
            h = hashlib.md5(repr(([sorted(t.items()) for t in lv], [sorted(t.items()) for t in pr])).encode()).hexdigest()
            with open(os.environ["CA_DEBUG_FOREIGN"], "a") as dbg:
                print("ACKCUT-DIGEST-%s at %s: %s levels %d" % (who, launch, h[:16], len(lv)), file=dbg)
        return r

"""
s = s.replace(a, dg + a.replace("            return raw(ecut, stops, binc, feed, launch, longest, *a, **k)\n",
                                "            return _dg(\"walk\", launch, raw(ecut, stops, binc, feed, launch, longest, *a, **k))\n"))
s = s.replace(b, b.replace("            return wf_inner(sk, ecut, stops, binc, feed, launch, longest, *a, **k)\n",
                           "            return _dg(\"walk_floor\", launch, wf_inner(sk, ecut, stops, binc, feed, launch, longest, *a, **k))\n"))
open(p, "w").write(s)
