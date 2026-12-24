#!/usr/bin/env python3
"""scan_board.py OUT.tsv OUTCALLS.tsv -- every route directory on origin/claude/board results/ that holds a board.log:
sdf / trimmed fasm from its rebuild.txt (same dir), verdict (judge.txt), per call latmin (BENCHRES, completed != 0)."""
import re, sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from gitcat import Cat, ls_tree
BOARD = "origin/claude/board"
files = ls_tree(BOARD, "results/")
fs = set(files)
dirs = sorted({f[:-len("/board.log")] for f in files if f.endswith("/board.log")})
cat = Cat()
SHIP = {}
for l in (cat.show("origin/claude/research", "research/data/suite/board/v32s234/SHIPPED.tsv") or "").splitlines():
    if l and not l.startswith("#"):
        f = l.split("\t")
        SHIP[f[0]] = dict(source=f[1], nextpnr=f[2], bitcfg=f[3], sdf=f[6], fasm=f[7], spec=f[9])
out = open(sys.argv[1], "w"); oc = open(sys.argv[2], "w")
out.write("dir\titem\tname\tsdf\tfasm\tbit\tverdict\tncalls\tboard_sum_ns\trebuild_line\n")
oc.write("dir\tbatch\top0\top1\tlatmin\tlatmax\tcompleted\tmism_st\tsig\todata\n")
for d in dirs:
    item = d.split("/")[1]
    name = d.split("/")[-1]
    rb = cat.show(BOARD, d + "/rebuild.txt") if d + "/rebuild.txt" in fs else None
    sdf = fasm = bit = "NA"; rbl = "-"
    if rb:
        m = re.search(r"sdf ([0-9a-f]{8}), trimmed fasm ([0-9a-f]{8})(?:, bit ([0-9a-f]{8}))?", rb)
        if m:
            sdf, fasm, bit = m.group(1), m.group(2), m.group(3) or "NA"
            rbl = [l for l in rb.splitlines() if "sdf " in l][-1][:160]
    if rb and sdf == "NA" and "runs the SHIPPED bits" in rb:
        # item 79 style: the farm's shipped bits, BITCFG checked by the desk; the route's sdf / trimmed fasm are the
        # farm rebuild's that made those bits (the item's SHIPPED.tsv, keyed by the route name and checked on BITCFG)
        m2 = re.search(r"runs the SHIPPED bits (\S+) \(BITCFG ([0-9a-f]{8}) checked", rb)
        sh = SHIP.get(name)
        if m2 and sh and sh["bitcfg"].startswith(m2.group(2)):
            sdf, fasm = sh["sdf"], sh["fasm"]; bit = "BITCFG:" + m2.group(2)
            rbl = f"SHIPPED bits {m2.group(1)} BITCFG {m2.group(2)} checked on the desk; sdf / fasm from SHIPPED.tsv ({sh['source']}, nextpnr {sh['nextpnr']})"
        else:
            rbl = "SHIPPED bits, but no SHIPPED.tsv row with that BITCFG: " + (m2.group(0) if m2 else "?")
    j = cat.show(BOARD, d + "/judge.txt") if d + "/judge.txt" in fs else None
    verdict = (j or "NA").strip().split("\n")[0][:60]
    bl = cat.show(BOARD, d + "/board.log") or ""
    n = 0; s = 0
    for ln in bl.splitlines():
        if not ln.startswith("BENCHRES"):
            continue
        g = dict(re.findall(r"(\w+)=(\S+)", ln))
        if "batch" not in g or "latmin" not in g:
            continue
        oc.write("\t".join([d, g["batch"], g.get("op0", "NA"), g.get("op1", "NA"), g["latmin"], g.get("latmax", "NA"),
                            g.get("completed", "NA"), g.get("mism_st", "NA"), g.get("sig", "NA"), g.get("odata", "NA")]) + "\n")
        if g.get("completed", "0") != "0":
            n += 1; s += int(g["latmin"]) * 12
    out.write("\t".join([d, item, name, sdf, fasm, bit, verdict, str(n), str(s), rbl]) + "\n")
print(len(dirs), "dirs")
