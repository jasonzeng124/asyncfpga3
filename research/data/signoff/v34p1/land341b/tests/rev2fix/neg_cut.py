#!/usr/bin/env python3
"""neg_cut.py TREE signoff_size-args... -- P1's cone NEG: TREE's signoff_size.py with tighten.starts_reaching's pin limit
forced from 20000 to $NEG_LIMIT (default 200), set on the tighten module the sizer imports (through install_twin, which
signoff_size calls right after the import and before ca_fast wraps the function).  Some cones are then cut: HEAD's
rule reads the partial start sets silently; P1 gates each cut cone (G S-cut <instance>)."""
import os, sys
tree, lim = sys.argv[1], int(os.environ.get("NEG_LIMIT", "200"))
sys.path.insert(0, tree + "/research/tools")
sys.path.insert(0, tree + "/cells/verify")
sys.argv = [tree + "/research/tools/signoff_size.py"] + sys.argv[2:]
import signoff_audit as SO
o = SO.install_twin
def it(T, *a, **k):
    T.starts_reaching.__defaults__ = (lim,)
    print("neg_cut: tighten.starts_reaching limit forced to %d" % lim, file=sys.stderr)
    r = o(T, *a, **k)
    if not hasattr(it, "hook_e"):          # install_twin sets install_twin.hook_e through its module global (= it)
        it.hook_e = o.hook_e
    return r
SO.install_twin = it
import signoff_size
sys.exit(signoff_size.main())
