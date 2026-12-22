#!/usr/bin/env python3
"""T269 ecount: attribute each rule-E row of a route (FAST_MIN raw run) to the sized delay lines on its REQUEST leg.

usage: lines_of.py OUT_TSV CENSUS_LINES_TSV NAME:KERNEL:SEED:FORM ...
Reads xc/NAME.jsonl (the request / select walks skew.py recorded for every E row, instrumented copy catree_x, run at
FAST_MIN with guard 1.0 / 1.0), ca/NAME/fastmin_1.0_1.0/report.txt (the uninstrumented run's rows: t_req, t_sel, t_c,
launch) and out/NAME/sizes_shipped.vh (the macro names).  A walk is matched to a row by (request pin, select pin,
launch); a chain instance '<base>.chain.g[k].u' on the request walk names the macro BD_SZ_<BASE> (longest prefix of
the upper-cased base, '.' -> '_', that sizes.vh defines).  For each row: the macros on its request leg, and for each
whether the flow's shipped lines files (census_lines.tsv) call that macro E-bound (at which site, band, ps left).
"""
import collections, csv, json, re, sys
sys.path.insert(0, "/tmp/bot/t269/ecount")
from parse_ca import rows_of, marg  # noqa: E402

RX_CH = re.compile(r"^(?P<b>.+)\.chain\.g\[\d+\]\.u/")


def macros(vh):
    return {m.group(1) for m in (re.match(r"`define\s+(BD_SZ_\S+)\s+\d+", l) for l in open(vh)) if m}


def macro_of(base, ms):
    parts = base.upper().replace(".", "_").replace("[", "_").replace("]", "_")
    cand = "BD_SZ_" + parts
    best = None
    for m in ms:
        if cand == m or cand.startswith(m + "_"):
            if best is None or len(m) > len(best):
                best = m
    return best


def main():
    out, linesf = sys.argv[1], sys.argv[2]
    eb = collections.defaultdict(lambda: collections.defaultdict(list))
    for r in csv.DictReader(open(linesf), delimiter="\t"):
        eb[(r["kernel"], r["seed"], r["form"])][r["macro"]].append("%s@%s:%s" % (
            r["site"].replace("bridge_i.udut.", ""), r["band"], r["ps_left"]))
    fo = open(out, "w")
    fo.write("route\treq_pin\tlaunch\tm_raw\tm_0.772/1.155\tS/R\treq_leg_lines\tE_bound_lines_on_req_leg\t"
             "row_site_is_E_bound_site\tnote\n")
    for x in sys.argv[3:]:
        name, k, s, f = x.split(":")
        ms = macros("/tmp/bot/t269/ecount/out/%s/sizes_shipped.vh" % name)
        walks = {}
        for l in open("/tmp/bot/t269/ecount/xc/%s.jsonl" % name):
            w = json.loads(l)
            if w["pr"]:
                walks[(w["rp"], w["sp"], w["pr"][0][1])] = w
        e = eb.get((k, s, f), {})
        sites = {v.split("@")[0] for vs in e.values() for v in vs}
        for r in rows_of("/tmp/bot/t269/ecount/ca/%s/fastmin_1.0_1.0/report.txt" % name):
            if not r["rp"].startswith("bridge_i.udut."):
                continue
            w = walks.get((r["rp"], r["sp"], r["launch"]))
            note = "-"
            if w is None:
                lines = "?"
                ebl = "?"
                note = "no recorded walk for this (req, sel, launch)"
            else:
                bases = []
                for _, node in w["pr"]:
                    m = RX_CH.match(node)
                    if m and m.group("b") not in bases:
                        bases.append(m.group("b"))
                mm = []
                for b in bases:
                    q = macro_of(b, ms)
                    if q and q not in mm:
                        mm.append(q)
                    if q is None:
                        note = "chain %s maps to no sizes.vh macro" % b
                lines = ",".join(q.replace("BD_SZ_BRIDGE_I_UDUT_", "") for q in mm) or "none"
                ebl = ";".join("%s=%s" % (q.replace("BD_SZ_BRIDGE_I_UDUT_", ""), "|".join(e[q])) for q in mm if q in e) or "-"
            R, S = r["tr"] - r["tc"], r["ts"] - r["tc"]
            fo.write("\t".join(map(str, [name, r["rp"].replace("bridge_i.udut.", ""), r["launch"].replace("bridge_i.udut.", ""),
                                         r["raw"], marg(r, (0.772, 1.155)), "%.4f" % (S / R) if R else "inf", lines, ebl,
                                         "yes" if r["rp"].replace("bridge_i.udut.", "") in sites else "no", note])) + "\n")


if __name__ == "__main__":
    main()
