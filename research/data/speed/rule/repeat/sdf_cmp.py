"""sdf_cmp.py A.sdf B.sdf -- arcs (INTERCONNECT / IOPATH with instance, delays included) identical between two SDFs,
and the pins whose outgoing arcs differ (the 'changed pins' a cross-round memo would have to invalidate)."""
import collections, re, sys
def arcs(p):
    inst, out = "", collections.defaultdict(list)
    for ln in open(p):
        s = ln.strip()
        if s.startswith("(INSTANCE"):
            inst = s[9:-1].strip()
        elif s.startswith("(INTERCONNECT"):
            t = s.split()
            out[t[1]].append((t[2], " ".join(t[3:])))
        elif s.startswith("(IOPATH"):
            t = s.split()
            out[inst + "/" + t[1]].append((inst + "/" + t[2], " ".join(t[3:])))
    return out
a, b = arcs(sys.argv[1]), arcs(sys.argv[2])
na = sum(len(v) for v in a.values()); nb = sum(len(v) for v in b.values())
same = sum(sum((collections.Counter(a.get(k, [])) & collections.Counter(v)).values()) for k, v in b.items())
pins_b = set(b); chg = {k for k in pins_b if collections.Counter(a.get(k, [])) != collections.Counter(b[k])}
gone = set(a) - pins_b
print("arcs %d -> %d, identical %d (%.2f %% of B); source pins %d -> %d, with changed outgoing arcs %d (%.2f %%), gone %d"
      % (na, nb, same, 100.0 * same / nb, len(a), len(b), len(chg), 100.0 * len(chg) / len(b), len(gone)))
