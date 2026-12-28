import sys, os, re, collections
sys.path.insert(0, "/tmp/bot/tmp/wt_bc3/cells/gls/ps")
from gsplit_lib import parse_netlist
env = sys.argv[1]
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
COMB = ("SLICE_LUTX", "SELMUX2_1", "CARRY4")
def cone(nets):
    srcs, seen, todo = set(), set(), list(nets)
    while todo:
        s = src(todo.pop())
        if s in seen or s not in drv: continue
        seen.add(s); c, p = drv[s]
        if c.typ in COMB: todo.extend(n for n in c.ins().values() if not n.startswith("1'b"))
        elif c.typ == "PS7_PS7": srcs.add("PS7." + p)
        else: srcs.add((c.typ, c.name, netname.get(c.ports.get("Q", ""), c.name)))
    return srcs
MC2 = re.compile(r"(^|\.)(axi_araddr|axi_rid)\[|^rid\[")
ff = [i for i in insts if i.typ == "SLICE_FFX"]
fun = []
for i in ff:
    cs = cone([i.ports["D"]])
    if any(isinstance(x, str) and re.match(r"PS7\.MAXIGP0AR(ADDR|ID)", x) for x in cs):
        q = netname.get(i.ports["Q"], "")
        others = sorted({(x if isinstance(x, str) else ("SELF" if x[1] == i.name else x[2])) for x in cs})
        ce = sorted({(x if isinstance(x, str) else x[2]) for x in cone([i.ports["CE"]])}) if not i.ports["CE"].startswith("1'b") else [i.ports["CE"]]
        fun.append((q, bool(MC2.search(q)), others, ce))
print("functional 2-cycle flops", len(fun), "name-matched among them", sum(1 for f in fun if f[1]))
c = collections.Counter((tuple(f[2]), tuple(f[3])) for f in fun if not f[1])
for (o, ce), n in c.most_common(10): print(n, "D-cone", [x for x in o if not x.startswith("PS7.MAXIGP0ARADDR")][:8], "#ARADDR pins", sum(1 for x in o if x.startswith("PS7.MAXIGP0ARADDR")), "CE-cone", ce[:6])
c2 = collections.Counter((tuple(x for x in f[2] if not x.startswith("PS7.MAXIGP0ARADDR")), tuple(f[3])) for f in fun if f[1])
for (o, ce), n in c2.most_common(5): print("named", n, "D-cone", o[:8], "CE-cone", ce[:6])
