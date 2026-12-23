#!/usr/bin/env python3
"""cmp_jd.py PY_JD CX_JD CORNER -- one corner's join-dip inputs (signoff_size.py's jd/<corner>/twin/result.json and
jd/<corner>.tsv), Python (the pin) against C++ (rulec_size --signoff): every A'j row's dip record (pairs, per launch the
credit inputs and the walks' derivations, refused credits, failed derivations), compared structurally (a derivation as
{(level, pin): (kind, arrival, multiset of (input node, arrival through the arc))}, its targets by node key), and the
TSV's rows.  Prints the differences; exit 1 if any."""
import collections, csv, json, os, sys

py, cx, corner = sys.argv[1:4]
bad = []


def dnorm(d):
    if d is None:
        return None
    n = d["n"]
    key = lambda i: (n[i][0], n[i][1])
    out = {}
    for x in n:
        out[(x[0], x[1])] = (x[2], float(x[3]), tuple(sorted(collections.Counter((key(i), float(v)) for i, v in x[4]).items())))
    return out, {t: key(i) for t, i in d["t"].items()}


def evs(v):
    return tuple(sorted((e, float(a)) for e, a in v))


def rnorm(r):
    pairs = {(p[0], p[1]): (float(p[2]), float(p[3]), float(p[4]), float(p[5]), float(p[6]), evs(p[7]), evs(p[8]))
             for p in r["pairs"]}
    S = {}
    for s, x in r["S"].items():
        ips = {}
        for ip in x["ips"]:
            ips[ip[0]] = (float(ip[1]), {c[0]: (float(c[1]), dnorm(c[2])) for c in ip[2]}, bool(ip[3]))
        S[s] = ({k: float(v) for k, v in x["floor"].items()}, ips, dnorm(x["own"]), dnorm(x["cred"]))
    return pairs, S, sorted(map(tuple, r["refused"])), list(r.get("fail", []))


jp = json.load(open(os.path.join(py, corner, "twin", "result.json")))["r"]["aj_dip"]
jc = json.load(open(os.path.join(cx, corner, "twin", "result.json")))["r"]["aj_dip"]
if set(jp) != set(jc):
    bad.append("rows: only Python %s, only C++ %s" % (sorted(set(jp) - set(jc)), sorted(set(jc) - set(jp))))
nd = nn = 0
for k in sorted(set(jp) & set(jc)):
    a, b = rnorm(jp[k]), rnorm(jc[k])
    for i, nm in enumerate(("pairs", "S", "refused", "fail")):
        if a[i] != b[i]:
            what = ""
            if nm == "pairs":
                what = "; ".join("%s: %s vs %s" % (q, a[0].get(q), b[0].get(q)) for q in sorted(set(a[0]) | set(b[0]))
                                 if a[0].get(q) != b[0].get(q))[:600]
            elif nm == "S":
                for s in sorted(set(a[1]) | set(b[1])):
                    x, y = a[1].get(s), b[1].get(s)
                    if x != y:
                        if x is None or y is None:
                            what += " launch %s only in one" % s
                            continue
                        for j, f in enumerate(("floor", "ips", "own", "cred")):
                            if x[j] != y[j]:
                                if f in ("own", "cred") and x[j] and y[j]:
                                    dx, dy = x[j][0], y[j][0]
                                    ks = sorted(set(dx) | set(dy))
                                    dif = [q for q in ks if dx.get(q) != dy.get(q)]
                                    what += " %s %s: %d node(s) differ of %d/%d (%s)%s" % (
                                        s, f, len(dif), len(dx), len(dy), "; ".join("%s: %s vs %s" % (q, dx.get(q), dy.get(q)) for q in dif[:2])[:400],
                                        "" if x[j][1] == y[j][1] else " targets differ")
                                else:
                                    what += " %s %s differ: %s vs %s" % (s, f, str(x[j])[:200], str(y[j])[:200])
            else:
                what = "%s vs %s" % (a[i], b[i])
            bad.append("%s %s differ: %s" % (k, nm, what))
    nn += 1
    nd += sum(1 for s in a[1].values() for d in (s[2], s[3]) if d) + sum(
        1 for s in a[1].values() for ip in s[1].values() for c in ip[1].values() if c[1])
print("%s: %d A'j dip record(s) compared (%d derivations); %d difference(s)" % (corner, nn, nd, len(bad)))


def tsv(p):
    return {r["key"]: r for r in csv.DictReader(open(p), delimiter="\t")}


tp, tc = tsv(os.path.join(py, corner + ".tsv")), tsv(os.path.join(cx, corner + ".tsv"))
aj = [k for k in set(tp) | set(tc) if k.startswith("A'j ")]
ajd = [k for k in aj if tp.get(k) != tc.get(k)]
oth = [k for k in set(tp) | set(tc) if not k.startswith("A'j ") and tp.get(k) != tc.get(k)]
print("%s.tsv: A'j rows %d, differing %d%s; other rows %d / %d, differing %d%s" % (
    corner, len(aj), len(ajd), (" (" + "; ".join("%s: %s vs %s" % (k, tp.get(k), tc.get(k)) for k in sorted(ajd)[:3]) + ")") if ajd else "",
    len(tp), len(tc), len(oth), (" e.g. " + "; ".join("%s: %s vs %s" % (k, tp.get(k) and list(tp[k].values())[1:], tc.get(k) and list(tc[k].values())[1:]) for k in sorted(oth)[:3])) if oth else ""))
if ajd:
    bad.append("A'j TSV rows differ")
for x in bad[:12]:
    print("  " + x)
sys.exit(1 if bad else 0)
