#!/usr/bin/env python3
"""route_cmp.py A_ROUTED_JSON B_ROUTED_JSON [KERNEL_PREFIX] -- the nets whose route differs between two routed JSONs:
ROUTING compared as the set of (wire, pip) elements (nextpnr writes a net's wires in hash order, so a re-laid net can list
the same elements in another order), and as the exact string.  Cells compared by type, bel and connections.  Prints the
changed nets with the elements removed / added; the count under KERNEL_PREFIX (default bridge_i.udut.)."""
import json, sys
def load(p):
    top = json.load(open(p))["modules"]["top"]
    r = {}
    for n, nn in top["netnames"].items():
        s = nn.get("attributes", {}).get("ROUTING", "")
        t = s.split(";")
        r[n] = (s, set((t[i], t[i + 1]) for i in range(0, len(t) - 2, 3)))
    cells = {n: (c["type"], c.get("attributes", {}).get("NEXTPNR_BEL", ""), json.dumps(c.get("connections", {}), sort_keys=True))
             for n, c in top["cells"].items()}
    return r, cells
(ra, ca), (rb, cb) = load(sys.argv[1]), load(sys.argv[2])
kp = sys.argv[3] if len(sys.argv) > 3 else "bridge_i.udut."
ch = [n for n in sorted(set(ra) | set(rb)) if ra.get(n, ("", set()))[1] != rb.get(n, ("", set()))[1]]
strdiff = sum(1 for n in set(ra) & set(rb) if ra[n][0] != rb[n][0])
cdiff = [n for n in sorted(set(ca) | set(cb)) if ca.get(n) != cb.get(n)]
print("nets: %d / %d; routes differing as element sets: %d (%d under %s); as strings: %d; cells differing: %d"
      % (len(ra), len(rb), len(ch), sum(1 for n in ch if n.startswith(kp)), kp, strdiff, len(cdiff)))
for n in ch:
    a, b = ra.get(n, ("", set()))[1], rb.get(n, ("", set()))[1]
    print("  %s: -%d +%d elements" % (n, len(a - b), len(b - a)))
    for w, p in sorted(a - b):
        print("      - %s ; %s" % (w, p))
    for w, p in sorted(b - a):
        print("      + %s ; %s" % (w, p))
for n in cdiff[:10]:
    print("  cell %s differs" % n)
