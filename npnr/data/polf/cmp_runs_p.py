#!/usr/bin/env python3
# polf copy of scratch/rw/cmp_runs_w.py: families F and F' split out of "other"; F checked by default (F' when --fam names it).
"""rw copy: family W (rule W) added and checked by default.  cmp_runs.py PY_DUMP_DIR CPP_DUMP_DIR [--fam E,A,B,J,C,Ch,S] [--kinds base,sens,scaled] [--how] -- M5c part 2's copy of
scratch/m5c/cmp_runs.py: families C, Ch and S are checked too, and the how text of every checked row is compared
(counted; with --how a differing how text fails the run).  Part 1's description: -- every audit run of a sizing at one corner, the Python's
(so_dump.py: one JSON per run, keyed by its scale) against rulec_size --signoff --so-dump's (one TSV per run with a
"# scale" line), runs matched by their scale ({chain base: factor}, factors to 1e-9).  Per family: rows compared, (b)
equal, (b) within 1 ps, over every matched run; runs only one side made; the first differing rows.  Exit 0 if every
run is matched and every row of the checked families equal in (b)."""
import collections, glob, json, os, sys


def fam(k):
    w = k.split(" ", 1)[0]
    return w if w in ("E", "A", "B", "J", "C", "Ch", "S", "W", "F", "F'") else "other"


def skey(sc):
    return tuple(sorted((b, round(float(f), 9)) for b, f in sc.items()))


def main():
    a = sys.argv[1:]
    fams = ["E", "A", "B", "J", "C", "Ch", "S", "W", "F"]
    how = "--how" in a
    if "--fam" in a:
        fams = a[a.index("--fam") + 1].split(",")
    py = {}
    for p in glob.glob(os.path.join(a[0], "*.json")):
        d = json.load(open(p))
        k = ("base",) if d["base"] else skey(d["scale"])
        py[k] = {key: (r[0], r[1], r[2], r[3]) for key, r in d["rows"].items()}
    cp = {}
    for p in glob.glob(os.path.join(a[1], "*.tsv")):
        rows, sc = {}, {}
        for ln in open(p):
            if ln.startswith("# scale"):
                for t in ln.split()[2:]:
                    b, f = t.rsplit("=", 1)
                    sc[b] = f
                continue
            if ln.startswith("key\t"):
                continue
            f = ln.rstrip("\n").split("\t")
            rows[f[0]] = (f[1], None if f[3] == "None" else float(f[3]), float(f[4]), f[6])
        k = ("base",) if os.path.basename(p) == "base.tsv" else skey(sc)
        cp[k] = rows
    tot = collections.defaultdict(lambda: collections.Counter())
    first = []
    runs_diff = 0
    cls_n, cls_bad = collections.Counter(), collections.Counter()
    only = a[a.index("--kinds") + 1].split(",") if "--kinds" in a else None
    for k in sorted(set(py) & set(cp), key=str):
        cl = "base" if k == ("base",) else ("sens" if all(f in (0.0, 1.0) for _, f in k) else "scaled")
        if only and cl not in only:
            continue
        P, C = py[k], cp[k]
        bad = False
        for key in set(P) | set(C):
            f = fam(key)
            t = tot[f]
            if key not in P or key not in C:
                t["one_side"] += 1
                bad = bad or f in fams
                if len(first) < 12 and f in fams:
                    first.append((k, key, P.get(key), C.get(key)))
                continue
            t["rows"] += 1
            pb, cb = P[key][2], C[key][2]
            if f in fams and (P[key][3] or "") != (C[key][3] or ""):
                t["how_diff"] += 1
                if how:
                    bad = True
                if len(first) < 12 and pb == cb:
                    first.append((k, key, P[key], C[key]))
            if pb == cb:
                t["b_eq"] += 1
            elif abs(pb - cb) <= 1:
                t["b_1ps"] += 1
            if pb != cb:
                dl = cb - pb
                t["lo"] = min(t.get("lo", dl), dl)
                t["hi"] = max(t.get("hi", dl), dl)
                t["neg"] += dl < 0
                t["pos"] += dl > 0
                t["abs_sum"] += abs(dl)
                bad = bad or f in fams
                if len(first) < 12 and f in fams:
                    first.append((k, key, P[key], C[key]))
        runs_diff += bad
        cls_n[cl] += 1
        cls_bad[cl] += bad
    only_py, only_cp = set(py) - set(cp), set(cp) - set(py)
    print("runs: python %d, c++ %d, matched %d, only python %d, only c++ %d; matched runs with a checked row differing %d"
          % (len(py), len(cp), len(set(py) & set(cp)), len(only_py), len(only_cp), runs_diff))
    print("by run kind (base; sens = every factor 0 or 1; scaled = a factor not 0 or 1, the verify runs): " +
          ", ".join("%s %d run(s), %d with a checked row differing" % (c, cls_n[c], cls_bad[c]) for c in sorted(cls_n)))
    for f in sorted(tot):
        t = tot[f]
        print("%-5s %s rows %6d  (b) equal %6d  differ <= 1 ps %5d  differ > 1 ps %5d  in one run only %d  how differs %d"
              % (f, "checked" if f in fams else "       ", t["rows"], t["b_eq"], t["b_1ps"],
                 t["rows"] - t["b_eq"] - t["b_1ps"], t["one_side"], t["how_diff"]))
        nd = t["neg"] + t["pos"]
        if nd:
            print("      differing (b), c++ - python: %d lower (c++ tighter), %d higher; range [%s, %s] ps, mean |d| %.2f ps"
                  % (t["neg"], t["pos"], t["lo"], t["hi"], t["abs_sum"] / nd))
    for k, key, p, c in first:
        print("DIFF run %s\n  %s\n   py  %s\n   cpp %s" % (str(k)[:160], key, p, c))
    for k in sorted(only_py, key=str)[:5]:
        print("ONLY PY run", str(k)[:200])
    for k in sorted(only_cp, key=str)[:5]:
        print("ONLY CPP run", str(k)[:200])
    ok = runs_diff == 0 and not only_py and not only_cp
    print("RESULT", "SAME" if ok else "DIFFERS", "(families %s)" % ",".join(fams))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
