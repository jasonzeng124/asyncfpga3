#!/usr/bin/env python3
"""force_cut.py CORNER_AUDIT_PY -- scratch edit (helper ackscan; NOT research's code, never committed): add
CA_ACKCUT_FORCE=1 to a corner_audit.py that already carries divack.patch + formal's aj_cut.diff.  With it, ack_cut()
cuts EVERY (M)-site arc it finds at link L (L's own pin -> a pin outside L in the storage-free cone of L's latch D
pins), whatever the entered cell (the shipped routes' uhold is today's LUT2, which divack's rule refuses) and without
the rule-H / one-site conditions.  An ESTIMATE of what the walks give once the path is cut (as formal's ackpath_route
'uack cut' column), not a safe rule."""
import sys
p = sys.argv[1]
s = open(p).read()
old = '''    if not entries:
        return None, "no ack site (through storage only)"
'''
new = '''    if not entries:
        return None, "no ack site (through storage only)"
    if os.environ.get("CA_ACKCUT_FORCE") == "1":          # helper ackscan scratch: estimate only
        return frozenset(entries), "FORCED cut %d arc(s) into %s" % (len(entries), sorted({T.pin_split(d)[0] for _, d in entries}))
'''
assert s.count(old) == 1, "anchor not found"
s = s.replace(old, new)
open(p, "w").write(s)
print("patched", p)
