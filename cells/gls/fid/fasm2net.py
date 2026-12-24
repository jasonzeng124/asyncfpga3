#!/usr/bin/env python3
"""
fasm2net.py -- the netlist the BOARD runs, rebuilt from its configuration bits.

    fasm2net.py --bit  gcd_hw.bit  --out DIR [--names gcd_hw_routed.json --sdf gcd_hw.sdf]
    fasm2net.py --fasm gcd_hw.fasm --out DIR [...]

Why this exists.  Three of the four worst bugs in this project were in the
bitstream while the routed JSON, the SDF and every simulation of them were
correct (patches/README.md: lut-pinmap, dsp-constpins, dsp-areg).  cells/gls/
simulates nextpnr's routed JSON, i.e. what the tool MEANT to build.  This
script reads what it actually WROTE -- the FASM, or better the .bit decoded back
to FASM by prjxray's bit2fasm -- and rebuilds the design from prjxray-db alone:

  * routing, pip by pip.  Every active pip (a FASM feature `TILE.DST.SRC`),
    every always-on pseudo pip (`ppips_*.db` "always", which carry no bits),
    every tile-to-tile wire join (`tileconn.json`), and the "default" pseudo
    pip (an IMUX/BYP_ALT/FAN_ALT input with no pip set reads VCC).  Each sink
    pin is traced UPSTREAM through these to the one thing that drives it.  Two
    active drivers on one node, a node nothing drives, or a route that ends on
    a site output nothing in the decoded site produces, are all errors.
  * sites, from their configuration bits: SLICEL/SLICEM (LUT6/LUT5 INIT,
    F7/F8, CARRY4 with PRECYINIT and CY0, FF/5FF with ZINI/ZRST/FFSYNC/
    CEUSEDMUX/SRUSEDMUX/CLKINV, OUTMUX/FFMUX), BUFGCTRL, BSCAN, OLOGIC
    D1->OQ, IOB33 output, DSP48E1 (dsp_model.py's subset), RAMB18E1 (bd_mem's
    configuration only: decode_bram()).  Anything the board would run that is
    not modelled is REFUSED (LATCH, CLKINV, async SR, LUTRAM/SRL, other DSP or BRAM
    modes...), and every configured feature this script did not consume is
    listed in report.txt.
  * which bels exist is decided by the bits, not by the netlist: a LUT exists
    because something the board configured consumes its output.

Output (DIR):
  fasm_routed.json  nextpnr-shaped routed JSON (cells named by BEL), so
                    cells/gls/gen.py turns it into netlist.v unchanged
  fasm.sdf          --sdf re-keyed onto those cells (see README.md: naming)
  routes.tsv        one row per sink: driver, sink, the pip path (prjxray names)
  report.txt        counts, every refusal / unconsumed feature / anomaly

The site models follow prjxray-db's segbits names and were cross-read against
f4pga-xc-fasm2bels (fasm2bels/models/clb_models.py, Apache-2.0); no code is
copied from it.  Delay is NOT this script's business: it only names things so
an SDF (nextpnr's now, workstream F1's later) can be put on them.
"""
import argparse, collections, json, os, re, subprocess, sys, tempfile

TC = os.environ.get("TC", "/root/dev2/lib/fpgatoolchain")
PRJXRAY = os.environ.get("PRJXRAY_SRC", os.path.join(TC, "openxc7-src/prjxray"))
# The db the BUILD used for fasm2frames (build_hw.sh PRJXRAY_DB), so the bits
# are decoded with the same segbits they were encoded with.
DB_ROOT = os.environ.get("PRJXRAY_DB", os.path.join(TC, "openxc7/share/nextpnr/prjxray-db/zynq7"))
PART = os.environ.get("PART", "xc7z010clg400-1")
sys.path.insert(0, PRJXRAY)
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import dsp_model  # noqa: E402  (cells/gls/dsp_model.py: the DSP configurations prims.v models)
from prjxray.db import Database  # noqa: E402

CONST_WIRES = {"VCC_WIRE": 1, "GND_WIRE": 0,
               # a DSP48E1 tile's constant sources: the only way prjxray-db knows
               # to give a value to the pins with no interconnect path
               # (patches/nextpnr-xilinx-dsp-constpins.patch)
               "DSP_GND_L": 0, "DSP_VCC_L": 1, "DSP_GND_R": 0, "DSP_VCC_R": 1}
LUTS = "ABCD"


# =============================================================== the fabric

class Fabric:
    """prjxray-db for one part: tile grid, tile-to-tile wire joins (nodes),
    per-tile-type pips, pseudo pips and sites.  Nodes are built lazily, only
    for wires a route actually touches."""

    def __init__(self, db_root, part):
        self.db = Database(db_root, part)
        self.db._read_tilegrid()
        self.db._read_tileconn()
        self.grid = self.db.grid()
        tg = self.db.tilegrid
        self.ttype = {t: i["type"] for t, i in tg.items()}
        self.loc = {t: (i["grid_x"], i["grid_y"]) for t, i in tg.items()}
        self.at = {v: k for k, v in self.loc.items()}
        self.conn = collections.defaultdict(list)
        for rule in self.db.tileconn:
            (dx, dy), (t0, t1) = rule["grid_deltas"], rule["tile_types"]
            for w0, w1 in rule["wire_pairs"]:
                self.conn[(t0, w0)].append((dx, dy, t1, w1))
                self.conn[(t1, w1)].append((-dx, -dy, t0, w0))
        self._tt = {}
        self.w2n = {}
        self.nodes = []          # node id -> [(tile, wire), ...]
        nw = json.load(open(os.path.join(db_root, self.db.fabric, "node_wires.json")))
        self.specific = set(nw["specific_node_wires"])
        self.pattern = {k: set(v) for k, v in nw["node_pattern_wires"].items()}

    def tt(self, tile_type):
        """pips by (dst, src), always/default ppips by dst, sites."""
        if tile_type not in self._tt:
            j = json.load(open(os.path.join(DB_ROOT, "tile_type_%s.json" % tile_type)))
            pips = {(p["dst_wire"], p["src_wire"]): p for p in j["pips"].values()}
            always, default, hint = (collections.defaultdict(list) for _ in range(3))
            fn = os.path.join(DB_ROOT, "ppips_%s.db" % tile_type.lower())
            if os.path.exists(fn):
                for line in open(fn):
                    name, kind = line.split()
                    _, dst, src = name.split(".", 2)
                    {"always": always, "default": default, "hint": hint}[kind][dst].append(src)
            self._tt[tile_type] = dict(pips=pips, always=always, default=default,
                                       hint=hint, sites=j["sites"])
        return self._tt[tile_type]

    def node(self, tile, wire):
        k = (tile, wire)
        n = self.w2n.get(k)
        if n is not None:
            return n
        members, stack, seen = [k], [k], {k}
        while stack:
            t, w = stack.pop()
            x, y = self.loc[t]
            for dx, dy, ott, ow in self.conn.get((self.ttype[t], w), ()):
                ot = self.at.get((x + dx, y + dy))
                if ot is None or self.ttype[ot] != ott:
                    continue
                kk = (ot, ow)
                if kk not in seen:
                    seen.add(kk)
                    stack.append(kk)
                    members.append(kk)
        n = len(self.nodes)
        self.nodes.append(sorted(members))
        for kk in members:
            self.w2n[kk] = n
        return n

    def node_name(self, n):
        """prjxray NodeModel's naming rule (specific_node_wires, then
        node_pattern_wires), else the first member -- always 'TILE/WIRE'."""
        m = self.nodes[n]
        for t, w in m:
            if "%s/%s" % (t, w) in self.specific:
                return "%s/%s" % (t, w)
        for t, w in m:
            if w in self.pattern.get(self.ttype[t], ()):
                return "%s/%s" % (t, w)
        return "%s/%s" % m[0]

    def sites(self, tile):
        """[(tile-type site dict, instance site name)] in tile-type order."""
        gi = self.grid.gridinfo_at_tilename(tile)
        tto = self.db.get_tile_type(self.ttype[tile])
        inst = list(tto.get_instance_sites(gi))
        js = self.tt(self.ttype[tile])["sites"]
        out = []
        for s in js:
            for i in inst:
                if i.prefix == s["prefix"] and i.type == s["type"] and \
                        (i.x - s["x_coord"], i.y - s["y_coord"]) == \
                        (inst[0].x - js[0]["x_coord"], inst[0].y - js[0]["y_coord"]) and \
                        i.name not in [o[1] for o in out]:
                    out.append((s, i.name))
                    break
        # get_instance_sites keeps tile-type order; fall back to it if the
        # coordinate match above was ambiguous.
        if len(out) != len(js):
            out = list(zip(js, [i.name for i in inst]))
        return out


# =============================================================== FASM

RE_ML = re.compile(r"^(\S+?)\[(\d+):(\d+)\]\s*=\s*(\d+)'b([01_]+)$")
RE_SB = re.compile(r"^(\S+?)\[(\d+)\]$")
RE_EQ = re.compile(r"^(\S+?)\s*=\s*(\d+)'b([01_]+)$")


def parse_fasm(path):
    """-> {tile: {feature: int}}.  Multi-bit features are integers; a plain
    feature is 1.  Both nextpnr's FASM and bit2fasm's output parse here."""
    feats = collections.defaultdict(dict)
    for line in open(path):
        line = line.split("#", 1)[0].strip()
        if not line or line.startswith("{"):
            continue
        m = RE_ML.match(line)
        if m:
            name, hi, lo, _w, bits = m.groups()
            tile, f = name.split(".", 1)
            v = int(bits.replace("_", ""), 2) << int(lo)
            feats[tile][f] = feats[tile].get(f, 0) | v
            continue
        m = RE_SB.match(line)
        if m:
            tile, f = m.group(1).split(".", 1)
            feats[tile][f] = feats[tile].get(f, 0) | (1 << int(m.group(2)))
            continue
        m = RE_EQ.match(line)
        if m:
            tile, f = m.group(1).split(".", 1)
            v = int(m.group(3).replace("_", ""), 2)
            if v:
                feats[tile][f] = feats[tile].get(f, 0) | v
            continue
        tile, f = line.split(".", 1)
        feats[tile][f] = 1
    return feats


def bit_to_fasm(bit, out_fasm):
    """The .bit the board was programmed with -> FASM, via prjxray's own
    bitread + fasm disassembler (utils/bit2fasm.py), with the build's db."""
    env = dict(os.environ)
    env["PYTHONPATH"] = PRJXRAY + ":" + os.path.join(TC, "openxc7/lib/python")
    with open(out_fasm, "w") as f:
        subprocess.check_call(
            [sys.executable, os.path.join(PRJXRAY, "utils/bit2fasm.py"),
             "--db-root", DB_ROOT, "--part", PART,
             "--bitread", os.path.join(TC, "openxc7/bin/bitread"), bit],
            stdout=f, stderr=subprocess.DEVNULL, env=env)


# =============================================================== the design

class Cell:
    def __init__(self, name, ctype, root=False):
        self.name, self.type, self.root = name, ctype, root
        self.ins = {}      # pin -> ('route', tile, wire) | ('int', drvkey) | ('const', v)
        self.outs = []     # output pins
        self.params, self.attrs = {}, {}


class Design:
    def __init__(self, fab, feats):
        self.fab, self.feats = fab, feats
        self.cells = {}
        self.siteout = {}            # (tile, wire) -> drvkey  (site output pin)
        self.unused_slices = set()   # slices with no configured feature at all
        self.sitepin_of = {}         # (tile, wire) -> (site, pin name)
        self.used = set()            # (tile, feature) consumed
        self.dsp_bitless = {}        # (tile, D pin wire) -> its routing pip's source wire (decode_dsp, S8)
        self.ps7 = False             # decode the PS7 (--ps7)
        self.problems = collections.Counter()
        self.examples = collections.defaultdict(list)
        self.notes = []

    def problem(self, kind, ex):
        self.problems[kind] += 1
        if len(self.examples[kind]) < 8:
            self.examples[kind].append(ex)

    def sout(self, tile, pins, site, pin, drvkey):
        """register a site OUTPUT pin: its tile wire is driven by drvkey"""
        self.siteout[(tile, pins[pin])] = drvkey
        self.sitepin_of[(tile, pins[pin])] = (site, pin)

    def add(self, cell):
        assert cell.name not in self.cells, cell.name
        self.cells[cell.name] = cell
        return cell

    def has(self, tile, f):
        if self.feats.get(tile, {}).get(f):
            self.used.add((tile, f))
            return True
        return False

    def val(self, tile, f):
        v = self.feats.get(tile, {}).get(f)
        if v is not None:
            self.used.add((tile, f))
        return v or 0

    # ------------------------------------------------------------- routing
    def collect_pips(self):
        """Active pips from the FASM, indexed by the node they drive."""
        self.pipdrv = collections.defaultdict(set)   # node -> {(tile, dst, src)}
        n = 0
        for tile, fs in self.feats.items():
            info = self.fab.tt(self.fab.ttype[tile])
            for f in fs:
                if "[" in f or f.count(".") != 1:
                    continue
                dst, src = f.split(".")
                rev = info["pips"].get((src, dst))
                if (dst, src) in info["pips"] or (rev and rev.get("is_directional") == "0"):
                    # a bidirectional pip (LV/LH long lines) is listed once in
                    # the db; the FASM feature's DST.SRC order gives the direction
                    self.used.add((tile, f))
                    self.pipdrv[self.fab.node(tile, dst)].add((tile, dst, src))
                    n += 1
        self.n_active_pips = n

    def drivers(self, nid):
        """Every candidate driver of node nid:
           ('pip', tile, dst, src, kind)  kind = 'bits' | 'always'
           ('site', tile, wire, drvkey)   a decoded site output pin
           ('const', v, tile, wire)       a tile's VCC_WIRE / GND_WIRE"""
        fab = self.fab
        out = [("pip", t, d, s, "bits") for t, d, s in sorted(self.pipdrv.get(nid, ()))]
        seen = {(t, d, s) for t, d, s in self.pipdrv.get(nid, ())}
        for t, w in fab.nodes[nid]:
            info = fab.tt(fab.ttype[t])
            for s in info["always"].get(w, ()):
                if (t, w, s) not in seen:
                    out.append(("pip", t, w, s, "always"))
            if (t, w) in self.siteout:
                out.append(("site", t, w, self.siteout[(t, w)]))
            if w in CONST_WIRES:
                out.append(("const", CONST_WIRES[w], t, w))
            # S8: the D pin of a DSP48E1 with USE_DPORT reads its routing
            # (a BYP/FAN wire, through a tile pip prjxray-db has no bit for)
            # unless a DSP_GND/DSP_VCC tie-off bit is set -- decode_dsp()
            s = self.dsp_bitless.get((t, w))
            if s is not None and not any(x[0] == t and x[1] == w for x in seen):
                out.append(("pip", t, w, s, "bitless"))
        return out

    def default_of(self, nid):
        for t, w in self.fab.nodes[nid]:
            for s in self.fab.tt(self.fab.ttype[t])["default"].get(w, ()):
                if s in CONST_WIRES:
                    return CONST_WIRES[s], (t, w, s)
        return None

    def resolve(self, nid, _stack=None):
        """-> (root, pips) for node nid.  root is ('drv', drvkey) or
        ('const', v, how) or ('float',) ; pips is the list of pip ids
        'TILE.DST.SRC' from the root down to nid."""
        memo = self._memo
        if nid in memo:
            return memo[nid]
        stack = _stack if _stack is not None else set()
        if nid in stack:
            return ("float",), []           # a loop drives nothing
        stack.add(nid)
        cands = []
        for d in self.drivers(nid):
            if d[0] == "site":
                lut = self.cells.get(d[3][0])
                if lut is not None and lut.type == "SLICE_LUTX" and \
                        lut.name.split("/")[0] in self.unused_slices and \
                        int(lut.params.get("INIT", "1"), 2) == 0 and lut.name.endswith("6LUT"):
                    # a LUT in a slice with NO configuration at all: nextpnr's
                    # GND source (GND_WIRE -> SITEWIRE/<slice>/A); O6 is 0 for
                    # every input, so it is the constant 0.  A zero-INIT LUT in
                    # a configured slice stays a cell: nextpnr may have placed
                    # a real LUT there whose expanded INIT is 0 (tied pins), and
                    # either way it simulates as 0.
                    cands.append((("const", 0, "unused-lut"), [], d))
                    continue
                cands.append((("drv", d[3], (d[1], d[2])), [], d))
            elif d[0] == "const":
                cands.append((("const", d[1], "tile"), [], d))
            else:
                _, t, dst, src, kind = d
                root, pips = self.resolve(self.fab.node(t, src), stack)
                if root[0] == "float" and kind == "always":
                    continue                # a dangling always-on ppip drives nothing
                pid = "%s.%s.%s" % (t, dst, src)
                cands.append((root, pips + [pid], d))
        stack.discard(nid)
        live = [c for c in cands if c[0][0] != "float"]
        if not cands or not live:
            if cands:
                # Only explicit bit-pips from floating nodes are left: that is a
                # configured pip from nothing.
                self.problem("pip driven from a floating node", self.fab.node_name(nid))
            dflt = self.default_of(nid)
            res = (("const", dflt[0], "default"), []) if dflt else (("float",), [])
        else:
            sites = [c for c in live if c[2][0] == "site"]
            if len(live) > 1 and len(sites) == 1 and \
                    all(c[2][0] == "pip" and c[2][4] == "always" for c in live if c is not sites[0]):
                # a decoded site output shadows an always-on ppip that models
                # the same site's route-through (e.g. BUFGCTRL O <- *_IN)
                self.problem("always-ppip shadowed by a used site output",
                             self.fab.node_name(nid))
                live = sites
            if len(live) > 1:
                self.problem("CONTENTION: more than one active driver on a node",
                             "%s <- %s" % (self.fab.node_name(nid), [c[2] for c in live]))
            res = (live[0][0], live[0][1])
        memo[nid] = res
        return res

    # ------------------------------------------------------------- sites
    def decode(self):
        # Every CLB tile, even one with no bits at all: an unused LUT used as
        # a GND source reaches routing through an always-on ppip
        # (CLBLL_LOGIC_OUTS* <- CLBLL_*_A), which carries no bits, so its tile
        # may be absent from the FASM (see decode_clb).
        for tile, tt in self.fab.ttype.items():
            if tt.startswith("CLBL") and tile not in self.feats:
                self.feats[tile] = {}
            if tt == "PSS2" and self.ps7 and tile not in self.feats:
                self.feats[tile] = {}      # the PS7 has no PL configuration bits
        for tile in sorted(self.feats):
            tt = self.fab.ttype[tile]
            if tt.startswith("CLBL"):
                self.decode_clb(tile)
            elif tt.startswith("CLK_BUFG") and not tt.startswith("CLK_BUFG_REBUF"):
                self.decode_bufg(tile)
            elif tt.startswith("CFG_CENTER"):
                self.decode_cfg(tile)
            elif tt in ("RIOB33", "LIOB33", "RIOB33_SING", "LIOB33_SING"):
                self.decode_iob(tile)
            elif tt.startswith("CLK_HROW"):
                self.decode_hrow(tile)
            elif tt.startswith("RIOI3") or tt.startswith("LIOI3"):
                self.decode_ioi(tile)
            elif tt in ("DSP_L", "DSP_R"):
                self.decode_dsp(tile)
            elif tt in ("BRAM_L", "BRAM_R"):
                self.decode_bram(tile)
            elif tt == "PSS2" and self.ps7:
                self.decode_ps7(tile)

    def sitepins(self, tile, sname):
        for s, name in self.fab.sites(tile):
            if name == sname:
                return {p: (v["wire"] if v else None) for p, v in s["site_pins"].items()}
        raise KeyError((tile, sname))

    def decode_clb(self, tile):
        fs = self.feats[tile]
        for s, sname in self.fab.sites(tile):
            pfx = "%s_X%d." % (s["type"], s["x_coord"])
            # Every slice is decoded, configured or not: nextpnr uses an
            # UNUSED LUT (no INIT bits, so O6 = 0) as a GND source
            # (GND_WIRE -> SITEWIRE/<slice>/A in the routed JSON).  Skipping a
            # slice with no slice features left that output floating, and the
            # IMUX it feeds fell back to its VCC default.  Cells nothing reads
            # are dropped later as before.
            if not any(f.startswith(pfx) and v for f, v in fs.items()):
                self.unused_slices.add(sname)
            self.decode_slice(tile, sname, pfx, s["type"],
                              {p: v["wire"] for p, v in s["site_pins"].items() if v})

    def decode_slice(self, tile, site, pfx, stype, pins):
        has = lambda f: self.has(tile, pfx + f)
        val = lambda f: self.val(tile, pfx + f)
        R = lambda p: ("route", tile, pins[p], site, p)
        K = lambda cell, pin: ("int", ("%s/%s" % (site, cell), pin))
        for f in self.feats[tile]:
            if f.startswith(pfx) and re.search(r"\.(RAM|SMALL|SRL)$|WA[78]USED|WEMUX|DI1MUX", f) \
                    and self.feats[tile][f]:
                if "DI1MUX" in f:
                    self.used.add((tile, f))        # LUTRAM data mux: unused unless RAM/SRL
                    continue
                self.problem("REFUSED: LUTRAM/SRL configured", "%s.%s" % (tile, f))
        latch = has("LATCH")
        clkinv = has("CLKINV")
        has("NOCLKINV")
        ffsync = has("FFSYNC")
        ceused, srused = has("CEUSEDMUX"), has("SRUSEDMUX")
        # ---- LUTs: one cell per output; both see the same six physical pins.
        for L in LUTS:
            init = val("%sLUT.INIT" % L)
            for out, bel, width in (("O6", "%s6LUT" % L, 64), ("O5", "%s5LUT" % L, 32)):
                # A LUT6 whose upper half is configured exists even if nothing
                # reads it (nextpnr keeps dead LUTs; so does the die).  Any
                # other LUT exists only if something the bits configure reads it.
                c = Cell("%s/%s" % (site, bel), "SLICE_LUTX",
                         root=(out == "O6" and (init >> 32) != 0))
                for i in range(1, 7):
                    c.ins["A%d" % i] = R("%s%d" % (L, i))
                c.outs = [out]
                tbl = init & ((1 << width) - 1)
                c.params["INIT"] = format(tbl, "0%db" % width)
                for i in range(1, 7 if width == 64 else 6):
                    c.attrs["X_ORIG_PORT_A%d" % i] = "I%d" % (i - 1)
                self.add(c)
        # ---- wide muxes
        for name, d0, d1, s in (("F7AMUX", K("B6LUT", "O6"), K("A6LUT", "O6"), "AX"),
                                ("F7BMUX", K("D6LUT", "O6"), K("C6LUT", "O6"), "CX"),
                                ("F8MUX", K("F7BMUX", "OUT"), K("F7AMUX", "OUT"), "BX")):
            c = Cell("%s/%s" % (site, name), "SELMUX2_1")
            c.ins.update({"0": d0, "1": d1, "S0": R(s)})
            c.outs = ["OUT"]
            self.add(c)
        # ---- CARRY4
        pre = [p for p in ("AX", "CIN", "C1", "C0") if has("PRECYINIT." + p)]
        if len(pre) > 1:
            self.problem("PRECYINIT decodes to more than one value", "%s %s %s" % (tile, site, pre))
        pre = pre[0] if pre else "C0"        # C0 is the all-zero encoding
        c = Cell("%s/CARRY4" % site, "CARRY4")
        if pre == "CIN":
            c.ins["CIN"] = R("CIN")
        elif pre == "AX":
            c.ins["CYINIT"] = R("AX")
        else:
            c.params["PRECYINIT_CONST"] = pre[1]
        for i, L in enumerate(LUTS):
            c.ins["S%d" % i] = K("%s6LUT" % L, "O6")
            c.ins["DI%d" % i] = K("%s5LUT" % L, "O5") if has("CARRY4.%sCY0" % L) else R(L + "X")
        c.outs = ["O%d" % i for i in range(4)] + ["CO%d" % i for i in range(4)]
        self.add(c)
        # ---- flops
        def ff(name, d, zini, zrst, five=False):
            c = Cell("%s/%s" % (site, name), "SLICE_FFX", root=True)
            if latch and not five:
                # LDCE/LDPE (the four FFs of a LATCH slice; fasm2bels ff_bel()):
                # transparent while the clock pin, after CLKINV, is LOW -- i.e.
                # open while CK == CLKINV.  nextpnr encodes that as CLKINV =
                # !IS_CLK_INVERTED, so the cell carries IS_CLK_INVERTED =
                # !CLKINV, the same convention as the routed JSON.  SR is the
                # ASYNCHRONOUS clear (ZRST) or preset; CE is the gate enable.
                c.ins["CK"] = R("CLK")
                c.ins["D"] = d
                c.ins["CE"] = R("CE") if ceused else ("const", 1)
                c.ins["SR"] = R("SR") if srused else ("const", 0)
                c.outs = ["Q"]
                c.params["INIT"] = "0" if zini else "1"
                c.params["IS_CLK_INVERTED"] = "0" if clkinv else "1"
                c.attrs["X_ORIG_TYPE"] = "LDCE" if zrst else "LDPE"
                c.attrs["X_ORIG_PORT_SR"] = "CLR" if zrst else "PRE"
                if ffsync:
                    self.problem("REFUSED: LATCH with FFSYNC set", "%s %s" % (tile, c.name))
                self.add(c)
                return
            if latch and five:
                self.problem("REFUSED: 5FF in a LATCH slice (an asynchronous FF)", "%s %s" % (tile, c.name))
            c.ins["CK"] = R("CLK")
            c.ins["D"] = d
            c.ins["CE"] = R("CE") if ceused else ("const", 1)
            c.ins["SR"] = R("SR") if srused else ("const", 0)
            c.outs = ["Q"]
            c.params["INIT"] = "0" if zini else "1"
            c.attrs["X_ORIG_PORT_SR"] = "R" if zrst else "S"
            c.attrs["X_FFSYNC"] = "1" if ffsync else "0"
            if clkinv:
                self.problem("REFUSED: inverted slice clock (CLKINV)", "%s %s" % (tile, c.name))
            if srused and not ffsync:
                # asynchronous SR: FDCE (clear) / FDPE (preset); prims.v models
                # it since 2026-11-01 (gen.py passes ASYNC from X_ORIG_TYPE)
                c.attrs["X_ORIG_TYPE"] = "FDCE" if zrst else "FDPE"
                c.attrs["X_ORIG_PORT_SR"] = "CLR" if zrst else "PRE"
            self.add(c)
        for i, L in enumerate(LUTS):
            srcs = {"%sX" % L: R(L + "X"), "O6": K("%s6LUT" % L, "O6"), "O5": K("%s5LUT" % L, "O5"),
                    "CY": K("CARRY4", "CO%d" % i), "XOR": K("CARRY4", "O%d" % i)}
            if L == "A":
                srcs["F7"] = K("F7AMUX", "OUT")
            if L == "C":
                srcs["F7"] = K("F7BMUX", "OUT")
            if L == "B":
                srcs["F8"] = K("F8MUX", "OUT")
            sel = [k for k in srcs if has("%sFFMUX.%s" % (L, k))]
            if len(sel) > 1:
                self.problem("FFMUX decodes to more than one value", "%s %s %s" % (tile, site, sel))
            if sel:
                ff("%sFF" % L, srcs[sel[0]], has("%sFF.ZINI" % L), has("%sFF.ZRST" % L))
                self.sout(tile, pins, site, L + "Q", ("%s/%sFF" % (site, L), "Q"))
            sel5 = [k for k, src in (("IN_A", K("%s5LUT" % L, "O5")), ("IN_B", R(L + "X")))
                    if has("%s5FFMUX.%s" % (L, k))]
            if sel5:
                ff("%s5FF" % L, K("%s5LUT" % L, "O5") if sel5[0] == "IN_A" else R(L + "X"),
                   has("%s5FF.ZINI" % L), has("%s5FF.ZRST" % L), five=True)
            # site outputs
            self.sout(tile, pins, site, L, ("%s/%s6LUT" % (site, L), "O6"))
            outsel = dict(srcs)
            outsel.pop("%sX" % L)
            outsel["%s5Q" % L] = K("%s5FF" % L, "Q")
            sel = [k for k in outsel if has("%sOUTMUX.%s" % (L, k))]
            if len(sel) > 1:
                self.problem("OUTMUX decodes to more than one value", "%s %s %s" % (tile, site, sel))
            if sel:
                self.sout(tile, pins, site, L + "MUX", outsel[sel[0]][1])
        self.sout(tile, pins, site, "COUT", ("%s/CARRY4" % site, "CO3"))

    def decode_bufg(self, tile):
        for s, sname in self.fab.sites(tile):
            if s["type"] != "BUFGCTRL":
                continue
            pfx = "BUFGCTRL.BUFGCTRL_X%dY%d." % (s["x_coord"], s["y_coord"])   # tile-relative
            if not self.has(tile, pfx + "IN_USE"):
                continue
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            c = Cell("%s/BUFGCTRL" % sname, "BUFGCTRL", root=True)
            for p in ("I0", "I1", "S0", "S1", "CE0", "CE1", "IGNORE0", "IGNORE1"):
                c.ins[p] = ("route", tile, pins[p], sname, p)
            c.outs = ["O"]
            inv = {"S0": not self.has(tile, pfx + "ZINV_S0"), "S1": not self.has(tile, pfx + "ZINV_S1"),
                   "CE0": not self.has(tile, pfx + "ZINV_CE0"), "CE1": not self.has(tile, pfx + "ZINV_CE1"),
                   "IGNORE0": self.has(tile, pfx + "IS_IGNORE0_INVERTED"),
                   "IGNORE1": self.has(tile, pfx + "IS_IGNORE1_INVERTED")}
            for p, v in inv.items():
                if v:
                    c.params["IS_%s_INVERTED" % p] = "1"
            for f in ("INIT_OUT", "PRESELECT_I1", "ZPRESELECT_I0"):
                self.has(tile, pfx + f)
            c._inv = inv
            self.add(c)
            self.sout(tile, pins, sname, "O", (c.name, "O"))

    def decode_hrow(self, tile):
        """BUFHCE is a buffer the clock passes THROUGH (prjxray models I->O as
        an always-on ppip); it passes only if configured IN_USE with CE=1.
        check_clock_enables() holds every routed path through one to that."""
        self.bufhce = getattr(self, "bufhce", {})
        for s, sname in self.fab.sites(tile):
            if s["type"] != "BUFHCE":
                continue
            pfx = "BUFHCE.BUFHCE_X%dY%d." % (s["x_coord"], s["y_coord"])   # tile-relative
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            self.bufhce[(tile, pins["I"])] = (sname, self.has(tile, pfx + "IN_USE"),
                                              not self.has(tile, pfx + "ZINV_CE"), pins["CE"])
            self.has(tile, pfx + "CE_TYPE.ASYNC")
            self.has(tile, pfx + "INIT_OUT")
        for f in self.feats[tile]:
            if re.match(r"CLK_HROW_R_CK_GCLK\d+_ACTIVE$", f):
                self.used.add((tile, f))

    def decode_ps7(self, tile):
        """The PS7 (--ps7 only: the bits do not say whether the PS drives the
        PL, so a design that uses it says so).  Only the pins gls/ps/ps7_pins.py
        lists are modelled (M_AXI_GP0 + FCLK); the rest are left out."""
        sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "ps"))
        import ps7_pins
        for s, sname in self.fab.sites(tile):
            if s["type"] != "PS7":
                continue
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            c = Cell("%s/PS7" % sname, "PS7_PS7", root=True)
            for p in ps7_pins.INPUTS:
                c.ins[p] = ("route", tile, pins[p], sname, p)
            c.outs = list(ps7_pins.OUTPUTS)
            self.add(c)
            for p in c.outs:
                self.sout(tile, pins, sname, p, (c.name, p))

    def decode_cfg(self, tile):
        for f in list(self.feats[tile]):
            m = re.match(r"BSCAN\.JTAG_CHAIN_(\d)$", f)
            if not m:
                continue
            self.used.add((tile, f))
            n = int(m.group(1))
            for s, sname in self.fab.sites(tile):
                if s["type"] == "BSCAN" and s["site_pins"]["TDO"]["wire"].endswith("BSCAN%d_TDO" % n):
                    pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
                    c = Cell("%s/BSCAN" % sname, "BSCAN", root=True)
                    c.ins["TDO"] = ("route", tile, pins["TDO"], sname, "TDO")
                    c.outs = ["CAPTURE", "DRCK", "RESET", "RUNTEST", "SEL", "SHIFT",
                              "TCK", "TDI", "TMS", "UPDATE"]
                    c.params["JTAG_CHAIN"] = format(n, "032b")
                    self.add(c)
                    for p in c.outs:
                        self.sout(tile, pins, sname, p, (c.name, p))
        for f in self.feats[tile]:
            if f.startswith("ALWAYS_ON_PROP"):
                self.used.add((tile, f))

    def decode_ioi(self, tile):
        """OLOGIC used as a plain output path (OMUX.D1, OQUSED): D1 -> OQ.  An
        ILOGIC/IDELAY default feature set (bit2fasm prints the all-zero
        encodings) is accepted only if no ILOGIC output is routed anywhere."""
        self.ologic = getattr(self, "ologic", {})
        n_ol = sum(1 for s, _ in self.fab.sites(tile) if s["type"] == "OLOGICE3")
        for s, sname in self.fab.sites(tile):
            if s["type"] != "OLOGICE3":
                continue
            # FASM's _Y<n> counts from the TOP of the tile pair (Y0 = the site
            # with the larger y, wires *OLOGIC0*), as in fasm2bels get_ioi_site
            pfx = "OLOGIC_Y%d." % (n_ol - 1 - s["y_coord"])
            if not self.has(tile, pfx + "OQUSED"):
                continue
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            if not self.has(tile, pfx + "OMUX.D1"):
                self.problem("REFUSED: OLOGIC OQ not from D1 (OSERDES/ODDR mode)", "%s %s" % (tile, sname))
                continue
            self.has(tile, pfx + "OSERDES.DATA_RATE_TQ.BUF")
            # D1 -> OQ is then a plain wire: prjxray-db models it as an
            # always-on ppip, so the route walk passes through it.
            # check_path_configs() holds every path through that ppip to an
            # OLOGIC configured exactly like this.  The pad's output enable is
            # TQ = T1 (BUF mode), T1 inverted unless ZINV_T1.
            self.ologic[(tile, pins["OQ"])] = (sname, ("route", tile, pins["T1"]),
                                               not self.has(tile, pfx + "ZINV_T1"))
        n_il = sum(1 for s, _ in self.fab.sites(tile) if s["type"] == "ILOGICE3")
        for s, sname in self.fab.sites(tile):
            if s["type"] != "ILOGICE3":
                continue
            pfx = "ILOGIC_Y%d." % (n_il - 1 - s["y_coord"])
            if any(self.feats[tile].get(pfx + f) for f in ("ISERDES.IN_USE", "IDDR_OR_ISERDES.IN_USE")):
                self.problem("REFUSED: ILOGIC in ISERDES/IDDR mode", "%s %s" % (tile, sname))
                continue
            if not self.has(tile, pfx + "ZINV_D"):
                continue
            # passthrough (fasm2bels ioi_models: ZINV_D and no ISERDES/IDDR): O = D
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            c = Cell("%s/ILOGIC_D_O" % sname, "ROUTETHRU")
            c.ins["I"] = ("route", tile, pins["D"], sname, "D")
            c._thru_pip = "%s.%s.%s" % (tile, pins["O"], pins["D"])    # the site's D -> O
            c.outs = ["O"]
            self.add(c)
            self.sout(tile, pins, sname, "O", (c.name, "O"))
        for f in self.feats[tile]:
            if re.match(r"(ILOGIC|IDELAY)_Y\d\.", f) and \
                    re.search(r"IDELMUXE3\.P1|IFF\.SRTYPE\.ASYNC|ISERDES\.(MODE\.MASTER|NUM_CE\.N1)|"
                              r"IDELAY_TYPE_FIXED|ZINV_|IFFDELMUXE3\.P0|IDELMUXE3\.P0", f):
                self.used.add((tile, f))        # all-zero default encodings; no input used

    def decode_iob(self, tile):
        n_iob = len(self.fab.sites(tile))
        for s, sname in self.fab.sites(tile):
            pfx = "IOB_Y%d." % (n_iob - 1 - s["y_coord"])     # Y0 = IOB33M, the upper site
            drive = [f for f in self.feats[tile] if f.startswith(pfx) and ".DRIVE." in f]
            for f in self.feats[tile]:
                if f.startswith(pfx):
                    self.used.add((tile, f))    # electrical settings: no logic meaning
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            if any(f.startswith(pfx) and (f.endswith(".IN") or f.endswith(".IN_ONLY"))
                   for f in self.feats[tile]):
                pad = Cell("%s/IOB33/PAD" % sname, "PAD", root=True)
                pad.outs = ["PAD"]
                self.add(pad)
                ib = Cell("%s/IOB33/INBUF_EN" % sname, "IOB33_INBUF_EN", root=True)
                ib.ins["PAD"] = ("int", (pad.name, "PAD"))
                ib.outs = ["OUT"]
                self.add(ib)
                self.sout(tile, pins, sname, "I", (ib.name, "OUT"))
            if not drive:
                continue
            ob = Cell("%s/IOB33/OUTBUF" % sname, "IOB33_OUTBUF", root=True)
            ob.ins["IN"] = ("route", tile, pins["O"], sname, "O")
            ob.outs = ["OUT"]
            self.add(ob)
            pad = Cell("%s/IOB33/PAD" % sname, "PAD", root=True)
            pad.ins["PAD"] = ("int", (ob.name, "OUT"))
            self.add(pad)

    # ------------------------------------------------------------- build
    def build(self):
        self.collect_pips()
        self.decode()
        self._memo = {}
        # every routed input pin of every candidate cell
        self.sink_root = {}
        for c in self.cells.values():
            for p, src in c.ins.items():
                if src[0] == "route":
                    nid = self.fab.node(src[1], src[2])
                    self.sink_root[(c.name, p)] = self.resolve(nid)
        # liveness: a non-root cell exists only if a live cell consumes it
        live = set(self.cells)
        while True:
            consumed = set()
            for cn in live:
                c = self.cells[cn]
                for p, src in c.ins.items():
                    d = self.driver_of(c, p)
                    if d and d[0] == "drv":
                        consumed.add(d[1][0])
            nl = {cn for cn in live if self.cells[cn].root or cn in consumed}
            if nl == live:
                break
            live = nl
        self.live = live
        for cn in sorted(set(self.cells) - live):
            del self.cells[cn]
        # S8: a DSP48E1's BCOUT is an output of the cell only where a cascaded
        # BCIN (traced only on a B_INPUT=CASCADE site) reads it; check_dsp()
        # decides whether that cell's BCOUT is modelled
        bcout = collections.defaultdict(set)
        for c in self.cells.values():
            for p in c.ins:
                d = self.driver_of(c, p)
                if d[0] == "drv" and d[1][0] in self.cells and \
                        self.cells[d[1][0]].type == "DSP48E1_DSP48E1" and re.fullmatch(r"BCOUT\d+", d[1][1]):
                    bcout[d[1][0]].add(d[1][1])
        for cn, ps in bcout.items():
            self.cells[cn].outs.extend(p for p in self._bus(self.DSP_EXT_OUT) if p in ps)
        # every consumed driver must exist
        for c in self.cells.values():
            for p in list(c.ins):
                d = self.driver_of(c, p)
                if d and d[0] == "drv" and d[1][0] in self.cells and \
                        d[1][1] not in self.cells[d[1][0]].outs:
                    self.problem("REFUSED: a sink reads a bel output that is not modelled",
                                 "%s/%s <- %s/%s" % (c.name, p, d[1][0], d[1][1]))
                if d and d[0] == "drv" and d[1][0] not in self.cells:
                    self.problem("sink driven by a bel that is not configured", "%s/%s <- %s" % (c.name, p, d))
                if d and d[0] == "float" and (c.type, p) == ("BUFGCTRL", "I1"):
                    # unused clock input of a BUFGCTRL; check_bufg() proves the
                    # control pins deselect it, so it is left unconnected
                    self.notes.append("%s/I1 is not driven (deselected: see check_bufg)" % c.name)
                    c.ins.pop(p)
                    continue
                if d and d[0] == "float" and p in getattr(c, "_float_ok", ()):
                    continue            # resolved by the cell's own check (DSP tile default)
                if d and d[0] == "float":
                    self.problem("FLOATING input: nothing drives this pin's node", "%s/%s" % (c.name, p))

    def driver_of(self, c, p):
        src = c.ins[p]
        if src[0] == "route":
            root, _ = self.sink_root[(c.name, p)]
            if root[0] == "drv":
                return ("drv", root[1])
            if root[0] == "const":
                return ("const", root[1], root[2])
            return ("float",)
        if src[0] == "int":
            return ("drv", src[1])
        return ("const", src[1], "site")

    def lut_const_drv(self, d):
        """('const', v, 'lut') when the driver d is a decoded LUT whose INIT is all 0 / all 1 -- its output is that
        constant whatever its inputs -- else d unchanged. nextpnr can route a GND / VCC tie out of a LUT in a
        CONFIGURED slice (the unused-slice case is folded in sink_root already). Added 2026-11-30: share_test_2's
        v14st2 routes s2-s4 tie a DSP48E1's CARRYINSEL to GND through SLICE_X2Y43/A6LUT (INIT 0), check_dsp refused
        the DSP as "not a constant", and the full stack built no netlist (P=NA, NOT-A-BOARD-ROUTE). fasm_equiv.py's
        lut_const() folds the same LUTs on the json / bits comparison."""
        try:
            c = self.cells.get(d[1][0])
        except (IndexError, TypeError):
            return d
        if c is None or c.type != "SLICE_LUTX":
            return d
        init = str(c.params.get("INIT", ""))
        if init and set(init) <= {"0"}:
            return ("const", 0, "lut")
        if init and set(init) <= {"1"}:
            return ("const", 1, "lut")
        return d

    # ------------------------------------------------------------- checks
    # ------------------------------------------------------------- DSP48E1
    DSP_IN = [("A", 30), ("ACIN", 30), ("B", 18), ("C", 48), ("PCIN", 48)]
    DSP_CTL = [("OPMODE", 7), ("ALUMODE", 4), ("INMODE", 5), ("CARRYINSEL", 3), ("CARRYIN", 0)]
    DSP_OUT = [("P", 48), ("PCOUT", 48), ("ACOUT", 30)]
    # S8 (dsp_model.py): traced only where the bits use them (decode_dsp, build)
    DSP_EXT_IN = [("D", 25), ("BCIN", 18)]
    DSP_EXT_OUT = [("BCOUT", 18)]

    @staticmethod
    def _bus(groups):
        return [g if n == 0 else "%s%d" % (g, i) for g, n in groups for i in range(max(n, 1))]

    def decode_dsp(self, tile):
        """DSP48E1, from its bits.  Configuration bits as nextpnr's fasm.cc
        writes them (and prjxray-db names them): AREG_0/AREG_2 (no bit = 1),
        Z<x>REG[0] present = register off, ZAREG_2_ACASCREG_1 present = NOT
        (AREG=2 and ACASCREG=1), ZIS_<pin>_INVERTED present = not inverted,
        A_INPUT[0]/B_INPUT[0] = cascade, USE_DPORT[0], USE_SIMD_*.  The
        control pins are resolved like every other input, through routing; the
        ones with no interconnect path (INMODE0..4, ALUMODE2/3, OPMODE6,
        CARRYINSEL2, ...) through the tile's DSP_GND_*/DSP_VCC_* bits, which
        BYPASS the site inverter -- patches/nextpnr-xilinx-dsp-constpins.patch,
        measured on the board.  check_dsp() decodes and refuses."""
        side = self.fab.ttype[tile][-1]
        for s, sname in self.fab.sites(tile):
            if s["type"] != "DSP48E1":
                continue
            n = s["y_coord"]
            pfx = "DSP48.DSP_%d." % n
            feats = [f for f, v in self.feats[tile].items() if f.startswith(pfx) and v]
            if not any(re.match(r"DSP48\.DSP_\d\.(AREG_|BREG_|Z|MASK|PATTERN|A_INPUT|B_INPUT|USE_)", f)
                       for f in feats):
                continue
            pins = {p: v["wire"] for p, v in s["site_pins"].items() if v}
            c = Cell("%s/DSP48E1" % sname, "DSP48E1_DSP48E1", root=True)
            for p in self._bus(self.DSP_IN) + self._bus(self.DSP_CTL):
                c.ins[p] = ("route", tile, pins[p], sname, p)
            # S8: D (USE_DPORT) and BCIN (B_INPUT=CASCADE) are traced only on a
            # site whose bits configure them, so every other DSP decodes as it
            # always did.  A D pin has three sources in prjxray-db: the
            # DSP_GND_*/DSP_VCC_* tie-off bits and ONE tile pip from a BYP/FAN
            # interconnect wire that has no bits at all (not in segbits, not an
            # "always" ppip).  ASSUMPTION (README.md): with neither tie-off bit
            # set the pin reads that wire -- nextpnr routes D that way and
            # writes no bit for it.
            if self.feats[tile].get(pfx + "USE_DPORT", 0) & 1:
                info = self.fab.tt(self.fab.ttype[tile])
                for p in self._bus(self.DSP_EXT_IN[:1]):
                    w = pins[p]
                    src = [x for (d, x) in info["pips"] if d == w and not x.startswith(("DSP_GND", "DSP_VCC"))
                           and x not in info["always"].get(w, ())]
                    if len(src) != 1:
                        self.problem("REFUSED: DSP48E1 D pin without exactly one routing pip in prjxray-db",
                                     "%s/%s: %s" % (sname, p, src))
                        continue
                    self.dsp_bitless[(tile, w)] = src[0]
                    c.ins[p] = ("route", tile, w, sname, p)
            if self.feats[tile].get(pfx + "B_INPUT", 0) & 1:
                for p in self._bus(self.DSP_EXT_IN[1:]):
                    c.ins[p] = ("route", tile, pins[p], sname, p)
            # a REGISTERED DSP (S7) also reads its clock and the CE/RST pins of
            # the registers that are on; a combinational one never gets them
            reg, _notes, _why = self.dsp_reg_bits(tile, pfx)
            for p in dsp_model.reg_config(reg)[1]:
                c.ins[p] = ("route", tile, pins[p], sname, p)
            c.outs = self._bus(self.DSP_OUT)
            self.add(c)
            for p, v in s["site_pins"].items():
                if v and "res" in v:                      # an output site pin
                    self.sout(tile, pins, sname, p, (c.name, p))
            c._dsp = (tile, n, pfx, side)
            # tile-constant pins resolve in check_dsp(); the dedicated cascade
            # inputs float when nothing cascades in, and check_dsp() refuses
            # that only if the decoded mode READS them
            c._float_ok = {p for p in c.ins if p in self.dsp_const_only(side)
                           or re.fullmatch(r"(ACIN|PCIN|BCIN)\d+", p)}

    def dsp_reg_bits(self, tile, pfx):
        """-> (reg, notes, why): the register parameters the bits configure.

        A/B (prjxray fuzzers/100-dsp-mskpat: AREG_0 = (AREG==0), AREG_2 =
        (AREG==2), ZAREG_2_ACASCREG_1 present = NOT (AREG==2 and ACASCREG==1)):
            AREG_0 AREG_2 Z    AREG ACASCREG
              1      0    1     0      0
              0      0    1     1      1
              0      1    1     2      2
              0      1    0     2      1
              0      0    0     2      1   <- what the UNPATCHED writer
                                               wrote for AREG=1/ACASCREG=1
              1      .    0     refused (AREG=0 contradicts the conjunction)
              1      1    .     refused
        The fifth row is the dsp-areg bug: patches/nextpnr-xilinx-dsp-areg.
        patch says silicon reads it as AREG=2 (the conjunction bit is CLEAR,
        i.e. "AREG=2 and ACASCREG=1" is asserted).  ASSUMPTION: that the
        conjunction bit, not the absent AREG_2 bit, decides -- no board
        readback of this row exists (the board A/B on this patch ran with A
        gated to zero by the constpins bug, so it could not see it).
        Other registers: Z<r>[0] present = off."""
        def has(f):
            m = re.fullmatch(r"(.*)\[(\d+)\]", f)
            if m:
                return bool((self.val(tile, pfx + m.group(1)) >> int(m.group(2))) & 1)
            return self.has(tile, pfx + f)
        reg, notes, why = {}, [], []
        for X in "AB":
            r0, r2, z = has("%sREG_0" % X), has("%sREG_2" % X), has("Z%sREG_2_%sCASCREG_1" % (X, X))
            if r0 and r2:
                why.append("%sREG_0 and %sREG_2 both set" % (X, X))
                reg[X + "REG"], reg[X + "CASCREG"] = None, None
            elif r0:
                reg[X + "REG"] = 0
                reg[X + "CASCREG"] = 0 if z else None
                if not z:
                    why.append("%sREG=0 with Z%sREG_2_%sCASCREG_1 CLEAR" % (X, X, X))
            elif r2:
                reg[X + "REG"], reg[X + "CASCREG"] = 2, (2 if z else 1)
            elif z:
                reg[X + "REG"], reg[X + "CASCREG"] = 1, 1
            else:
                reg[X + "REG"], reg[X + "CASCREG"] = 2, 1
                notes.append("%sREG: no %sREG_0/%sREG_2 bit and Z%sREG_2_%sCASCREG_1 CLEAR -- the unpatched "
                             "writer's %sREG=1, decoded as silicon %sREG=2/%sCASCREG=1 "
                             "(patches/nextpnr-xilinx-dsp-areg.patch)" % ((X,) * 8))
        for r in ("ADREG", "ALUMODEREG", "CARRYINREG", "CARRYINSELREG", "CREG", "DREG",
                  "INMODEREG", "MREG", "OPMODEREG", "PREG"):
            reg[r] = 0 if has("Z%s[0]" % r) else 1
        return reg, notes, why

    def dsp_const_only(self, side):
        """Pins prjxray reaches ONLY through a DSP_GND/DSP_VCC tile bit."""
        if not hasattr(self, "_dsp_co"):
            self._dsp_co = {}
        if side not in self._dsp_co:
            info = self.fab.tt("DSP_%s" % side)
            dst = collections.defaultdict(set)
            for (d, srcw) in info["pips"]:
                m = re.match(r"DSP_0_(\w+)$", d)
                if m:
                    dst[m.group(1)].add(srcw)
            for d, srcs in info["always"].items():
                m = re.match(r"DSP_0_(\w+)$", d)
                if m:
                    dst[m.group(1)] |= set(srcs)
            # pins that CAN take a tile constant (they may also have a routed path)
            self._dsp_co[side] = {p for p, srcs in dst.items()
                                  if any(x.startswith(("DSP_GND", "DSP_VCC")) for x in srcs)}
        return self._dsp_co[side]

    def check_dsp(self):
        for c in list(self.cells.values()):
            if c.type != "DSP48E1_DSP48E1":
                continue
            tile, n, pfx, side = c._dsp
            def has(f):
                # "NAME[i]" features are parsed into one integer per NAME
                m = re.fullmatch(r"(.*)\[(\d+)\]", f)
                if m:
                    return bool((self.val(tile, pfx + m.group(1)) >> int(m.group(2))) & 1)
                return self.has(tile, pfx + f)
            co = self.dsp_const_only(side)
            why = []
            # ---- configuration bits
            # registers (S7): dsp_reg_bits() decodes, dsp_model.reg_config()
            # decides which prims.v models; a combinational DSP decodes and
            # is checked exactly as before
            reg, rnotes, rwhy = self.dsp_reg_bits(tile, pfx)
            why.extend(rwhy)
            if None not in reg.values():
                rp, rpins, rcwhy = dsp_model.reg_config(reg)
                why.extend(rcwhy)
                regd = dsp_model.registered(rp)
            else:
                rp, rpins, regd = None, [], False
            for nt in rnotes:
                self.problem("NOTE: DSP48E1 register decode", "%s: %s" % (c.name, nt))
            a_cascade = has("A_INPUT[0]")
            # S8: B_INPUT=CASCADE, USE_DPORT=TRUE and a BCOUT some cascaded BCIN
            # reads (build()) go to dsp_model.config(), which models exactly
            # share_test_2's use of them and refuses the rest
            b_cascade = has("B_INPUT[0]")
            dport = has("USE_DPORT[0]")
            bcout = any(re.fullmatch(r"BCOUT\d+", p) for p in c.outs)
            for f in ("USE_SIMD_FOUR12", "USE_SIMD_FOUR12_TWO24"):
                if has(f):
                    why.append(f)
            for f in self.feats[tile]:
                if f.startswith(pfx) and re.search(r"\.(MASK|PATTERN|SEL_MASK|AUTORESET)", f):
                    self.used.add((tile, f))      # pattern detector: no modelled output reads it
            clk_not_inv = has("ZIS_CLK_INVERTED")   # read (consumed) whatever the registers
            if regd and not clk_not_inv:
                c.params["IS_CLK_INVERTED"] = "1"
            # ---- control pins
            words = {}
            for g, w in self.DSP_CTL:
                val = 0
                for i in range(max(w, 1)):
                    pin = g if w == 0 else "%s%d" % (g, i)
                    d = self.driver_of(c, pin)
                    root, pips = self.sink_root[(c.name, pin)]
                    via_tile = bool(pips) and pips[-1].split(".")[2].startswith(("DSP_GND", "DSP_VCC"))
                    if pin in co and (via_tile or d[0] == "float"):
                        # no inverter on this path; no bit at all = the tile
                        # default, which the board showed is 1 (INMODE 00000 ->
                        # 11111 under the unpatched writer)
                        v = d[1] if d[0] == "const" else 1
                        if d[0] != "const":
                            self.problem("DSP const-only pin with no DSP_GND/VCC bit (tile default 1)",
                                         "%s/%s" % (c.name, pin))
                        c.params.pop("IS_%s_INVERTED" % pin, None)
                    else:
                        if d[0] == "drv":
                            d = self.lut_const_drv(d)
                        if d[0] != "const":
                            why.append("control pin %s is not a constant (%s)" % (pin, d))
                            continue
                        zis = ("ZIS_%s_INVERTED[%d]" % (g, i)) if w else ("ZIS_%s_INVERTED" % g)
                        inv = 0 if has(zis) else 1
                        if g in ("CARRYINSEL",):
                            inv = 0                       # no inverter on CARRYINSEL
                        v = d[1] ^ inv
                        if inv:
                            c.params["IS_%s_INVERTED" % (pin if w == 0 else "%s[%d]" % (g, i))] = "1"
                    val |= v << i
                words[g] = val
            c._words = words
            # const-only pins: hand gen.py the PHYSICAL value (it XORs IS_*,
            # which a const-only pin must therefore not carry)
            vcc, gnd = [], []
            for pin in sorted(co & set(c.ins)):
                d = self.driver_of(c, pin)
                root, pips = self.sink_root[(c.name, pin)]
                if d[0] == "float" or (pips and pips[-1].split(".")[2].startswith(("DSP_GND", "DSP_VCC"))):
                    v = d[1] if d[0] == "const" else 1
                    (vcc if v else gnd).append(pin)
                    c.ins.pop(pin)
            c.attrs["DSP_VCC_PINS"] = " ".join(vcc)
            c.attrs["DSP_GND_PINS"] = " ".join(gnd)
            for r, v in reg.items():
                c.params[r] = format(v if v is not None else 0, "032b")
            c.params.update({"USE_MULT": "MULTIPLY", "USE_SIMD": "ONE48", "USE_DPORT": "TRUE" if dport else "FALSE",
                             "B_INPUT": "CASCADE" if b_cascade else "DIRECT",
                             "A_INPUT": "CASCADE" if a_cascade else "DIRECT"})
            c.attrs["FASM2NET_DSP"] = "OPMODE=%s ALUMODE=%s INMODE=%s CARRYINSEL=%s CARRYIN=%d A_INPUT=%s" % (
                format(words["OPMODE"], "07b"), format(words["ALUMODE"], "04b"),
                format(words["INMODE"], "05b"), format(words["CARRYINSEL"], "03b"),
                words["CARRYIN"], "CASCADE" if a_cascade else "DIRECT")
            # S8 (nothing is appended for a DSP without them)
            c.attrs["FASM2NET_DSP"] += "".join(" " + n for n, f in (
                ("B_INPUT=CASCADE", b_cascade), ("USE_DPORT=TRUE", dport), ("BCOUT=read", bcout)) if f)
            if dport:
                # INMODE reaches the site through its DSP_GND/DSP_VCC tie-off
                # bits, which bypass the site inverter (constpins patch,
                # board-measured), so ZIS_INMODE_INVERTED changes no decoded
                # value: consumed, not applied
                self.val(tile, pfx + "ZIS_INMODE_INVERTED")
                # the D pins whose path ends in the bit-less pip; any other D
                # pin is on a tie-off bit, which is not modelled (refused below)
                via = [p for p in ("D%d" % i for i in range(25)) if p in c.ins and self.sink_root[(c.name, p)][1]
                       and (tile, self.sink_root[(c.name, p)][1][-1].split(".")[1]) in self.dsp_bitless]
                if via:
                    self.problem("NOTE: DSP48E1 D pins read through their bit-less BYP/FAN tile pip "
                                 "(ASSUMPTION: no DSP_GND/DSP_VCC tie-off bit = the routed input; README.md)",
                                 "%s: %d pins (%s..%s)" % (c.name, len(via), via[0], via[-1]))
                for p in via:
                    root = self.sink_root[(c.name, p)][0]
                    if root[0] == "const" and root[2] == "default":
                        why.append("%s reads its interconnect wire, which nothing drives (INT default)" % p)
                        break
                tied = [p for p in ("D%d" % i for i in range(25)) if p not in via]
                if tied:
                    why.append("USE_DPORT=TRUE with D pins on a DSP_GND/DSP_VCC tie-off bit, not routed "
                               "(%d: %s; not modelled)" % (len(tied), " ".join(tied[:4])))
            # ---- the configurations prims.v models (gen.py dsp_config, dsp_model.py)
            op = words["OPMODE"]
            if regd:
                c.attrs["FASM2NET_DSP"] += " " + " ".join("%s=%d" % (k, rp[k]) for k in dsp_model.REGS)
                # the clock must come from somewhere live; CE/RST are whatever
                # the routing gives (constants through the IMUX default, or nets)
                if self.driver_of(c, "CLK")[0] != "drv":
                    why.append("registered but CLK is %s" % (self.driver_of(c, "CLK"),))
            cfg, cwhy = dsp_model.config(op, words["ALUMODE"], words["INMODE"],
                                         words["CARRYINSEL"], words["CARRYIN"], rp if regd else None,
                                         dport=dport, bcasc=b_cascade, bcout=bcout)
            undriven = []
            for p in [q for q in c.ins if re.fullmatch(r"(ACIN|PCIN|BCIN)\d+", q)]:
                if self.driver_of(c, p)[0] != "float":
                    continue
                read = (p.startswith("ACIN") and a_cascade and
                        int(p[4:]) < (30 if "A30" in cfg["reads"] else 25)) or \
                       (p.startswith("PCIN") and "PCIN" in cfg["reads"]) or \
                       (p.startswith("BCIN") and "BCIN" in cfg["reads"])
                if read:
                    undriven.append(p)
                c.ins.pop(p)
            if undriven:
                why.append("%d cascade inputs read by the decoded mode but undriven (%s..%s)"
                           % (len(undriven), undriven[0], undriven[-1]))
            if cwhy:
                why.append("OPMODE=%s ALUMODE=%s INMODE=%s CARRYINSEL=%s CARRYIN=%d: %s" % (
                    format(op, "07b"), format(words["ALUMODE"], "04b"),
                    format(words["INMODE"], "05b"), format(words["CARRYINSEL"], "03b"),
                    words["CARRYIN"], "; ".join(cwhy)))
            elif not dsp_model.is_default(cfg):
                # modelled (prims.v simulates it); counted so report.txt names it
                self.problem("NOTE: DSP48E1 outside the default multiply, simulated by dsp_model.py",
                             "%s: %s" % (c.name, c.attrs["FASM2NET_DSP"]))
            if why:
                self.problem("REFUSED: DSP48E1 configuration outside the modelled one",
                             "%s: %s" % (c.name, "; ".join(why)))
                c.attrs["FASM2NET_REFUSED"] = "; ".join(why)

    # ------------------------------------------------------------- RAMB18E1
    # ONE configuration is modelled: the one cells/rtl/bd_mem.v instantiates
    # (cells/gls/prims.v RAMB18E1_RAMB18E1).  A RAMB18 half configured any other
    # way is REFUSED, never decoded as this one.
    #
    # The lower half (FASM RAMB18_Y0) is prjxray's FIFO18E1 site, whose pins
    # carry FIFO names (DO, RDCLK, RDEN, RST, ...); the upper half (RAMB18_Y1)
    # is the RAMB18E1 site.  Both sites' TILE WIRES carry the RAMB18E1 names
    # (BRAM_FIFO18_DOADO3, BRAM_RAMB18_CLKARDCLK), and so does nextpnr's
    # routing (SITEWIRE/RAMB18_X0Y26/DOADO3), so pins are named from the wire.
    BRAM_IN = [("ADDRARDADDR", 14), ("ADDRATIEHIGH", 2), ("DIADI", 16), ("DIPADIP", 2), ("WEA", 4),
               ("CLKARDCLK", 0), ("ENARDEN", 0), ("RSTRAMARSTRAM", 0), ("RSTREGARSTREG", 0),
               ("REGCEAREGCE", 0), ("ADDRBWRADDR", 14), ("ADDRBTIEHIGH", 2), ("DIBDI", 16),
               ("DIPBDIP", 2), ("WEBWE", 8), ("CLKBWRCLK", 0), ("ENBWREN", 0), ("RSTRAMB", 0),
               ("RSTREGB", 0), ("REGCEB", 0)]
    BRAM_OUT = [("DOADO", 16), ("DOPADOP", 2), ("DOBDO", 16), ("DOPBDOP", 2)]
    # the pins prims.v reads; every other input may float (port B, the output
    # register's pins) -- check_bram() proves port B is off
    BRAM_READ = re.compile(r"^(ADDRARDADDR\d+|DIADI\d+|DIPADIP\d|WEA\d|CLKARDCLK|ENARDEN|RSTRAMARSTRAM)$")
    # port B's pins prims.v reads when port B is a write port (2026-11-30, rtl/optin/bd_mem2p.v: READ/WRITE_WIDTH_B_18;
    # check_bram() proves the rest of that configuration): the address, data, the four write enables of an x18 port,
    # its clock and enable.  For a RAM with port B off they may float, as before.
    BRAM_READ_B = re.compile(r"^(ADDRBWRADDR\d+|DIBDI\d+|DIPBDIP\d|WEBWE[0-3]|CLKBWRCLK|ENBWREN)$")
    BRAM_INV = ("CLKARDCLK", "CLKBWRCLK", "ENARDEN", "ENBWREN", "RSTRAMARSTRAM", "RSTRAMB",
                "RSTREGARSTREG", "RSTREGB")
    # configuration features of a USED half that this model accepts (value
    # checked in check_bram), and the all-zero encodings bit2fasm prints for
    # an UNUSED half and for the tile (the defaults: nothing configured)
    BRAM_USED_OK = {"IN_USE", "READ_WIDTH_A_18", "WRITE_WIDTH_A_18", "READ_WIDTH_B_1", "WRITE_WIDTH_B_1",
                    "READ_WIDTH_B_18", "WRITE_WIDTH_B_18", "WRITE_MODE_B_READ_FIRST",
                    "RDADDR_COLLISION_HWCONFIG_DELAYED_WRITE", "RSTREG_PRIORITY_A_RSTREG",
                    "RSTREG_PRIORITY_B_RSTREG", "ZINIT_A", "ZINIT_B", "ZSRVAL_A", "ZSRVAL_B"} | \
        {"ZINV_" + p for p in BRAM_INV}
    BRAM_UNUSED_OK = {"READ_WIDTH_A_1", "READ_WIDTH_B_1", "WRITE_WIDTH_A_1", "WRITE_WIDTH_B_1",
                      "RDADDR_COLLISION_HWCONFIG_DELAYED_WRITE", "RSTREG_PRIORITY_A_RSTREG",
                      "RSTREG_PRIORITY_B_RSTREG"}
    BRAM_TILE_OK = {"ZALMOST_EMPTY_OFFSET", "ZALMOST_FULL_OFFSET",
                    "RAMB36.RAM_EXTENSION_A_NONE_OR_UPPER", "RAMB36.RAM_EXTENSION_B_NONE_OR_UPPER"}

    def decode_bram(self, tile):
        """A used RAMB18 half -> one RAMB18E1_RAMB18E1 cell named <site>/RAMB18E1
        (nextpnr's bel name).  Every configuration feature of the tile is
        consumed here or refused: a feature this decoder does not know is not
        left for the 'not consumed' list to mention, it stops the build."""
        fs = self.feats[tile]
        used_halves = set()
        for s, sname in self.fab.sites(tile):
            if s["type"] not in ("FIFO18E1", "RAMB18E1"):
                continue
            h = s["y_coord"]
            pfx = "RAMB18_Y%d." % h
            if not self.has(tile, pfx + "IN_USE"):
                continue
            used_halves.add(h)
            wpre = "BRAM_FIFO18_" if s["type"] == "FIFO18E1" else "BRAM_RAMB18_"
            pins = {}
            for p, v in s["site_pins"].items():
                if v and v["wire"].startswith(wpre):
                    pins[v["wire"][len(wpre):]] = v["wire"]
            c = Cell("%s/RAMB18E1" % sname, "RAMB18E1_RAMB18E1", root=True)
            for p in self._bus(self.BRAM_IN):
                c.ins[p] = ("route", tile, pins[p], sname, p)
            c.outs = self._bus(self.BRAM_OUT)
            self.add(c)
            for p in c.outs:
                self.sout(tile, pins, sname, p, (c.name, p))
            c._bram = (tile, h, pfx)
            portb = self.has(tile, pfx + "READ_WIDTH_B_18") or self.has(tile, pfx + "WRITE_WIDTH_B_18")
            c._portb = portb
            c._float_ok = {p for p in c.ins if not (self.BRAM_READ.match(p) or (portb and self.BRAM_READ_B.match(p)))}
        # every configuration feature of the tile (pips were consumed by collect_pips)
        for f, v in fs.items():
            if not v or (tile, f) in self.used:
                continue
            m = re.match(r"^RAMB18_Y(\d)\.(\w+?)(\[\d+\])?$", f)
            if m:
                ok = self.BRAM_USED_OK if int(m.group(1)) in used_halves else self.BRAM_UNUSED_OK
                if m.group(2) in ok:
                    self.used.add((tile, f))
                else:
                    self.problem("REFUSED: RAMB18 configuration outside bd_mem's (not modelled)",
                                 "%s.%s%s" % (tile, f, "" if int(m.group(1)) in used_halves else " (unused half)"))
                continue
            if f in self.BRAM_TILE_OK:
                self.used.add((tile, f))
            elif "." not in f or f.startswith("RAMB36.") or not re.match(r"^BRAM_\w+\.BRAM_\w+$", f):
                self.problem("REFUSED: BRAM tile configuration outside bd_mem's (RAMB36, cascade, FIFO...)",
                             "%s.%s" % (tile, f))

    def check_bram(self):
        """The constants, inversions and configuration of every decoded RAMB18E1,
        as the parameters gen.py reads (nextpnr's names and value format)."""
        readers = collections.defaultdict(list)
        for c in self.cells.values():
            for p in c.ins:
                d = self.driver_of(c, p)
                if d[0] == "drv" and d[1][0] in self.cells and \
                        self.cells[d[1][0]].type == "RAMB18E1_RAMB18E1":
                    readers[d[1]].append("%s/%s" % (c.name, p))
        for c in self.cells.values():
            if c.type != "RAMB18E1_RAMB18E1":
                continue
            tile, h, pfx = c._bram
            has = lambda f: self.has(tile, pfx + f)
            why = []
            inv = {p: not has("ZINV_" + p) for p in self.BRAM_INV}

            def eff(p):
                d = self.driver_of(c, p)
                return (d[1] ^ int(inv.get(p, False))) if d[0] == "const" else d[0]
            if not (has("READ_WIDTH_A_18") and has("WRITE_WIDTH_A_18")):
                why.append("port A is not x18 (READ/WRITE_WIDTH_A_18)")
            portb = getattr(c, "_portb", False)
            if not portb:
                if not (has("READ_WIDTH_B_1") and has("WRITE_WIDTH_B_1")):
                    why.append("port B width is not the unused-port encoding (_1)")
                # port B must be OFF: its enable a constant 0 after the site inverter.
                # Only then are READ/WRITE_WIDTH_B_1 the unused encoding (nextpnr's
                # netlist says 0), and nothing on port B can touch the array.
                if eff("ENBWREN") != 0:
                    why.append("port B is not provably off (ENBWREN %s)" % (eff("ENBWREN"),))
            else:
                # port B a WRITE port (2026-11-30, bd_mem2p): x18, always enabled, its clock a net, its address
                # tie-highs as port A's; what it reads is prims.v's PORTB block (BRAM_READ_B above)
                if not (has("READ_WIDTH_B_18") and has("WRITE_WIDTH_B_18")):
                    why.append("port B is on but not x18 (READ/WRITE_WIDTH_B_18)")
                if eff("ENBWREN") != 1:
                    why.append("port B is on but its enable is %s, not a constant 1" % (eff("ENBWREN"),))
                if self.driver_of(c, "CLKBWRCLK")[0] != "drv":
                    why.append("CLKBWRCLK is %s, not a net" % (self.driver_of(c, "CLKBWRCLK"),))
                if eff("RSTRAMB") != 0:
                    why.append("port B's RSTRAMB is %s, not a constant 0" % (eff("RSTRAMB"),))
                for p in ("ADDRBTIEHIGH0", "ADDRBTIEHIGH1"):
                    if eff(p) != 1:
                        why.append("%s is %s (nextpnr ties it high; anything else is not modelled)" % (p, eff(p)))
            # port B's write mode (2026-12-23, helper dyntool; research/tools/dyn38/wrap38.py's WRAP38_PORTB port): WRITE_FIRST
            # (no feature, the default) or READ_FIRST (feature WRITE_MODE_B_READ_FIRST), the latter only on a WRITE port B
            # whose outputs nothing reads (checked below): the mode then changes only DIBDI's timing window, which
            # xray_delay.py writes from the routed JSON's WRITE_MODE_B, and fasm_equiv.py compares the two.
            wmb = "READ_FIRST" if has("WRITE_MODE_B_READ_FIRST") else "WRITE_FIRST"
            if wmb == "READ_FIRST" and not portb:
                why.append("WRITE_MODE_B_READ_FIRST on a RAM whose port B is not a write port")
            for o in [o for o in c.outs if re.match(r"^DOP?BDOP?\d+$", o)]:
                if readers.get((c.name, o)):
                    why.append("port B output %s is read (%s)" % (o, readers[(c.name, o)][0]))
            if self.driver_of(c, "CLKARDCLK")[0] != "drv":
                why.append("CLKARDCLK is %s, not a net" % (self.driver_of(c, "CLKARDCLK"),))
            for p in ("ADDRATIEHIGH0", "ADDRATIEHIGH1"):
                if eff(p) != 1:
                    why.append("%s is %s (nextpnr ties it high; anything else is not modelled)" % (p, eff(p)))
            zi, zs = self.val(tile, pfx + "ZINIT_A"), self.val(tile, pfx + "ZSRVAL_A")
            self.val(tile, pfx + "ZINIT_B"), self.val(tile, pfx + "ZSRVAL_B")
            c.params.update({
                "RAM_MODE": "TDP", "READ_WIDTH_A": format(18, "032b"), "WRITE_WIDTH_A": format(18, "032b"),
                "READ_WIDTH_B": format(18 if portb else 0, "032b"), "WRITE_WIDTH_B": format(18 if portb else 0, "032b"),
                "DOA_REG": format(0, "032b"), "DOB_REG": format(0, "032b"),
                "WRITE_MODE_A": "WRITE_FIRST", "WRITE_MODE_B": wmb,
                "INIT_A": format(~zi & 0x3FFFF, "018b"), "SRVAL_A": format(~zs & 0x3FFFF, "018b")})
            for p in self.BRAM_INV:
                if inv[p]:
                    c.params["IS_%s_INVERTED" % p] = format(1, "032b")
            for p in [q for q in c.ins if q in c._float_ok and self.driver_of(c, q)[0] == "float"]:
                c.ins.pop(p)            # an unread pin with no driver: left unconnected
            c.attrs["FASM2NET_RAM"] = "x18 TDP WRITE_FIRST DOA_REG=0 EN=%s RST=%s ENB=%s CLK%s" % (
                eff("ENARDEN"), eff("RSTRAMARSTRAM"), eff("ENBWREN"), " inverted" if inv["CLKARDCLK"] else "")
            if portb:
                c.attrs["FASM2NET_RAM"] += " PORTB=write x18%s CLKB%s" % (" READ_FIRST" if wmb == "READ_FIRST" else "",
                                                                         " inverted" if inv["CLKBWRCLK"] else "")
            if why:
                self.problem("REFUSED: RAMB18E1 outside bd_mem's configuration", "%s: %s" % (c.name, "; ".join(why)))
                c.attrs["FASM2NET_REFUSED"] = "; ".join(why)

    def check_bufg(self):
        for c in self.cells.values():
            if c.type != "BUFGCTRL":
                continue
            eff = {}
            for p in ("S0", "S1", "CE0", "CE1", "IGNORE0", "IGNORE1"):
                d = self.driver_of(c, p)
                if d[0] != "const":
                    self.problem("REFUSED: BUFGCTRL control pin is not a constant", "%s/%s" % (c.name, p))
                    continue
                eff[p] = d[1] ^ int(c._inv[p])
            if eff.get("S0") == 1 and eff.get("CE0") == 1 and (eff.get("S1") == 0 or eff.get("CE1") == 0):
                continue
            self.problem("REFUSED: BUFGCTRL does not reduce to O = I0", "%s %s" % (c.name, eff))

    def check_outputs(self):
        for sname, t1, inv in getattr(self, "ologic", {}).values():
            root, _ = self.resolve(self.fab.node(t1[1], t1[2]))
            if root[0] == "const":
                if root[1] ^ int(inv):
                    self.problem("output pad tristated (T=1)", sname)
            else:
                self.problem("output pad enable not constant", sname)

    def check_clock_enables(self, sinkpaths):
        """Clock-spine buffers need a configuration bit besides the pip."""
        need = collections.Counter()
        for pips in sinkpaths:
            for pid in pips:
                tile, dst, src = pid.split(".")
                tt = self.fab.ttype[tile]
                if re.match(r"[LR]IOI_OLOGIC\d_OQ$", dst) and (tile, dst) not in getattr(self, "ologic", {}):
                    need["%s OLOGIC route-through %s<-%s without OQUSED+OMUX.D1" % (tile, dst, src)] += 1
                m = re.match(r"HCLK_CK_BUFHCLK(\d+)$", src)
                if tt.startswith("HCLK_") and m:
                    f = "ENABLE_BUFFER.HCLK_CK_BUFHCLK%s" % m.group(1)
                    if not self.has(tile, f):
                        need["%s.%s" % (tile, f)] += 1
                m = re.match(r"CLK_HROW_R_CK_GCLK(\d+)$", src)
                if tt.startswith("CLK_HROW") and m:
                    f = "CLK_HROW_R_CK_GCLK%s_ACTIVE" % m.group(1)
                    if not self.has(tile, f):
                        need["%s.%s" % (tile, f)] += 1
                if (tile, src) in getattr(self, "bufhce", {}) and dst.startswith("CLK_HROW_CK_HCLK_OUT"):
                    sname, inuse, ceinv, cepin = self.bufhce[(tile, src)]
                    root, _ = self.resolve(self.fab.node(tile, cepin))
                    ce = root[1] ^ int(ceinv) if root[0] == "const" else None
                    if not inuse or ce != 1:
                        need["%s %s IN_USE=%s CE=%s" % (tile, sname, inuse, ce)] += 1
                m = re.match(r"CLK_BUFG_REBUF_R_CK_GCLK(\d+)_(TOP|BOT)$", src)
                if tt == "CLK_BUFG_REBUF" and m:
                    f = "GCLK%s_ENABLE_%s" % (m.group(1), "BELOW" if m.group(2) == "TOP" else "ABOVE")
                    if not self.has(tile, f):
                        need["%s.%s" % (tile, f)] += 1
        for tile, fs in self.feats.items():
            for f in fs:
                if re.match(r"GCLK\d+_ENABLE_(ABOVE|BELOW)$|HCLK_CMT_CK_BUFHCLK\d+_USED$", f):
                    self.used.add((tile, f))
        for k, v in need.items():
            self.problem("clock buffer used without its enable bit", "%s (%d sinks)" % (k, v))


# =============================================================== emit

def emit(des, out_dir, names_json=None, sdf_in=None):
    fab = des.fab
    cells = des.cells
    # ---- nets: one per driver
    drvkeys = set()
    conns = {}
    for c in cells.values():
        for p in c.ins:
            d = des.driver_of(c, p)
            if d[0] == "drv":
                k = d[1]
            elif d[0] == "const":
                k = ("$const", d[1])
            else:
                continue
            conns[(c.name, p)] = k
            drvkeys.add(k)
    for c in cells.values():
        for p in c.outs:
            drvkeys.add((c.name, p))
    const_cells = {1: ("$VCC", "PSEUDO_VCC"), 0: ("$GND", "PSEUDO_GND")}
    order = sorted(drvkeys, key=lambda k: (str(k[0]), str(k[1])))
    bit = {k: i + 2 for i, k in enumerate(order)}

    def netname(k):
        if k[0] == "$const":
            return "$PACKER_VCC_NET" if k[1] else "$PACKER_GND_NET"
        return "%s/%s" % k

    jcells = {}
    for c in sorted(cells.values(), key=lambda c: c.name):
        if c.type == "ROUTETHRU":
            continue
        jc = {"type": c.type, "parameters": dict(c.params),
              "attributes": dict(c.attrs, NEXTPNR_BEL=c.name, FASM2NET="1"),
              "port_directions": {}, "connections": {}}
        for p in c.ins:
            k = conns.get((c.name, p))
            # a route-through is a wire, not a cell: look through it
            while k and k[0] in cells and cells[k[0]].type == "ROUTETHRU":
                k = conns.get((k[0], "I"))
            jc["connections"][p] = [bit[k]] if k else []
            jc["port_directions"][p] = "input"
        for p in c.outs:
            jc["connections"][p] = [bit[(c.name, p)]]
            jc["port_directions"][p] = "output"
        jcells[c.name] = jc
    used_consts = {k[1] for k in conns.values() if k[0] == "$const"}
    for v in sorted(used_consts):
        n, t = const_cells[v]
        jcells[n] = {"type": t, "parameters": {}, "attributes": {"NEXTPNR_BEL": n, "FASM2NET": "1"},
                     "port_directions": {"Y": "output"}, "connections": {"Y": [bit[("$const", v)]]}}

    # ---- routes: per sink, the pip path, in prjxray names
    rows, sinkpaths = [], []
    routing = collections.defaultdict(dict)
    pipname = {}                 # (src node, dst node) -> prjxray pip TILE.DST.SRC
    for (cn, p), (root, pips) in sorted(des.sink_root.items()):
        if cn not in cells:
            continue
        k = conns.get((cn, p))
        if k is None:
            continue
        thru = []
        while k and k[0] in cells and cells[k[0]].type == "ROUTETHRU":
            # a route-through is part of the net it passes: file the sink under
            # the real driver, with the through-site's own path in front
            thru = list(des.sink_root.get((k[0], "I"), (None, []))[1]) + \
                ([cells[k[0]]._thru_pip] if hasattr(cells[k[0]], "_thru_pip") else []) + thru
            k = conns.get((k[0], "I"))
        if k is None:
            continue
        pips = thru + list(pips)
        sinkpaths.append(pips)
        rows.append("%s\t%s/%s\t%s\t%s" % (netname(k), cn, p,
                                          root[2] if root[0] == "const" else "", " ".join(pips)))
        # ROUTING, in nextpnr's own grammar ("dst;src->dst;strength" triples,
        # a wire named by its prjxray NODE, site pins as SITEWIRE/<site>/<pin>)
        # so whatever reads nextpnr's ROUTING (gen.py's wire scatter, F1's
        # delay calculator) reads the BOARD's route the same way.
        r = routing[k]
        if root[0] == "drv" and len(root) > 2 and root[2] in des.sitepin_of:
            st, sp = des.sitepin_of[root[2]]
            src = "SITEWIRE/%s/%s" % (st, sp)
            n0 = fab.node_name(fab.node(*root[2]))
            r.setdefault(src, "")
            r.setdefault(n0, "%s->%s" % (src, n0))
        for pid in pips:
            t, d, s_ = pid.split(".")
            sn, dn = fab.node_name(fab.node(t, s_)), fab.node_name(fab.node(t, d))
            r[dn] = "%s->%s" % (sn, dn)
            pipname[(sn, dn)] = pid
        src_ = cells[cn].ins[p]
        if src_[0] == "route" and len(src_) > 3:
            sw = "SITEWIRE/%s/%s" % (src_[3], src_[4])
            r[sw] = "%s->%s" % (fab.node_name(fab.node(src_[1], src_[2])), sw)
    des.check_clock_enables(sinkpaths)
    # configured pips on no live sink's path: routing to a bel that the bits
    # do not otherwise use (nextpnr keeps dead cells and routes to them), or a
    # stub.  Listed, so the routing comparison can tell them from a mis-route.
    on_path = {pid for pips in sinkpaths for pid in pips}
    stubs = {"%s.%s.%s" % k for v in des.pipdrv.values() for k in v
             if "%s.%s.%s" % k not in on_path}
    # ...and the always-on ppips a stub continues into (they carry no bits)
    work = list(stubs)
    while work:
        t0, d0, _ = work.pop().split(".")
        for t, w in fab.nodes[fab.node(t0, d0)]:
            for dst, srcs in fab.tt(fab.ttype[t])["always"].items():
                pid = "%s.%s.%s" % (t, dst, w)
                if w in srcs and pid not in stubs and pid not in on_path:
                    stubs.add(pid)
                    work.append(pid)
    stubs = sorted(stubs)
    with open(os.path.join(out_dir, "stubs.tsv"), "w") as f:
        f.write("# configured pip on no live sink path\tits destination node\n")
        for pid in stubs:
            t, d, _ = pid.split(".")
            f.write("%s\t%s\n" % (pid, fab.node_name(fab.node(t, d))))
    des.notes.append("%d configured pips lie on no live sink's path (stubs.tsv)" % len(stubs))

    netnames = {}
    for k in order:
        nn = {"bits": [bit[k]], "hide_name": 0, "attributes": {}}
        if k in routing:
            nn["attributes"]["ROUTING"] = ";".join(
                "%s;%s;1" % (w, pip) for w, pip in sorted(routing[k].items()))
        netnames[netname(k)] = nn

    # ---- aliases: the routed JSON's net names, attached BY DRIVER BEL PIN, so
    # the testbenches can find hk_fb, rig_lap ... on the board's own nets.
    alias_n = alias_miss = 0
    bel_of = {}
    if names_json:
        top = json.load(open(names_json))["modules"]["top"]
        jdrv = {}
        for cname, c in top["cells"].items():
            bel = c["attributes"].get("NEXTPNR_BEL", "")
            bel_of[cname] = bel
            for p, bl in c["connections"].items():
                if c.get("port_directions", {}).get(p) == "output" and bl:
                    jdrv[bl[0]] = (cname, p, c["type"])
        for name, nn in top["netnames"].items():
            if len(nn["bits"]) != 1 or not isinstance(nn["bits"][0], int):
                continue
            d = jdrv.get(nn["bits"][0])
            if d is None:
                continue
            if d[2] == "PSEUDO_VCC":
                k = ("$const", 1)
            elif d[2] == "PSEUDO_GND":
                k = ("$const", 0)
            else:
                k = (bel_of[d[0]], d[1])
            if k in bit and name not in netnames:
                netnames[name] = {"bits": [bit[k]], "hide_name": 0,
                                  "attributes": {"FASM2NET_ALIAS": "by driver %s/%s" % k}}
                alias_n += 1
            elif k not in bit:
                alias_miss += 1
    des.notes.append("aliases: %d routed-JSON net names attached by driver bel pin, "
                     "%d whose driver has no net here" % (alias_n, alias_miss))

    with open(os.path.join(out_dir, "pipnames.tsv"), "w") as f:
        f.write("# ROUTING pip (src node -> dst node)\tprjxray tile pip TILE.DST.SRC\n")
        for (sn, dn), pid in sorted(pipname.items()):
            f.write("%s->%s\t%s\n" % (sn, dn, pid))
    j = {"creator": "fasm2net.py", "modules": {"top": {
        "attributes": {}, "ports": {}, "cells": jcells, "netnames": netnames}}}
    json.dump(j, open(os.path.join(out_dir, "fasm_routed.json"), "w"))
    with open(os.path.join(out_dir, "routes.tsv"), "w") as f:
        f.write("# net(driver)\tsink\tconst-source\tpips (prjxray TILE.DST.SRC, driver -> sink)\n")
        f.write("\n".join(rows) + "\n")

    if sdf_in:
        rekey_sdf(des, jcells, bit, conns, names_json, sdf_in,
                  os.path.join(out_dir, "fasm.sdf"))
    return jcells


RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+(\(.*)$")
RE_CT = re.compile(r'\(CELLTYPE "([^"]*)"\)')


def rekey_sdf(des, jcells, bit, conns, names_json, sdf_in, sdf_out):
    """nextpnr's SDF names nextpnr CELLS; this netlist names BELS.  Cell arcs
    move to the cell on the same bel.  An INTERCONNECT is keyed by its SINK
    (bel/pin) and its source is rewritten to THIS netlist's driver of that
    sink -- so the delay of a wire is carried, and the connectivity always
    comes from the bits.  Where the two disagree on the driver it is counted:
    the number is then a delay for a route the board does not have."""
    top = json.load(open(names_json))["modules"]["top"]
    bel = {}
    for cname, c in top["cells"].items():
        b = c["attributes"].get("NEXTPNR_BEL", "")
        if c["type"] == "PSEUDO_VCC":
            b = "$VCC"
        elif c["type"] == "PSEUDO_GND":
            b = "$GND"
        bel[cname] = b
    unesc = lambda s: re.sub(r"\\(.)", r"\1", s)   # SDF escape: \c is c (an escaped backslash stays one)
    blocks = []      # (celltype, inst, [lines])
    ic = {}
    cur = None
    for line in open(sdf_in):
        m = RE_IC.search(line)
        if m:
            src, dst = unesc(m.group(1)), unesc(m.group(2))
            dc, _, dp = dst.rpartition("/")
            sc, _, sp = src.rpartition("/")
            key = (bel.get(dc, "?" + dc), dp)
            ic[key] = ((bel.get(sc, "?" + sc), sp), m.group(3).strip().rstrip(")").strip())
            continue
        m = RE_CT.search(line)
        if m:
            cur = [m.group(1), None, []]
            blocks.append(cur)
        m = RE_INST.search(line)
        if m and cur is not None:
            cur[1] = unesc(m.group(1))
            continue
        if cur is not None and ("IOPATH" in line or "SETUPHOLD" in line or "SETUP" in line or "HOLD" in line):
            cur[2].append(line.rstrip())
    S = ["(DELAYFILE", '  (SDFVERSION "3.0")', '  (DESIGN "top")', '  (VENDOR "fasm2net")',
         '  (PROGRAM "fasm2net.py re-key of %s")' % os.path.basename(sdf_in),
         "  (DIVIDER /)", "  (TIMESCALE 1ps)"]
    st = collections.Counter()
    for ct, inst, lines in blocks:
        if not inst or ct == "top":
            continue
        b = bel.get(inst)
        if b not in jcells:
            st["cell arcs for a bel this netlist does not have"] += 1
            continue
        S.append('  (CELL (CELLTYPE "%s") (INSTANCE %s)' % (ct, b))
        io = [l for l in lines if "IOPATH" in l]
        tc = [l for l in lines if "IOPATH" not in l]
        if io:
            S.append("    (DELAY (ABSOLUTE")
            S.extend(io)
            S.append("    ))")
        if tc:
            S.append("    (TIMINGCHECK")
            S.extend(tc)
            S.append("    )")
        S.append("  )")
        st["cells re-keyed"] += 1
    S.append('  (CELL (CELLTYPE "top") (INSTANCE )')
    S.append("    (DELAY (ABSOLUTE")
    for cn, jc in sorted(jcells.items()):
        for p, bl in sorted(jc["connections"].items()):
            if jc["port_directions"].get(p) != "input" or not bl:
                continue
            k = conns.get((cn, p))
            while k and k[0] in des.cells and des.cells[k[0]].type == "ROUTETHRU":
                k = conns.get((k[0], "I"))
            drv = "$VCC" if k == ("$const", 1) else "$GND" if k == ("$const", 0) else k[0]
            dpin = "Y" if k[0] == "$const" else k[1]
            e = ic.get((cn, p))
            if e is None and jc["type"] == "SLICE_LUTX":
                # the same physical pin seen from the sibling LUT bel
                sib = cn[:-4] + ("5LUT" if cn.endswith("6LUT") else "6LUT")
                e = ic.get((sib, p))
                if e is not None:
                    st["interconnect taken from the sibling LUT bel (same physical pin)"] += 1
            if e is None:
                st["sinks with no nextpnr interconnect (0 ps)"] += 1
                delay = "(0:0:0) (0:0:0)"
            else:
                (sb, sp), delay = e
                # nextpnr ties a pin to its GND / VCC net and may route that net out of a LUT of a configured slice
                # whose function is that constant (INIT all 0 / all 1; dynbuf 12-23, dynbuf_f20a 7 / dynbuf_f22b 180:
                # a 5FF's D tied to GND, routed from an INIT-0 A6LUT in another slice; gls38.sh's delay gate refused
                # the GLS on this "DRIVER MISMATCH"). The bits show the LUT as the driver; lut_const_drv() folds it to
                # its constant, as check_dsp() and fasm_equiv.py's lut_const() do. Not a mismatch only if the folded
                # constant is the SAME value as nextpnr's net; any other source still counts.
                fc = des.lut_const_drv(("drv", k)) if k[0] != "$const" else None
                fsrc = ("$VCC" if fc[1] else "$GND", "Y") if fc and fc[0] == "const" else None
                if (sb, sp) != (drv, dpin) and fsrc is not None and (sb, sp) == fsrc:
                    st["interconnect from nextpnr's GND / VCC net, driven on the board by a LUT whose function is that "
                       "same constant (compared as that constant)"] += 1
                elif (sb, sp) != (drv, dpin) and not (drv[0] == "$" and sb in ("$VCC", "$GND")):
                    st["DRIVER MISMATCH: nextpnr's arc has another source"] += 1
                    des.problem("SDF interconnect source differs from the bitstream's driver",
                                "%s/%s: sdf %s/%s, bits %s/%s" % (cn, p, sb, sp, drv, dpin))
                st["interconnects re-keyed"] += 1
            S.append("        (INTERCONNECT %s/%s %s/%s %s" % (drv, dpin, cn, p, delay
                                                              if delay.endswith(")") else delay + ")"))
    S.append("    ))")
    S.append("  )")
    S.append(")")
    open(sdf_out, "w").write("\n".join(S) + "\n")
    des.sdf_stats = st


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[1])
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--bit", help="the bitstream (decoded with prjxray bit2fasm)")
    g.add_argument("--fasm", help="a FASM file (nextpnr's, or bit2fasm's)")
    ap.add_argument("--out", required=True)
    ap.add_argument("--names", help="routed JSON: ONLY for naming (aliases, SDF re-key)")
    ap.add_argument("--sdf", help="SDF to re-key onto this netlist (needs --names)")
    ap.add_argument("--allow", action="store_true", help="write outputs despite REFUSED items")
    ap.add_argument("--ps7", action="store_true",
                    help="decode the PS7 (M_AXI_GP0 + FCLK pins, gls/ps/ps7_pins.py): the bits do not show it")
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    fasm = a.fasm
    if a.bit:
        fasm = os.path.join(a.out, "board.fasm")
        bit_to_fasm(a.bit, fasm)
    fab = Fabric(DB_ROOT, PART)
    des = Design(fab, parse_fasm(fasm))
    des.ps7 = a.ps7
    des.build()
    des.check_bufg()
    des.check_dsp()
    des.check_bram()
    des.check_outputs()
    emit(des, a.out, a.names, a.sdf)

    unused = collections.Counter()
    unused_ex = collections.defaultdict(list)
    for tile, fs in des.feats.items():
        for f, v in fs.items():
            if v and (tile, f) not in des.used:
                k = "%s.%s" % (fab.ttype[tile], re.sub(r"\d+", "N", f))
                unused[k] += 1
                if len(unused_ex[k]) < 3:
                    unused_ex[k].append("%s.%s" % (tile, f))
    # all-zero encodings bit2fasm prints for every occupied tile are not configuration
    zero_ok = re.compile(r"PRECYINIT\.C0$|NOCLKINV$|\.ZINV_|DI1MUX\.")
    R = []
    tcount = collections.Counter(c["type"] for c in json.load(
        open(os.path.join(a.out, "fasm_routed.json")))["modules"]["top"]["cells"].values())
    R.append("source: %s" % (a.bit or a.fasm))
    R.append("db: %s  part: %s" % (DB_ROOT, PART))
    R.append("active pips (bits or listed ppips): %d   nodes touched: %d" % (des.n_active_pips, len(fab.nodes)))
    R.append("cells: %d  %s" % (sum(tcount.values()), dict(sorted(tcount.items()))))
    R.append("sinks traced: %d" % len(des.sink_root))
    roots = collections.Counter(r[0][0] + ("/" + r[0][2] if r[0][0] == "const" else "")
                                for k, r in des.sink_root.items() if k[0] in des.cells)
    R.append("sink roots: %s" % dict(roots))
    for k, v in sorted(getattr(des, "sdf_stats", {}).items()):
        R.append("sdf: %-70s %d" % (k, v))
    R.append("")
    R.append("PROBLEMS (%d kinds):" % len(des.problems))
    for k, v in sorted(des.problems.items()):
        R.append("  %6d  %s" % (v, k))
        for e in des.examples[k]:
            R.append("            e.g. %s" % (e,))
    R.append("")
    real_unused = {k: v for k, v in unused.items() if not zero_ok.search(k)}
    R.append("CONFIGURED FEATURES NOT CONSUMED: %d kinds (%d all-zero encodings ignored)"
             % (len(real_unused), len(unused) - len(real_unused)))
    for k, v in sorted(real_unused.items(), key=lambda kv: -kv[1]):
        R.append("  %6d  %s   e.g. %s" % (v, k, unused_ex[k][0]))
    R.append("")
    R.extend("note: " + n for n in des.notes)
    open(os.path.join(a.out, "report.txt"), "w").write("\n".join(R) + "\n")
    print("\n".join(R[:60]))
    refused = [k for k in des.problems if k.startswith(("REFUSED", "CONTENTION", "FLOATING"))]
    if refused and not a.allow:
        sys.exit("fasm2net: %d refused/contention/floating kinds -- see report.txt" % len(refused))


if __name__ == "__main__":
    main()
