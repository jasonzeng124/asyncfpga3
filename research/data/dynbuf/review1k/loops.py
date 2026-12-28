#!/usr/bin/env python3
"""loops.py TABLE_ALL COLS_P2 COLS_P2_PB RESULTS [COLS_P1] -- weekly review 2026-12-24 1k (ii): on the 4.2 picks' held-out routes
(table_all.tsv row=pick, status OK; seeds 2-5 of the pick's placement in cols_p2.tsv, or cols_p2_pb.tsv for a "+portb"
pick, or COLS_P1 (cols_p1.tsv, optional 5th argument) for an on-merges pick), how many pins dyn_sta.py leaves out of the timing graph as combinational loops ("unsorted pins": on a loop or
downstream of one, nextpnr's --ignore-loops rule) and how many capture pins it analyses, read from the route's own
sta_so_crpr.txt / sta_so_slow.txt (RESULTS/<request>/<task>/, matched to the cols row by fasm_md5). Prints one row per
route and a summary; exit 1 if a held-out route's sta file is missing."""
import collections
import glob
import os
import re
import sys

TAB, P2, PB, RES = sys.argv[1:5]
P1 = sys.argv[5] if len(sys.argv) > 5 else None   # cols_p1.tsv: an on-merges pick's held-out seeds live there


def rows(f):
    H = None
    for l in open(f):
        r = l.rstrip("\n").split("\t")
        if H is None:
            H = r
            continue
        yield dict(zip(H, r))


bymd5 = {}
for rf in glob.glob(os.path.join(RES, "*", "*", "result.txt")):
    t = open(rf).read()
    m = re.search(r"\bfasm_md5=(\S+)", t)
    if m:
        bymd5.setdefault(m.group(1), []).append(os.path.dirname(rf))
RE = re.compile(r"capture analysed (\d+) of (\d+)\s+unsorted pins (\d+)")


def sta(d, name):
    f = os.path.join(d, name)
    if not os.path.exists(f):
        return None
    m = RE.search(open(f).readline())
    return tuple(int(x) for x in m.groups()) if m else None


cols = {"p2": list(rows(P2)), "pb": list(rows(PB)), "p1": list(rows(P1)) if P1 else []}
out = []
miss = 0
print("kernel\tpick\tseed\tfasm_md5\tresult_dir\tcapture_analysed\tcapture_all\tunsorted_pins(crpr)\tunsorted_pins(slow)")
for t in rows(TAB):
    if t["row"] != "pick" or t["status"] != "OK":
        continue
    k, pk = t["kernel"], t["pick"]
    src = cols["pb" if pk.endswith("+portb") else ("p2" if pk.startswith("front_milp/") else "p1")]
    fr = pk.split("+", 1)[0]
    hs = [c for c in src if c["kernel"] == k and c["front"] == fr and c["seed"] in ("2", "3", "4", "5")]
    for c in sorted(hs, key=lambda c: c["seed"]):
        ds = bymd5.get(c["fasm_md5"], [])
        s1 = s2 = None
        for d in ds:
            s1 = s1 or sta(d, "sta_so_crpr.txt")
            s2 = s2 or sta(d, "sta_so_slow.txt")
        if s1 is None:
            miss += 1
        out.append((k, pk, c["seed"], s1, s2))
        print("\t".join(map(str, (k, pk, c["seed"], c["fasm_md5"], ",".join(os.path.relpath(d, RES) for d in ds) or "-",
                                   s1[0] if s1 else "-", s1[1] if s1 else "-", s1[2] if s1 else "-", s2[2] if s2 else "-"))))
got = [o for o in out if o[3]]
nz = [o for o in got if o[3][2] > 0]
kz = sorted({o[0] for o in nz})
print("# %d held-out routes of %d picks; sta file found for %d (missing %d); unsorted pins > 0 on %d routes of %d kernels%s"
      % (len(out), len({o[0] for o in out}), len(got), miss, len(nz), len(kz), (": " + ", ".join(kz)) if kz else ""))
if got:
    fr = [1 - o[3][0] / o[3][1] for o in got if o[3][1]]
    print("# capture pins not analysed (no launch reaches them or left out): median %.3f, max %.3f of all capture pins"
          % (sorted(fr)[len(fr) // 2], max(fr)))
sys.exit(1 if miss else 0)
