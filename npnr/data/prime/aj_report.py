#!/usr/bin/env python3
"""aj_report.py PY_JD CX_JD CORNER [JOINDIP.tsv] -- the A'j dip records of one corner (jd/<corner>/twin/result.json:
corner_audit's aj_dip under the sign-off), research's Python against the C++ side by side: per row, the pairs and the
binding one (m with the credit, m_own without), per launch the join floor (the sibling credit), each credit input (its
arc, its candidate launches, ok = credited), the "f" leaves of the credit derivation (level -1: the floor as a leaf of
the AND node), the refusals (credit_paths_ok and the other path conditions: [S, input, L0, why]) and failed
derivations; then each row's join dip from joindip.tsv (research's gate on the Python's jd).  A row whose summary
differs between the two sides is marked DIFF (cmp_jd.py gives the structural comparison)."""
import csv, json, os, sys

py, cx, corner = sys.argv[1:4]
jt = sys.argv[4] if len(sys.argv) > 4 else None


def short(p):
    return p.replace("bridge_i.udut.", "")


def load(d):
    p = os.path.join(d, corner, "twin", "result.json")
    return json.load(open(p))["r"]["aj_dip"] if os.path.exists(p) else None


def summ(r):
    out = []
    pairs = r["pairs"]
    if pairs:
        b = min(pairs, key=lambda q: q[2])
        nc = sum(1 for q in pairs if q[2] != q[3])
        out.append("pairs %d (%d with m != m_own); binding %s > %s: m %d, m_own %d, data %s, capture cred %s / own %s"
                   % (len(pairs), nc, short(b[0]), short(b[1]), b[2], b[3], b[4], b[5], b[6]))
    else:
        out.append("pairs 0")
    for S, x in sorted(r["S"].items()):
        fl = x.get("floor") or {}
        ips = x.get("ips") or []
        fleaf = []
        for nm in ("cred",):
            d = x.get(nm)
            if d:
                fleaf = [(n[1], n[3]) for n in d["n"] if n[2] == "f"]
        own_n = len(x["own"]["n"]) if x.get("own") else 0
        cred_n = len(x["cred"]["n"]) if x.get("cred") else 0
        s = "  launch %s: floor %s; derivations own %d / cred %d node(s)" % (
            short(S), {short(k): v for k, v in fl.items()} or "none", own_n, cred_n)
        if ips:
            s += "; credit inputs: " + "; ".join(
                "%s (arc %s, %d launch(es)%s, %s)" % (short(ip[0]), ip[1], len(ip[2]),
                                                     (": min cand %s" % min(c[1] for c in ip[2])) if ip[2] else "",
                                                     "CREDITED" if ip[3] else "not credited") for ip in ips)
        if fleaf:
            s += "; f leaf: " + ", ".join("%s = %s" % (short(p), a) for p, a in fleaf)
        out.append(s)
    for q in r.get("refused", []):
        out.append("  REFUSED: S %s, input %s, L0 %s: %s" % (short(q[0]), short(q[1]), short(q[2]), q[3]))
    for q in r.get("fail", []):
        out.append("  FAILED derivation: %s" % (q,))
    return out


P, C = load(py), load(cx)
if P is None:
    print("%s: no Python record" % corner)
    sys.exit(0)
jrows = {}
if jt and os.path.exists(jt):
    jrows = {r["key"]: r for r in csv.DictReader(open(jt), delimiter="\t")}
nf = sum(1 for r in P.values() for x in r["S"].values() if x.get("cred") and any(n[2] == "f" for n in x["cred"]["n"]))
nref = sum(len(r.get("refused", [])) for r in P.values())
ncred = sum(1 for r in P.values() for x in r["S"].values() for ip in (x.get("ips") or []) if ip[3])
print("== %s: %d A'j record(s) (Python), %s (C++); launches with an f leaf %d; credit inputs credited %d; refusals %d"
      % (corner, len(P), len(C) if C is not None else "none", nf, ncred, nref))
for k in sorted(P):
    a = summ(P[k])
    b = summ(C[k]) if C and k in C else None
    tag = "same" if a == b else ("DIFF" if b is not None else "C++ MISSING")
    print("%s [%s]" % (short(k), tag))
    for ln in a:
        print("   " + ln)
    if b is not None and a != b:
        print("   C++:")
        for ln in b:
            print("   " + ln)
    j = jrows.get(k)
    if j:
        print("   joindip: dip %s; b slow %s fast %s; gate b_dip %s; verdict_b %s; mode %s; D capture %s, D credit %s; "
              "pairs %s, max pair D %s%s" % (j["dip"], j["b_slow"], j["b_fast"], j["b_dip"], j["verdict_b"], j["mode"],
                                            j["d_capture"], j["d_credit"], j["pairs"], j["max_pair_dip"],
                                            ("; note " + j["note"][:200]) if j["note"] else ""))
