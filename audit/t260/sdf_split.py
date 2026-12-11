#!/usr/bin/env python3
"""sdf_split.py SDF [ROUTED_JSON] -- audit T260: every bd_c2n_split pair (<C>$LUT6 = q, <C>$LUT5 = h) in a route, read
straight from the SDF with this file's own parser (not tighten.parse_sdf).  Per pair:
  d6[p], d5[p]  IOPATH p -> O6 / p -> O5 (max of every number on the line: rise/fall, min:typ:max)
  nh6, nh5      INTERCONNECT O5 -> the O6 half's h pin / the O5 half's own h pin
  in6, in5      every other INTERCONNECT into the two halves, per (src, pin): must be pairwise equal
  lag[p]        d5[p] - d6[p];  fold = nh + max(max_p lag[p], 0)  (what tighten.parse_sdf puts on <C>/O6 -> <C>/pin_h)
  exact(p)      the time from q's switch (caused by data pin p) until h is at the h pin and both halves have read it:
                lag[p] + nh + max(d5[h], d6[h])
  ce_loop       ce_return.py's loop for the hold half: d5[h] + nh (its return starts at O5 and at the twin's O6, both at 0)
Prints one row per pair and a summary: the largest exact(p) - (fold + d6[h]) (tighten's loop as a rule would read it:
arc + IOPATH h -> O6) and exact(p) - ce_loop (ce_return's), over data pins p != h, both > 0 = the reader under-reads.
SDF_FIELD=0/1/2 picks the min / typ / max number of each triple (default 2)."""
import json, re, sys, collections
RX_INST = re.compile(r"\(INSTANCE\s*([^)]*)\)")
RX_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+(.*)\)\s*$")
RX_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+(.*)\)\s*$")
RX_NUM = re.compile(r"-?\d+(?:\.\d+)?")
RX_PAIR = re.compile(r"^(.*\.ctl\.u\.u)\$LUT([56])$")
unesc = lambda s: re.sub(r"\\(.)", r"\1", s.strip())
FIELD = int(__import__("os").environ.get("SDF_FIELD", "2"))   # 0 min (FAST_MIN), 1 typ, 2 max (SLOW_MAX)
def num(s):
    # one (a:b:c) triple per rise / fall: the FIELD-th number of each, the larger of the two
    v = [float(t.split(":")[FIELD]) for t in re.findall(r"\(([^()]*)\)", s) if t.count(":") == 2]
    return max(v) if v else None
def pin(s):
    s = unesc(s); i = s.rfind("/"); return s[:i], s[i+1:]
io = collections.defaultdict(dict); ic = collections.defaultdict(dict)   # ic[(dst_inst,dst_pin)][src] = d
inst = None
for line in open(sys.argv[1]):
    m = RX_INST.search(line)
    if m: inst = unesc(m.group(1)); continue
    m = RX_IO.search(line)
    if m and inst:
        io[inst][(m.group(1), m.group(2))] = num(m.group(3)); continue
    m = RX_IC.search(line)
    if m:
        (si, sp), (di, dp) = pin(m.group(1)), pin(m.group(2))
        ic[(di, dp)][(si, sp)] = num(m.group(3))
pairs = sorted({RX_PAIR.match(i).group(1) for i in io if RX_PAIR.match(i)})
cells = None
if len(sys.argv) > 2:
    cells = list(json.load(open(sys.argv[2]))["modules"].values())[0]["cells"]
rows = []; bad = []
for c in pairs:
    i6, i5 = c + "$LUT6", c + "$LUT5"
    d6 = {a: v for (a, z), v in io[i6].items() if z == "O6"}
    d5 = {a: v for (a, z), v in io[i5].items() if z == "O5"}
    # the h pin: the pin of each half fed by i5/O5
    h6 = [p for (di, p), s in ic.items() if di == i6 and (i5, "O5") in s]
    h5 = [p for (di, p), s in ic.items() if di == i5 and (i5, "O5") in s]
    others = [(di, p) for (di, p), s in ic.items() if (i5, "O5") in s and di not in (i5, i6)]
    if len(h6) != 1 or len(h5) != 1 or h6 != h5 or others:
        bad.append((c, "h pins", h6, h5, others)); continue
    h = h6[0]
    nh6, nh5 = ic[(i6, h)][(i5, "O5")], ic[(i5, h)][(i5, "O5")]
    # every other input arc: same source, same delay, into both halves
    for p in set(d6) | set(d5):
        if p == h: continue
        s6 = ic.get((i6, p), {}); s5 = ic.get((i5, p), {})
        if s6 != s5: bad.append((c, "input arcs differ", p, s6, s5))
    # q must not feed its own site's pins
    q_self = [(di, p) for (di, p), s in ic.items() if (i6, "O6") in s and di in (i5, i6)]
    if q_self: bad.append((c, "q feeds own pin", q_self))
    lag = {p: d5[p] - d6[p] for p in d6 if p in d5}
    data = [p for p in lag if p != h and (ic.get((i6, p)) or {})]
    fold = nh6 + max(max(lag.values()), 0)
    tight_loop = fold + d6[h]
    exact = max(lag[p] + nh6 + max(d5[h], d6[h]) for p in data)
    ce_loop = d5[h] + nh5
    bel6 = bel5 = None
    if cells:
        bel6 = cells.get(i6, {}).get("attributes", {}).get("NEXTPNR_BEL"); bel5 = cells.get(i5, {}).get("attributes", {}).get("NEXTPNR_BEL")
        if not bel6 or not bel5 or bel6.split("/")[0] != bel5.split("/")[0] or bel6.split("/")[1][0] != bel5.split("/")[1][0]:
            bad.append((c, "site", bel6, bel5))
    rows.append((c, h, nh6, nh5, max(lag.values()), lag[h], d6[h], d5[h], fold, tight_loop, exact, ce_loop,
                 exact - tight_loop, exact - ce_loop, bel6, bel5, data))
print("pair\th\tnh6\tnh5\tmaxlag\tlag_h\td6_h\td5_h\tfold_arc\ttighten_loop\texact\tce_loop\texact-tighten\texact-ce\tbel6\tbel5\tdata")
for r in rows: print("\t".join(str(x) for x in r))
print("# pairs %d, structural problems %d" % (len(rows), len(bad)), file=sys.stderr)
for b in bad[:20]: print("# BAD", b, file=sys.stderr)
if rows:
    for k, j in (("exact-tighten", 12), ("exact-ce", 13), ("maxlag", 4), ("lag_h", 5), ("nh6", 2)):
        v = sorted(r[j] for r in rows); print("# %-14s min %7.1f median %7.1f max %7.1f" % (k, v[0], v[len(v)//2], v[-1]), file=sys.stderr)
