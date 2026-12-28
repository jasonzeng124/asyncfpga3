#!/usr/bin/env python3
"""fcheck.py REPO SDF [SDF...] -- rule F (cells/verify/tighten.py audit_fastfall) on each corner SDF, every row printed:
the line, its links, t_flush (every stage fallen), t_reuse (earliest the input can rise again), and the margin under
(a) the flow rule's guard (corner_audit.py patches tighten.req_guard to max(0.03 t, 50 ps), --a-frac default) and
(b) tighten.py's own stricter guard (max(0.2 t, 200 ps)).  Runs tighten.main() unmodified (its stdout discarded) with
only audit_fastfall wrapped to record its rows, as corner_audit's worker does; imports, never edits, REPO's tighten.py.
The SDF is the rule's corner SDF (RUNS/ca/<route>/rule_<band>/soak.sdf), already scaled to the band."""
import contextlib, io, os, sys
repo, sdfs = sys.argv[1], sys.argv[2:]
sys.path.insert(0, os.path.join(repo, "cells", "verify"))
for sdf in sdfs:
    sys.argv = ["tighten.py", sdf]
    for m in [m for m in sys.modules if m in ("tighten",)]:
        del sys.modules[m]
    import tighten as T
    rows = []
    orig = T.audit_fastfall
    def ff(*a, **k):
        r = orig(*a, **k); rows.extend(r); return r
    T.audit_fastfall = ff
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(buf):
        try: T.main()
        except SystemExit: pass
    print(f"# {sdf}: {len(rows)} fast-fall lines")
    print("line\tlinks\tt_flush\tt_reuse\tguard_rule\tmargin_rule\tguard_tighten\tmargin_tighten")
    for base, n, tf, tr, g, mg in sorted(rows, key=lambda r: (r[5] is None, r[5] if r[5] is not None else 0)):
        if mg is None:
            print(f"{base}\t{n}\tNOT AUDITED: {tf}"); continue
        g1 = max(int(0.03 * tf), 50); g2 = max(int(0.2 * tf), 200)
        print(f"{base}\t{n}\t{tf}\t{tr}\t{g1}\t{tr - tf - g1}\t{g2}\t{tr - tf - g2}")
