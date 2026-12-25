#!/usr/bin/env python3
"""corner_sdf.py XRAY_SDF ROUTED_JSON OUT_SDF [--band B] [--cell CT=b,...] [--inst-rx REGEX:b ...] [--inst-file FILE:b]
-- the prjxray SDF of one route collapsed to ONE delay corner, every triple written v:v:v.

    # the full-stack gate's worst case (PROGRAM item 1): chains 0.21, CARRY4/F7F8/FF SLOW_MAX, the rest 0.288
    python3 research/tools/corner_sdf.py pnr/soak_xray.sdf pnr/soak_routed.json corner/soak.sdf \\
        --band 0.288 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1 --inst-rx '\\.chain\\.g\\[\\d+\\]\\.u$:0.21'
    # FAST_MIN everywhere
    python3 research/tools/corner_sdf.py pnr/soak_xray.sdf pnr/soak_routed.json corner/soak.sdf --band 0

XRAY_SDF is cells/gls/fid/xray_delay.py's output: nextpnr instance names, every triple FAST_MIN:SLOW_MIN:SLOW_MAX.
Each arc gets  v = round(FAST_MIN + b * (SLOW_MAX - FAST_MIN))  with the band b chosen EXACTLY as cells/gls/gen.py
(GLS_SDF_FIELD=band) chooses it -- see gen.py's tri() and read_sdf():

  * IOPATH of an instance listed by --inst-rx / --inst-file: that instance's band (wins over --cell);
  * else IOPATH of a cell type named in --cell: that type's band (gen.py's GLS_SDF_BAND_CELL);
  * INTERCONNECT whose DESTINATION instance is listed: that band (gen.py: "every INTERCONNECT arc INTO them");
  * everything else, INTERCONNECT included (gen.py never applies the cell band to a wire): --band.

gen.py reads only the first triple of a line; both rise and fall triples are collapsed here with the same band, so a
reader of either column sees this corner.  SETUPHOLD keeps its first (FAST_MIN) value, which is what gen.py reads.

The instance band in the full stack is a GLS_SDF_BAND_INST file of BELs (research/tools/band_inst_list.py), because
the full-stack netlist is decoded from the bits and named by BEL.  Each bd_delay chain cell is one BEL (a 6LUT and a
5LUT are separate BELs in fasm2net), so matching the same regex on nextpnr's cell names selects the same arcs.  ROUTED_JSON
checks that: every --inst-rx cell must have a NEXTPNR_BEL and be in the SDF, and --inst-file entries may be BELs (as in
pnr/chains.band), mapped back to cells through NEXTPNR_BEL.  A listed instance missing from the SDF is an error, as in
gen.py.

Self-check printed: arcs moved per class (instance band IOPATH / INTERCONNECT, each cell type, default), and the count
of instances listed vs found -- compare with the GLS_SDF_BAND_INST / GLS_SDF_BAND_CELL lines of a full-stack
generate.log (those count the decoded netlist, whose interconnect is split differently, so INTERCONNECT counts differ;
IOPATH counts per cell type should be close).
"""
import argparse, collections, json, os, re, sys

RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(")
RE_SH = re.compile(r"\(SETUPHOLD\s")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")


def unesc(s):
    return re.sub(r"\\(.)", r"\1", s)


def parse_args(argv):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("xray_sdf")
    ap.add_argument("routed_json")
    ap.add_argument("out_sdf")
    ap.add_argument("--band", type=float, default=0.288)
    ap.add_argument("--cell", default="", help="CELLTYPE=b[,CELLTYPE=b...] (IOPATH only)")
    ap.add_argument("--inst-rx", action="append", default=[], help="REGEX:b on nextpnr cell names (repeatable)")
    ap.add_argument("--inst-file", action="append", default=[],
                    help="FILE[:b] -- lines 'NAME band' (BEL or cell name); :b overrides the file's band")
    return ap.parse_args(argv)


def inst_bands(a):
    """{nextpnr cell name: band} from --inst-rx / --inst-file, checked against the routed JSON."""
    cells = list(json.load(open(a.routed_json))["modules"].values())[0]["cells"]
    by_bel = {}
    for n, c in cells.items():
        bel = c.get("attributes", {}).get("NEXTPNR_BEL")
        if bel:
            by_bel.setdefault(bel, []).append(n)
    out = {}
    for spec in a.inst_rx:
        rx, _, b = spec.rpartition(":")
        r = re.compile(rx)
        hit = [n for n in cells if r.search(n)]
        if not hit:
            sys.exit("corner_sdf: --inst-rx %r matches no cell" % rx)
        for n in hit:
            if not cells[n].get("attributes", {}).get("NEXTPNR_BEL"):
                sys.exit("corner_sdf: %s has no NEXTPNR_BEL" % n)
            out[n] = float(b)
    for spec in a.inst_file:
        path, b = spec, None
        m = re.match(r"^(.*):([0-9.]+)$", spec)
        if m:
            path, b = m.group(1), float(m.group(2))
        for ln in open(path):
            if not ln.strip() or ln.startswith("#"):
                continue
            name, v = ln.split()
            v = b if b is not None else float(v)
            names = by_bel.get(name) or ([name] if name in cells else None)
            if not names:
                sys.exit("corner_sdf: %s in %s is neither a BEL nor a cell of %s" % (name, path, a.routed_json))
            for n in names:
                out[n] = v
    return out


def collapse(line, band):
    def f(m):
        lo, hi = int(m.group(1)), int(m.group(3))
        v = int(round(lo + band * (hi - lo)))
        return "(%d:%d:%d)" % (v, v, v)
    return RE_TRI.sub(f, line)


def main(argv=None):
    a = parse_args(sys.argv[1:] if argv is None else argv)
    cellband = {k: float(v) for k, v in (kv.split("=") for kv in filter(None, a.cell.split(",")))}
    # CA_CELL_BAND=m36 (opt-in, 2026-11-29; unset: --cell exactly as given): a CARRY4 / SELMUX2_1 band that --cell names
    # is replaced by board item 36's at this corner's --band -- the top of research/tools/corner/bench_gate_m36.sh's
    # range there: item 36's point (x0 0.2305, CARRY4 0.365, F7 0.32) carried to --band by one ring delay scale (rho
    # 0.314; CARRY4 rho 0.30, F7 0.296), + 0.025. At the sizing rule's two corners: 0.20 -> CARRY4 0.355, F7 0.312;
    # 0.31 -> 0.482, 0.431 (was 1.0, "never measured"). Read here, not in corner_audit.py, so the farm's rule memo keys
    # (auto_size.sh rck_key: corner_audit.py's git id, the CA_ environment) change only for a run that sets it.
    cb = os.environ.get("CA_CELL_BAND", "")
    if cb == "m36":
        s = (0.314 + 0.686 * a.band) / (0.314 + 0.686 * 0.2305)
        top = {"CARRY4": (s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + 0.025,
               "SELMUX2_1": (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + 0.025}
        for k, v in top.items():
            if k in cellband:
                cellband[k] = round(v, 4)
    elif cb:
        sys.exit("corner_sdf: CA_CELL_BAND=%s: unknown (m36 or unset)" % cb)
    # CA_RAM_BAND=m50 (opt-in, 2026-11-29 evening; unset: --cell exactly as given): a RAMB18E1 / SLICE_FFX band that
    # --cell names is replaced by board item 50's (claude/board results/2026-11-29-item50-ram-ff-band: RAMB18 CLK -> DO,
    # write-first, y 0.30 +- 0.01 on both routes; slice FF C -> Q 0.36 / 0.46 +- 0.04; LUT-only rings x0 0.2285) with a
    # guard, carried to this corner's --band by one ring delay scale (rho 0.314, as m36) at each class's own rho (RAMB
    # 585 / 2454, FF 102 / 322): RAMB at y 0.40 (0.30 + 0.10: the read path is not what item 50 timed; formal A79 / A81
    # prove T_CO priced at y_r keeps margin while the reads' true y <= y_r + 0.28), FF at 0.52 (the routes' band's top).
    # At the rule's corners: 0.20 -> RAMB 0.370 (CLK -> DO 1277 ps), FF 0.479; 0.31 -> RAMB 0.485 (1491 ps), FF 0.637.
    # (Was 1.0 at every corner: 2454 ps.) cells/verify/tighten.py's rule C reads its T_CO from this SDF only with
    # BD_RAM_TCO_SDF=1 (research/data/ramband/); without it rule C keeps 2454 and only the RAM / FF arcs move.
    rb = os.environ.get("CA_RAM_BAND", "")
    if rb == "m50":
        s50 = (0.314 + 0.686 * a.band) / (0.314 + 0.686 * 0.2285)
        def carry(y0, rho):
            return round(max(0.0, (s50 * (rho + y0 * (1 - rho)) - rho) / (1 - rho)), 4)
        for k, v in (("RAMB18E1_RAMB18E1", carry(0.40, 585.0 / 2454.0)), ("SLICE_FFX", carry(0.52, 102.0 / 322.0))):
            if k in cellband:
                cellband[k] = v
    elif rb:
        sys.exit("corner_sdf: CA_RAM_BAND=%s: unknown (m50 or unset)" % rb)
    ib = inst_bands(a)
    # CA_CHAIN_BAND_REL=D (opt-in, 2026-11-29; unset: the --inst-rx / --inst-file bands as given): every per-instance band
    # (the sizing rule's delay chains) is put at --band - D instead, so the chains sit D below the rest at EVERY corner
    # of the rule rather than at one fixed band (auto_size.sh's rule(): chains at 0.20 against the rest at 0.20 and at
    # 0.31). For the lead of research/JOURNAL.md 2026-11-29 05:36: if BOARD-QUEUE item 48 says August's ring / kernel gap
    # was the sessions', chains and LUT + wire share one band within a session (that night: within ~0.005), and the
    # fixed split over-guards every matched delay by ~14 % in delay. Read here, like CA_CELL_BAND, so only a run that
    # sets it changes (its value is in the rule memo key through the CA_ environment).
    rel = os.environ.get("CA_CHAIN_BAND_REL", "")
    if rel:
        ib = {n: max(0.0, round(a.band - float(rel), 4)) for n in ib}
    n = collections.Counter()
    seen_inst = set()
    ct = inst = None
    out = []
    for line in open(a.xray_sdf):
        m = RE_CT.search(line)
        if m:
            ct = m.group(1)
        m = RE_IC.search(line)
        if m:
            dst = unesc(m.group(2)).rpartition("/")[0]
            if dst in ib:
                band, cls = ib[dst], "INTERCONNECT into listed instance (%g)" % ib[dst]
            else:
                band, cls = a.band, "INTERCONNECT default (%g)" % a.band
            n[cls] += 1
            out.append(collapse(line, band))
            continue
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1))
            if inst in ib:
                seen_inst.add(inst)
            out.append(line)
            continue
        if RE_IO.search(line):
            if inst in ib:
                band, cls = ib[inst], "IOPATH listed instance (%g)" % ib[inst]
            elif ct in cellband:
                band, cls = cellband[ct], "IOPATH %s (%g)" % (ct, cellband[ct])
            else:
                band, cls = a.band, "IOPATH default (%g)" % a.band
            n[cls] += 1
            out.append(collapse(line, band))
            continue
        if RE_SH.search(line):
            n["SETUPHOLD (FAST_MIN, as gen.py)"] += 1
            out.append(RE_TRI.sub(lambda m: "(%s:%s:%s)" % ((m.group(1),) * 3), line))
            continue
        if RE_TRI.search(line):
            sys.exit("corner_sdf: a delay triple on a line this tool does not know: %r" % line[:120])
        out.append(line)
    missing = set(ib) - seen_inst
    if missing:
        sys.exit("corner_sdf: %d listed instance(s) not in the SDF (e.g. %s) -- wrong naming?"
                 % (len(missing), sorted(missing)[:3]))
    with open(a.out_sdf, "w") as f:
        f.writelines(out)
    print("corner_sdf: %s -> %s" % (a.xray_sdf, a.out_sdf))
    print("  band %g, cells %s, %d instance(s) listed (%s), all in the SDF"
          % (a.band, cellband or "none", len(ib), ", ".join(sorted({"%g" % v for v in ib.values()})) or "-"))
    for k in sorted(n):
        print("  %-48s %6d arcs" % (k, n[k]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
