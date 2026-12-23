#!/usr/bin/env python3
"""classpath.py TREE PNR OUT [--rows K,K] [--jobs N] -- Q-S6 of research's SIGNOFF_ASK: which arc class turns a row that
passes today's band-0.20 rule into one that fails with every arc at FAST_MAX (no guard)?

TREE  a research checkout with research/tools/signoff_audit.py (its run(): one audit in a fresh process).
PNR   a route dir: soak_routed.json, sizes.vh, soak_xray4.sdf (xray_delay.py WITH research's FAST_MAX patch), and
      soak_xray.sdf (the same without the comments; corner_sdf.py's input).
Writes OUT/<step>/soak.sdf and runs the audit on each with guards 1 / 0 (raw margins):
  S0     today's band-0.20 SDF exactly as corner_audit makes it (corner_sdf.py --band 0.20, --cell CARRY4=1,
         SELMUX2_1=1,SLICE_FFX=1 with CA_CELL_BAND=m36, --inst-rx chain:0.20). Checked byte for byte against
         corner_sdf.py's own output (S0_check).
  then one arc class at a time is moved to its FAST_MAX, in CLASSES order, cumulatively (C1, C1+C2, ...); the last
  step has every arc at FAST_MAX (= signoff_audit's FAST vertex "max", also run directly as VMAX). Each class is also
  moved alone from S0 (single_<class>), to see whether the effects add.
Prints, per row, the margin at every step. Untrusted Python."""
import argparse, collections, json, os, pathlib, re, subprocess, sys

RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FM = re.compile(r" ?/\* FAST_MAX (-?\d+) \*/")
CHAIN = re.compile(r"\.chain\.g\[\d+\]\.u$")
BAND = 0.20
# CA_CELL_BAND=m36 at band 0.20 (corner_sdf.py lines 116-123)
_s = (0.314 + 0.686 * BAND) / (0.314 + 0.686 * 0.2305)
CELLBAND = {"CARRY4": round((_s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + 0.025, 4),
            "SELMUX2_1": round((_s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + 0.025, 4),
            "SLICE_FFX": 1.0}
CLASSES = ["wire", "wire_chain", "io_chain", "io_lut", "io_CARRY4", "io_SELMUX2_1", "io_SLICE_FFX", "io_DSP48E1",
           "io_RAMB18E1", "io_other"]


def unesc(s):
    return s.replace("\\", "")


def pin_inst(p):
    return unesc(p).rpartition("/")[0]


def classify(kind, ct, inst, dst):
    if kind == "IC":
        return "wire_chain" if CHAIN.search(pin_inst(dst)) else "wire"
    if CHAIN.search(inst):
        return "io_chain"
    if ct.startswith("LUT") or ct == "SLICE_LUTX":
        return "io_lut"
    # prjxray's SDF names the hard blocks SITE_BEL (DSP48E1_DSP48E1, RAMB18E1_RAMB18E1)
    c = "io_" + ct.split("_")[0] if ct.startswith(("DSP48E1", "RAMB18E1")) else "io_" + ct
    return c if c in CLASSES else "io_other"


def band_of(cls, ct):
    if cls in ("wire", "wire_chain", "io_chain"):
        return BAND
    return CELLBAND.get(ct, BAND)


def write(xsdf4, out, fastmax_classes):
    """every arc at today's band value, except the classes in fastmax_classes at FAST_MAX"""
    n = collections.Counter()
    ct = inst = None
    with open(out, "w") as f:
        for ln in open(xsdf4):
            m = RE_CT.search(ln)
            if m:
                ct = m.group(1)
            m = RE_INST.search(ln)
            if m:
                inst = unesc(m.group(1))
            mi, mc = RE_IO.search(ln), RE_IC.search(ln)
            if mi or mc:
                cls = classify("IC" if mc else "IO", ct or "", inst or "", mc.group(2) if mc else "")
                fm = RE_FM.search(ln)
                tri = RE_TRI.search(ln)
                lo, hi = int(tri.group(1)), int(tri.group(3))
                if cls in fastmax_classes:
                    v = int(fm.group(1)) if fm else (lo if lo == hi == int(tri.group(2)) else None)
                    if v is None:
                        sys.exit("no FAST_MAX on " + ln)
                else:
                    b = band_of(cls, ct or "")
                    v = int(round(lo + b * (hi - lo)))
                ln = RE_TRI.sub("(%d:%d:%d)" % (v, v, v), ln)
                n[cls] += 1
            ln = RE_FM.sub("", ln)
            f.write(ln)
    return n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("tree", type=pathlib.Path)
    ap.add_argument("pnr", type=pathlib.Path)
    ap.add_argument("out", type=pathlib.Path)
    ap.add_argument("--rows", default="")
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--prefix", default="bridge_i.udut.")
    a = ap.parse_args()
    sys.path.insert(0, str(a.tree / "research" / "tools"))
    import signoff_audit as SO
    a.out.mkdir(parents=True, exist_ok=True)
    x4 = a.pnr / "soak_xray4.sdf"
    rj = (a.pnr / "soak_routed.json").resolve()
    steps = [("S0", [])]
    for i in range(len(CLASSES)):
        steps.append(("C%d_%s" % (i + 1, CLASSES[i]), CLASSES[:i + 1]))
    for c in CLASSES:
        steps.append(("single_" + c, [c]))
    jobs = {}
    counts = None
    for name, fm in steps:
        d = a.out / name
        d.mkdir(parents=True, exist_ok=True)
        n = write(x4, d / "soak.sdf", set(fm))
        counts = counts or n
        ln = d / "soak_routed.json"
        if ln.is_symlink() or ln.exists():
            ln.unlink()
        ln.symlink_to(rj)
        jobs[name] = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": a.prefix, "osc": [],
                      "sdf": str(d / "soak.sdf"), "log": str(d / "log")}
    print("arcs per class:", dict(counts))
    # S0 against corner_sdf.py's own output (today's soak.sdf)
    chk = a.out / "S0_check"
    chk.mkdir(exist_ok=True)
    env = {**os.environ, "CA_CELL_BAND": "m36"}
    r = subprocess.run([sys.executable, str(a.tree / "research" / "tools" / "corner_sdf.py"), str(a.pnr / "soak_xray.sdf"),
                        str(rj), str(chk / "soak.sdf"), "--band", "0.2", "--cell", "CARRY4=1,SELMUX2_1=1,SLICE_FFX=1",
                        "--inst-rx", r"\.chain\.g\[\d+\]\.u$:0.20"], env=env, stdout=subprocess.PIPE, text=True)
    (chk / "corner_sdf.log").write_text(r.stdout)
    A_ = [l for l in open(chk / "soak.sdf") if "PROGRAM" not in l]
    B_ = [l for l in open(a.out / "S0" / "soak.sdf") if "PROGRAM" not in l]
    ndiff = sum(1 for x, y in zip(A_, B_) if x != y) + abs(len(A_) - len(B_))
    print("S0 vs corner_sdf.py's band-0.20 SDF (m36, chains 0.20), PROGRAM line aside: %s (%d lines differ of %d)"
          % ("IDENTICAL" if ndiff == 0 else "DIFFERS", ndiff, len(A_)))
    # the FAST vertex "max" exactly as signoff_audit writes it
    vd = a.out / "VMAX"
    vd.mkdir(exist_ok=True)
    SO.write_corner(str(x4), vd / "soak.sdf", "fmax", "fmax")
    ln = vd / "soak_routed.json"
    if not ln.exists():
        ln.symlink_to(rj)
    jobs["VMAX"] = {**jobs["S0"], "sdf": str(vd / "soak.sdf"), "log": str(vd / "log")}
    # today's rule on S0 (guards 0.90 / 1.10 / 3 % + 50), for the comparison with research's today_0.20 column
    jobs["S0_today"] = {**jobs["S0"], "a_frac": 0.03, "a_min": 50, "glo": 0.90, "ghi": 1.10,
                        "log": str(a.out / "S0" / "log_today")}
    import concurrent.futures as cf
    names = list(jobs)
    with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        res = dict(zip(names, ex.map(SO.run, [jobs[k] for k in names])))
    want = [k for k in a.rows.split(",") if k]
    table = {}
    for k in names:
        cons = res[k]["cons"]
        keys = want or sorted(c for c in cons if cons[c]["margin"] is not None)
        table[k] = {c: cons[c]["margin"] for c in keys if c in cons}
    (a.out / "margins.json").write_text(json.dumps(table, indent=1, sort_keys=True))
    rows = want or sorted(set().union(*(set(v) for v in table.values())))
    for row in rows:
        print("row %s" % row)
        prev = None
        for k in names:
            v = table[k].get(row)
            d = "" if (prev is None or v is None or not k.startswith("C")) else "  (%+d)" % (v - prev)
            print("  %-22s %8s%s" % (k, v, d))
            if k.startswith("C") or k == "S0":
                prev = v


if __name__ == "__main__":
    main()
