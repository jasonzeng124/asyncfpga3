#!/usr/bin/env python3
"""vcdcmp.py A.vcd B.vcd TEND_PS -- two VCDs of tb_ps.dut's top-level nets (zz_dump1/2.v, $dumpvars(1, tb_ps.dut)) compared
with the generator's cmp_trace.py rules (research/data/speed/gen/cmp_trace.py: every 1-bit wire, value at the END of each
time step, from x, repeats dropped, t < TEND). Prints nets / changes / differing and the first differences."""
import sys, os
sys.path.insert(0, os.path.join(os.environ.get('R', '/tmp/bot/repo'), 'research/data/speed/gen'))
import cmp_trace as ct
a, b, tend = sys.argv[1], sys.argv[2], int(sys.argv[3])
ra = ct.read_vcd(a, tend); rb = ct.read_vcd(b, tend)
ra = ra[0] if isinstance(ra, tuple) else ra; rb = rb[0] if isinstance(rb, tuple) else rb
# nets one VCD declares and the other does not: vvp leaves out wires nothing drives (gsplit's netlist_split.v declares
# the wires of the cells it bakes into behavioural regs, m_<net>); CVC dumps them, one z/x value at the dump start.
# Counted and checked to be constant; compared are the nets both declare.
oa, ob = set(ra) - set(rb), set(rb) - set(ra)
def const_xz(r, ns):
    return sum(1 for n in ns if len(ct.norm(r[n])) <= 1 and all(v in 'xz' for _, v in r[n]))
print("only in A: %d (constant x/z: %d); only in B: %d (constant x/z: %d)" % (len(oa), const_xz(ra, oa), len(ob), const_xz(rb, ob)))
names = sorted(set(ra) & set(rb)); nd = 0; na = nb = 0; first = []
for n in names:
    la, lb = ct.norm(ra.get(n, [])), ct.norm(rb.get(n, []))
    na += len(la); nb += len(lb)
    if la != lb:
        nd += 1; k = 0
        while k < min(len(la), len(lb)) and la[k] == lb[k]: k += 1
        first.append((min(x[0] for x in (la[k] if k < len(la) else None, lb[k] if k < len(lb) else None) if x), n))
ok = nd == 0 and names and const_xz(ra, oa) == len(oa) and const_xz(rb, ob) == len(ob)
print("nets %d changes A %d B %d differing %d %s" % (len(names), na, nb, nd, "IDENTICAL" if ok else "DIFFERENT"))
for t, n in sorted(first)[:5]: print("  first diff t=%d %s" % (t, n))
