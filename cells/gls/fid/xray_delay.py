#!/usr/bin/env python3
"""
xray_delay.py -- a prjxray-based delay calculator for a nextpnr-xilinx route.

    PYTHONPATH=$PRJXRAY python3 cells/gls/fid/xray_delay.py \
        --routed build/hw/gcd_hw/gcd_hw_routed.json \
        --sdf    build/hw/gcd_hw/gcd_hw.sdf \
        --out    build/hw/gcd_hw/gcd_hw_xray.sdf  [--arcs arcs.tsv]

WHAT IT REPLACES.  nextpnr's routed SDF charges every pip one number,
getPipDelay() in xilinx/arch.h:  the pip's SLOW_MAX intrinsic plus
(src_len * R_srcwire + R_pip) * C_pip, where src_len is a Manhattan GUESS of
the upstream wire's length and C_pip is the pip's OWN input capacitance, not
what it drives.  No fanout loading, no site-pin delays, no fast corner, LUT
route-throughs a flat 300 ps and every site pip 25 ps.

WHAT THIS DOES INSTEAD.  For every routed net it rebuilds the RC tree the
route actually forms, from prjxray-db (tile_type_*.json: per-pip intrinsic
delay at four corners, pip drive R and input C, per-tile-wire R and C, per
site-pin delay and R/C), and evaluates it with prjxray's own Elmore model,
prjxray/timing.py (Outpin / Wire / Buffer / PassTransistor / Inpin).  The
tree is built the way prjxray's reference user of that model,
utils/create_timing_worksheet_db.py, builds it (which is the code whose output
prjxray compared against Vivado: +/-1.5% except clock nets,
minitests/timing/README.md):
  - a WIRE is a prjxray NODE, its R and C the sum over the node's tile wires
    (LV nodes: only two tile wires' RC, the worksheet's workaround);
  - a buffered pip is a Buffer(R = pip res, C = pip in_cap), a pass-transistor
    pip a PassTransistor(R = pip res);
  - the root is the site OUTPUT pin (Outpin: drive R, pin delay), each leaf a
    site INPUT pin (Inpin: pin C, pin delay);
  - a sink's delay is the sum, along its path, of every element's intrinsic
    delay (per corner) plus every element's RC (Elmore) term.
The Elmore terms see the whole downstream subtree, so the same pip costs more
on a net with more fanout: that is the loading nextpnr does not model.

UNITS.  prjxray-db stores R in ohms and C in fF; prjxray/tile.py divides both
by 1e3, so R*C is in ns, the same unit as the intrinsic delays.  Everything is
summed in ns and written in ps.

CORNERS.  prjxray-db's 4-tuples are [FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX]
(fuzzers/074-dump_all/get_speed_model.tcl writes them in that order;
prjxray/timing.py fast_slow_tuple_to_corners reads them so), for speed grade
-1 (settings/zynq7.sh: xc7z020clg484-1; the board is xc7z010clg400-1, same
fabric and grade).  These are Vivado SIGN-OFF bounds, not one chip's delay.
The SDF written here carries, per arc,
        (FAST_MIN : SLOW_MIN : SLOW_MAX)        in ps,
so "min" is the fast-corner minimum, "max" the slow-corner maximum, and "typ"
is NOT a typical value -- it is the slow-corner minimum, the only other
well-defined column.  The fourth value, FAST_MAX, follows each IOPATH and
INTERCONNECT as a block comment, "(IOPATH A1 O6 (..) (..)) /* FAST_MAX 140 */"
(an SDF triple has three places; a comment is invisible to every SDF reader,
and cells/gls/gen.py, tighten.py, corner_sdf.py read the triples by regex, so
every number they read is unchanged).  The corner sign-off
(research/tools/signoff_audit.py) needs it: at the FAST corner the
must-be-earlier leg is taken at FAST_MAX.  The RC term has one value (prjxray has one R and one C
per element) and is added to every column.  --arcs writes all four columns.
prjxray has no rise/fall split for routing or for cell arcs (the two
parenthesised groups in timings/*.sdf are FAST and SLOW, not rise and fall --
fuzzers/007-timing/bel's sdfwrite emits 'fast' then 'slow'; nextpnr's
parse_sdf.py reads them as rising/falling, which is why nextpnr's cell arcs
are the slow-corner max).  So rise and fall are written equal.

CELL ARCS come from prjxray-db timings/<TILE_TYPE>.sdf by site type and bel
(LUT6/LUT5 per <SITE>/<bel>, SELMUX2_1 per F7AMUX/F7BMUX/F8MUX, FF_INIT CLK->Q,
CARRY4, BUFGCTRL, DSP48E1 by its register configuration).  An arc the
database does not have keeps nextpnr's number (scaled into all three
columns) and is counted.

SITE-INTERNAL PIPS.  A slice's site-internal muxes are Vivado "routing BEL"
speed models, which prjxray-db keeps per SITE TYPE in timings/slicel.sdf and
timings/slicem.sdf (fuzzers/007-timing/routing-bels: cell ROUTING_BEL,
instance SLICEL/<output>, one INTERCONNECT per input, (FAST)(SLOW) groups).
Every slice site pip on the route is charged the arc it is:
    xOUTMUX  <src>  ->  ROUTING_BEL <x>MUX  from <src>   (O6, O5, CY, XOR, F7/F8, 5FF Q)
    xFFMUX   <src>  ->  ROUTING_BEL <x>FF   from <src>   (O6, O5, CY, XOR, F7/F8, X)
    x5FFMUX  <src>  ->  ROUTING_BEL <x>5FF  from <src>   (O5, X)
    CLKINV / CEUSEDMUX / SRUSEDMUX  ->  clk / ce / sr into the FFs (the
             largest over the slice's eight FFs: the pip does not say which FF
             the arc ends at; in prjxray-db they are equal within a site type)
<src> is named the way the database names it: x6LUT_O6 -> x6lut, x5LUT_O5 ->
x5lut, CARRY4_O<i>/CO<i> -> carry4_o<i>/co<i>, F7AMUX_OUT -> f7amux, xX -> ax,
x5FF_Q -> x5ff.  O6 -> xMUX from this table is the same number as the tile
pseudo-pip  X ->> XMUX  prjxray's tile_type json carries (e.g.
CLBLL_L_A->>CLBLL_L_AMUX, 168..209 ps), and COUT -> DMUX the same as
CLBLL_L_COUT->>CLBLL_L_DMUX, which is how the x6lut/x5lut names were tied to
the LUT outputs.  UNRESOLVED IN THE DATABASE: each mux also has entries named
o5/o6 (e.g. SLICEL AMUX: a5lut 163/202 ps slow, o5 141/175) and an "...L"
instance (AMUXL, AFFL, AFFL1/2) whose meaning the fuzzer does not record; the
x5lut/x6lut, non-L entries are used.  The LUT and CARRY4 cell arcs end at the
bel pin (A1 -> O5, S0 -> O0), so nothing is charged twice.  Not charged
(0): the CARRY4 inputs (xCY0 is folded into the CARRY4 cell variants), O6 ->
CARRY4 S / F7 mux inputs (no site pip in the route), xUSED/COUTUSED (0 in the
database), and every non-slice site pip (BUFGCTRL inverters, IOB, ...).  A
slice site pip the table has no entry for is counted
(sitepip_rb_missing_*) and charged 0.  --sitepip-ps overrides all of this
with a flat number for a sensitivity run.

WHAT IT KEEPS FROM nextpnr.  The SDF's structure, instance names, SETUPHOLD
checks and every arc list: the input SDF is the template and only numbers are
replaced, so cells/gls/gen.py reads the output exactly as it reads nextpnr's
(set GLS_SDF_FIELD=min|typ|max to pick a column; gen.py's default reads min).

NAME MAPPING (the crux).  nextpnr-xilinx names a routing wire after the FIRST
tile wire of its node in the chipdb, and bbaexport.py lists a node's INT-tile
wires first, so INT_R_X19Y46/SS2A0 is the node {INT_R_X19Y47/SS2BEG0,
INT_R_X19Y46/SS2A0, INT_R_X19Y45/SS2END0}.  A pip is named
'<src node name>-><dst node name>' with no tile; it is resolved by finding the
tile, among those both nodes touch, whose tile type has a pip between a tile
wire of each (prjxray node model from tileconn.json, db.node_model()).  Site
pins appear as pips  TILE/wire->SITEWIRE/...  and  SITEWIRE/...->TILE/wire;
the tile wire is the site pin's wire.  Every failure to resolve is counted and
the arc keeps nextpnr's number; the run fails if any routed tile pip does not
resolve.
"""
import argparse
import collections
import json
import math
import os
import re
import sys
import time

from prjxray.db import Database
from prjxray.timing import (Outpin, Inpin, Wire, Buffer, PassTransistor,
                            RcElement, PvtCorner)
from prjxray.tile import OutPinTiming, InPinTiming

FAST, SLOW = PvtCorner.FAST, PvtCorner.SLOW
COLS = ("FAST_MIN", "FAST_MAX", "SLOW_MIN", "SLOW_MAX")
ZERO4 = (0.0, 0.0, 0.0, 0.0)

DB_ROOT = os.environ.get("XRAY_DB", "/root/dev2/lib/xray/prjxray-db/zynq7")
PART = os.environ.get("XRAY_PART", "xc7z010clg400-1")
NEGCTL = os.environ.get("XRAY_NEGCTL_WRONG_PIP", "0") == "1"


class FloatMath(object):
    """prjxray/math_models.py's PythonMathModel is declared with `def`, not
    `class` (`def PythonMathModel(object):`), so it cannot be instantiated;
    this is the five-method equivalent it was meant to be."""
    def sum(self, elems):
        return sum(elems)

    def plus(self, a, b):
        return a + b

    def divide(self, a, b):
        return a / b

    def multiply(self, a, b):
        return a * b

    def eval(self, e):
        return e


MATH = FloatMath()


def d4(delays):
    """prjxray corner dict (or None) -> (FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX)."""
    if delays is None:
        return ZERO4
    return (delays[FAST].min, delays[FAST].max, delays[SLOW].min, delays[SLOW].max)


def add4(a, b):
    return tuple(x + y for x, y in zip(a, b))


# ----------------------------------------------------------------- database

NODE_CACHE_FORMAT = b"xray_delay node model cache v1"


def node_cache_key(db):
    """sha256 of everything prjxray's node model is built from: the part's tilegrid / tileconn / node_wires, every
    tile type's json (its wire list), prjxray's own sources for the model, the part name and this cache's format."""
    import glob, hashlib
    import prjxray.connections, prjxray.db, prjxray.grid, prjxray.node_model
    h = hashlib.sha256(NODE_CACHE_FORMAT + b"|" + db.part.encode() + b"|" + db.fabric.encode())
    files = [os.path.join(db.db_root, db.fabric, f) for f in ("tilegrid.json", "tileconn.json", "node_wires.json")]
    files += sorted(glob.glob(os.path.join(db.db_root, "tile_type_*.json")))
    files += [m.__file__ for m in (prjxray.connections, prjxray.db, prjxray.grid, prjxray.node_model)]
    for f in files:
        h.update(b"|" + os.path.basename(f).encode() + b"|")
        with open(f, "rb") as fp:
            h.update(fp.read())
    return h.hexdigest()


def node_cache_dir():
    """XRAY_NODE_CACHE, else <tmp>/afpga_xray_nodes_<uid>; None unless it is a directory of ours that nobody else can
    write (a pickle runs code when it is loaded)."""
    import tempfile
    d = os.environ.get("XRAY_NODE_CACHE") or os.path.join(tempfile.gettempdir(), "afpga_xray_nodes_%d" % os.getuid())
    try:
        os.makedirs(d, mode=0o700, exist_ok=True)
        st = os.stat(d)
    except OSError:
        return None
    if st.st_uid != os.getuid() or st.st_mode & 0o022:
        return None
    return d


def node_cache_load(db, log):
    """The node model (nodes, wire -> node) from the cache, or None.  The model is the same for every route of a part
    (1.19 M nodes, ~30 s to build, ~2 s to load: 2026-12-07, JOURNAL), and a pickle round trip keeps every dict's and
    list's order, so the output does not depend on whether it was built or loaded."""
    import gc, pickle
    try:
        d = node_cache_dir()
        if d is None:
            return None
        db.node_cache_key = node_cache_key(db)
        f = os.path.join(d, "nodes_%s.pickle" % db.node_cache_key)
        if not os.path.isfile(f) or os.stat(f).st_uid != os.getuid():
            return None
        gc.disable()
        try:
            with open(f, "rb") as fp:
                key, nodes, w2n = pickle.load(fp)
        finally:
            gc.enable()
        if key != db.node_cache_key:
            return None
        log.write("xray_delay: prjxray node model from %s\n" % f)
        return nodes, w2n
    except Exception as e:                       # a cache problem only costs the build
        log.write("xray_delay: node cache not used (%s: %s)\n" % (type(e).__name__, e))
        return None


def node_cache_store(db, model, log):
    import pickle
    try:
        d = node_cache_dir()
        key = getattr(db, "node_cache_key", None) or node_cache_key(db)
        if d is None:
            return
        f = os.path.join(d, "nodes_%s.pickle" % key)
        tmp = "%s.%d.tmp" % (f, os.getpid())
        with open(tmp, "wb") as fp:
            pickle.dump((key, model[0], model[1]), fp, protocol=pickle.HIGHEST_PROTOCOL)
        os.replace(tmp, f)                       # whole files only: two writers at once each write a complete copy
    except Exception as e:
        log.write("xray_delay: node cache not written (%s: %s)\n" % (type(e).__name__, e))


class XrayDb(object):
    def __init__(self, db_root=DB_ROOT, part=PART, log=sys.stderr):
        t0 = time.time()
        self.db = Database(db_root, part)
        self.grid = self.db.grid()
        self.tt_cache = {}
        self.pipmap_cache = {}
        self.sitepin_cache = {}
        got = node_cache_load(self.db, log)
        if got is None:
            log.write("xray_delay: building prjxray node model (tileconn) ...\n")
            nm = self.db.node_model()
            nm._build_wire_to_node_map()
            got = (nm.nodes, nm.wire_to_node_map)
            node_cache_store(self.db, got, log)
        self.nodes, self.w2n = got               # node name -> [(tile, wire)]; (tile, wire) -> node name
        log.write("xray_delay: %d nodes in %.0f s\n" % (len(self.nodes), time.time() - t0))
        self.timing_dir = os.path.join(db_root, "timings")

    def tile_type(self, tile):
        return self.grid.gridinfo_at_tilename(tile).tile_type

    def tt(self, tile_type):
        if tile_type not in self.tt_cache:
            self.tt_cache[tile_type] = self.db.get_tile_type(tile_type)
        return self.tt_cache[tile_type]

    def pipmap(self, tile_type):
        """(src wire, dst wire) -> (Pip, backward?) for one tile type."""
        if tile_type not in self.pipmap_cache:
            m = {}
            for p in self.tt(tile_type).get_pips():
                m[(p.net_from, p.net_to)] = (p, False)
                if not p.is_directional:
                    m.setdefault((p.net_to, p.net_from), (p, True))
            self.pipmap_cache[tile_type] = m
        return self.pipmap_cache[tile_type]

    def site_pin(self, tile, wire):
        """The site pin whose tile wire is `wire` in `tile`, or None."""
        tt = self.tile_type(tile)
        key = (tt, wire)
        if key not in self.sitepin_cache:
            found = None
            for s in self.tt(tt).get_sites():
                for sp in s.site_pins:
                    if sp.wire == wire:
                        found = sp
            self.sitepin_cache[key] = found
        return self.sitepin_cache[key]

    def site_pin_wires(self, tile, site):
        """site pin name -> tile wire, for one site instance."""
        key = (tile, site)
        if key not in self.sitepin_cache:
            gi = self.grid.gridinfo_at_tilename(tile)
            m = {}
            for s in self.tt(gi.tile_type).get_instance_sites(gi):
                if s.name == site:
                    m = {sp.name: sp.wire for sp in s.site_pins}
            self.sitepin_cache[key] = m
        return self.sitepin_cache[key]

    def node_of(self, tile, wire):
        return self.w2n.get((tile, wire))

    def node_rc(self, node):
        """RcElements of a node: every tile wire's R/C (prjxray/tile.py units).
        LV nodes: the worksheet keeps only the first two wires' RC because
        part of it is lumped into the LV switch timing; prjxray's node order is
        a set, so take two of the (identical, 2.8 ohm / 13 fF) LV wires."""
        wires = self.nodes[node]
        out = []
        is_lv = any(w.startswith("LV") for _, w in wires)
        for t, w in wires:
            rc = self.tt(self.tile_type(t)).get_wires().get(w)
            if rc is None or (rc.resistance == 0 and rc.capacitance == 0):
                continue
            out.append(rc)
        if is_lv:
            out = out[:2]
        return out

    def resolve_pip(self, src_node, dst_node):
        """-> (tile, Pip, backward) for the tile pip joining two nodes."""
        dst_by_tile = collections.defaultdict(list)
        for t, w in self.nodes[dst_node]:
            dst_by_tile[t].append(w)
        hits = []
        for t, ws in self.nodes[src_node]:
            if t not in dst_by_tile:
                continue
            pm = self.pipmap(self.tile_type(t))
            for wd in dst_by_tile[t]:
                hit = pm.get((ws, wd))
                if hit:
                    hits.append((t, hit[0], hit[1]))
        if not hits:
            return None
        # prefer a forward, non-pseudo pip if there is a choice
        hits.sort(key=lambda h: (h[2], h[1].is_pseudo))
        if NEGCTL:
            # negative control: a WRONG pip -- another pip of the same tile
            # leaving the same source wire.  The nextpnr-emulation match
            # (nextpnr_emulated_ps == nextpnr_ps) must collapse under it.
            t, p, b = hits[0]
            alts = [q for q in self.tt(self.tile_type(t)).get_pips()
                    if q.net_from == p.net_from and q.name != p.name and not q.is_pseudo]
            if alts:
                return t, alts[hash(p.name) % len(alts)], False
        return hits[0]


# --------------------------------------------------------------- cell arcs

RE_CELL = re.compile(r'\(CELL\s*\(CELLTYPE "([^"]*)"\)\s*\(INSTANCE\s*([^)]*)\)')
RE_RBIC = re.compile(r'\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(([-\d.]*):[-\d.]*:([-\d.]*)\)\s*\(([-\d.]*):[-\d.]*:([-\d.]*)\)')
RE_IOP = re.compile(r'\(IOPATH\s+(\(\w+\s+)?(\S+?)\)?\s+(\S+)\s+\(([-\d.]*):[-\d.]*:([-\d.]*)\)\s*\(([-\d.]*):[-\d.]*:([-\d.]*)\)')


def read_timing_sdf(path):
    """prjxray-db timings/*.sdf -> {(celltype, instance): {(from, to): 4-tuple ns}}.
    Each IOPATH there is (FAST_MIN::FAST_MAX)(SLOW_MIN::SLOW_MAX)."""
    out = {}
    cur = None
    for line in open(path):
        m = RE_CELL.search(line)
        if m:
            cur = out.setdefault((m.group(1), m.group(2).strip()), {})
            continue
        if "(CELLTYPE" in line:
            ct = re.search(r'"([^"]*)"', line).group(1)
            cur = None
            pend = ct
            continue
        if "(INSTANCE" in line and cur is None:
            inst = re.search(r"\(INSTANCE\s*([^)]*)\)", line).group(1).strip()
            cur = out.setdefault((pend, inst), {})
            continue
        f = lambda s: float(s) if s else 0.0
        m = RE_IOP.search(line)
        if m and cur is not None:
            cur[(m.group(2), m.group(3))] = (f(m.group(4)), f(m.group(5)),
                                             f(m.group(6)), f(m.group(7)))
            continue
        m = RE_RBIC.search(line)
        if m and cur is not None:
            # ROUTING_BEL (slicel.sdf/slicem.sdf): INTERCONNECT <in> <out>
            cur[(m.group(1), m.group(2))] = (f(m.group(3)), f(m.group(4)),
                                             f(m.group(5)), f(m.group(6)))
    return out


class CellArcs(object):
    def __init__(self, xdb):
        self.xdb = xdb
        self.cache = {}
        self.dsp_memo = {}                       # dsp()'s answer per (timing file, configuration, arc group)

    def sdf(self, tile_type):
        if tile_type not in self.cache:
            p = os.path.join(self.xdb.timing_dir, tile_type + ".sdf")
            self.cache[tile_type] = read_timing_sdf(p) if os.path.exists(p) else {}
        return self.cache[tile_type]

    def site_info(self, site):
        """site name -> (tile, tile_type, site_type)."""
        if not hasattr(self, "_site"):
            self._site = {}
            for tile in self.xdb.grid.tiles():
                gi = self.xdb.grid.gridinfo_at_tilename(tile)
                for s, st in gi.sites.items():
                    self._site[s] = (tile, gi.tile_type, st)
        return self._site.get(site)

    def carry4_di(self, bel, a, z, src):
        """CARRY4 DI<i> -> z (4-tuple ns or None) as prjxray-db files it, by the source of the CY0 mux the route uses
        (src: "O5" = the site's own x5LUT O5, "X" = the x bypass pin, None = not known).  prjxray-db has one cell
        variant for O5 (CARRY4_O5) and three for the bypass (CARRY4_<x>X, _<x>X_LFF, _<x>X_LBOTH: the same CY0 source,
        fuzzers/007-timing/bel/carry4delays.py lists them as alternatives; the database does not record which of them a
        given configuration is).  Where more than one variant applies the bound is taken column by column: the
        smallest FAST_MIN / SLOW_MIN, the largest FAST_MAX / SLOW_MAX over the variants that have the arc, so the MIN
        (must-be-later) and the MAX (must-be-earlier) legs are each the conservative end.  src None: all four."""
        if "/" not in bel:
            return None
        si = self.site_info(bel.split("/")[0])
        if si is None:
            return None
        tile, tt, st = si
        x = "ABCD"[int(a[2])]
        names = {"O5": ["CARRY4_O5"], "X": ["CARRY4_%sX" % x, "CARRY4_%sX_LFF" % x, "CARRY4_%sX_LBOTH" % x]}
        vs = [r for v in names.get(src, names["O5"] + names["X"])
              for r in [(self.sdf(tt).get((v, st)) or {}).get((a, z))] if r]
        if not vs:
            return None
        return (min(r[0] for r in vs), max(r[1] for r in vs), min(r[2] for r in vs), max(r[3] for r in vs))

    def lookup(self, ctype, bel, attrs, params, a, z):
        """-> 4-tuple ns or None."""
        if "/" not in bel:
            return None
        site, b = bel.split("/")[:2]
        si = self.site_info(site)
        if si is None:
            return None
        tile, tt, st = si
        S = self.sdf(tt)
        if ctype == "SLICE_LUTX":
            # a SLICEM's LUTs are filed under LUT_OR_MEM{5,6}LRAM (the
            # combinational A->O arcs are the same numbers as SLICEL's LUT6/5)
            n = "6" if b.endswith("6LUT") else "5"
            for ct in ("LUT" + n, "LUT_OR_MEM%sLRAM" % n):
                arcs = S.get((ct, "%s/%s" % (st, b)))
                if arcs and (a, z) in arcs:
                    return arcs[(a, z)]
            return None
        if ctype == "SELMUX2_1":
            arcs = S.get(("SELMUX2_1", "%s/%s" % (st, b)))
            return arcs.get((a, z)) if arcs else None
        if ctype == "SLICE_FFX":
            if (a, z) == ("CK", "Q"):
                arcs = S.get(("FF_INIT", st)) or {}
                return arcs.get(("CLK", "Q"))
            return None
        if ctype == "CARRY4":
            arcs = S.get(("CARRY4", st)) or {}
            r = arcs.get((a, z))
            if r is None and a.startswith("DI"):
                for v in ("CARRY4_AX", "CARRY4_BX", "CARRY4_CX", "CARRY4_DX"):
                    r = (S.get((v, st)) or {}).get((a, z))
                    if r:
                        break
            return r
        if ctype == "BUFGCTRL":
            arcs = S.get(("BUFGCTRL", "BUFGCTRL")) or {}
            return arcs.get(("I" if a.startswith("I") else a, z))
        if ctype == "DSP48E1_DSP48E1":
            return self.dsp(S, params, a, z)
        if ctype == "RAMB18E1_RAMB18E1":
            return self.ram(S, st, a, z)
        return None

    # RAMB18E1 (bd_mem's configuration only: TDP x18, DOA_REG=0, WRITE_FIRST --
    # gen.py and fasm2net.py refuse anything else).  prjxray-db files the arcs
    # under the RAMBFIFO36E1 site with the HALF as a pin suffix: L = the lower
    # RAMB18 (site type FIFO18E1, FASM RAMB18_Y0), U = the upper (RAMB18E1, Y1).
    RAM_DO_CELL = {"L": "RAMBFIFO36E1RAM_MODE_L_FIFO18_DOA_REG_L_0_EN_ECC_READ_FALSE",
                   "U": "RAMBFIFO36E1RAM_MODE_U_RAMB18TDP_U_DOA_REG_U_0_EN_ECC_READ_FALSE"}

    @staticmethod
    def ram_half(site_type):
        return "L" if site_type == "FIFO18E1" else "U"

    def ram(self, S, st, a, z):
        """CLKARDCLK -> DOADO<i> / DOPADOP<i>: the unregistered (DOA_REG=0) read."""
        if a != "CLKARDCLK":
            return None
        g = re.sub(r"\d+$", "", z)
        if g not in ("DOADO", "DOPADOP"):
            return None
        h = self.ram_half(st)
        arcs = S.get((self.RAM_DO_CELL[h], "RAMBFIFO36E1")) or {}
        return arcs.get(("CLKARDCLK" + h, g + h))

    def ram_checks(self, tile_type):
        """-> {pin class: (setup ps, hold ps)} for bd_mem's configuration, the
        LARGEST of each (min::max) window prjxray-db gives (a timing check is
        a bound, so the conservative end).  ASSUMPTION, stated: the database
        has the address, WE, EN and RST windows and the TDP data window only
        for the UPPER half (ADDRAU, WEAU, ENARDENU, RSTRAMAU, DIADIU in
        RAMB18TDP_U WRITE_MODE_U_WF); the lower half (a FIFO18E1 site in RAM
        mode) has no TDP entry at all, so both halves take the upper half's
        numbers -- the same silicon, mirrored."""
        if not hasattr(self, "_ramchk"):
            self._ramchk = {}
        if tile_type in self._ramchk:
            return self._ramchk[tile_type]
        p = os.path.join(self.xdb.timing_dir, tile_type + ".sdf")
        chk = {}
        cur = None
        rx = re.compile(r"\((SETUP|HOLD)\s+(\w+)\s+\(posedge\s+(\w+)\)\s+\(([-\d.]*):[-\d.]*:([-\d.]*)\)\)")
        for line in open(p):
            m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
            if m:
                cur = m.group(1)
                continue
            m = rx.search(line)
            if m and cur:
                chk[(cur, m.group(1), m.group(2), m.group(3))] = max(float(m.group(4) or 0), float(m.group(5) or 0))
        want = {"ADDR": ("RAMBFIFO36E1", "ADDRAU", "CLKARDCLKU"),
                "WE": ("RAMBFIFO36E1", "WEAU", "CLKARDCLKU"),
                "EN": ("RAMBFIFO36E1_ISFIFO_FALSE", "ENARDENU", "CLKARDCLKU"),
                "RST": ("RAMBFIFO36E1_ISFIFO_FALSE", "RSTRAMAU", "CLKARDCLKU"),
                "DI": ("RAMBFIFO36E1RAM_MODE_RAMB18TDP_U_WRITE_MODE_U_WF_EN_ECC_READ_FALSE_EN_ECC_WRITE_FALSE",
                       "DIADIU", "CLKARDCLKU")}
        out = {}
        for k, (ct, pin, clk) in want.items():
            su, hd = chk.get((ct, "SETUP", pin, clk)), chk.get((ct, "HOLD", pin, clk))
            if su is None or hd is None:
                sys.exit("xray_delay: %s has no SETUP/HOLD %s (posedge %s) in %s -- the RAMB18E1 checks "
                         "cannot be written" % (p, pin, clk, ct))
            out[k] = (ps(su), ps(hd))
        self._ramchk[tile_type] = out
        return out

    def ram_checks_b(self, tile_type, mode="WRITE_FIRST"):
        """-> {pin class: (setup ps, hold ps)} for PORT B as a write port (2026-11-30, rtl/optin/bd_mem2p.v: TDP x18,
        WRITE_FIRST), the largest end of each window as ram_checks() does, from the same upper-half entries (the
        database has port B's TDP windows only for the upper half too). Only a RAM with port B on asks; a database
        without them stops that build, never a port-A-only one.
        mode (2026-12-23, helper dyntool): the cell's WRITE_MODE_B. The data window DIB is the write mode's
        (prjxray files it per mode: _WF / _RF / _NC; DIBDIU hold 0.667 / 0.405 / 0.667 ns); READ_FIRST (research/tools/
        dyn38/wrap38.py's WRAP38_PORTB port) takes _RF. ADDRB / WEB / ENB do not depend on the mode."""
        if mode not in ("WRITE_FIRST", "READ_FIRST"):
            sys.exit("xray_delay: port B WRITE_MODE_B=%s: only WRITE_FIRST / READ_FIRST are modelled" % mode)
        if not hasattr(self, "_ramchkb"):
            self._ramchkb = {}
        if (tile_type, mode) in self._ramchkb:
            return self._ramchkb[(tile_type, mode)]
        p = os.path.join(self.xdb.timing_dir, tile_type + ".sdf")
        chk = {}
        cur = None
        rx = re.compile(r"\((SETUP|HOLD)\s+(\w+)\s+\(posedge\s+(\w+)\)\s+\(([-\d.]*):[-\d.]*:([-\d.]*)\)\)")
        for line in open(p):
            m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
            if m:
                cur = m.group(1)
                continue
            m = rx.search(line)
            if m and cur:
                chk[(cur, m.group(1), m.group(2), m.group(3))] = max(float(m.group(4) or 0), float(m.group(5) or 0))
        want = {"ADDRB": ("RAMBFIFO36E1", "ADDRBU", "CLKBWRCLKU"),
                "WEB": ("RAMBFIFO36E1", "WEBU", "CLKBWRCLKU"),
                "ENB": ("RAMBFIFO36E1_ISFIFO_FALSE", "ENBWRENU", "CLKBWRCLKU"),
                "DIB": ("RAMBFIFO36E1RAM_MODE_RAMB18TDP_U_WRITE_MODE_U_%s_EN_ECC_READ_FALSE_EN_ECC_WRITE_FALSE"
                        % ("RF" if mode == "READ_FIRST" else "WF"), "DIBDIU", "CLKBWRCLKU")}
        out = {}
        for k, (ct, pin, clk) in want.items():
            su, hd = chk.get((ct, "SETUP", pin, clk)), chk.get((ct, "HOLD", pin, clk))
            if su is None or hd is None:
                sys.exit("xray_delay: %s has no SETUP/HOLD %s (posedge %s) in %s -- port B's checks cannot be "
                         "written" % (p, pin, clk, ct))
            out[k] = (ps(su), ps(hd))
        self._ramchkb[(tile_type, mode)] = out
        return out

    def dsp(self, S, params, a, z):
        """Combinational DSP48E1 (all *REG=0, USE_MULT=MULTIPLY): pick the
        timings/DSP_*.sdf cell whose name encodes that configuration and take
        the group arc (the SDF there is per bus, e.g. A -> P)."""
        g_in = re.sub(r"\d+$", "", a)
        g_out = re.sub(r"\d+$", "", z)
        a_in = params.get("A_INPUT", "DIRECT")
        b_in = params.get("B_INPUT", "DIRECT")
        # S8 (dsp_model.py): a cell with the pre-adder takes the USE_DPORT_TRUE
        # timing cells (A -> P through the pre-adder, D -> P), never the
        # USE_DPORT_FALSE ones; every other cell exactly as before
        other_dport = "USE_DPORT_FALSE" if params.get("USE_DPORT", "FALSE") == "TRUE" else "USE_DPORT_TRUE"
        key = (id(S), g_in, g_out, a_in, b_in, other_dport)   # S: self.cache's dict for one tile type, alive and unchanged
        if key in self.dsp_memo:                 # every bit of a bus asks the same question (154 k calls on sobel)
            return self.dsp_memo[key]
        best = None
        for (ct, inst), arcs in S.items():
            if not ct.startswith("DSP48E1"):
                continue
            # combinational configuration only: no register stage, the D port
            # as configured, static multiply (gen.py/dsp_config refuses
            # anything else)
            if re.search(r"REG_[12]", ct) or other_dport in ct or \
                    "USE_MULT_DYNAMIC" in ct or "USE_MULT_NONE" in ct:
                continue
            if "A_INPUT" in ct and ("A_INPUT_" + a_in) not in ct:
                continue
            if "B_INPUT" in ct and ("B_INPUT_" + b_in) not in ct:
                continue
            for (f, t), v in arcs.items():
                f0, t0 = re.sub(r"\[.*\]|\d+$", "", f), re.sub(r"\[.*\]|\d+$", "", t)
                if f0 == g_in and t0 == g_out:
                    if best is None or v[3] > best[3]:
                        best = v
        self.dsp_memo[key] = best
        return best


# --------------------------------------------------------------- the route

def parse_routing(r):
    f = r.split(";")
    return {f[i]: f[i + 1] for i in range(0, len(f) - 2, 3)}


def pip_parent(pip):
    """nextpnr pip name -> its source wire name (None for a SITEPIP, whose
    source is SITEWIRE/<site>/<last component>)."""
    if pip.startswith("SITEPIP/"):
        _, site, bel, src = pip.split("/", 3)
        return "SITEWIRE/%s/%s" % (site, src)
    return pip.split("->")[0]


SLICE_SITE_TYPES = ("SLICEL", "SLICEM")


class RoutingBels(object):
    """prjxray-db timings/slicel.sdf, slicem.sdf ROUTING_BEL arcs:
    (site type, OUTPUT upper) -> {input lower: 4-tuple ns}."""

    def __init__(self, timing_dir):
        self.rb = {}
        for st in SLICE_SITE_TYPES:
            p = os.path.join(timing_dir, st.lower() + ".sdf")
            for (ct, inst), arcs in read_timing_sdf(p).items():
                if ct != "ROUTING_BEL" or "/" not in inst:
                    continue
                site, out = inst.split("/", 1)
                self.rb[(site, out)] = {a: v for (a, z), v in arcs.items()}

    def arc(self, st, out, inp):
        return self.rb.get((st, out), {}).get(inp)

    def ff_max(self, st, inp):
        """The largest <inp> -> FF arc over the slice's eight FFs, per column."""
        best = None
        for L in "ABCD":
            for out in (L + "FF", L + "5FF"):
                v = self.arc(st, out, inp)
                if v is not None:
                    best = v if best is None else tuple(max(x, y) for x, y in zip(best, v))
        return best


def rb_src_name(src):
    """nextpnr site wire feeding a slice mux -> the database's input name."""
    m = re.match(r"^([A-D])([56])LUT_O[56]$", src)
    if m:
        return "%s%slut" % (m.group(1).lower(), m.group(2))
    m = re.match(r"^CARRY4_(C?O)(\d)$", src)
    if m:
        return "carry4_%s%s" % (m.group(1).lower(), m.group(2))
    m = re.match(r"^(F7AMUX|F7BMUX|F8MUX)_OUT$", src)
    if m:
        return m.group(1).lower()
    m = re.match(r"^([A-D])5FF_Q$", src)
    if m:
        return "%s5ff" % m.group(1).lower()
    if re.match(r"^[A-D]X$", src):
        return src.lower()
    return src.lower()


SITEPIP_RB = (
    (re.compile(r"^([A-D])OUTMUX$"), lambda L: L + "MUX"),
    (re.compile(r"^([A-D])FFMUX$"), lambda L: L + "FF"),
    (re.compile(r"^([A-D])5FFMUX$"), lambda L: L + "5FF"),
)
SITEPIP_FFCTRL = {"CLKINV": "clk", "CEUSEDMUX": "ce", "SRUSEDMUX": "sr"}
SITEPIP_ZERO = re.compile(r"^([A-D]USED|COUTUSED|[A-D]CY0)$")


class NetTiming(object):
    """The prjxray RC tree of one routed net, and per site wire the elements
    reaching it."""

    def __init__(self, xdb, par, sitepip_ps, stats):
        self.xdb = xdb
        self.par = par
        self.stats = stats
        self.sitepip_ps = sitepip_ps
        self.children = collections.defaultdict(list)
        root = None
        for w, p in par.items():
            if p == "":
                root = w if root is None else root
            else:
                self.children[pip_parent(p)].append(w)
        self.root = root
        self.outpins = []
        # per nextpnr wire: ('rc', Inpin-or-None, site_extra 4-tuple, info)
        self.arrive = {}
        self.unresolved = 0
        self.global_net = False
        self.npips = {}
        # nextpnr's own getPipDelay() re-derived from the pip each element
        # resolved to (see npr_pip_ps) -- a cross-check of the name mapping
        self.npcost = {}
        if root is not None:
            self.walk_site(root, ZERO4, (0, 0, 0))
            for op in self.outpins:
                op.propigate_delays(MATH)

    # -- site-internal part (root side and sink side)
    def sitepip_delay(self, pip):
        """Delay of one site pip (see the module docstring)."""
        _, site, bel, src = pip.split("/", 3)
        if self.sitepip_ps is not None:
            return (self.sitepip_ps / 1000.0,) * 4
        info = CELLARCS.site_info(site)
        if info is None or info[2] not in SLICE_SITE_TYPES:
            return ZERO4
        st = info[2]
        if bel in SITEPIP_FFCTRL:
            v = ROUTINGBELS.ff_max(st, SITEPIP_FFCTRL[bel])
            kind = bel
        elif SITEPIP_ZERO.match(bel):
            return ZERO4
        else:
            v = kind = None
            for rx, outf in SITEPIP_RB:
                m = rx.match(bel)
                if m:
                    kind = re.sub(r"^[A-D]", "x", bel)
                    v = ROUTINGBELS.arc(st, outf(m.group(1)), rb_src_name(src))
                    break
            if kind is None:
                self.stats["sitepip_unmodelled_%s" % re.sub(r"^[A-D]", "x", bel)] += 1
                return ZERO4
        if v is None:
            self.stats["sitepip_rb_missing_%s_%s" % (kind, src)] += 1
            return ZERO4
        self.stats["sitepip_charged_%s" % kind] += 1
        return v

    def walk_site(self, w, extra, npips):
        """w is a SITEWIRE on the source side (before any tile routing)."""
        self.arrive[w] = (None, extra, npips)
        for c in self.children.get(w, ()):
            p = self.par[c]
            self.npcost[c] = 25
            if p.startswith("SITEPIP/"):
                self.walk_site(c, add4(extra, self.sitepip_delay(p)), (npips[0], npips[1], npips[2] + 1))
            elif c.startswith("SITEWIRE/"):
                self.walk_site(c, extra, npips)           # site wire alias
            else:
                # site output pin: SITEWIRE/... -> TILE/wire
                tile, wire = c.split("/", 1)
                sp = self.xdb.site_pin(tile, wire)
                node = self.xdb.node_of(tile, wire)
                if sp is None or not isinstance(sp.timing, OutPinTiming) or node is None:
                    self.stats["outpin_unresolved"] += 1
                    self.unresolved += 1
                    continue
                op = Outpin(resistance=sp.timing.drive_resistance,
                            delays=sp.timing.delays)
                op.extra = extra
                rcw = Wire(rc_elements=self.xdb.node_rc(node), math=MATH)
                op.set_sink_wire(rcw)
                self.outpins.append(op)
                self.walk_tile(c, node, rcw, op, extra, npips, first=True)

    def walk_tile(self, w, node, rcw, upstream, extra, npips, first=False):
        """w is a tile wire (nextpnr node name) in prjxray node `node`, whose
        RC Wire is rcw."""
        self.arrive[w] = ("tile", extra, npips)
        for c in self.children.get(w, ()):
            p = self.par[c]
            self.npcost[c] = 25
            if c.startswith("SITEWIRE/"):
                # site input pin: TILE/wire -> SITEWIRE/...
                tile, wire = w.split("/", 1)
                sp = self.xdb.site_pin(tile, wire)
                if sp is None or not isinstance(sp.timing, InPinTiming):
                    self.stats["inpin_unresolved"] += 1
                    self.unresolved += 1
                    continue
                ip = Inpin(capacitance=sp.timing.capacitance, delays=sp.timing.delays,
                           name=c)
                rcw.add_child(ip)
                self.walk_sink_site(c, ip, extra, npips)
                continue
            ctile, cwire = c.split("/", 1)
            cnode = self.xdb.node_of(ctile, cwire)
            if cnode is None:
                self.stats["wire_unresolved"] += 1
                self.unresolved += 1
                continue
            if cnode == node:
                # nextpnr splits a site-pin tile wire off its node; in prjxray
                # they are one node -- no element.
                self.stats["same_node_pip"] += 1
                self.walk_tile(c, node, rcw, upstream, extra, npips)
                continue
            hit = self.xdb.resolve_pip(node, cnode)
            if hit is None:
                self.stats["pip_unresolved"] += 1
                self.unresolved += 1
                self.stats.setdefault("pip_unresolved_examples", []).append(p) \
                    if len(self.stats.get("pip_unresolved_examples", [])) < 10 else None
                continue
            tile, pip, backward = hit
            tim = pip.backward_timing if backward else pip.timing
            self.npcost[c] = self.npr_pip_ps(tile, pip, backward, tim)
            if any(k in self.xdb.tile_type(tile) for k in ("HCLK", "CLK_", "HROW")) or \
                    "GCLK" in cwire or "GCLK" in pip.name:
                self.global_net = True
            if pip.is_pass_transistor:
                self.stats["pip_pass_transistor"] += 1
                if tim is not None and ((tim.drive_resistance or 0) > 0 or
                                        any(d4(tim.delays))):
                    self.stats["pip_pass_transistor_nonzero"] += 1
                    ex = self.stats.setdefault("pt_nonzero_examples", [])
                    if len(ex) < 5:
                        ex.append(pip.name)
                el = PassTransistor(drive_resistance=(tim.drive_resistance if tim else 0.0),
                                    delays=(tim.delays if tim else None))
            else:
                self.stats["pip_buffer" if not pip.is_pseudo else "pip_pseudo"] += 1
                r = tim.drive_resistance if tim and tim.drive_resistance is not None else 0.0
                if r == 0 and first and not pip.is_pseudo:
                    # create_timing_worksheet_db.py: a zero-R buffer right after
                    # the output pin takes the drive R of a site pin on its node
                    for t2, w2 in self.xdb.nodes[cnode][:1]:
                        sp2 = self.xdb.site_pin(t2, w2)
                        if sp2 is not None and isinstance(sp2.timing, OutPinTiming):
                            r = sp2.timing.drive_resistance
                el = Buffer(internal_capacitance=(tim.internal_capacitance if tim else 0.0) or 0.0,
                            drive_resistance=r, delays=(tim.delays if tim else None))
                if pip.is_pseudo:
                    # a route-through: Vivado charges the site input pin too
                    sp_in = self.xdb.site_pin(tile, pip.net_to if backward else pip.net_from)
                    if sp_in is not None and isinstance(sp_in.timing, InPinTiming):
                        extra = add4(extra, d4(sp_in.timing.delays))
                        self.stats["routethru_inpin_charged"] += 1
            rcw.add_child(el)
            nw = Wire(rc_elements=self.xdb.node_rc(cnode), math=MATH)
            el.set_sink_wire(nw)
            cnt = (npips[0], npips[1] + 1, npips[2]) if pip.is_pass_transistor else \
                (npips[0] + 1, npips[1], npips[2])
            self.walk_tile(c, cnode, nw, el, extra, cnt)

    def walk_sink_site(self, w, inpin, extra, npips):
        self.arrive[w] = (inpin, extra, npips)
        for c in self.children.get(w, ()):
            p = self.par[c]
            self.npcost[c] = 25
            if p.startswith("SITEPIP/"):
                self.walk_sink_site(c, inpin, add4(extra, self.sitepip_delay(p)), (npips[0], npips[1], npips[2] + 1))
            elif c.startswith("SITEWIRE/"):
                self.walk_sink_site(c, inpin, extra, npips)
            else:
                # the net leaves the site again (rare): treat as new tile route
                self.stats["reexit_site"] += 1
                self.arrive[c] = None

    def npr_pip_ps(self, tile, pip, backward, tim):
        """nextpnr-xilinx getPipDelay() (xilinx/arch.h) for a TILE_ROUTING
        pip, from the chipdb numbers bbaexport.py would have stored for this
        prjxray pip: max_delay = int(SLOW_MAX ns * 1000); R, C scaled by 1000;
        the Manhattan src_len term is taken as 1 (no driving_pip_loc here).
        A pseudo pip (LUT route-through) is a flat 300 ps there."""
        if pip.is_pseudo:
            return 300
        d = tim.delays if tim is not None else None
        mx = int(max(d[SLOW].min, d[SLOW].max) * 1000) if d else 0
        r_pip = int((tim.drive_resistance or 0) * 1e3 * 1000) if tim else 0
        c_pip = int((tim.internal_capacitance or 0) * 1e3 * 1000) if tim else 0
        tt = self.xdb.tile_type(tile)
        wires = self.xdb.tt(tt).get_wires()
        src = pip.net_to if backward else pip.net_from
        dst = pip.net_from if backward else pip.net_to
        rs = wires.get(src)
        r_src = int(rs.resistance * 1e3 * 1000) if rs else 0
        v = mx + int(float(r_src + r_pip) * c_pip / 1e9)
        if pip.is_pass_transistor:
            rd = wires.get(dst)
            c_dst = int(rd.capacitance * 1e3 * 1000) if rd else 0
            v += int(float(r_src + r_pip) * c_dst / 1e9)
        return max(v, 35)

    def npr_emulated(self, w):
        tot = 0
        while w in self.par and self.par[w]:
            tot += self.npcost.get(w, 0)
            w = pip_parent(self.par[w])
        return tot

    def delay_to(self, w):
        """-> (4-tuple ns, rc ns, npips, inpin) for the nextpnr wire w."""
        a = self.arrive.get(w)
        if a is None:
            return None
        el, extra, npips = a
        if el is None:
            return extra, 0.0, npips, None, ZERO4
        if el == "tile":
            return None
        tot = ZERO4
        rc = 0.0
        for e in el.get_delays():
            tot = add4(tot, d4(e.get_intrinsic_delays()))
            r = e.get_rc_delay()
            if r is not None:
                rc += r
        tot = add4(tot, extra)
        return tot, rc, npips, el, d4(el.get_intrinsic_delays())


CELLARCS = None
ROUTINGBELS = None


# ----------------------------------------------------- dst pin -> site wire

def sink_wire(cell, port, par, children_of):
    """nextpnr routed-JSON cell + port -> the route wire that is its sink."""
    bel = cell["attributes"].get("NEXTPNR_BEL", "")
    if "/" not in bel:
        return None
    site, b = bel.split("/")[:2]
    pre = "SITEWIRE/%s/" % site
    t = cell["type"]
    cands = []
    if t == "SLICE_LUTX":
        L = b[0]
        k = port[1:]
        # the tile pin the route entered on is the physical pin (lut-perm-sink)
        for w, p in par.items():
            if w.startswith(pre) and re.match(r"^%s[1-6]$" % L, w[len(pre):]) and \
                    "->" in p and re.search(r"_%s%s$" % (L, k), p.split("->")[0]):
                cands.append(w)
        if not cands:
            for w in par:
                if w == pre + L + k:
                    cands.append(w)
        return cands[0] if len(cands) == 1 else None
    names = []
    if t == "SELMUX2_1":
        if port == "S0":
            names = [{"F7AMUX": "AX", "F7BMUX": "CX", "F8MUX": "BX"}[b]]
        else:
            names = {"F7AMUX": ["A6LUT_O6", "B6LUT_O6"], "F7BMUX": ["C6LUT_O6", "D6LUT_O6"],
                     "F8MUX": ["F7AMUX_OUT", "F7BMUX_OUT"]}[b]
    elif t == "SLICE_FFX":
        names = {"CK": ["CLKINV_OUT", "CLK"], "CE": ["CEUSEDMUX_OUT", "CE"],
                 "SR": ["SRUSEDMUX_OUT", "SR"],
                 "D": ["%sFFMUX_OUT" % b[:-2] if b.endswith("FF") else b + "MUX_OUT"]}.get(port, [])
    elif t == "CARRY4":
        if port.startswith("S"):
            names = ["%s6LUT_O6" % "ABCD"[int(port[1])]]
        elif port.startswith("DI"):
            names = ["%sCY0_OUT" % "ABCD"[int(port[2])]]
        elif port == "CIN":
            names = ["CIN"]
        elif port == "CYINIT":
            names = ["PRECYINIT_OUT", "AX", "CYINIT"]
    names += [port + "INV_OUT", port + "USED_OUT", port]
    for n in names:
        if pre + n in par:
            return pre + n
    return None


# ------------------------------------------------------------------- main

RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)\s*\((\d+):(\d+):(\d+)\)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)\s*\((\d+):(\d+):(\d+)\)\)")
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")


def unesc(s):
    return re.sub(r"\\(.)", r"\1", s)   # SDF escape: \c is c; an escaped backslash (\\, yosys abc9 / $flatten\ names) stays one


def ps(x):
    return int(round(x * 1000.0))


def main():
    global CELLARCS, ROUTINGBELS
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--routed", required=True)
    ap.add_argument("--sdf", required=True, help="nextpnr's SDF for the same route (template)")
    ap.add_argument("--out", required=True)
    ap.add_argument("--arcs", help="per-arc TSV: every column, nextpnr's number, flags")
    ap.add_argument("--sitepip-ps", type=float, default=None,
                    help="flat delay for every site pip (sensitivity run); default: see docstring")
    ap.add_argument("--nets", help="comma list: only report these nets (debug)")
    args = ap.parse_args()

    t0 = time.time()
    xdb = XrayDb()
    CELLARCS = CellArcs(xdb)
    ROUTINGBELS = RoutingBels(xdb.timing_dir)
    top = json.load(open(args.routed))["modules"]["top"]
    cells = top["cells"]
    routes = {}
    netname = {}
    for name, nn in top["netnames"].items():
        r = nn.get("attributes", {}).get("ROUTING")
        if nn["bits"]:
            netname.setdefault(nn["bits"][0], name)
        if r and nn["bits"]:
            routes.setdefault(nn["bits"][0], r)

    stats = collections.Counter()
    nets = {}

    def net(bit):
        if bit not in nets:
            nets[bit] = NetTiming(xdb, parse_routing(routes[bit]), args.sitepip_ps, stats)
        return nets[bit]

    out = []
    arcs_rows = []
    inst = None
    n_ic = n_ic_x = n_io = n_io_x = 0

    # RAMB18E1: nextpnr writes the cell with NO arc and NO check at all, so the
    # template has nothing to renumber.  Insert them after the cell's INSTANCE
    # line: the clock-to-out of every port A output, and the setup/hold window
    # of every port A input class (gen.py bakes them; prims.v checks them).
    ram_has_arcs = set()
    sdf_insts = set()                            # the template's instances (as the loop below matches them)
    _ct = _in = None
    for line in open(args.sdf):
        m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
        if m:
            _ct = m.group(1)
        m = RE_INST.search(line)
        if m:
            _in = unesc(m.group(1))
            sdf_insts.add(_in)
        if _ct == "RAMB18E1_RAMB18E1" and "IOPATH" in line:
            ram_has_arcs.add(_in)
    ram_pins = {"ADDR": ["ADDRARDADDR%d" % i for i in range(14)],
                "DI": ["DIADI%d" % i for i in range(16)] + ["DIPADIP0", "DIPADIP1"],
                "WE": ["WEA%d" % i for i in range(4)], "EN": ["ENARDEN"], "RST": ["RSTRAMARSTRAM"]}
    ram_pins_b = {"ADDRB": ["ADDRBWRADDR%d" % i for i in range(14)],
                  "DIB": ["DIBDI%d" % i for i in range(16)] + ["DIPBDIP0", "DIPBDIP1"],
                  "WEB": ["WEBWE%d" % i for i in range(4)], "ENB": ["ENBWREN"]}
    n_ram = 0

    # CARRY4 DI arcs (helpers dyntool / carrydi, 2026-12-23).  nextpnr writes a CARRY4's S / CIN / CYINIT arcs only, so
    # the template has no arc from a carry chain's generate input DI (the CY0 mux: the site's x5LUT O5 or the x bypass
    # pin): prims.v kept its 100 ps nominal for them, and an STA on this SDF (tighten.py's parse_sdf builds cell edges
    # from IOPATHs only) saw no path through DI at all (a Dynamatic route, f20c 489: the GLS's critical path ran
    # O5 -> DI1 -> CO3, 116 ps later than the STA's longest path).  prjxray-db has them (CARRY4_O5, CARRY4_<x>X[_LFF|
    # _LBOTH]: DI<i> -> CO<j>, j >= i, and -> O<j>, j > i; e.g. DI1 -> CO3 115:336:443 ps from O5, 147:409:507 ps from
    # BX).  Inserted after the cell's first IOPATH, for every DI pin a routed non-constant net drives, to every output
    # the cell connects.  The CY0 source is read from the route (the site pip on SITEWIRE/<site>/<x>CY0_OUT:
    # .../<x>CY0/<x>5LUT_O5 or .../<x>CY0/<x>X); a route without one takes the bound over every variant (counted).
    # The O5 -> DI INTERCONNECT is 0 (xCY0 is a SITEPIP_ZERO pip: the mux is in the cell arc), so nothing is charged
    # twice.  A constant net ($PACKER_GND / VCC, a constant x5LUT's O5 included) carries no event and gets no arc.
    # Fail-closed: a needed arc the database lacks, a non-constant DI net with no route, or a CARRY4 that needed arcs
    # and has no IOPATH to put them after, stops the run (exit 2) instead of writing an SDF with a pin the walks cannot
    # leave.
    carry_di_done = set()
    carry_di_need = set()

    def carry_di_lines(iname, c, indent):
        bel = c["attributes"].get("NEXTPNR_BEL", "")
        site = bel.split("/")[0]
        conn = c.get("connections", {})
        L = []
        for i in range(4):
            a = "DI%d" % i
            bit = (conn.get(a) or [None])[0]
            if not isinstance(bit, int) or netname.get(bit, "").startswith("$PACKER_"):
                continue
            if bit not in routes:
                stats["carry4_di_nonconst_noroute"] += 1
                continue
            x = "ABCD"[i]
            pip = parse_routing(routes[bit]).get("SITEWIRE/%s/%sCY0_OUT" % (site, x), "")
            src = {"%s5LUT_O5" % x: "O5", "%sX" % x: "X"}.get(pip.rsplit("/", 1)[-1])
            stats["carry4_di_pins_from_%s" % (src or "unknown_bound")] += 1
            for z in ["CO%d" % j for j in range(i, 4)] + ["O%d" % j for j in range(i + 1, 4)]:
                if not conn.get(z):
                    continue
                v = CELLARCS.carry4_di(bel, a, z, src)
                if v is None:
                    stats["carry4_di_arc_not_in_db"] += 1
                    continue
                stats["carry4_di_arcs"] += 1
                x_, y, w_ = ps(v[0]), ps(v[2]), ps(v[3])
                L.append("%s(IOPATH %s %s (%d:%d:%d) (%d:%d:%d)) /* FAST_MAX %d */\n"
                         % (indent, a, z, x_, y, w_, x_, y, w_, ps(v[1])))
                arcs_rows.append(("IO", iname + "/" + a, iname + "/" + z, -1) + tuple(ps(q) for q in v)
                                 + (0, 0, "carry4-di-" + (src or "bound").lower(), "", 0, 0, 0, 0, -1))
        return L

    for _cn, _c in cells.items():
        if _c["type"] == "CARRY4" and any(isinstance(b, int) and not netname.get(b, "").startswith("$PACKER_")
                                          for i in range(4) for b in (_c.get("connections", {}).get("DI%d" % i) or [])[:1]):
            carry_di_need.add(_cn)

    def ram_block(iname, c):
        bel = c["attributes"].get("NEXTPNR_BEL", "")
        si = CELLARCS.site_info(bel.split("/")[0]) if "/" in bel else None
        if si is None:
            sys.exit("xray_delay: RAMB18E1 %s: no site for bel %r" % (iname, bel))
        tile, tt, st = si
        L = ["    (DELAY", "      (ABSOLUTE"]
        for z in ["DOADO%d" % i for i in range(16)] + ["DOPADOP0", "DOPADOP1"]:
            v = CELLARCS.lookup(c["type"], bel, c["attributes"], c.get("parameters", {}), "CLKARDCLK", z)
            if v is None:
                sys.exit("xray_delay: RAMB18E1 %s: no CLKARDCLK -> %s arc in timings/%s.sdf" % (iname, z, tt))
            x, y, w_ = ps(v[0]), ps(v[2]), ps(v[3])
            L.append("        (IOPATH CLKARDCLK %s (%d:%d:%d) (%d:%d:%d)) /* FAST_MAX %d */"
                     % (z, x, y, w_, x, y, w_, ps(v[1])))
            arcs_rows.append(("IO", iname + "/CLKARDCLK", iname + "/" + z, -1) + tuple(ps(q) for q in v)
                             + (0, 0, "ram", "", 0, 0, 0, 0, -1))
        L += ["      )", "    )", "    (TIMINGCHECK"]
        for k, (su, hd) in sorted(CELLARCS.ram_checks(tt).items()):
            for p in ram_pins[k]:
                for e in ("posedge", "negedge"):
                    L.append("      (SETUPHOLD (%s %s) (posedge CLKARDCLK) (%d:%d:%d) (%d:%d:%d))"
                             % (e, p, su, su, su, hd, hd, hd))
                # an SH row: the setup window in fast_min_ps, the hold window in fast_max_ps
                arcs_rows.append(("SH", iname + "/" + p, iname + "/CLKARDCLK", -1, su, hd, 0, 0,
                                  0, 0, "ram-" + k, "", 0, 0, 0, 0, -1))
        wb = c.get("parameters", {}).get("WRITE_WIDTH_B")
        if wb is not None and int(str(wb), 2 if set(str(wb)) <= set("01") else 10) == 18:
            # PORT B a write port (bd_mem2p, 2026-11-30): its windows against its own clock
            wmb = str(c.get("parameters", {}).get("WRITE_MODE_B", "WRITE_FIRST")).strip()
            for k, (su, hd) in sorted(CELLARCS.ram_checks_b(tt, wmb).items()):
                for p in ram_pins_b[k]:
                    for e in ("posedge", "negedge"):
                        L.append("      (SETUPHOLD (%s %s) (posedge CLKBWRCLK) (%d:%d:%d) (%d:%d:%d))"
                                 % (e, p, su, su, su, hd, hd, hd))
                    arcs_rows.append(("SH", iname + "/" + p, iname + "/CLKBWRCLK", -1, su, hd, 0, 0,
                                      0, 0, "ram-" + k, "", 0, 0, 0, 0, -1))
        L.append("    )")
        return "".join(x + "\n" for x in L)

    for line in open(args.sdf):
        m = RE_IC.search(line)
        if m:
            n_ic += 1
            src, dst = unesc(m.group(1)), unesc(m.group(2))
            npr = int(m.group(3))
            cname, _, port = dst.rpartition("/")
            c = cells.get(cname)
            res = None
            flag = ""
            nname = ""
            if c is not None and port in c["connections"]:
                bit = c["connections"][port][0]
                nname = netname.get(bit, "")
                if bit in routes and not netname.get(bit, "").startswith("$PACKER_"):
                    nt = net(bit)
                    w = sink_wire(c, port, nt.par, nt.children)
                    if w is None:
                        flag = "nosink"
                    else:
                        res = nt.delay_to(w)
                        if res is None:
                            flag = "noarrive"
                        elif nt.global_net:
                            flag = "global"
                else:
                    flag = "const" if bit in routes else "noroute"
            else:
                flag = "nocell"
            if res is None:
                stats["ic_kept_nextpnr_" + flag] += 1
                v4 = (npr / 1000.0,) * 4
                rc = 0.0
                npips = (-1, -1, -1)
                inpin4 = extra4 = ZERO4
                emu = -1
            else:
                n_ic_x += 1
                tot, rc, npips, _, inpin4 = res
                v4 = tuple(x + rc for x in tot)
                extra4 = nt.arrive[w][1]
                emu = nt.npr_emulated(w)
            a, b_, cc = ps(v4[0]), ps(v4[2]), ps(v4[3])
            new = "(INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d)) /* FAST_MAX %d */" % (
                m.group(1), m.group(2), a, b_, cc, a, b_, cc, ps(v4[1]))
            out.append(line[:m.start()] + new + line[m.end():])
            arcs_rows.append(("IC", src, dst, npr) + tuple(ps(x) for x in v4) +
                             (ps(rc), npips[0], flag or "ok", nname, ps(inpin4[3]), ps(extra4[3]), npips[1], npips[2], emu))
            continue
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1))
            out.append(line)
            c = cells.get(inst)
            if c is not None and c["type"] == "RAMB18E1_RAMB18E1" and inst not in ram_has_arcs:
                out.append(ram_block(inst, c))
                n_ram += 1
            continue
        m = RE_IO.search(line)
        if m and inst in cells:
            n_io += 1
            c = cells[inst]
            a, z = m.group(1), m.group(2)
            npr = int(m.group(3))
            v = CELLARCS.lookup(c["type"], c["attributes"].get("NEXTPNR_BEL", ""),
                                c["attributes"], c.get("parameters", {}), a, z)
            if v is None:
                stats["io_kept_nextpnr_%s" % c["type"]] += 1
                v = (npr / 1000.0,) * 4
                flag = "kept"
            else:
                n_io_x += 1
                flag = "ok"
            x, y, w_ = ps(v[0]), ps(v[2]), ps(v[3])
            new = "(IOPATH %s %s (%d:%d:%d) (%d:%d:%d)) /* FAST_MAX %d */" % (a, z, x, y, w_, x, y, w_, ps(v[1]))
            out.append(line[:m.start()] + new + line[m.end():])
            arcs_rows.append(("IO", inst + "/" + a, inst + "/" + z, npr) +
                             tuple(ps(q) for q in v) + (0, 0, flag, "", 0, 0, 0, 0, -1))
            if c["type"] == "CARRY4" and inst not in carry_di_done:
                carry_di_done.add(inst)
                out.extend(carry_di_lines(inst, c, line[:m.start()]))
            continue
        out.append(line.replace('(PROGRAM "nextpnr")',
                                '(PROGRAM "xray_delay.py (prjxray-db, FAST_MIN:SLOW_MIN:SLOW_MAX; FAST_MAX in a comment)")'))
    carry_di_missed = sorted(n for n in carry_di_need - carry_di_done if n in sdf_insts)
    # a CARRY4 the template names in a form the loop does not match (unesc drops every backslash, so a yosys name
    # "$flatten\\bridge_i...." -- the bench side's -- is not found in the routed json): no prjxray number at all for
    # it, DI or not (a pre-existing limit of the name match, counted here, not new)
    stats["carry4_di_cells_unmatched_in_sdf"] = len([n for n in carry_di_need - carry_di_done if n not in sdf_insts])
    if carry_di_missed or stats["carry4_di_arc_not_in_db"] or stats["carry4_di_nonconst_noroute"]:
        sys.stderr.write("xray_delay: FAIL -- CARRY4 DI arcs incomplete: %d cell(s) with no IOPATH to put them after "
                         "(%s), %d arc(s) not in prjxray-db, %d non-constant DI net(s) with no route\n"
                         % (len(carry_di_missed), " ".join(carry_di_missed[:3]), stats["carry4_di_arc_not_in_db"],
                            stats["carry4_di_nonconst_noroute"]))
        sys.exit(2)
    open(args.out, "w").write("".join(out))
    if args.arcs:
        with open(args.arcs, "w") as f:
            f.write("kind\tsrc\tdst\tnextpnr_ps\t%s\trc_ps\tn_bufpip\tflag\tnet\tinpin_smax_ps\tsite_extra_smax_ps\tn_passtr\tn_sitepip\tnextpnr_emulated_ps\n" % "\t".join(c.lower() + "_ps" for c in COLS))
            for r in arcs_rows:
                f.write("\t".join(str(x) for x in r) + "\n")
    unres = sum(n.unresolved for n in nets.values())
    sys.stderr.write("xray_delay: INTERCONNECT %d, %d from prjxray; IOPATH %d, %d from prjxray; "
                     "%d nets, %.0f s\n" % (n_ic, n_ic_x, n_io, n_io_x, len(nets), time.time() - t0))
    if n_ram or ram_has_arcs:
        sys.stderr.write("xray_delay: %d RAMB18E1 cell(s) given prjxray's clock-to-out and setup/hold "
                         "(nextpnr writes none)%s\n" % (n_ram, "; %d already had arcs in the template "
                                                        "(renumbered as IOPATHs)" % len(ram_has_arcs)
                                                        if ram_has_arcs else ""))
    for k, v in sorted(stats.items()):
        sys.stderr.write("  %-40s %s\n" % (k, v))
    if stats["pip_unresolved"] or stats["outpin_unresolved"] or stats["inpin_unresolved"] \
            or stats["wire_unresolved"]:
        sys.stderr.write("xray_delay: FAIL -- %d routing element(s) did not resolve against "
                         "prjxray-db; those arcs kept nextpnr's number\n" % unres)
        sys.exit(2)


if __name__ == "__main__":
    main()
