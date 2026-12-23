#!/usr/bin/env python3
"""annot_gate.py WORK NETLIST [CLASS_TSV] -- the SDF annotation gate on the compiled simulator's side (helper gen_annot,
2026-12-22): every arc of the route's SDF is either PLACED in the netlist the generator simulates, or NAMED and refused.
It replaces iverilog's $sdf_annotate gate (cells/gls/tb_gate.v: gate.vvp, "ANNOTATE_DONE with no SDF warning or error",
CLAUDE.md) in research/tools/dyn38/gls38.sh and research/tools/eventgraph/bench_gate.sh GATE_ANNOTATE=1.

  WORK      gen.py's directory: routed.sdf (the SDF gen.py read), routed.json, names.map, annot.sdf (gen.py's rewrite,
            what iverilog's gate annotated)
  NETLIST   the netlist the generator simulates: WORK/netlist_baked.v (Dynamatic, gls38.sh) or the split
            netlist_split.v (ours, bench_gate.sh)
  CLASS_TSV gsplit.py's NETLIST.class.tsv (split netlist only): cells of class `interior` are simulated at the cycle level
            (gsplit), so their arcs, and the interconnect into them, are accounted as CYCLE LEVEL (iverilog's split gate
            cut them from annot.sdf the same way: cells/gls/ps/gsplit_sdf.py)

Output (stdout; the callers write it to annotate.log, so the old checks read it unchanged): one line per refused arc,
  SDF WARNING: <file>:<line>: <class>: <what> -- <why>
(at most 50 per class, then one "... N more" line), one "unused (named, not refused): ..." line per accounted-unused
class below, a summary line "GENANNOT DONE|REFUSED: ...", and "ANNOTATE_DONE" last when the gate ran to the end (a crash
prints no ANNOTATE_DONE, as a vvp crash did not).  Exit 0: every arc placed or accounted; 1: refusals; 2: usage.

What is checked (the classes; research/data/speed/gen/annot/README.md has the iverilog 12 comparison):
 A. the route's SDF (routed.sdf), line by line, in the forms fasm2net.py / xray_delay.py write; any other line is refused
    (`unparsed`: an edge-qualified, COND / CONDELSE, single-value, empty, decimal or negative IOPATH / INTERCONNECT, a
    TIMINGCHECK other than SETUPHOLD, INCREMENT, PATHPULSE ...: gen.py's regexes drop or misread every one of them).
 B. per IOPATH: the CELL's INSTANCE is a cell of routed.json (`missing-instance`), its CELLTYPE is that cell's type
    (`celltype`), the arc has a parameter in the generator's model of that cell (`no-path`: LUT A1-A6 -> its driven
    output (A1-A5 for O5), F7/F8 D0/D1/S0 -> OUT, the 52 CARRY4 arcs, FF CK -> Q, latch CK -> Q, BUFG I0 -> O, DSP48E1
    group -> group of the model, RAMB18 CLKARDCLK -> DOADO / DOPADOP), annot.sdf carries it on the renamed cell
    (`not-annotated`), and the NETLIST instance has that parameter at annot.sdf's number (`value`; DSP / RAM: the
    group's largest, as gen.py bakes it).  A cell absent from NETLIST is refused (`not-simulated`) unless CLASS_TSV
    says interior (cycle level).
 C. per INTERCONNECT: its source is an output pin and its destination an input pin of routed.json cells, on one net
    (`interconnect-ends`); one per destination pin (`interconnect-dup`); names.map's ICBUF for it is in NETLIST with
    D = annot.sdf's number, its input on the source's net and its output read by the destination pin
    (`interconnect-unplaced`), else cycle level (destination interior), or accounted `unused` when a constant
    (PSEUDO_VCC / GND) drives a pin the cell's model has no port for (RAMB18 ADDR*TIEHIGH*, REGCE*, RSTREG*, RSTRAMB,
    WEBWE4-7: an ICBUF that drives nothing, in vvp's run as here).  Every input pin of every NETLIST cell is
    driven through an ICBUF or a constant (`no-interconnect`: gen.py wires a connected pin with no INTERCONNECT to the
    raw net, i.e. with zero wire delay), and every ICBUF output has a reader (`interconnect-dangling`).
 D. per SETUPHOLD: a slice FF's TSU / THD = the largest setup / hold of its checks (first column, as gen.py takes it);
    a RAMB18's TSU_<class> / THD_<class> = the largest of the class (gen.py's RAM_SH_CLASS, port B's only for a port-B
    cell; a port-B-off RAM's port B checks are accounted `unused` -- gen.py proves ENBWREN constant 0 there); a latch's
    checks (against CK) are accounted `unused`: prims.v's SLICE_LATX has no setup / hold check in any build, so vvp's
    run never checked them either (gen.py drops them); any other cell or pin: `no-check`.  Completeness: every slice
    FF has CK -> Q and at least one SETUPHOLD, every latch CK -> Q, every BUFG I0 -> O, and every NETLIST LUT output has
    an arc from each driven pin its INIT depends on (pins a constant drives fixed at its value) (`no-arc` / `no-check`).
 E. annot.sdf as iverilog's annotator reads it: every CELL's INSTANCE is a NETLIST instance or an interior cell
    (`missing-instance`), its CELLTYPE is that instance's module (`celltype`), every IOPATH matches a specify path of
    that module in cells/gls/prims.v as gate.vvp compiles it (no GLS_FID, no GLS_TRANSPORT_IC; an IOPATH without an
    edge matches any edge, with one only that edge: `no-path`), the numbers are unsigned integers in one or three
    columns, at most one delay value per transition (`malformed`), and every annot.sdf arc comes from a routed.sdf arc
    (`not-from-route`).  An empty or missing annot.sdf, or no CELL at all, is refused (`malformed`).
"""
import sys, os, re, json, collections

HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(R, "cells", "gls"))
import netparse  # noqa: E402  (the generator's own netlist reading)
import ext       # noqa: E402
_argv = sys.argv
sys.argv = [sys.argv[0]]
import gen       # noqa: E402  (cells/gls/gen.py: its port names, DSP groups and RAM check classes; main() is not run)
sys.argv = _argv

MAXSHOW = 50


class Refusals:
    def __init__(self):
        self.n = collections.Counter()
        self.lines = []

    def __call__(self, cls, where, what):
        self.n[cls] += 1
        if self.n[cls] <= MAXSHOW:
            self.lines.append("SDF WARNING: %s: %s: %s" % (where, cls, what))

    def flush(self):
        for l in self.lines:
            print(l)
        for c, k in sorted(self.n.items()):
            if k > MAXSHOW:
                print("SDF WARNING: %s: ... %d more (%d in all)" % (c, k - MAXSHOW, k))


def prims_specify(path):
    """{module: set of (edge or '', in, out)} -- the specify paths gate.vvp has (cells/gls/prims.v with no define)"""
    out = collections.defaultdict(set)
    keep, stack, mod, txt = True, [], None, []
    for l in open(path):
        s = l.strip()
        m = re.match(r"`(ifdef|ifndef)\s+(\w+)", s)
        if m:
            on = (m.group(1) == "ifndef")      # no macro is defined for the gate build
            stack.append((keep, on))
            keep = keep and on
            continue
        if s.startswith("`else"):
            outer, on = stack[-1]
            stack[-1] = (outer, not on)
            keep = outer and not on
            continue
        if s.startswith("`endif"):
            keep = stack.pop()[0]
            continue
        if not keep:
            continue
        s = re.sub(r"//.*", "", s)
        m = re.match(r"module\s+(\w+)", s)
        if m:
            mod = m.group(1)
            out.setdefault(mod, set())
        if mod:
            txt.append((mod, s))
        if s.startswith("endmodule"):
            mod = None
    body = collections.defaultdict(str)
    for mod, s in txt:
        body[mod] += " " + s
    for mod, b in body.items():
        for sp in re.findall(r"\bspecify\b(.*?)\bendspecify\b", b):
            for st in sp.split(";"):
                m = re.match(r"\s*\(\s*(posedge|negedge)?\s*([\w\s,]+?)\s*([=*])>\s*\(?\s*([\w\s,]+?)\s*(?:[+-]?:\s*\w+\s*)?\)?\s*\)\s*=",
                             st)
                if not m:
                    continue
                ins = [x.strip() for x in m.group(2).split(",")]
                outs = [x.strip() for x in m.group(4).split(",")]
                for a in ins:
                    for z in outs:
                        out[mod].add((m.group(1) or "", a, z))
    return out


# ---- routed.sdf line forms (fasm2net.py's re-key of xray_delay.py's SDF; its INTERCONNECT lines carry no closing paren)
TRI = r"\((\d+):(\d+):(\d+)\)"
STRI = r"\((-?\d+):(-?\d+):(-?\d+)\)"
RX_R = [
    ("hdr", re.compile(r'^\(DELAYFILE$|^  \((SDFVERSION|DESIGN|VENDOR|PROGRAM) "[^"]*"\)$|^  \(DIVIDER /\)$|^  \(TIMESCALE 1ps\)$')),
    ("cell", re.compile(r'^  \(CELL \(CELLTYPE "(\w+)"\) \(INSTANCE ([^\s()]*)\)$')),
    ("delay", re.compile(r"^    \(DELAY \(ABSOLUTE$")),
    # cells/gls/fid/xray_delay.py (since 0647ce6577) appends each IOPATH / INTERCONNECT's FAST_MAX as a block comment,
    # "...) /* FAST_MAX 140 */"; fasm2net's copy of an INTERCONNECT adds one more ")" after it (and its uncommented copy
    # drops the line's own ")").  These tails carry no delay the generator reads (gen.py read_sdf takes the three
    # columns), so they are accepted here; anything else after the line's ")" is still unparsed.
    ("io", re.compile(r"^        \(IOPATH (\w+) (\w+) %s %s\)(?: /\* FAST_MAX -?\d+ \*/)?$" % (TRI, TRI))),
    ("ic", re.compile(r"^        \(INTERCONNECT (\S+) (\S+) %s %s(?:\)?|\) /\* FAST_MAX -?\d+ \*/\)?)$" % (TRI, TRI))),
    ("dclose", re.compile(r"^    \)\)$")),
    ("tc", re.compile(r"^    \(TIMINGCHECK$")),
    ("sh", re.compile(r"^      \(SETUPHOLD \((posedge|negedge) (\w+)\) \((posedge|negedge) (\w+)\) %s %s\)$" % (STRI, STRI))),
    ("tclose", re.compile(r"^    \)$")),
    ("cclose", re.compile(r"^  \)$")),
    ("fclose", re.compile(r"^\)$")),
]


def lut_slot(c, a, z):
    if z not in ("O5", "O6") or not re.fullmatch(r"A[1-6]", a):
        return None, "not a LUT input -> output arc"
    if z == "O5" and a == "A6":
        return None, "A6 -> O5 (A6 selects between the halves; the O5 half has no A6 arc)"
    if not c["connections"].get(z):
        return None, "arc to %s, an output this cell does not drive" % z
    return "T%s%s" % (a, z), None


def slot(c, ct, a, z):
    """(parameter name in the generator's model, None) or (None, why)"""
    t = c["type"]
    if t == "SLICE_LUTX":
        return lut_slot(c, a, z)
    if t == "SELMUX2_1":
        a2 = gen.PORT_RENAME.get((t, a), a)
        if a2 in ("D0", "D1", "S0") and z == "OUT":
            return "T%sOUT" % a2, None
        return None, "not a D0 / D1 / S0 -> OUT arc"
    if t == "CARRY4":
        p = "T%s%s" % (a, z)
        return (p, None) if p in netparse.CARRY_DEF else (None, "not one of the model's 52 CARRY4 arcs")
    if t == "SLICE_FFX":
        if (a, z) == ("CK", "Q"):
            return "TCKQ", None
        latch = c.get("attributes", {}).get("X_ORIG_TYPE") in ("LDCE", "LDPE")
        return None, ("a latch's model has only CK -> Q (TCKQ)" if latch else "a slice FF has only CK -> Q (TCKQ)")
    if t == "BUFGCTRL":
        return ("TI0O", None) if (a, z) == ("I0", "O") else (None, "the BUFG model has only I0 -> O")
    if t == gen.DSP_T:
        ga, gz = gen.dsp_group(a), gen.dsp_group(z)
        p = "T%s_%s" % (ga, gz)
        return (p, None) if ga and gz and p in ext.DSP_DLY else (None, "no DSP48E1 group arc %s -> %s in the model" % (ga, gz))
    if t == gen.RAM_T:
        if a == "CLKARDCLK" and re.fullmatch(r"DOADO\d+", z):
            return "TCLK_DO", None
        if a == "CLKARDCLK" and re.fullmatch(r"DOPADOP\d", z):
            return "TCLK_DOP", None
        return None, "the RAMB18 model has only CLKARDCLK -> DOADO / DOPADOP"
    return None, "a %s has no delay in the model" % t


def modelled_ports(c):
    """the bel pins gen.py connects on this cell's model instance (PORT_ORDER, port B's, a DSP's register / S8 pins)"""
    t = c["type"]
    if t == gen.RAM_T and gen.ram_portb(c):
        return set(gen.PORT_ORDER_2P)
    if t == gen.DSP_T:
        return set(gen.PORT_ORDER[t]) | set(gen._dsp_pins(gen.DSP_REG_IN + gen.DSP_EXT_IN + gen.DSP_EXT_OUT))
    return set(gen.PORT_ORDER.get(t, ()))


def parse_netlist(path):
    """{instance: (type, params, ports)} of `module top` (netparse's instance regexes; stops at gsplit's cycle model)"""
    inst = {}
    on = False
    for l in open(path):
        if not on:
            on = l.startswith("module top")
            continue
        if l.startswith("  function gs_lut6") or l.startswith("endmodule"):
            break
        if l.startswith("  wire ") or l.startswith("  //") or l.startswith("  reg ") or l.startswith("  assign ") \
                or l.startswith("  localparam"):
            continue
        m = netparse.RX_INST.match(l.rstrip("\n"))
        if m:
            inst[m.group(4)] = (m.group(1), dict(netparse.RX_PARAM.findall(m.group(3) or "")),
                                {k: v.strip() for k, v in netparse.RX_PORT.findall(m.group(5))})
    return inst


def parse_annot(path, rf, spec):
    """annot.sdf as iverilog's annotator reads it (any layout): -> {(inst, a, z): (typ value, line)}, cells, count"""
    try:
        txt = open(path).read()
    except OSError as e:
        rf("malformed", path, "cannot read the annotation SDF (%s)" % e.strerror)
        return {}, {}, 0
    tok = re.compile(r'\(|\)|"[^"]*"|[^\s()"]+')
    pos_line = []
    toks = []
    ln = 1
    last = 0
    for m in tok.finditer(txt):
        ln += txt.count("\n", last, m.start())
        last = m.start()
        toks.append(m.group(0))
        pos_line.append(ln)
    # build the s-expression tree
    stack, root = [[]], None
    lstack = [0]
    for t, l in zip(toks, pos_line):
        if t == "(":
            stack.append([])
            lstack.append(l)
        elif t == ")":
            if len(stack) == 1:
                rf("malformed", "%s:%d" % (os.path.basename(path), l), "unbalanced ')'")
                return {}, {}, 0
            e = stack.pop()
            el = lstack.pop()
            stack[-1].append((e, el))
        else:
            stack[-1].append(t)
    if len(stack) != 1:
        rf("malformed", os.path.basename(path), "%d unclosed '('" % (len(stack) - 1))
        return {}, {}, 0
    top = stack[0]
    if len(top) != 1 or not isinstance(top[0], tuple) or not top[0][0] or top[0][0][0] != "DELAYFILE":
        rf("malformed", os.path.basename(path), "not one (DELAYFILE ...)")
        return {}, {}, 0
    fn = os.path.basename(path)
    arcs, cells = {}, {}
    ncell = 0

    def num(e, where):
        """one rvalue: (x) or (a:b:c) -> the typical (vvp's default selection); refuses anything else"""
        if isinstance(e, tuple) and len(e[0]) == 1 and isinstance(e[0][0], str):
            s = e[0][0]
            m = re.fullmatch(r"(\d+)", s) or re.fullmatch(r"(\d+):(\d+):(\d+)", s)
            if m:
                return int(m.group(2) if m.lastindex == 3 else m.group(1))
        rf("malformed", where, "delay value %s: not an unsigned integer (or triple) -- iverilog clamps a negative one to 0 "
           "silently, warns on a pulse limit, fails on an empty triple" % flat(e))
        return None

    for item in top[0][0][1:]:
        if not isinstance(item, tuple):
            continue
        e, l = item
        where = "%s:%d" % (fn, l)
        if not e:
            rf("malformed", where, "empty ()")
            continue
        kw = e[0]
        if kw in ("SDFVERSION", "DESIGN", "VENDOR", "PROGRAM", "DATE", "VERSION", "PROCESS", "TEMPERATURE", "VOLTAGE"):
            continue
        if kw == "DIVIDER":
            if e[1:] != ["/"]:
                rf("malformed", where, "DIVIDER %s (gen.py writes /)" % e[1:])
            continue
        if kw == "TIMESCALE":
            if e[1:] != ["1ps"]:
                rf("malformed", where, "TIMESCALE %s: iverilog ignores it (numbers are read in prims.v's 1ps); gen.py "
                   "writes 1ps" % " ".join(map(str, e[1:])))
            continue
        if kw != "CELL":
            rf("malformed", where, "%s at the DELAYFILE level" % kw)
            continue
        ncell += 1
        ct = inst = None
        body = []
        for sub in e[1:]:
            if isinstance(sub, tuple) and sub[0] and sub[0][0] == "CELLTYPE" and len(sub[0]) == 2:
                ct = sub[0][1].strip('"')
            elif isinstance(sub, tuple) and sub[0] and sub[0][0] == "INSTANCE":
                if len(sub[0]) != 2 or not isinstance(sub[0][1], str) or not re.fullmatch(r"\w+", sub[0][1]):
                    rf("missing-instance", where, "INSTANCE %s: not one plain name (gen.py's c_NNNNNN / ic_NNNNNN; "
                       "iverilog: '*' crashes vvp, '' is the top, a/b a hierarchy)" % flat(sub))
                    inst = ""
                else:
                    inst = sub[0][1]
            elif isinstance(sub, tuple):
                body.append(sub)
            else:
                rf("malformed", where, "stray token %s in CELL" % sub)
        if ct is None or inst is None:
            rf("malformed", where, "CELL without CELLTYPE / INSTANCE")
            continue
        cells[inst] = (ct, l)
        for sub, sl in body:
            w2 = "%s:%d" % (fn, sl)
            if not sub or sub[0] not in ("DELAY", "TIMINGCHECK"):
                rf("malformed", w2, "%s in CELL %s" % (sub[0] if sub else "()", inst))
                continue
            if sub[0] == "TIMINGCHECK":
                rf("malformed", w2, "TIMINGCHECK in annot.sdf (iverilog 12 accepts and ignores every check; the "
                   "generator takes them from routed.sdf, D)")
                continue
            for dt in sub[1:]:
                if not isinstance(dt, tuple) or not dt[0] or dt[0][0] != "ABSOLUTE":
                    rf("malformed", w2, "DELAY %s: only ABSOLUTE (iverilog applies INCREMENT as absolute, ignores "
                       "PATHPULSE)" % (flat(dt)[:60]))
                    continue
                for dd, dl in dt[0][1:]:
                    w3 = "%s:%d" % (fn, dl)
                    if not dd or dd[0] != "IOPATH":
                        rf("malformed", w3, "%s in ABSOLUTE (iverilog: COND / CONDELSE / INTERCONNECT are ignored "
                           "silently, the arc is never applied)" % (dd[0] if dd else "()"))
                        continue
                    if len(dd) < 4 or not isinstance(dd[2], str):
                        rf("malformed", w3, "IOPATH %s" % flat((dd, dl))[:80])
                        continue
                    a, z = dd[1], dd[2]
                    edge = ""
                    if isinstance(a, tuple):
                        ae = a[0]
                        if len(ae) == 2 and ae[0] in ("posedge", "negedge") and isinstance(ae[1], str):
                            edge, a = ae[0], ae[1]
                        else:
                            rf("malformed", w3, "IOPATH port %s" % flat(a))
                            continue
                    vals = [num(v, w3) for v in dd[3:]]
                    if len(vals) not in (1, 2, 3, 6, 12):
                        rf("malformed", w3, "IOPATH %s %s with %d delay values (vvp asserts on 4 / 5)" % (a, z, len(vals)))
                        continue
                    if any(v is None for v in vals):
                        continue
                    if len(set(vals)) != 1:
                        rf("malformed", w3, "IOPATH %s %s: rise / fall differ %s (gen.py writes one number; the "
                           "generator has one delay per arc)" % (a, z, vals))
                        continue
                    ms = spec.get(ct)
                    es = None if ms is None else ms.get((a, z))
                    if ms is not None and (es is None or (edge and edge not in es)):
                        rf("no-path", w3, "IOPATH %s%s -> %s on %s %s: no specify path in prims.v (iverilog: Unable to "
                           "match ModPath)" % (edge + " " if edge else "", a, z, ct, inst))
                    key = (inst, a, z)
                    if key in arcs:
                        rf("malformed", w3, "IOPATH %s -> %s on %s twice (iverilog keeps the last silently)" % (a, z, inst))
                    arcs[key] = (vals[0], dl)
    if ncell == 0:
        rf("malformed", fn, "no CELL (iverilog: a syntax error, the file discarded)")
    return arcs, cells, ncell


def flat(e):
    if isinstance(e, tuple):
        return "(" + " ".join(flat(x) for x in e[0]) + ")"
    return str(e)


def main():
    if len(sys.argv) not in (3, 4):
        sys.stderr.write(__doc__.split("\n\n")[0] + "\n")
        sys.exit(2)
    W, NL = sys.argv[1], sys.argv[2]
    CT = sys.argv[3] if len(sys.argv) == 4 else None
    # NETLIST / CLASS_TSV: as given (the callers run in WORK), else relative to WORK
    if not os.path.exists(NL) and os.path.exists(os.path.join(W, NL)):
        NL = os.path.join(W, NL)
    if CT and not os.path.exists(CT) and os.path.exists(os.path.join(W, CT)):
        CT = os.path.join(W, CT)
    rf = Refusals()
    spec = {}           # {module: {(in, out): {edge or ''}}}
    for mod, paths in prims_specify(os.path.join(R, "cells", "gls", "prims.v")).items():
        spec[mod] = collections.defaultdict(set)
        for pe, pa, pz in paths:
            spec[mod][(pa, pz)].add(pe)
    top = json.load(open(os.path.join(W, "routed.json")))["modules"]["top"]
    cells = top["cells"]
    newname, icmap, icdst = {}, {}, {}
    for l in open(os.path.join(W, "names.map")):
        if l.startswith("#"):
            continue
        p = l.split()
        if len(p) == 5 and p[1] == "INTERCONNECT":
            icmap[(p[2], p[4])] = p[0]
            icdst[p[0]] = p[4].rpartition("/")[0]
        elif len(p) == 2:
            newname[p[1]] = p[0]
    oldname = {v: k for k, v in newname.items()}
    sim = parse_netlist(NL)
    interior = set()
    if CT:
        for l in open(CT):
            p = l.split("\t")
            if len(p) >= 2 and p[1] == "interior":
                interior.add(p[0])
    annot, acells, nacell = parse_annot(os.path.join(W, "annot.sdf"), rf, spec)
    used_annot = set()

    def pin_net(pin):
        inst, _, port = pin.rpartition("/")
        c = cells.get(inst)
        if not c:
            return None, None
        bl = c.get("connections", {}).get(port)
        return (bl[0] if bl and len(bl) == 1 else None), c.get("port_directions", {}).get(port)

    n = collections.Counter()
    unused = {}         # accounted-unused class -> examples (named in the log, not refused)
    has_arc = set()     # cells with their CK -> Q (FF, latch) / I0 -> O (BUFG) arc in routed.sdf
    ic_dst = {}
    tie_unused = set()
    sh = collections.defaultdict(list)      # cell -> [(sig, setup, hold, line)]
    ct = inst = None
    unknown_cell = False
    fn = "routed.sdf"
    for ln, l in enumerate(open(os.path.join(W, "routed.sdf")), 1):
        l = l.rstrip("\n")
        for k, rx in RX_R:
            m = rx.match(l)
            if m:
                break
        else:
            rf("unparsed", "%s:%d" % (fn, ln), "%s -- not a line form gen.py reads (its regexes drop or misread it)" % l.strip()[:100])
            n["unparsed"] += 1
            continue
        where = "%s:%d" % (fn, ln)
        if k == "cell":
            ct, inst = m.group(1), gen.unesc(m.group(2))
            unknown_cell = False
            if inst == "" and ct == "top":
                continue
            if inst not in cells:
                rf("missing-instance", where, "CELL %s (%s): no such cell in routed.json -- gen.py keeps its arcs and "
                   "writes none of them, iverilog never sees them" % (inst, ct))
                unknown_cell = True
            elif cells[inst]["type"] != ct:
                rf("celltype", where, "CELL %s is a %s in routed.json, the SDF says %s (gen.py writes the JSON's type into "
                   "annot.sdf, so iverilog never sees this)" % (inst, cells[inst]["type"], ct))
            continue
        if k == "io":
            n["IOPATH"] += 1
            a, z = m.group(1), m.group(2)
            if (a, z) in (("CK", "Q"), ("I0", "O")):
                has_arc.add(inst)
            if unknown_cell or inst == "":
                n["IOPATH refused"] += 1
                if inst == "":
                    rf("missing-instance", where, "IOPATH %s -> %s on the top cell" % (a, z))
                continue
            c = cells[inst]
            p, why = slot(c, ct, a, z)
            if p is None:
                rf("no-path", where, "IOPATH %s -> %s on %s (%s): %s" % (a, z, inst, c["type"], why))
                n["IOPATH refused"] += 1
                continue
            nn = newname.get(inst)
            t = c["type"]
            a2, z2 = gen.PORT_RENAME.get((t, a), a), gen.PORT_RENAME.get((t, z), z)
            av = annot.get((nn, a2, z2))
            if av is None:
                rf("not-annotated", where, "IOPATH %s -> %s on %s = %s: not in annot.sdf" % (a, z, inst, nn))
                n["IOPATH refused"] += 1
                continue
            used_annot.add((nn, a2, z2))
            si = sim.get(nn)
            if si is None:
                if nn in interior:
                    n["IOPATH cycle-level"] += 1
                else:
                    rf("not-simulated", where, "IOPATH %s -> %s on %s = %s: the cell is not in %s" % (a, z, inst, nn, os.path.basename(NL)))
                    n["IOPATH refused"] += 1
                continue
            v = si[1].get(p)
            if v is None or netparse.pval(v) != av[0]:
                rf("value", where, "IOPATH %s -> %s on %s = %s: the generator's %s is %s, annot.sdf's %d" % (
                    a, z, inst, nn, p, v, av[0]))
                n["IOPATH refused"] += 1
                continue
            n["IOPATH placed"] += 1
            continue
        if k == "ic":
            n["INTERCONNECT"] += 1
            src, dst = gen.unesc(m.group(1)), gen.unesc(m.group(2))
            sn, sd = pin_net(src)
            dn, dd = pin_net(dst)
            if sn is None or dn is None or sd != "output" or dd != "input" or sn != dn:
                rf("interconnect-ends", where, "INTERCONNECT %s -> %s: %s" % (
                    src, dst, "source pin not in routed.json" if sn is None and sd is None else
                    "destination pin not in routed.json" if dn is None and dd is None else
                    "source is not an output" if sd != "output" else "destination is not an input" if dd != "input" else
                    "the two pins are on different nets (%s, %s)" % (sn, dn)))
                n["INTERCONNECT refused"] += 1
                continue
            if dst in ic_dst:
                rf("interconnect-dup", where, "INTERCONNECT %s -> %s: a second arc into %s (line %d) -- gen.py keeps the "
                   "last, the first ICBUF drives nothing" % (src, dst, dst, ic_dst[dst]))
                n["INTERCONNECT refused"] += 1
                continue
            ic_dst[dst] = ln
            k_ic = icmap.get((src, dst))
            dcell = newname.get(dst.rpartition("/")[0])
            if k_ic is None:
                rf("interconnect-unplaced", where, "INTERCONNECT %s -> %s: no ICBUF in names.map" % (src, dst))
                n["INTERCONNECT refused"] += 1
                continue
            av = annot.get((k_ic, "I", "O"))
            if av is None:
                rf("not-annotated", where, "INTERCONNECT %s -> %s = %s: not in annot.sdf" % (src, dst, k_ic))
                n["INTERCONNECT refused"] += 1
                continue
            used_annot.add((k_ic, "I", "O"))
            si = sim.get(k_ic)
            dsi = sim.get(dcell)
            dc = cells[dst.rpartition("/")[0]]
            dpin = dst.rpartition("/")[2]
            dport = gen.PORT_RENAME.get((dc["type"], dpin), dpin)
            # a constant into a pin the cell's model has no port for (RAMB18 ADDR*TIEHIGH, REGCE*, RSTREG*, RSTRAMB,
            # WEBWE4-7: gen.py's ram_config refuses every configuration in which one of them acts): the ICBUF drives
            # nothing, in vvp as here (gsplit drops it).  Accounted, not refused; a LIVE net into such a pin is refused.
            tie = dsi is not None and dsi[2].get(dport) is None and dpin not in modelled_ports(dc) \
                and cells.get(src.rpartition("/")[0], {}).get("type") in ("PSEUDO_VCC", "PSEUDO_GND")
            if si is None:
                if dcell in interior:
                    n["INTERCONNECT cycle-level"] += 1
                elif tie:
                    n["INTERCONNECT unused (constant into a pin the model has no port for)"] += 1
                    unused.setdefault("INTERCONNECT from a constant into a pin the model has no port for", []).append(
                        "%s %s" % (where, dst))
                    tie_unused.add(k_ic)
                else:
                    rf("interconnect-unplaced", where, "INTERCONNECT %s -> %s = %s: the ICBUF is not in %s and %s is not "
                       "interior" % (src, dst, k_ic, os.path.basename(NL), dcell))
                    n["INTERCONNECT refused"] += 1
                continue
            v = si[1].get("D")
            ok = si[0] == "ICBUF" and v is not None and netparse.pval(v) == av[0]
            if not ok:
                rf("value", where, "INTERCONNECT %s -> %s = %s: the generator's D is %s, annot.sdf's %d" % (src, dst, k_ic, v, av[0]))
                n["INTERCONNECT refused"] += 1
                continue
            wk = si[2].get("O")
            if tie and si[2].get("I") == "n%d" % sn:
                n["INTERCONNECT unused (constant into a pin the model has no port for)"] += 1
                unused.setdefault("INTERCONNECT from a constant into a pin the model has no port for", []).append(
                    "%s %s" % (where, dst))
                tie_unused.add(k_ic)
                continue
            if si[2].get("I") != "n%d" % sn or (dsi is not None and dsi[2].get(dport) != wk):
                rf("interconnect-unplaced", where, "INTERCONNECT %s -> %s = %s: the ICBUF reads %s (net n%d) and %s.%s reads "
                   "%s (the ICBUF drives %s)" % (src, dst, k_ic, si[2].get("I"), sn, dcell, dport,
                                                 dsi[2].get(dport) if dsi else "-", wk))
                n["INTERCONNECT refused"] += 1
                continue
            n["INTERCONNECT placed"] += 1
            continue
        if k == "sh":
            n["SETUPHOLD"] += 1
            if unknown_cell or inst == "":
                n["SETUPHOLD refused"] += 1
                continue
            sh[inst].append((m.group(1), m.group(2), m.group(3), m.group(4), int(m.group(5)), int(m.group(8)), ln))
            continue
    # ---- D. timing checks
    for inst, lst in sh.items():
        c = cells[inst]
        t = c["type"]
        nn = newname.get(inst)
        si = sim.get(nn)
        where = "%s:%d" % (fn, lst[0][-1])
        latch = c.get("attributes", {}).get("X_ORIG_TYPE") in ("LDCE", "LDPE")
        if t == "SLICE_FFX" and not latch:
            bad = [x for x in lst if x[3] != "CK" or x[2] != "posedge" or x[1] not in ("D", "CE", "SR")]
            for x in bad:
                rf("no-check", "%s:%d" % (fn, x[-1]), "SETUPHOLD (%s %s) (%s %s) on slice FF %s: the model checks D / CE / SR "
                   "against posedge CK only" % (x[0], x[1], x[2], x[3], inst))
            n["SETUPHOLD refused"] += len(bad)
            good = [x for x in lst if x not in bad]
            if not good:
                continue
            if si is None:
                if nn in interior:
                    n["SETUPHOLD cycle-level"] += len(good)
                else:
                    rf("not-simulated", where, "SETUPHOLD on %s = %s: the cell is not in %s" % (inst, nn, os.path.basename(NL)))
                    n["SETUPHOLD refused"] += len(good)
                continue
            want = (max(x[4] for x in lst), max(x[5] for x in lst))
            got = (si[1].get("TSU"), si[1].get("THD"))
            if got[0] is None or got[1] is None or (netparse.pval(got[0]), netparse.pval(got[1])) != want:
                rf("value", where, "SETUPHOLD on %s = %s: the generator's TSU / THD are %s / %s, the SDF's largest %d / %d" % (
                    inst, nn, got[0], got[1], want[0], want[1]))
                n["SETUPHOLD refused"] += len(good)
                continue
            n["SETUPHOLD placed"] += len(good)
        elif t == gen.RAM_T:
            portb = gen.ram_portb(c)
            cls = {}
            for x in lst:
                hit = None
                for name, rx in gen.RAM_SH_CLASS + gen.RAM_SH_CLASS_B:
                    if rx.match(x[1]):
                        hit = name
                if hit is None or x[2] != "posedge" or x[3] != ("CLKBWRCLK" if hit in dict(gen.RAM_SH_CLASS_B) else "CLKARDCLK"):
                    rf("no-check", "%s:%d" % (fn, x[-1]), "SETUPHOLD (%s %s) (%s %s) on RAMB18 %s: no check class of the model" % (
                        x[0], x[1], x[2], x[3], inst))
                    n["SETUPHOLD refused"] += 1
                    continue
                if hit in dict(gen.RAM_SH_CLASS_B) and not portb:
                    n["SETUPHOLD unused (port B off)"] += 1
                    unused.setdefault("SETUPHOLD on port B of a RAMB18 whose port B is off (gen.py proves ENBWREN constant 0)",
                                      []).append("%s:%d %s" % (fn, x[-1], inst))
                    continue
                s0, h0, k0 = cls.get(hit, (0, 0, 0))     # gen.py's ram_config starts each class at (0, 0)
                cls[hit] = (max(s0, x[4]), max(h0, x[5]), k0 + 1)
            for name, (su, hd, k0) in sorted(cls.items()):
                if si is None:
                    rf("not-simulated", where, "SETUPHOLD on RAMB18 %s = %s: the cell is not in %s" % (inst, nn, os.path.basename(NL)))
                    n["SETUPHOLD refused"] += k0
                    continue
                g = (si[1].get("TSU_" + name), si[1].get("THD_" + name))
                if g[0] is None or g[1] is None or (netparse.pval(g[0]), netparse.pval(g[1])) != (su, hd):
                    rf("value", where, "SETUPHOLD %s on RAMB18 %s = %s: the generator's TSU / THD are %s / %s, the SDF's "
                       "largest %d / %d" % (name, inst, nn, g[0], g[1], su, hd))
                    n["SETUPHOLD refused"] += k0
                    continue
                n["SETUPHOLD placed"] += k0
        elif latch and all(x[3] == "CK" for x in lst):
            # prims.v's SLICE_LATX (fid and not) has no setup / hold check, so neither vvp's run nor the generator ever
            # checked a latch's window; gen.py drops these. Accounted and named (not refused: every bench of ours has
            # two such latches, and iverilog's gate -- which saw no TIMINGCHECK at all -- passed them).
            n["SETUPHOLD unused (latch: no check in the model)"] += len(lst)
            unused.setdefault("SETUPHOLD on a latch (the model has no latch setup / hold check)", []).append(
                "%s:%d %s" % (fn, lst[0][-1], inst))
        else:
            for x in lst:
                rf("no-check", "%s:%d" % (fn, x[-1]), "SETUPHOLD (%s %s) (%s %s) on %s%s %s: the model has no check here" % (
                    x[0], x[1], x[2], x[3], "latch " if latch else "", t, inst))
            n["SETUPHOLD refused"] += len(lst)
    # ---- B / D completeness: a slice FF without its CK -> Q arc or without a SETUPHOLD, a latch or the BUFG without its
    # arc, runs at prims.v's nominal (100 / 200 ps) or with no setup / hold check at all -- gen.py writes nothing for it
    for name, c in cells.items():
        t = c["type"]
        latch = t == "SLICE_FFX" and c.get("attributes", {}).get("X_ORIG_TYPE") in ("LDCE", "LDPE")
        if t in ("SLICE_FFX", "BUFGCTRL") and name not in has_arc:
            rf("no-arc", fn, "%s %s (%s): routed.sdf has no %s arc -- the model runs it at prims.v's nominal" % (
                "latch" if latch else t, name, newname.get(name), "I0 -> O" if t == "BUFGCTRL" else "CK -> Q"))
        if t == "SLICE_FFX" and not latch and name not in sh:
            rf("no-check", fn, "slice FF %s (%s): routed.sdf has no SETUPHOLD for it -- the model would use its default aperture (+META_FFW, 50 ps centred), not the route's" % (
                name, newname.get(name)))
    # ---- B completeness, LUTs: an output whose function (INIT, with the pins a constant drives fixed at its value)
    # depends on a driven pin needs that pin's arc -- without it gen.py writes no TA<k>O<n> and the model runs the arc at
    # prims.v's nominal 124 ps (iverilog's gate cannot see a missing IOPATH)
    const = {}
    for name, (t, pd, pt) in sim.items():
        if t in ("PSEUDO_VCC", "PSEUDO_GND"):
            for v in pt.values():
                const[v] = int(t == "PSEUDO_VCC")
    for name, (t, pd, pt) in sim.items():
        if t == "ICBUF" and pt.get("I") in const:
            const[pt.get("O")] = const[pt["I"]]
    for name, (t, pd, pt) in sim.items():
        if t != "SLICE_LUTX":
            continue
        init = netparse.pval(pd.get("INIT", "0"))
        for o, nb, ks in (("O6", 64, range(1, 7)), ("O5", 32, range(1, 6))):
            if o not in pt:
                continue
            fix = {}
            for k in ks:
                v = pt.get("A%d" % k)
                if v in const:
                    fix[k] = const[v]
                elif v in ("1'b0", "1'b1"):
                    fix[k] = int(v[-1])
            rows = [j for j in range(nb) if all((j >> (k - 1)) & 1 == b for k, b in fix.items())]
            for k in ks:
                b = 1 << (k - 1)
                if k in fix or "A%d" % k not in pt or "TA%d%s" % (k, o) in pd:
                    continue
                if any((init >> j) & 1 != (init >> (j | b)) & 1 for j in rows if not j & b):
                    rf("no-arc", os.path.basename(NL), "LUT %s (%s): %s depends on A%d (INIT %s, constant pins fixed), A%d is "
                       "driven, but routed.sdf has no IOPATH A%d -> %s -- the model runs it at prims.v's nominal 124 ps" % (
                           name, oldname.get(name), o, k, pd.get("INIT"), k, k, o))
            n["LUT outputs checked for arc completeness"] += 1
    # ---- C. inputs without an INTERCONNECT, ICBUFs nobody reads
    readers = collections.Counter()
    for name, (t, pd, pt) in sim.items():
        if t == "ICBUF":
            continue
        outs = gen.OUTPUT_PORTS.get(t if t != "SLICE_LATX" else "SLICE_FFX", set())
        rn = {v: k for k, v in gen.PORT_RENAME.items() if k[0] == t}
        for port, v in pt.items():
            if re.fullmatch(r"w\d+", v):
                readers[v] += 1
            if port in outs or rn.get(port, port) in outs:
                continue
            if re.fullmatch(r"n\d+", v) and name in oldname:
                pin = "%s/%s" % (oldname[name], rn.get(port, port))
                net, d = pin_net(pin)
                if d == "input":
                    rf("no-interconnect", "%s" % os.path.basename(NL), "%s.%s (%s) reads net %s directly: the route's SDF "
                       "has no INTERCONNECT into this pin, so it runs with zero wire delay" % (name, port, pin, v))
                    n["input pins with no INTERCONNECT"] += 1
    for name, (t, pd, pt) in sim.items():
        if t == "ICBUF" and readers[pt.get("O")] == 0 and name not in tie_unused:
            rf("interconnect-dangling", os.path.basename(NL), "%s drives %s, which no cell reads" % (name, pt.get("O")))
            n["dangling ICBUFs"] += 1
    # ---- E. annot.sdf arcs with no route arc, annot.sdf cells that are not simulated / of another type
    for (i2, a, z), (v, l) in annot.items():
        if (i2, a, z) not in used_annot:
            rf("not-from-route", "annot.sdf:%d" % l, "IOPATH %s -> %s on %s: no arc of routed.sdf lands here" % (a, z, i2))
    for i2, (ct2, l) in acells.items():
        si = sim.get(i2)
        if si is None:
            if i2 not in interior and newname.get(icdst.get(i2)) not in interior and i2 not in tie_unused:
                rf("missing-instance", "annot.sdf:%d" % l, "CELL %s (%s): not an instance of %s (iverilog: Unable to find)" % (
                    i2, ct2, os.path.basename(NL)))
            continue
        if si[0] != ct2:
            rf("celltype", "annot.sdf:%d" % l, "CELL %s: %s says %s, the instance is a %s (iverilog: Module ... is not a)" % (
                i2, "annot.sdf", ct2, si[0]))
    tot = sum(rf.n.values())
    rf.flush()
    for why, ex in sorted(unused.items()):
        print("unused (named, not refused): %d x %s; e.g. %s" % (len(ex), why, "; ".join(ex[:3])))
    print("GENANNOT %s: routed.sdf %d IOPATH (placed %d, cycle-level %d), %d INTERCONNECT (placed %d, cycle-level %d, unused tie %d), "
          "%d SETUPHOLD (placed %d, cycle-level %d, unused: latch %d, port-B-off %d); annot.sdf %d CELLs, %d IOPATH; %s" % (
              "DONE" if tot == 0 else "REFUSED", n["IOPATH"], n["IOPATH placed"], n["IOPATH cycle-level"],
              n["INTERCONNECT"], n["INTERCONNECT placed"], n["INTERCONNECT cycle-level"],
              n["INTERCONNECT unused (constant into a pin the model has no port for)"], n["SETUPHOLD"],
              n["SETUPHOLD placed"], n["SETUPHOLD cycle-level"], n["SETUPHOLD unused (latch: no check in the model)"],
              n["SETUPHOLD unused (port B off)"], nacell, len(annot),
              "0 refused" if tot == 0 else "%d refused (%s)" % (tot, ", ".join("%s %d" % kv for kv in sorted(rf.n.items())))))
    print("ANNOTATE_DONE")
    sys.exit(0 if tot == 0 else 1)


if __name__ == "__main__":
    main()
