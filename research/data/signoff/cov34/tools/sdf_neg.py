#!/usr/bin/env python3
"""sdf_neg.py IN.sdf OUT.sdf ROUTED_JSON LINK ADD_PS -- cov34's GLS negative control: a copy of the route's prjxray SDF
(bench_gate.sh's WORK/xray.sdf, which it reuses when present) with ADD_PS added to every delay (min, typ, max, rise and
fall, and the FAST_MAX comment; the line form unchanged) of every INTERCONNECT that ends at a DATA pin of LINK's latch (cells/rtl/bd_latch.v: I0 of a lone LUT6 / of a
pair's O5 half, I3 of a pair's O6 half).  The enable pins are not touched: the data now arrives ADD_PS later against the
same enable.  LINK may be a comma list; an entry cell=<routed cell>:<pin>[+<pin>] names physical input pins of one cell
instead (a race row's condition pin, an acknowledge's feedback pin).  Prints how many lines were changed (0 = an error:
exit 2)."""
import json
import re
import sys

src, dst, rj, link, add = sys.argv[1:6]
add = int(add)
cells = list(json.load(open(rj))["modules"].values())[0]["cells"]
sinks = set()
for spec in link.split(","):
    if spec.startswith("cell="):
        # cell=<routed cell>:<pin>[+<pin>...]: those physical input pins of one cell (a race row's cond pin, an
        # acknowledge's feedback pin)
        k, pins = spec[5:].rsplit(":", 1)
        if k not in cells:
            sys.exit("sdf_neg: no cell %s" % k)
        for p_ in pins.split("+"):
            if p_ not in cells[k]["connections"]:
                sys.exit("sdf_neg: %s has no pin %s" % (k, p_))
            sinks.add("%s/%s" % (k, p_))
link = ",".join(x for x in link.split(",") if not x.startswith("cell=")) or "\x00"
for k, c in cells.items():
    if not k.startswith(link + ".lat.") or c["type"] != "SLICE_LUTX":
        continue
    ports = {c["attributes"].get("X_ORIG_PORT_" + p): p for p in c["connections"]}
    lg = "I3" if (".pair[" in k and k.endswith("$LUT6")) else "I0"
    if lg not in ports:
        sys.exit("sdf_neg: %s has no %s pin" % (k, lg))
    sinks.add("%s/%s" % (k, ports[lg]))
    # the other half of a pair reads the same physical pin: its INTERCONNECT (if listed) must move too
    if ".pair[" in k:
        other = k[:-1] + ("5" if k.endswith("6") else "6")
        sinks.add("%s/%s" % (other, ports[lg]))
if not sinks:
    sys.exit("sdf_neg: no data pin under %s" % sys.argv[4])
RE = re.compile(r"^(\s*\(INTERCONNECT\s+\S+\s+)(\S+)(\s+)\((-?\d+):(-?\d+):(-?\d+)\)\s+\((-?\d+):(-?\d+):(-?\d+)\)(.*)$")
# annot_gate.py's "ic" line form (research/data/speed/gen/annot_gate.py RX_R, flow commit 31767cc1c38)
TRI = r"\((\d+):(\d+):(\d+)\)"
IC_OK = re.compile(r"^        \(INTERCONNECT (\S+) (\S+) %s %s(?:\)?|\) /\* FAST_MAX -?\d+ \*/\)?)$" % (TRI, TRI))
n, hit = 0, set()
with open(dst, "w") as o:
    for l in open(src):
        m = RE.match(l)
        if m and m.group(2).replace("\\", "") in sinks:
            v = [int(m.group(i)) + add for i in range(4, 10)]
            rest = re.sub(r"FAST_MAX (-?\d+)", lambda q: "FAST_MAX %d" % (int(q.group(1)) + add), m.group(10).rstrip("\n"))
            # the line keeps the original's exact form (annot_gate.py / gen.py accept an INTERCONNECT line only as
            # "(INTERCONNECT a b (t) (t)) /* FAST_MAX n */": an extra comment made them drop it, 2026-12-25 03:30)
            l = "%s%s%s(%d:%d:%d) (%d:%d:%d)%s\n" % (m.group(1), m.group(2), m.group(3), *v, rest)
            if not IC_OK.match(l.rstrip("\n")):
                sys.exit("sdf_neg: changed line is not in gen.py's INTERCONNECT form: %s" % l.strip()[:160])
            n += 1
            hit.add(m.group(2).replace("\\", ""))
        o.write(l)
print("sdf_neg: %d INTERCONNECT line(s) +%d ps at %d of %d data pin name(s) of %s" % (n, add, len(hit), len(sinks), sys.argv[4]))
if n == 0:
    sys.exit(2)
