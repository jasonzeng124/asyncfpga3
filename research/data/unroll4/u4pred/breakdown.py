"""breakdown.py: per-iteration D on the critical cycle, split into chain / inter-wire / other, and the cycle's
arcs, x2 vs x4 (same kernel and seed).  Explains where D4 != 2 D2 comes from."""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import classify
DATA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data")

def one(form, k, s):
    d = os.path.join(DATA, form, "%s_s%d" % (k, s))
    r = open(os.path.join(d, "result.txt")).read()
    it = re.search(r' it=(\d+)', r).group(1)
    cyc = os.path.join(d, "cyc_%s.txt" % it)
    hdr = open(cyc).readline()
    arcs = int(re.search(r'cycle (\d+) arcs', hdr).group(1))
    g = classify.Graph(classify.fixture(form, k))
    rows, P, total = classify.read_cycle(cyc)
    acc = dict(D=[0, 0, 0, 0, 0], O=[0, 0, 0, 0, 0])   # chain, el, wire, other, units
    for (u, ch, el, w, ot) in rows:
        c, _ = g.unit_class(u)
        c = "D" if c == "D" else "O"
        a = acc[c]; a[0] += ch; a[1] += el; a[2] += w; a[3] += ot; a[4] += 1
    lut = re.search(r'luts=(\d+)', r).group(1)
    return P, total, arcs, acc, lut

print("kernel s | form | P | arcs | units | D units | D chain (el) | D wire | D other | O chain | O wire | O other | luts   (D per iteration: /2 for x2, /4 for x4)")
for k in sys.argv[1:]:
    for s in (1, 2, 3, 4):
        for form, n in (("x2", 2), ("x4", 4)):
            P, total, arcs, acc, lut = one(form, k, s)
            D, O = acc["D"], acc["O"]
            print("%-9s %d | %s | %d | %d | %d | %d | %.0f (%.1f) | %.0f | %.0f | %d | %d | %d | %s" % (
                k, s, form, P, arcs, D[4] + O[4], D[4], D[0] / n, D[1] / n, D[2] / n, D[3] / n, O[0], O[2], O[3], lut))
