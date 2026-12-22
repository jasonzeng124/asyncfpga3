#!/usr/bin/env python3
"""compare_nom.py -- what rule A'm really adds on a route rerun by rerun_ca.sh, against analyze.py's bound.
Per line: the size the flow's rule proposes with A'm (ctl: the rerun, or the round's own ca/rule_<c>/lines.tsv when
the control was not rerun) and without it (nom: CA_MUX_PEERS=0), each the larger of the two corners (merge_rules.py
takes the larger); A'm adds ctl - nom elements.  analyze.py's bound for an A'm-bound line is proposed - lb (lb = the
other corner's proposal when A'm does not bind there, else 1): it must be >= the true figure.
usage: compare_nom.py WD NAME SET KERNEL SEED ROUND_DIR  -> rows on stdout (prints a header with --header)"""
import os, sys, csv

if sys.argv[1] == "--header":
    print("\t".join(["route", "line", "size", "ctl_prop", "nom_prop", "am_adds_el", "bind_rule", "am_adds_el_ub",
                     "ub_holds", "D_ps", "ctl_check"]))
    sys.exit(0)
WD, NAME, SET, K, S, RD = sys.argv[1:7]


def lines(p):
    out = {}
    if not os.path.exists(p):
        return None
    for ln in open(p).read().splitlines()[1:]:
        f = ln.split("\t")
        if len(f) >= 8:
            out[f[0]] = (int(f[1]), int(f[2]), int(f[3]), f[7])
    return out


O = os.path.join(WD, "rerun", NAME)
ctl, nom, chk = {}, {}, []
for c in ("0.20", "0.31"):
    own = lines(os.path.join(RD, "ca", "rule_%s" % c, "lines.tsv"))
    re_ = lines(os.path.join(O, "ctl_%s" % c, "lines.tsv"))
    if re_ is not None:
        chk.append("%s:%s" % (c, "same" if re_ == own else "DIFF"))
    ctl[c] = re_ if re_ is not None else own
    nom[c] = lines(os.path.join(O, "nom_%s" % c, "lines.tsv"))
if nom["0.20"] is None or nom["0.31"] is None:
    sys.exit(0)
bound = {}
for r in csv.DictReader(open(os.path.join(WD, "keep", "am_lines.tsv")), delimiter="\t"):
    if r["set"] == SET and r["kernel"] == K and r["seed"] == S:
        bound["BD_SZ_BRIDGE_I_UDUT_" + r["line"]] = (r["bind_rule"], r["am_adds_el_ub"])
for m in sorted(ctl["0.31"]):
    cp = max(ctl[c][m][1] for c in ctl if m in ctl[c])
    npp = max(nom[c][m][1] for c in nom if m in nom[c])
    br, ub = bound.get(m, ("", ""))
    add = cp - npp
    holds = "" if ub == "" else ("yes" if int(ub) >= add else "NO")
    print("\t".join(str(v) for v in [NAME, m[len("BD_SZ_BRIDGE_I_UDUT_"):], ctl["0.31"][m][0], cp, npp, add, br, ub,
                                     holds, ctl["0.31"][m][2], ",".join(chk) or "round's own"]))
