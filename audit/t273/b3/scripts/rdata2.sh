#!/bin/bash
# rdata2.sh ROUTE_DIR CORNER RJ -- auditor: PS7 RDATA/RID requirement with a functional 2-cycle araddr class
D=$1; C=$2; RJ=$3; T=/tmp/bot/t273/b3/tools; R=/tmp/bot/t273/b3/rs
python3 -I $T/aud_sta.py $D/$C $RJ $R/cells/gls/prims.v $R/cells/gls/ps/ps7_bench.v --out $D/aud_${C} > $D/aud_${C}.log 2>&1
python3 -I $T/aud_sta.py $D/$C $RJ $R/cells/gls/prims.v $R/cells/gls/ps/ps7_bench.v --launch-cells $D/aud_${C}.araddr_cells.txt --out $D/aud_${C}_A > /dev/null 2>&1
python3 -I $T/aud_sta.py $D/$C $RJ $R/cells/gls/prims.v $R/cells/gls/ps/ps7_bench.v --launch-cells $D/aud_${C}.araddr_cells.txt --launch-not --out $D/aud_${C}_O > /dev/null 2>&1
python3 -I - $D/aud_${C}_A.endpoints.tsv $D/aud_${C}_O.endpoints.tsv $D/aud_${C}.endpoints.tsv > $D/aud_${C}_ps7req.tsv <<'PY'
import sys
def rd(f):
    o = {}
    for l in open(f):
        if l.startswith("#"): continue
        x = l.rstrip("\n").split("\t")
        if x[0] == "PS7": o[x[2]] = x
    return o
A, O, W = rd(sys.argv[1]), rd(sys.argv[2]), rd(sys.argv[3])
print("# pin smax_araddr smax_other req1cycle(all) req_2cyc_araddr req_other req_final asy")
for p in sorted(W):
    w = W[p]
    def sm(x):
        try: return int(x[5])
        except Exception: return None
    pck = None
    r1 = w[6] if len(w) > 6 else "CONST"
    a, o = sm(A.get(p, [])) if p in A else None, sm(O.get(p, [])) if p in O else None
    # req relative to PCK: req_* columns = smax - PCK (aud_sta writes req = smax - ick + tsu with ick = PCK, tsu = 0)
    ra = (int(A[p][6]) / 2.0) if p in A and len(A[p]) > 6 and A[p][6] not in ("None",) else None
    ro = int(O[p][6]) if p in O and len(O[p]) > 6 and O[p][6] not in ("None",) else None
    isrd = p.startswith("MAXIGP0RDATA") or p.startswith("MAXIGP0RID")
    fin = max([x for x in ((ra if isrd else (int(A[p][6]) if ra is not None else None)), ro) if x is not None], default=None)
    print("\t".join(map(str, (p, a, o, r1, ra, ro, fin, w[11] if len(w) > 11 else "-"))))
PY
