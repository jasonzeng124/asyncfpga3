#!/usr/bin/env python3
"""edit_sdf.py KIND IN OUT [JSON] -- one negative-control edit of a routed.sdf (fasm2net line forms) or annot.sdf
(gen.py's forms); prints what it changed (line numbers are IN's)."""
import sys, re, json
kind, src, dst = sys.argv[1:4]
L = open(src).read().split("\n")
cells = json.load(open(sys.argv[4]))["modules"]["top"]["cells"] if len(sys.argv) > 4 else {}
def say(i, new=None):
    print("%s: line %d: %s%s" % (kind, i + 1, L[i].strip()[:140], ("  ->  " + new.strip()[:140]) if new is not None else "  (deleted)"))
def first_cell(ct, need=None):
    """index of the CELL line of the first cell of type ct whose block has an IOPATH line matching need"""
    for i, l in enumerate(L):
        if l.startswith('  (CELL (CELLTYPE "%s")' % ct):
            j = i + 1
            while not L[j].startswith("  (CELL") and L[j] != ")":
                if need is None or re.search(need, L[j]):
                    return i, j
                j += 1
    raise SystemExit("no %s cell" % ct)
def ic_line(rx):
    for i, l in enumerate(L):
        if l.lstrip().startswith("(INTERCONNECT") and re.search(rx, l):
            return i
    raise SystemExit("no INTERCONNECT %s" % rx)
out = list(L)
if kind == "missing_instance":          # routed: a LUT cell's INSTANCE renamed to a cell routed.json does not have
    i, _ = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    new = re.sub(r"\(INSTANCE SLICE_X", "(INSTANCE SLICE_Q", L[i]); say(i, new); out[i] = new
elif kind == "celltype":                # routed: a LUT cell's CELLTYPE changed
    i, _ = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    new = L[i].replace('"SLICE_LUTX"', '"CARRY4"'); say(i, new); out[i] = new
elif kind == "missing_port":            # routed: an IOPATH from a pin the LUT does not have
    i, j = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    new = re.sub(r"IOPATH A\d O6", "IOPATH A9 O6", L[j]); say(j, new); out[j] = new
elif kind == "no_path":                 # routed: an FF arc from a pin that exists but has no path (SR -> Q)
    i, j = first_cell("SLICE_FFX", r"IOPATH CK Q")
    new = L[j].replace("IOPATH CK Q", "IOPATH SR Q"); say(j, new); out[j] = new
elif kind == "iopath_dropped":          # routed: one LUT IOPATH deleted (an arc the LUT's function needs)
    i, j = first_cell("SLICE_LUTX", r"IOPATH A\d O6"); say(j); del out[j]
elif kind == "ic_dropped":              # routed: one INTERCONNECT into a LUT input deleted
    i = ic_line(r" SLICE_X\d+Y\d+/[A-D]6LUT/A[1-5] "); say(i); del out[i]
elif kind == "ic_missing_target":       # routed: an INTERCONNECT's destination renamed to a cell that does not exist
    i = ic_line(r" SLICE_X\d+Y\d+/[A-D]6LUT/A[1-5] ")
    p = L[i].split(); p[2] = re.sub(r"^SLICE_X", "SLICE_Q", p[2]); new = "        " + " ".join(p); say(i, new); out[i] = new
elif kind == "ic_dup":                  # routed: a second INTERCONNECT into the same pin, 500 ps slower
    i = ic_line(r" SLICE_X\d+Y\d+/[A-D]6LUT/A[1-5] ")
    m = re.search(r"\((\d+):(\d+):(\d+)\)", L[i]); a = [int(x) + 500 for x in m.groups()]
    new = re.sub(r"\(\d+:\d+:\d+\)", "(%d:%d:%d)" % tuple(a), L[i]); out.insert(i + 1, new); print("%s: after line %d inserted: %s" % (kind, i + 1, new.strip()))
elif kind == "negative":                # routed: a LUT arc with a negative delay
    i, j = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    new = re.sub(r"\(\d+:\d+:\d+\)", "(-50:-50:-50)", L[j]); say(j, new); out[j] = new
elif kind == "edge_iopath":             # routed: an FF arc written with an edge
    i, j = first_cell("SLICE_FFX", r"IOPATH CK Q")
    new = L[j].replace("IOPATH CK Q", "IOPATH (posedge CK) Q"); say(j, new); out[j] = new
elif kind == "cond":                    # routed: a LUT arc under COND (999 ps)
    i, j = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    m = re.search(r"IOPATH (A\d) O6", L[j])
    new = "        (COND A6 (IOPATH %s O6 (999:999:999) (999:999:999)))" % m.group(1); say(j, new); out[j] = new
elif kind == "empty_triple":            # routed: a LUT arc with empty triples
    i, j = first_cell("SLICE_LUTX", r"IOPATH A\d O6")
    new = re.sub(r"\(\d+:\d+:\d+\)", "(::)", L[j]); say(j, new); out[j] = new
elif kind == "tc_other":                # routed: a SETUP check (not SETUPHOLD) added to an FF
    i, j = first_cell("SLICE_FFX", r"SETUPHOLD")
    new = "      (SETUP (posedge D) (posedge CK) (500:500:500))"; out.insert(j, new); print("%s: before line %d inserted: %s" % (kind, j + 1, new.strip()))
elif kind == "sh_dropped":              # routed: every SETUPHOLD of one FF deleted (its TIMINGCHECK block kept empty)
    i, j = first_cell("SLICE_FFX", r"SETUPHOLD")
    k = j; dl = []
    while L[k].lstrip().startswith("(SETUPHOLD"):
        dl.append(k); k += 1
    for k in reversed(dl):
        say(k); del out[k]
# ---- annot.sdf (gen.py's rewrite: what iverilog's gate reads)
elif kind == "a_missing_instance":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "SLICE_LUTX") (INSTANCE c_'))
    new = re.sub(r"INSTANCE c_\d+", "INSTANCE c_999999", L[i]); say(i, new); out[i] = new
elif kind == "a_celltype":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "SLICE_LUTX") (INSTANCE c_'))
    new = L[i].replace('"SLICE_LUTX"', '"CARRY4"'); say(i, new); out[i] = new
elif kind == "a_missing_port":
    i = next(i for i, l in enumerate(L) if re.match(r"^      \(IOPATH A\d O6 ", l))
    new = re.sub(r"IOPATH A\d O6", "IOPATH A9 O6", L[i]); say(i, new); out[i] = new
elif kind == "a_syntax":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "ICBUF")'))
    new = L[i][:-1]; say(i, new); out[i] = new
elif kind == "a_negative":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "ICBUF")'))
    new = re.sub(r"\(\d+:\d+:\d+\)", "(-50:-50:-50)", L[i]); say(i, new); out[i] = new
elif kind == "a_pulse":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "ICBUF")'))
    new = re.sub(r"\((\d+):\d+:\d+\)", r"((\1) (5))", L[i]); say(i, new); out[i] = new
elif kind == "a_timingcheck":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "SLICE_FFX")'))
    new = "    (TIMINGCHECK (SETUPHOLD (posedge D) (posedge CK) (5000:5000:5000) (5000:5000:5000)))"
    out.insert(i + 1, new); print("%s: after line %d inserted: %s" % (kind, i + 1, new.strip()))
elif kind == "a_star":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "ICBUF")'))
    new = re.sub(r"INSTANCE ic_\d+", "INSTANCE *", L[i]); say(i, new); out[i] = new
elif kind == "a_fourvals":
    i = next(i for i, l in enumerate(L) if l.startswith('  (CELL (CELLTYPE "ICBUF")'))
    m = re.search(r"\((\d+):\d+:\d+\)", L[i]); v = m.group(1)
    new = re.sub(r"\(IOPATH I O .*", "(IOPATH I O (%s) (%s) (%s) (%s)))))" % (v, v, v, v), L[i]); say(i, new); out[i] = new
elif kind == "a_cond":
    i = next(i for i, l in enumerate(L) if re.match(r"^      \(IOPATH A\d O6 ", l))
    m = re.match(r"^      \(IOPATH (A\d) O6 \((\d+)", L[i])
    new = "      (COND A6 (IOPATH %s O6 (%s:%s:%s) (%s:%s:%s)))" % ((m.group(1),) + (m.group(2),) * 6); say(i, new); out[i] = new
else:
    raise SystemExit("kind?")
open(dst, "w").write("\n".join(out))
