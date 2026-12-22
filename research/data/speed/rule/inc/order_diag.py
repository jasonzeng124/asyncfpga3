"""order_diag.py SDF_A SDF_B: how two rounds' corner-SDF graphs differ: per-pin out-arc lists, the order of source pins,
and the incoming lists (binc) as lists vs as multisets."""
import sys, collections
sys.argv = [sys.argv[0], sys.argv[1]] + sys.argv[2:]
import tighten as T
import pathlib; A = T.parse_sdf(pathlib.Path(sys.argv[1]))[0]; B = T.parse_sdf(pathlib.Path(sys.argv[2]))[0]
ka, kb = list(A), list(B)
common = [k for k in ka if k in B]
pos_b = {k: i for i, k in enumerate(kb)}
seq_b = [pos_b[k] for k in common]
inv = sum(1 for i in range(1, len(seq_b)) if seq_b[i] < seq_b[i - 1])
print("sources A %d B %d common %d; out-arc lists differing %d; descents in B's order of A's common keys %d" % (
    len(A), len(B), len(common), sum(1 for k in common if A[k] != B[k]), inv))
def inc(E):
    b = collections.defaultdict(list)
    for s, l in E.items():
        for x, w in l:
            b[x].append((s, w))
    return b
ia, ib = inc(A), inc(B)
keys = set(ia) | set(ib)
dl = sum(1 for k in keys if ia.get(k) != ib.get(k))
dm = sum(1 for k in keys if sorted(ia.get(k, [])) != sorted(ib.get(k, [])))
print("incoming lists differing as lists %d, as multisets %d" % (dl, dm))
