#!/usr/bin/env python3
"""fall_subset_check.py DBG VERDICT_TSV -- auditor helper b1 (T273 B1-4): on my instrumented v2 run (st_dbg, CA_DBG_W)
of a real route, for every (w = ctl, u = up) pair whose FALL leg v2 accepted, is every node of the fall chain also a
node of the RISE chain v2 accepted for the same pair? A waiting chain bounds the fall only if each of its nodes is HIGH
when u falls (it rose in this handshake); v2 checks the truth table, not this. Nodes on the accepted rise chain did rise
(backward induction from w's rise through waiting steps); other nodes rest on A116 premise (d) / protocol facts.
Prints the pairs whose fall chain has such nodes (or whose rise leg fell back), with the row's verdict status/margin."""
import re, sys
from collections import defaultdict
dbg, vt = sys.argv[1], sys.argv[2]
legs = defaultdict(dict)      # (ctl, up) -> {'rise': (fail, [pins]), 'fall': ..., 'close': str}
cur = None
for l in open(dbg):
    m = re.match(r"LEG (rise|fall) up=(\S+) ctl=(\S+) t=(\S+) nodes=\d+ fail=(.*)$", l)
    if m:
        e, up, ctl, t, fail = m.groups()
        cur = []; legs[(ctl, up)][e] = (None if fail == "None" else fail, cur, t)
        continue
    m = re.match(r"CLOSE up=(\S+) rise=(\S+) ack=(\S+) fall=(\S+) close_rel=(\S+) t_close=(\S+)", l)
    if m:
        cur = None
        continue
    m = re.match(r"\s+(\S+)\s+->\s+(\S+)\s+(\S+)\s+(-?\d+)$", l)
    if m and cur is not None:
        if not cur: cur.append(m.group(1))
        cur.append(m.group(2))
rows = {}
for l in open(vt):
    f = l.rstrip("\n").split("\t")
    if len(f) >= 5 and f[1] == "Ix":
        ctl = f[3].split()[-1] + "/O6"
        mm = re.search(r"from (\S+?), close", f[4])
        rows[ctl] = (f[0], f[2], mm.group(1) if mm else "?")
def outs(pins):
    return {p for p in pins if re.search(r"/O[56]?$", p)}
nf = nok = 0
for (ctl, up), d in sorted(legs.items()):
    if "fall" not in d or d["fall"][0] is not None:
        continue
    nf += 1
    fn = outs(d["fall"][1]) - {up, ctl}
    if "rise" in d and d["rise"][0] is None:
        extra = fn - outs(d["rise"][1])
        if not extra:
            nok += 1; continue
        why = "fall-chain nodes not on the accepted rise chain: " + ", ".join(sorted(x.replace("bridge_i.udut.", "") for x in extra))[:400]
    else:
        why = "rise leg fell back (%s); fall chain kept: %s" % ((d.get("rise") or ("no one-edge walk",))[0][:80],
              " ".join(x.replace("bridge_i.udut.", "") for x in sorted(fn))[:300])
    st, mg, bup = rows.get(ctl, ("?", "?", "?"))
    print("w=%s u=%s | row %s %s (binding u %s) | %s" % (ctl.replace("bridge_i.udut.", ""), up.replace("bridge_i.udut.", ""),
          st, mg, "THIS" if bup == up else bup.replace("bridge_i.udut.", ""), why))
print("pairs with an accepted fall leg: %d; fall chain inside the accepted rise chain: %d; flagged: %d" % (nf, nok, nf - nok))
