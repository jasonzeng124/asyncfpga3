#!/usr/bin/env python3
"""toggle_predict.py -- per-ring period of toggle_ro_top as a function of the band.

    python3 cells/hw/toggle_ring/toggle_predict.py XRAY.sdf [--check-gen] > predicted.tsv

ADAPTED from cells/hw/carry_ring/carry_predict.py (the same walk, the same columns, the same --check-gen /
--summary / --compare-gls), for toggle stages instead of carry chains:
  * a toggle stage's clock is the XOR of its input and a delayed copy; the edge that clocks the RAM / flop comes
    through the XOR's DIRECT input, so the walk never enters the pulse-delay LUTs (instances `.pd[`);
  * the stage's hold latch (`.up`, a LUT latch) is closed while the ring runs: never entered;
  * classes: "ram" = IOPATH of a RAMB18E1 (CLKARDCLK -> DOADO), "ff" = IOPATH of a SLICE_FFX that is the toggle flop
    (C -> Q), "rest" = every other IOPATH and every INTERCONNECT; the columns C_ps / F_ps hold the RAM / flop spans
    (named as carry_predict's, so its summary and fit code read them unchanged), ncarry / nf7 their arc counts.
The original description follows.

XRAY.sdf is cells/gls/fid/xray_delay.py's prjxray SDF of the route (the
routed JSON's instance names; (FAST_MIN : SLOW_MIN : SLOW_MAX) per arc).

The loop walk is ring_predict.py's (start at <ring>inv/O6, stay inside the
ring's instance prefix, sum every IOPATH and INTERCONNECT once around; period
= 2 x loop), generalised to a DFS because a CARRY4's CIN has arcs to all eight
outputs and only CO3 continues: the walk must find exactly ONE cycle back to
the start.

Every arc on the cycle is put in one of three classes, the way cells/gls/gen.py
annotates it under GLS_SDF_FIELD=band:
    carry  IOPATH of a CARRY4 instance      -> GLS_SDF_BAND_CELL CARRY4=y
    f7     IOPATH of a SELMUX2_1 instance   -> GLS_SDF_BAND_CELL SELMUX2_1=y
    rest   every other IOPATH and every INTERCONNECT -> GLS_SDF_BAND=x
so  P(x, yc, yf) = LO + x*R + yc*C + yf*F  exactly (up to gen.py's per-arc
rounding), with LO the FAST_MIN period and R, C, F the SLOW_MAX-FAST_MIN
spans of each class.  --check-gen recomputes P at three (x, y) points through
gen.py's own read_sdf (the code a GLS run annotates with) and fails if any
ring differs by more than 1 ps per arc.

Columns: ring g b kind n lo_ps R_ps C_ps F_ps arcs flags, then P at
(x=0.288, y=0.2), (0.288, 1.0), FAST_MIN (0,0) and SLOW_MAX (1,1).
flags: 'nonxray' when an arc on the loop is not from prjxray (xray_delay kept
nextpnr's number: all three columns equal, e.g. a CO3->CIN across the
Y49/Y50 clock-region boundary), else 'ok'.
"""
import importlib.util
import os
import re
import subprocess
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
GLS = os.path.abspath(os.path.join(HERE, "..", "..", "gls"))

B, G = 8, 8
KINDS = ["L8", "B1", "T1", "B2", "T4", "L16", "B4", "T8"]   # KIND[(g+b)%8], toggle_ro_top.v


def kind(g, b):
    return KINDS[(g + b) % 8]


RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_CT = re.compile(r'\(CELLTYPE\s+"?([^")]+)"?\)')
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")


def unesc(s):
    return s.replace("\\", "")


def parse(path):
    """-> {src pin: [(dst pin, (lo, smin, hi), class)]}"""
    E = defaultdict(list)
    inst = ct = None
    for line in open(path):
        m = RE_IC.search(line)
        if m:
            E[unesc(m.group(1))].append((unesc(m.group(2)),
                                         tuple(int(m.group(k)) for k in (3, 4, 5)), "rest"))
            continue
        m = RE_CT.search(line)
        if m:
            ct = m.group(1)
            continue
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1))
            continue
        m = RE_IO.search(line)
        if m and inst is not None:
            cls = "rest"
            if ct.startswith("RAMB18E1"):
                cls = "carry"            # the RAM's span, in the C_ps column
            elif ct.startswith("SLICE_FF") and ".flop.uff" in inst:
                cls = "f7"               # the toggle flop's span, in the F_ps column
            E["%s/%s" % (inst, m.group(1))].append(
                ("%s/%s" % (inst, m.group(2)), tuple(int(m.group(k)) for k in (3, 4, 5)), cls))
    return E


def inst_of(pin):
    return pin.rpartition("/")[0]


def cycles(E, pref):
    """every simple path from <pref>inv/O6 back to itself inside the prefix"""
    start = pref + "inv/O6"
    out = []
    stack = [(start, [])]
    while stack:
        pin, path = stack.pop()
        for d, w, cls in E.get(pin, ()):
            if not inst_of(d).startswith(pref):
                continue
            # the pulse-delay LUTs and the hold latch are not on the period's path (module docstring)
            if ".pd[" in inst_of(d) or inst_of(d).endswith(".up"):
                continue
            if d == start:
                out.append(path + [(pin, d, w, cls)])
                continue
            if any(p == d for p, _, _, _ in path) or len(path) > 2000:
                continue
            stack.append((d, path + [(pin, d, w, cls)]))
    return out


def ring_terms(E, g, b):
    pref = "grp[%d].ro[%d]." % (g, b)
    cyc = cycles(E, pref)
    if len(cyc) != 1:
        return None, "%d cycles" % len(cyc)
    lo = 0
    span = {"rest": 0, "carry": 0, "f7": 0}
    ncls = {"rest": 0, "carry": 0, "f7": 0}
    flag = "ok"
    for _s, _d, (a, _m, c), cls in cyc[0]:
        lo += a
        span[cls] += c - a
        ncls[cls] += 1
        # prjxray charges a CO3->CIN link 0 ps (9 ps across the HCLK row); a
        # link it could not resolve keeps nextpnr's 110 ps in every column
        if cls == "rest" and a == c and a > 50 and _s.endswith("/CO3") and _d.endswith("/CIN"):
            flag = "nonxray"
    # period = 2 x loop
    return dict(lo=2 * lo, R=2 * span["rest"], C=2 * span["carry"], F=2 * span["f7"],
                arcs=len(cyc[0]), ncarry=ncls["carry"], nf7=ncls["f7"], flag=flag,
                path=cyc[0]), None


def period(t, x, yc, yf):
    return t["lo"] + x * t["R"] + yc * t["C"] + yf * t["F"]


def load_all(sdf):
    E = parse(sdf)
    res, bad = {}, []
    for g in range(G):
        for b in range(B):
            t, err = ring_terms(E, g, b)
            if t is None:
                bad.append((g, b, err))
            else:
                res[(g, b)] = t
    return res, bad


def gen_periods(sdf, x, y):
    """periods through gen.py's read_sdf (child process: gen.py reads its env at import)"""
    env = {k: v for k, v in os.environ.items() if not k.startswith("GLS_")}
    env.update(GLS_SDF_FIELD="band", GLS_SDF_BAND=repr(x),
               GLS_SDF_BAND_CELL="RAMB18E1_RAMB18E1=%r,SLICE_FFX=%r,CARRY4=%r,SELMUX2_1=%r" % (y, y, y, y))
    r = subprocess.run([sys.executable, __file__, "--gen-child", sdf], env=env,
                       capture_output=True, text=True)
    if r.returncode:
        sys.exit("gen child failed:\n" + r.stderr[-3000:])
    out = {}
    for ln in r.stdout.splitlines():
        if ln.startswith("P "):
            _, g, b, p = ln.split()
            out[(int(g), int(b))] = int(p)
    return out


def gen_child(sdf):
    import tempfile
    work = tempfile.mkdtemp(prefix="toggle_gen_")
    os.symlink(os.path.abspath(sdf), os.path.join(work, "routed.sdf"))
    os.environ["GLS_WORK"] = work
    spec = importlib.util.spec_from_file_location("gen", os.path.join(GLS, "gen.py"))
    gen = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(gen)
    iop, ic, *_ = gen.read_sdf(gen.SDF)
    E = defaultdict(list)
    for s, d, ps in ic:
        E[s].append((d, (ps, ps, ps), "rest"))
    for inst, lst in iop.items():
        for a, z, ps in lst:
            E["%s/%s" % (inst, a)].append(("%s/%s" % (inst, z), (ps, ps, ps), "rest"))
    for g in range(G):
        for b in range(B):
            t, _ = ring_terms(E, g, b)
            if t:
                print("P %d %d %d" % (g, b, t["lo"]))


def read_tsv(path):
    import csv
    return list(csv.DictReader(open(path), delimiter="\t"))


def summary(path):
    """per kind: median terms and the period at y = 0.2 / 1.0 (x = 0.288)"""
    import statistics as st
    rows = read_tsv(path)
    by = defaultdict(list)
    for r in rows:
        by[r["kind"] + r["n"]].append(r)
    print("kind  n  LO_ps   R_ps   RAM_ps FF_ps  P(x.288,y.2)  P(x.288,y1.0)  change  P_fastmin..P_slowmax  nonxray")
    for k in sorted(by, key=lambda k: ("LBT".index(k[0]), int(k[1:]))):
        v = by[k]
        f = lambda c: st.median(float(r[c]) for r in v)
        p2, p10 = f("P_x288_y02"), f("P_x288_y10")
        print("%-4s %2d %6d %6d %6d %6d %13d %14d %6.1f%%  %8d..%-8d %s" % (
            k, len(v), f("lo_ps"), f("R_ps"), f("C_ps"), f("F_ps"), p2, p10, 100 * (p10 / p2 - 1),
            f("P_fastmin"), f("P_slowmax"), ",".join(r["ring"] for r in v if r["flag"] != "ok") or "-"))


def compare_gls(pred, gls):
    """event GLS periods against the linear terms at the same point (gls.tsv's group column; files written before
    2026-11-29 evening have none: group 0)"""
    P = {(int(r["g"]), int(r["b"])): r for r in read_tsv(pred)}
    worst = 0
    print("field  x      y     ring  kind  GLS_ps  walk_ps  diff")
    dead = 0
    for r in read_tsv(gls):
        g = int(r.get("group") or 0)
        t = P[(g, int(r["slot"]))]
        ring = "g%d.b%s" % (g, r["slot"])
        if r["field"] == "min":
            x = y = 0.0
        elif r["field"] == "max":
            x = y = 1.0
        else:
            x, y = float(r["x"]), float(r["y"])
        w = float(t["lo_ps"]) + x * float(t["R_ps"]) + y * (float(t["C_ps"]) + float(t["F_ps"]))
        if r["period_ps"] == "DEAD":
            d = float("inf")
            dead += 1
            print("%-5s %-6s %-5s %5s %-5s DEAD" % (r["field"], r["x"], r["y"], ring, t["kind"] + t["n"]))
        else:
            d = float(r["period_ps"]) - w
            print("%-5s %-6s %-5s %5s %-5s %7s %8.0f %+5.0f" % (r["field"], r["x"], r["y"], ring,
                                                               t["kind"] + t["n"], r["period_ps"], w, d))
        # the GLS mean period is an integer-ps average; the walk rounds per arc
        worst = max(worst, abs(d) - int(t["arcs"]))
    ok = worst <= 2
    print("GLS vs walk: %d ring-runs, %d DEAD; worst |diff| beyond 1 ps/arc: %.0f ps -> %s"
          % (len(read_tsv(gls)), dead, max(worst, 0) if not dead else float("inf"), "AGREE" if ok else "DISAGREE"))
    return 0 if ok else 1


def main():
    if len(sys.argv) > 2 and sys.argv[1] == "--gen-child":
        gen_child(sys.argv[2])
        return 0
    if sys.argv[1] == "--summary":
        summary(sys.argv[2])
        return 0
    if sys.argv[1] == "--compare-gls":
        return compare_gls(sys.argv[2], sys.argv[3])
    sdf = sys.argv[1]
    res, bad = load_all(sdf)
    for g, b, err in bad:
        print("# WALK FAILED grp[%d].ro[%d] (%s): %s" % (g, b, kind(g, b), err), file=sys.stderr)
    print("ring\tg\tb\tkind\tn\tlo_ps\tR_ps\tC_ps\tF_ps\tarcs\tncarry\tnf7\tflag\t"
          "P_x288_y02\tP_x288_y10\tP_fastmin\tP_slowmax")
    for (g, b), t in sorted(res.items()):
        k = kind(g, b)
        print("g%d.b%d\t%d\t%d\t%s\t%s\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%s\t%.0f\t%.0f\t%.0f\t%.0f" % (
            g, b, g, b, k[0], k[1:], t["lo"], t["R"], t["C"], t["F"], t["arcs"], t["ncarry"], t["nf7"],
            t["flag"], period(t, 0.288, 0.2, 0.2), period(t, 0.288, 1.0, 1.0),
            period(t, 0, 0, 0), period(t, 1, 1, 1)))
    rc = 1 if bad else 0
    if "--check-gen" in sys.argv:
        worst = 0
        for x, y in ((0.288, 0.2), (0.25, 1.0), (1.0, 0.5)):
            gp = gen_periods(sdf, x, y)
            for k, t in res.items():
                d = abs(gp.get(k, -10 ** 9) - period(t, x, y, y))
                worst = max(worst, d - t["arcs"])     # 0.5 ps rounding per arc, x2 for the period
        print("# check-gen: gen.py read_sdf vs linear terms, worst excess over 1 ps/arc: %.1f ps -> %s"
              % (worst, "OK" if worst <= 0 else "MISMATCH"), file=sys.stderr)
        rc = rc or (worst > 0)
    return rc


if __name__ == "__main__":
    sys.exit(main())
