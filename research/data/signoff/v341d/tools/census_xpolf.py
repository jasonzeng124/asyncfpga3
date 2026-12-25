#!/usr/bin/env python3
"""census_xpolf.py CENSUS_DIR POLF_CENSUS_DIR -- the v341d census tool against polf's census on the same 128 rcache routes:
F rows, old unescape (polf ran HEAD's unescape): my H margin vs polf's margin_head (fdiag.py), my P margin vs margin_pol;
F' rows (new unescape, walk V) vs polf's P3 rows (frdiag.py, margin_pol; no elem_arc): per corner, rows compared, rows
equal, and every difference listed (route, line, mine, polf's).  A tool check: H and P must reproduce polf to the ps."""
import collections, pathlib, sys

cdir, pdir = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
PFX = "bridge_i.udut."


def load_polf(name, cols):
    out = {}
    for line in (pdir / name).read_text().splitlines():
        if line.startswith("#") or not line.strip():
            continue
        x = line.split("\t")
        out[(x[0], x[1], x[2])] = {k: x[i] for k, i in cols.items()}
    return out


PF = load_polf("f_rows_rcache.tsv", {"mH": 7, "mP": 8})
P3 = load_polf("p3_rows_rcache.tsv", {"m": 8, "t_fill": 4})
mine_f, mine_fr = {}, {}
done = set()
for d in sorted(p for p in cdir.iterdir() if p.is_dir() and (p / "done").exists() and not (p / "skip").exists()):
    done.add(d.name)
    for c in ("slow", "fast"):
        for u, tgt in (("old", mine_f), ("new", mine_fr)):
            f = d / f"{c}_{u}.tsv"
            if not f.exists():
                continue
            for line in f.read_text().splitlines():
                if line.startswith("#") or not line.strip():
                    continue
                x = line.split("\t")
                base = x[2][len(PFX):] if x[2].startswith(PFX) else x[2]
                if u == "old" and x[0] == "F":
                    tgt[(d.name, c, base)] = {"mH": x[10], "mP": x[11]}
                if u == "new" and x[0] == "F'":
                    tgt[(d.name, c, base)] = {"m": x[13], "st": x[14], "mP": x[11]}
for corner in ("slow", "fast"):
    pk = {k for k in PF if k[1] == corner and k[0] in done}
    mk = {k for k in mine_f if k[1] == corner}
    both = pk & mk
    eqH = sum(PF[k]["mH"] == mine_f[k]["mH"] for k in both)
    eqP = sum(PF[k]["mP"] == mine_f[k]["mP"] for k in both)
    print(f"F {corner}: polf rows {len(pk)}, mine {len(mk)}, both {len(both)}; H == margin_head {eqH}, P == margin_pol {eqP}; "
          f"only polf {len(pk - mk)}, only mine {len(mk - pk)}")
    for k in sorted(both):
        if PF[k]["mH"] != mine_f[k]["mH"] or PF[k]["mP"] != mine_f[k]["mP"]:
            print(f"  DIFF {k}: polf H {PF[k]['mH']} P {PF[k]['mP']}  mine H {mine_f[k]['mH']} P {mine_f[k]['mP']}")
    for k in sorted(pk ^ mk)[:10]:
        print(f"  ONE-SIDED {k} {'polf' if k in pk else 'mine'}")
    pk = {k for k in P3 if k[1] == corner and k[0] in done}
    mk = {k for k in mine_fr if k[1] == corner}
    both = pk & mk
    eqm = sum((P3[k]["m"] == mine_fr[k]["m"]) or (P3[k]["m"] == "NA" and mine_fr[k]["st"] == "NOPATH") for k in both)
    eqp = sum((P3[k]["m"] == mine_fr[k]["mP"]) or (P3[k]["m"] == "NA" and mine_fr[k]["st"] == "NOPATH") for k in both)
    print(f"F'/P3 {corner}: polf P3 rows {len(pk)}, mine {len(mk)}, both {len(both)}; V margin == polf margin_pol {eqm}; "
          f"P-walk margin == margin_pol {eqp}; only polf {len(pk - mk)}, only mine {len(mk - pk)}")
    lows = collections.Counter()
    for k in sorted(both):
        a, b = P3[k]["m"], mine_fr[k]["m"]
        if a != b and not (a == "NA" and mine_fr[k]["st"] == "NOPATH"):
            try:
                lows["V lower by %d" % (int(a) - int(b))] += 1
            except ValueError:
                print(f"  DIFF {k}: polf {a} mine {b} {mine_fr[k]['st']}")
    if lows:
        print("  V vs polf P3 margin: " + ", ".join(f"{k}: {v}" for k, v in sorted(lows.items())))
