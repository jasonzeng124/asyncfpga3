#!/usr/bin/env python3
"""fe_pstore_check.py MLIR -- bdc/frontend.sh, after a store-predicated loop (FE_PRED_STORE, bdc/fe_predicate.py):
does bdc take the kernel's store pair as a predicated store on the RAM's two ports?  Runs bdc/emit.py's pstore_rewrite
(the match and its proof that the two ports never touch one word) on the handshake MLIR, in memory; writes nothing.
Exit 0 and one line when every two-store controller it matches is rewritten and at least one is; exit 1 with the
reason otherwise (frontend.sh then makes the kernel again without FE_PRED_STORE: unproven, the pair would stay chained
on one port, which storepred measured +16.9 % slower than the loop it replaced)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import emit  # noqa: E402
from hs import parse  # noqa: E402


def main():
    path = sys.argv[1]
    funcs = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration]
    if len(funcs) != 1:
        print("fe_pstore_check: %s: %d functions" % (path, len(funcs)))
        return 1
    f = funcs[0]
    done = emit.pstore_rewrite(f)
    refused = getattr(f, "_bdc_pstore_refused", [])
    if refused:
        print("fe_pstore_check: %s: not proven: %s" % (f.name, "; ".join(
            "%s / %s (bit 0 %s / %s)" % r for r in refused)))
        return 1
    if not done:
        print("fe_pstore_check: %s: no store pair matched (bdc would chain the two stores on one port)" % f.name)
        return 1
    print("fe_pstore_check: %s: %s predicated on the RAM's two ports, proven on disjoint words" % (
        f.name, ", ".join("%s / %s" % d for d in done)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
