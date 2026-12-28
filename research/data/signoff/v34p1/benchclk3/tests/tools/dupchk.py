import sys, os, re
sys.path.insert(0, "/tmp/bot/tmp/wt_bc3/cells/gls/ps")
from gsplit_lib import parse_netlist
env, cell = sys.argv[1], sys.argv[2:]
_, _, insts, _ = parse_netlist(os.path.join(env, "netlist_baked.v"))
netname = {}
for ln in open(os.path.join(env, "nets.map")):
    if not ln.startswith("#"):
        a, _, b = ln.strip().partition(" "); netname[a] = b
drv = {}
for i in insts:
    for p, n in i.outs().items(): drv[n] = (i, p)
def src(n):
    while n in drv and drv[n][0].typ == "ICBUF": n = drv[n][0].ports["I"]
    return n
MC2 = re.compile(r"(^|\.)(axi_araddr|axi_rid)\[|^rid\[")
ff = [i for i in insts if i.typ == "SLICE_FFX"]
sig = lambda i: tuple(src(i.ports[p]) if p in i.ports and not i.ports[p].startswith("1'b") else i.ports.get(p) for p in ("D", "CE", "SR", "CK")) + (i.param("ASYNC"), i.param("SRVAL"), i.param("INIT"))
named = {}
for i in ff:
    q = netname.get(i.ports["Q"], "")
    if MC2.search(q): named.setdefault(sig(i), []).append((i.name, q))
dups = [(i.name, netname.get(i.ports["Q"], ""), named[sig(i)]) for i in ff if sig(i) in named and not MC2.search(netname.get(i.ports["Q"], ""))]
print("named MC2 flops", sum(len(v) for v in named.values()), "duplicates (same D/CE/SR/CK sources and params)", len(dups))
for d in dups[:20]: print(" ", d)
for c in cell:
    i = [x for x in ff if x.name == c][0]
    print(c, netname.get(i.ports["Q"]), "D src", src(i.ports["D"]), netname.get(src(i.ports["D"])), "CE src", src(i.ports["CE"]), "SR", i.ports.get("SR"), "in named sigs:", sig(i) in named)
