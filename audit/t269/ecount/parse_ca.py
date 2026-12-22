#!/usr/bin/env python3
"""T269 ecount: rule-E rows of corner_audit report-only runs -> margins under every guard.

usage: parse_ca.py CA_ROOT CENSUS_LINES_TSV OUT_ROWS_TSV OUT_SUM_TSV OUT_CHECK_TSV NAME:KERNEL:SEED:FORM ...
CA_ROOT/NAME/<corner>_1.0_1.0/report.txt (the raw run: GUARD 1.0 / 1.0) gives every E row's t_req, t_sel, t_c
(report.txt "every constraint" section: "E <g> <kind> <parent> req <pin> <t_req> ps (k x) sel <pin> <t_sel> ps (k x)
launch <L> tc <t_c> raw <raw> guarded <g>").  Each guard's margin is skew.py's own expression,
int(GLO * (t_req - t_c) - GHI * (t_sel - t_c)) (cells/verify/skew.py guarded()).  Where a guarded run of the same
corner exists (CA_ROOT/NAME/<corner>_<glo>_<ghi>/report.txt), its rows are compared with the arithmetic (CHECK file)
and its own count of negative E rows is reported beside the computed one (they differ only if bdc_muxn's worst-pair
choice, made per guard, picks another pair).  Kernel rows = request pin under bridge_i.udut. (corner_audit --prefix,
kernel_con()); harness rows are counted apart.
"""
import collections, csv, os, re, sys

GUARDS = [(1.0, 1.0), (0.90, 1.10), (0.772, 1.155), (0.95, 1.05), (1.0, 1.10)]
CORNERS = ["fastmin", "meas", "slowmax"]
GDIR = {(1.0, 1.0): "1.0_1.0", (0.90, 1.10): "0.90_1.10", (0.772, 1.155): "0.772_1.155", (0.95, 1.05): "0.95_1.05",
        (1.0, 1.10): "1.0_1.10"}   # ca_run.sh's directory names (the guard as typed)
RX = re.compile(r"^\s+E\s+([+-]\d+)\s+(\S+) (\S+) req (\S+) (-?\d+) ps \((\d+) x\) sel (\S+) (-?\d+) ps \((\d+) x\) "
                r"launch (\S+) tc (-?\d+) raw ([+-]\d+) guarded ([+-]\d+)")


def gname(g):
    return "%g/%g" % g


def rows_of(rep):
    out = []
    on = False
    for l in open(rep):
        if l.startswith("every constraint"):
            on = True
            continue
        if not on:
            continue
        m = RX.match(l)
        if m:
            out.append({"g": int(m.group(1)), "kind": m.group(2), "parent": m.group(3), "rp": m.group(4),
                        "tr": int(m.group(5)), "kr": int(m.group(6)), "sp": m.group(7), "ts": int(m.group(8)),
                        "ks": int(m.group(9)), "launch": m.group(10), "tc": int(m.group(11)), "raw": int(m.group(12))})
    return out


def marg(r, g):
    return int(g[0] * (r["tr"] - r["tc"]) - g[1] * (r["ts"] - r["tc"]))


def main():
    root, linesf, orows, osum, ochk = sys.argv[1:6]
    routes = [x.split(":") for x in sys.argv[6:]]
    ebound = collections.defaultdict(dict)    # (kernel, seed, form) -> {site: [(band, left, size, prop)]}
    for r in csv.DictReader(open(linesf), delimiter="\t"):
        ebound[(r["kernel"], r["seed"], r["form"])].setdefault(r["site"], []).append(
            "%s:%s(%s->%s)" % (r["band"], r["ps_left"], r["size"], r["proposed"]))
    fr = open(orows, "w")
    fs = open(osum, "w")
    fc = open(ochk, "w")
    fr.write("route\tcorner\tkernel_row\tkind\tparent\treq_pin\tsel_pin\tlaunch\tt_req\tt_sel\tt_c\tR=t_req-t_c\t"
             "S=t_sel-t_c\tratio_S/R\t" + "\t".join("m_" + gname(g) for g in GUARDS) + "\tE_bound_in_flow_lines\n")
    fs.write("route\tcorner\tn_E_rows_kernel\tn_E_rows_harness\t" +   # neg_*: negative rows / distinct gates
             "\t".join("neg_" + gname(g) for g in GUARDS) + "\t" +
             "\t".join("measured_neg_" + gname(g) for g in GUARDS) +
             "\tworst_772_1155_site\tworst_t_req\tworst_t_sel\tworst_t_c\tworst_ratio\t" +
             "\t".join("worst_m_" + gname(g) for g in GUARDS) + "\tworst_E_bound_in_flow_lines\t"
             "max_ratio_kernel\tmax_ratio_site\tmax_ratio_m_raw\n")
    fc.write("route\tcorner\tguard\trows_compared\trows_equal\tmax_abs_diff\tmissing_in_guarded\tnote\n")
    for (name, k, s, f) in routes:
        eb = ebound.get((k, s, f), {})
        for c in CORNERS:
            rep = os.path.join(root, name, "%s_1.0_1.0" % c, "report.txt")
            if not os.path.exists(rep):
                fs.write("%s\t%s\tNO RAW RUN\n" % (name, c))
                continue
            rows = rows_of(rep)
            kern = [r for r in rows if r["rp"].startswith("bridge_i.udut.")]
            har = [r for r in rows if not r["rp"].startswith("bridge_i.udut.")]
            for r in rows:
                R, S = r["tr"] - r["tc"], r["ts"] - r["tc"]
                fr.write("\t".join(map(str, [name, c, int(r in kern), r["kind"], r["parent"], r["rp"], r["sp"],
                                             r["launch"], r["tr"], r["ts"], r["tc"], R, S,
                                             "%.4f" % (S / R) if R > 0 else "inf"] +
                                       [marg(r, g) for g in GUARDS] + [";".join(eb.get(r["rp"], [])) or "-"])) + "\n")
                if r["raw"] != marg(r, (1.0, 1.0)) or r["g"] != marg(r, (1.0, 1.0)):
                    fc.write("%s\t%s\traw-self\t1\t0\t-\t-\traw %d g %d vs %d %s\n" % (name, c, r["raw"], r["g"],
                                                                                    marg(r, (1.0, 1.0)), r["rp"]))
            neg = ["%d/%d" % (sum(1 for r in kern if marg(r, g) < 0), len({r["parent"] for r in kern if marg(r, g) < 0}))
                   for g in GUARDS]   # rows / distinct select gates (a bd_steer has a LUT5 and a LUT6 row)
            meas = []
            for g in GUARDS:
                gd = os.path.join(root, name, "%s_%s" % (c, GDIR[g]), "report.txt")
                if g == (1.0, 1.0) or not os.path.exists(gd):
                    meas.append("-" if g != (1.0, 1.0) else neg[0])
                    continue
                grows = rows_of(gd)
                gk = [r for r in grows if r["rp"].startswith("bridge_i.udut.")]
                meas.append("%d/%d" % (sum(1 for r in gk if r["g"] < 0), len({r["parent"] for r in gk if r["g"] < 0})))
                byk = {(r["rp"], r["sp"], r["launch"]): r for r in grows}
                cmp_ = eq = 0
                mx = 0
                miss = 0
                for r in rows:
                    q = byk.get((r["rp"], r["sp"], r["launch"]))
                    if q is None:
                        miss += 1
                        continue
                    cmp_ += 1
                    d = abs(q["g"] - marg(r, g))
                    eq += d == 0
                    mx = max(mx, d)
                fc.write("%s\t%s\t%s\t%d\t%d\t%d\t%d\t-\n" % (name, c, gname(g), cmp_, eq, mx, miss))
            if kern:
                w = min(kern, key=lambda r: marg(r, (0.772, 1.155)))
                R, S = w["tr"] - w["tc"], w["ts"] - w["tc"]
                mr = max((r for r in kern if r["tr"] - r["tc"] > 0),
                         key=lambda r: (r["ts"] - r["tc"]) / (r["tr"] - r["tc"]))
                mratio = (mr["ts"] - mr["tc"]) / (mr["tr"] - mr["tc"])
                fs.write("\t".join(map(str, [name, c, len(kern), len(har)] + neg + meas +
                                       [w["rp"], w["tr"], w["ts"], w["tc"], "%.4f" % (S / R if R else float("inf"))] +
                                       [marg(w, g) for g in GUARDS] + [";".join(eb.get(w["rp"], [])) or "-",
                                                                       "%.4f" % mratio, mr["rp"],
                                                                       marg(mr, (1.0, 1.0))])) + "\n")
            else:
                fs.write("%s\t%s\t0\t%d\n" % (name, c, len(har)))


if __name__ == "__main__":
    main()
