#!/usr/bin/env python3
"""census_table.py OUT.tsv NAME:HEADTAG:PATTAG ... -- cov34's census of the affected routes: per route, the head tree's
rejudge (rj/NAME_HEADTAG) against the patched tree's (rj/NAME_PATTAG): status, rows=, the verdict line at each corner,
the verdict rows whose status changed / whose margin changed / that exist on one side only, and the patched run's least
margin among the rows of the kinds this patch adds or re-measures (Ix, S, SH, R) per corner."""
import os
import re
import sys

RJ = "/tmp/bot/tmp/cov34/rj"


def kv(path):
    d = {}
    if not os.path.exists(path):
        return d
    for w in open(path).read().split():
        if "=" in w:
            k, v = w.split("=", 1)
            d.setdefault(k, v)
    return d


def rows(path):
    hdr, r = "", {}
    if not os.path.exists(path):
        return "(missing)", r
    for l in open(path):
        if l.startswith("# verdict"):
            hdr = l[2:].strip()
            continue
        p = l.rstrip("\n").split("\t")
        if len(p) < 4 or p[0] == "status" or p[0] == "RC":
            continue
        r[(p[1], p[3])] = (p[0], p[2])
    return hdr, r


def least(r, kinds):
    best = None
    for (rule, key), (st, m) in r.items():
        if rule in kinds and st != "SUPERSEDED":
            try:
                x = int(m)
            except ValueError:
                continue
            if best is None or x < best[0]:
                best = (x, rule, key.split()[-1])
    return "%+d %s %s" % best if best else "-"


def main():
    out = sys.argv[1]
    L = ["\t".join(["route", "head_status", "head_rows", "pat_status", "pat_rows", "corner", "head_verdict", "pat_verdict",
                    "status_changed", "margin_changed", "only_head", "only_pat", "pat_least_Ix_S_SH_R", "examples"])]
    for spec in sys.argv[2:]:
        nm, ht, pt = spec.split(":")
        h, p = kv(os.path.join(RJ, "%s_%s" % (nm, ht), "result.txt")), kv(os.path.join(RJ, "%s_%s" % (nm, pt), "result.txt"))
        for c in ("slow", "fast"):
            hh, hr = rows(os.path.join(RJ, "%s_%s" % (nm, ht), "verdict_%s.tsv" % c))
            ph, pr = rows(os.path.join(RJ, "%s_%s" % (nm, pt), "verdict_%s.tsv" % c))
            sc = [k for k in hr if k in pr and hr[k][0] != pr[k][0]]
            mc = [k for k in hr if k in pr and hr[k][0] == pr[k][0] and hr[k][1] != pr[k][1]]
            oh = [k for k in hr if k not in pr]
            op = [k for k in pr if k not in hr]
            ex = ["%s %s: %s %s -> %s %s" % (k[0], k[1].split()[-1], hr[k][0], hr[k][1], pr[k][0], pr[k][1]) for k in sc[:4]]
            ex += ["-%s %s %s" % (k[0], k[1].split()[-1], hr[k][1]) for k in oh[:3]]
            ex += ["+%s %s %s" % (k[0], k[1].split()[-1], pr[k][1]) for k in op[:3]]
            L.append("\t".join([nm, h.get("status", "?"), h.get("rows", "?"), p.get("status", "?"), p.get("rows", "?"), c,
                                hh, ph, str(len(sc)), str(len(mc)), str(len(oh)), str(len(op)),
                                least(pr, {"Ix", "S", "SH", "R"}), "; ".join(ex)]))
    open(out, "w").write("\n".join(L) + "\n")
    for l in L[1:]:
        p = l.split("\t")
        print("%-22s %-5s %-9s %-10s -> %-9s %-10s sc=%s mc=%s -%s +%s least %s" % (p[0], p[5], p[1], p[2], p[3], p[4],
                                                                                p[8], p[9], p[10], p[11], p[12]))


if __name__ == "__main__":
    main()
