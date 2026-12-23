#!/usr/bin/env python3
"""cmp_bs.py AUD_ENDPOINTS_TSV BENCH_STA_ALL_TXT PERIOD -- compare auditor STA with bench_sta.py per endpoint"""
import sys, re, collections
aud, bs, P = sys.argv[1], sys.argv[2], int(sys.argv[3])
A = {}
for l in open(aud):
    if l.startswith("#"): continue
    f = l.rstrip("\n").split("\t")
    A[(f[1], f[2])] = f
B = {}; H = {}
for l in open(bs):
    m = re.match(r"SETUP (?:FAIL|ok) slack (-?\d+) ps: (FF|PS7) (\S+) pin (\S+) \((.*)\) needs period (-?[\d.]+) ps", l)
    if m: B[(m.group(3), m.group(4))] = (float(m.group(6)), m.group(5))
    m = re.match(r"HOLD (?:FAIL|ok) slack (-?\d+) ps: (FF|PS7) (\S+) pin (\S+) \((.*)\)", l)
    if m: H[(m.group(3), m.group(4))] = int(m.group(1))
c = collections.Counter(); diffs = []
for k, f in A.items():
    kind = f[2]
    if kind == "SRasync": c["SRasync (bench_sta: not an endpoint)"] += 1; continue
    if f[4] == "CONST": c["const"] += 1; c["const & in bs" if k in B else "const & not in bs"] += 0; continue
    asy = f[11] if len(f) > 11 else "-"
    if asy != "-":
        c["async-tainted (bs skips)" + (" BUT in bs" if k in B else "")] += 1
        continue
    if k not in B:
        c["aud sync, NOT in bench_sta"] += 1; diffs.append(("missing", k, f[3], f[6])); continue
    r = int(f[6]) if f[6] != "None" else None
    br = B[k][0]
    # bench_sta's PS7 RDATA/RID req is max(araddr-path/2, other-path): may be below the 1-cycle req here
    if r is not None and abs(r - br) <= 1: c["req equal"] += 1
    else:
        c["req differs"] += 1; diffs.append(("req", k, f[3], r, br))
    hs = int(f[8]) if f[8] != "None" else None
    if k in H and hs is not None and abs(hs - H[k]) > 1: c["hold differs"] += 1; diffs.append(("hold", k, f[3], hs, H[k]))
for k in B:
    if k not in A: c["in bench_sta, not in aud"] += 1; diffs.append(("extra", k, B[k]))
print(dict(c))
nf_a = sum(1 for k, f in A.items() if f[2] != "SRasync" and f[4] != "CONST" and (f[11] if len(f) > 11 else "-") == "-" and f[6] not in ("None", "") and int(f[6]) > P)
nf_b = sum(1 for k, v in B.items() if v[0] > P)
print("setup fails at %d: aud (sync-only pins, 1-cycle PS7) %d ; bench_sta %d" % (P, nf_a, nf_b))
for d in sorted(diffs, key=lambda x: str(x))[:60]: print(d)
