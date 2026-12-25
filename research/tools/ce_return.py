#!/usr/bin/env python3
"""ce_return.py ROUTED_JSON XRAY_SDF [--corner fast_min|slow_max] [--tsv OUT] [--cap PS] [--dut-prefix P] [--all]

Static audit of the "C-element runt" hazard (research/data/item4/isprime_seed30/README.md).

Every C-element (cells/rtl/bd_ce.v) is one LUT6 whose O6 feeds back to one of its own pins.  Its hold loop is
    loop = IOPATH(feedback pin -> O6) + INTERCONNECT(O6 -> feedback pin).
If, after q changes, a path leaves q, runs through other logic and comes back to change one of the C-element's OTHER
data inputs (not the feedback pin, not rst, not a constant) sooner than that loop, the LUT sees the "release" before
its own feedback has latched the new q: a runt, and a lost token.  For each data pin:
    return = shortest(O6 -> ... -> pin) + IOPATH(pin -> O6)        margin = return - loop
(prjxray gives every LUT pin the same arc, so the two IOPATH terms cancel; they are kept so that the numbers read as
"time at which the pin's change reaches O6", the same as the README's 387 vs 421 ps.)

Timing graph: every INTERCONNECT and IOPATH arc of the prjxray SDF (cells/gls/fid/xray_delay.py, triples
FAST_MIN:SLOW_MIN:SLOW_MAX; fast_min = first number, slow_max = third; rise and fall are identical in these files).
  * cut at sequential cells: arcs from CK (flop CK->Q) are dropped, and a flop has no D/CE -> Q arc, so a path
    ends at a flop's D/CE.  BUFGCTRL/BSCAN arcs are dropped too.
  * soak designs (soak_routed.json next to pnr/soak.json): the DUT's ports are the nets bdc/fusion_bench.routed_signals
    resolves, i.e. exactly the nets cells/gls/fid/soak_fid.py forces/observes.  The GLS forces every DUT input net
    (rst, arg X_req/X_data, result Y_ack), so arcs INTO those nets' drivers are dropped (the harness logic behind
    them is overridden).  The testbench is a 0 ps environment: an observed output can change a forced input at once.
    Turnaround edges (0 ps, marked PORT): arg channel X: X_ack out -> X_req, X_data in; result channel Y:
    Y_req, Y_data out -> Y_ack in.  Nets driven by a constant are never a turnaround.  A wire through the DUT
    (isprime's `end`: p_end_req IS the start_req net) chains turnarounds naturally (start_ack -> start_req ==
    p_end_req -> p_end_ack), which is exactly the isprime seed-30 path.
  * --env harness (soak routes): the board view.  No 0 ps turnaround and no forced-net cut (forcing is GLS-only;
    on the board the harness really drives those nets): returns run through the routed soak harness (upipe...),
    which is in the same JSON/SDF, and a path that leaves the DUT prefix is ENV.  The only arcs cut are the ones
    cut in every mode (flop CK->Q, BUFGCTRL, BSCAN).  This is also what gcd_hw-style routes always get.
  * gcd_hw-style designs (no soak.json): no ports; the on-chip environment is real logic.  A path that leaves the DUT
    hierarchy (--dut-prefix, default auto: "uut." or "urig.udut.") and comes back is marked ENV, else INTERNAL.
The shortest path is STRUCTURAL: a path through another C-element is counted as if that C-element always switched,
which it only does when all its inputs agree.  That is conservative (it can only make return shorter).

C-element identification, reported both ways:
  * structural: a LUT whose O6 net drives one of its own pins, whose function (INIT through X_ORIG_PORT_*, rst at its
    inactive value, constant pins at their constant) is a C-element: every data-input assignment gives 0, 1 or hold
    (q), exactly one gives 1, exactly one gives 0, and those two are bitwise complements (this admits bubbles, as in
    bd_c2n, and rejects a LUT latch, whose set/reset assignments differ in d only).
  * by name: the cell's src attribute is rtl/bd_ce.v.
The analysed set is the union; the counts and disagreements are printed.  rst pin = the pin which, held at one
value, makes the function constant (a reset of either polarity, from INIT); cross-checked with bd_ce.v's port order.

Path column: the cells after q, in order; "<tb>" marks a 0 ps testbench turnaround, and the cell after it is the
driver of the forced input net (a harness cell whose output the GLS overrides).
Output per C-element: its worst data input (min margin), bel, loop, return, margin, class, path (cell names).
bd_c2n_split (flow v27): the hold half X$LUT5 is the C-element found above; its q half X$LUT6 is timed as an entry of its
own (q_half(): same pins and arrivals, O6's pin arcs), so a split pair prints two rows.
Summary line:  CE_RETURN n_ce=.. worst_internal=.. worst_env=.. worst_port=.. n_neg_internal=.. n_neg_env=.. n_neg_port=..
q_halves=.. (n_ce counts C-elements; the n_neg_* and worst_* figures cover both halves)
Returns beyond loop+CAP (default 5000 ps) are not searched and print as '-'.
"""
import argparse, heapq, json, re, sys
from collections import defaultdict
from pathlib import Path

RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")
# an arc's four values as parse_sdf keeps them: (FAST_MIN, SLOW_MAX, FAST_MAX, SLOW_MIN) -- the first two where they
# always were.  A corner -> (index of the RETURN's arcs, index of the LOOP's arcs).  fast_min / slow_max: today's gate,
# both legs at one column (ceret_gate.py guards them 0.772 / 1.155).  fast / slow: the corner sign-off (formal A113
# Q-S4): the return (must be LATER) at the corner's MIN, the loop (must be EARLIER) at its MAX, no guard.
CORNER_IDX = {"fast_min": (0, 0), "slow_max": (1, 1), "fast": (0, 2), "slow": (3, 1)}


def four(m, ln, g):
    """(FAST_MIN, SLOW_MAX, FAST_MAX, SLOW_MIN) of an arc line; FAST_MAX from xray_delay.py's comment, or the one value
    of an arc kept at nextpnr's number (v:v:v), else SLOW_MAX (the longer, when the SDF does not say)"""
    fmin, smin, smax = int(m.group(g)), int(m.group(g + 1)), int(m.group(g + 2))
    mf = RE_FMAX.search(ln)
    fmax = int(mf.group(1)) if mf else (fmin if fmin == smin == smax else smax)
    return (fmin, smax, fmax, smin)
RE_CT = re.compile(r'\(CELLTYPE\s+"(\S+)"\)')
CUT_TYPES = {"BUFGCTRL", "BSCAN", "SLICE_FFX"}
INF = float("inf")


def un(s):
    return re.sub(r"\\(.)", r"\1", s)


def parse_sdf(path):
    """-> ic {dst: (src, (fmin, smax, fmax, smin))}, io {cell: {(i, o): (fmin, smax, fmax, smin)}}, ctype {cell: type}
    (all four values: formal A113 Q-S4; the first two where they always were)"""
    ic, io, ctype, inst, ct = {}, defaultdict(dict), {}, None, None
    for ln in open(path):
        m = RE_IC.search(ln)
        if m:
            ic[un(m.group(2))] = (un(m.group(1)), four(m, ln, 3))
            continue
        m = RE_CT.search(ln)
        if m:
            ct = m.group(1); continue
        m = RE_INST.search(ln)
        if m:
            inst = un(m.group(1)); ctype[inst] = ct; continue
        m = RE_IO.search(ln)
        if m and inst is not None:
            io[inst][(m.group(1), m.group(2))] = four(m, ln, 3)
    return ic, io, ctype


# ---------------------------------------------------------------- C-element identification
BD_CE_LINES = None


def bd_ce_roles():
    """src line of each LUT6 in cells/rtl/bd_ce.v -> (module, {Ik: role})"""
    global BD_CE_LINES
    if BD_CE_LINES is None:
        BD_CE_LINES = {}
        f = Path(__file__).resolve().parents[2] / "cells/rtl/bd_ce.v"
        mod = None
        lines = f.read_text().splitlines() if f.exists() else []
        for i, ln in enumerate(lines, 1):
            m = re.match(r"\s*module\s+(\w+)", ln)
            if m:
                mod = m.group(1)
            if "LUT6" in ln:
                txt = " ".join(lines[i - 1:i + 2])
                roles = dict((k, v) for k, v in re.findall(r"\.(I\d)\((\w+|1'b\d)\)", txt))
                BD_CE_LINES[i] = (mod, roles)
    return BD_CE_LINES


def lut_fn(init_bits):
    v = int(init_bits, 2) if set(init_bits) <= {"0", "1"} else int(init_bits)
    return lambda idx: (v >> idx) & 1


def classify(cell, const_net):
    """-> dict(fb=phys pin, rst=phys pin or None, data=[phys pins], ce=bool) or None if no self-feedback"""
    con, at = cell["connections"], cell["attributes"]
    out = "O6" if con.get("O6") else ("O5" if con.get("O5") else None)   # O5: the hold half of bd_c2n_split
    if out is None:
        return None
    qn = con[out][0]
    fbs = [p for p, b in con.items() if p.startswith("A") and b and b[0] == qn]
    if not fbs:
        return None
    fb = fbs[0]
    init = cell.get("parameters", {}).get("INIT")
    f = lut_fn(init) if init else None
    logical = {}                                     # phys pin -> logical index
    for p, b in con.items():
        if p.startswith("A") and b:
            ix = [int(x) for x in re.findall(r"I(\d)", at.get("X_ORIG_PORT_" + p, ""))]
            if ix:                                   # one physical pin can carry several logical pins ("I2I1")
                logical[p] = ix
    consts = {p: const_net[con[p][0]] for p in logical if con[p][0] in const_net}
    live = [p for p in logical if p not in consts and p not in fbs]
    res = dict(fb=fb, rst=None, data=list(live), ce=False, q=qn, out=out)
    if f is None or fb not in logical:
        return res

    def ev(assign):                                   # phys pin -> value, all logical pins
        idx = 0
        for p, lis in logical.items():
            val = consts.get(p, assign.get(p, 0))
            for li in lis:
                idx |= val << li
        return f(idx)

    def all_assign(pins):
        for k in range(1 << len(pins)):
            yield {p: (k >> j) & 1 for j, p in enumerate(pins)}

    # rst: a live pin that, held at some value, makes the function constant over everything else
    others_all = live + [fb]
    for p in live:
        rest = [x for x in others_all if x != p]
        for v in (0, 1):
            outs = {ev({**a, p: v}) for a in all_assign(rest)}
            if len(outs) == 1:
                res["rst"], res["rst_active"] = p, v
                break
        if res["rst"]:
            break
    data = [p for p in live if p != res["rst"]]
    res["data"] = data
    if len(data) < 2:
        return res
    rstv = {} if res["rst"] is None else {res["rst"]: 1 - res["rst_active"]}
    sets, resets, bad = [], [], False
    for a in all_assign(data):
        o0, o1 = ev({**a, **rstv, fb: 0}), ev({**a, **rstv, fb: 1})
        if (o0, o1) == (1, 1):
            sets.append(a)
        elif (o0, o1) == (0, 0):
            resets.append(a)
        elif (o0, o1) != (0, 1):
            bad = True
    if not bad and len(sets) == 1 and len(resets) == 1 and all(sets[0][p] != resets[0][p] for p in data):
        res["ce"] = True
    return res


# ---------------------------------------------------------------- ports (soak designs)
def soak_ports(routed_json):
    """-> (forced bits, [(observed bit, [forced bits it turns around to], label)]) or None"""
    outdir = Path(routed_json).resolve().parent.parent
    sj = outdir / "pnr/soak.json"
    if Path(routed_json).name != "soak_routed.json" or not sj.exists():
        return None
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "bdc"))
    import fusion_bench as FB                                     # noqa: E402
    syn = json.loads(sj.read_text())["modules"]
    top = [k for k in syn if re.match(r"bdc_\w+_top$", k)]
    if len(top) != 1:
        sys.exit("ce_return: cannot find bdc_*_top in %s" % sj)

    class F:
        name = top[0][4:-4]
    sig = FB.routed_signals(outdir, F)
    pdir = syn[top[0]]["cells"]["uut"]["port_directions"]
    forced = set()
    for p, d in pdir.items():
        if d == "input":
            forced.update(sig[p])
    chans = defaultdict(dict)
    for p in pdir:
        m = re.match(r"(.*)_(req|ack|data)$", p)
        if m:
            chans[m.group(1)][m.group(2)] = p
    turn = []
    for ch, ps in chans.items():
        if "req" not in ps or "ack" not in ps:
            continue
        if pdir[ps["req"]] == "input":                           # argument channel: ack out -> req, data in
            outs, ins = [ps["ack"]], [ps["req"]] + ([ps["data"]] if "data" in ps else [])
        else:                                                   # result channel: req, data out -> ack in
            outs, ins = [ps["req"]] + ([ps["data"]] if "data" in ps else []), [ps["ack"]]
        tgt = [b for p in ins for b in sig[p]]
        for p in outs:
            for b in sig[p]:
                turn.append((b, tgt, "%s->%s" % (p, "/".join(ins))))
    return forced, turn


# ---------------------------------------------------------------- analysis
# INIT-dead LUT arcs are cut (2026-12-22, helper divack3; landed with no knob 2026-12-23 after audit T270 item 3,
# rows 3c / 3d / 3f, the cut arcs checked dead against the bitstream on 4 routes): a LUT's IOPATH from a physical pin its
# INIT does not depend on is not a path.  prjxray gives every connected LUT pin an arc to the output; in a fractured
# LUT6_2 both halves are wired to the shared A-pins, so each half carries arcs from pins only the other half uses.  The
# divider's uhold as one LUT6_2 (divack.patch: O5 = joined | z_ack, O6 = z_ack -> the join's senders) then gives the
# join's own output a structural return  ujoin q -> uhold$LUT6 (A-pin of joined -> O6) -> join_ack -> sender ctl -> sender
# req -> ujoin  that the logic cannot take (O6 = I1, INIT CCCC_CCCC: joined cannot change it); the real return runs
# through z_req, the consumer and z_ack.  divack_ab: CERET_GATE NEG at udiv*0.ujoin on 4 / 28 arm placements, 0 / 28 ctl;
# arm join returns 979-2026 ps against ctl 2834-5450 (research/data/divack3/).  The test is cells/verify/tighten.py's
# false_arcs(), the same INIT walk and the same X_ORIG_PORT_A<k> permutation record (a pin whose record names several
# logical ports, or none, is never cut).  Cutting a dead arc can only lengthen a return, never shorten one; it rests on
# the library's assumption that a LUT output does not move when one input it does not depend on changes (the same one
# every fractured cell and bd_c2n_split's hold half make).


def dead_lut_arcs(cells):
    """{(cell, physical in pin, out pin)} for every LUT input its INIT is independent of (tighten.false_arcs' test)."""
    dead = set()
    for name, cell in cells.items():
        init = cell.get("parameters", {}).get("INIT")
        conns, attrs = cell.get("connections", {}), cell.get("attributes", {})
        outs = [p for p in conns if p.startswith("O")]
        if not init or not outs or set(init) - {"0", "1"}:
            continue
        n = len(init).bit_length() - 1
        if 1 << n != len(init):
            continue
        phys = {}
        for k in range(1, 7):
            orig = attrs.get("X_ORIG_PORT_A%d" % k)
            if orig and orig.startswith("I") and orig[1:].isdigit():
                phys[int(orig[1:])] = "A%d" % k
        bit = lambda a: init[len(init) - 1 - a]
        for k in range(n):
            if any(bit(a) != bit(a ^ (1 << k)) for a in range(len(init))):
                continue
            pin = phys.get(k)
            if pin is None:
                continue
            for o in outs:
                dead.add((name, pin, o))
    return dead


def build(routed_json, sdf, corner, dut_prefix=None, all_ce=False, env="tb", ff_async=None):
    ci = CORNER_IDX[corner]                       # (return's index, loop's index)
    top = json.loads(Path(routed_json).read_text())["modules"]["top"]
    cells = top["cells"]
    ic, io, ctype = parse_sdf(sdf)
    const_net, driver, sinks = {}, {}, defaultdict(list)
    for cn, c in cells.items():
        for p, bl in c["connections"].items():
            if not bl:
                continue
            if c["port_directions"].get(p) == "output":
                driver[bl[0]] = (cn, p)
                if c["type"] == "PSEUDO_GND":
                    const_net[bl[0]] = 0
                if c["type"] == "PSEUDO_VCC":
                    const_net[bl[0]] = 1
            else:
                sinks[bl[0]].append((cn, p))
    for n in list(const_net):
        pass

    def drv_node(bit):                    # the SDF name of the driver pin of a net
        for cn, p in sinks.get(bit, []):
            k = cn + "/" + p
            if k in ic:
                return ic[k][0]
        d = driver.get(bit)
        return d[0] + "/" + d[1] if d else None

    ports = soak_ports(routed_json) if env == "tb" else None
    blocked = set()
    extra = defaultdict(list)                     # node -> [(node, 0, label)]
    if ports:
        forced, turn = ports
        for b in forced:
            if b not in const_net:
                n = drv_node(b)
                if n:
                    blocked.add(n)
        for ob, tg, lab in turn:
            if ob in const_net:
                continue
            a = drv_node(ob)
            for b in tg:
                if b in const_net:
                    continue
                t = drv_node(b)
                if a and t and t != a:
                    extra[a].append((t, lab))
    adj = defaultdict(list)
    for dst, (src, d) in ic.items():
        adj[src].append((dst, d[ci[0]], None))
    dead = dead_lut_arcs(cells)
    n_dead = 0
    for cell, arcs in io.items():
        if ctype.get(cell) in CUT_TYPES:
            continue
        for (i, o), d in arcs.items():
            if i == "CK":
                continue
            if (cell, i, o) in dead:
                n_dead += 1
                continue
            if cell + "/" + o in blocked:
                continue
            adj[cell + "/" + i].append((cell + "/" + o, d[ci[0]], None))
    for a, lst in extra.items():
        for t, lab in lst:
            adj[a].append((t, 0, lab))
    if ff_async is not None:
        # prjxray's SDF gives a SLICE_FFX only CK->Q, so an asynchronous clear/preset (the bench's req_clr) would
        # end the search.  --ff-async PS adds SR->Q = PS on every SLICE_FFX (a sync SR too: adding arcs can only
        # shorten a return, so the margin stays a lower bound when PS is at most the real SR->Q).
        for cn, c in cells.items():
            if c["type"] == "SLICE_FFX" and c["connections"].get("SR") and c["connections"].get("Q"):
                adj[cn + "/SR"].append((cn + "/Q", ff_async, None))

    if dut_prefix is None:
        dut_prefix = "uut." if any(n.startswith("uut.") for n in cells) else \
            "urig.udut." if any(n.startswith("urig.udut.") for n in cells) else \
            "bridge_i.udut." if any(n.startswith("bridge_i.udut.") for n in cells) else ""
    roles = bd_ce_roles()
    n_struct = n_init = n_name = 0
    ces, disagree = [], []
    for cn, c in cells.items():
        if c["type"] != "SLICE_LUTX":
            continue
        r = classify(c, const_net)
        src = c["attributes"].get("src", "")
        # bd_c2n_split's hold half (cells/rtl/bd_ce.v): nextpnr's LUT6_2 split keeps no src on either half, so the
        # library's own instance name stands in for it
        split_h = cn.endswith(".ctl.u.u$LUT5")
        byname = "bd_ce.v" in src or split_h
        n_name += byname
        if r is None:
            if byname:
                disagree.append((cn, "name-only(no feedback)"))
            continue
        n_struct += 1
        n_init += r["ce"]
        if r["ce"] != byname:
            disagree.append((cn, "INIT-CE" if r["ce"] else "name-only"))
        if not (r["ce"] or byname):
            continue
        # cross-check rst/feedback against bd_ce.v's port order
        m = re.search(r"bd_ce\.v:(\d+)", src)
        if m:
            ln = int(m.group(1))
            rl = roles.get(ln) or roles.get(ln - 1)
            if rl:
                orig = {p: c["attributes"].get("X_ORIG_PORT_" + p, "").split()[0] if
                        c["attributes"].get("X_ORIG_PORT_" + p) else "" for p in c["connections"]}
                want_fb = [p for p, o in orig.items() if rl[1].get(o) == "q"]
                want_rst = [p for p, o in orig.items() if rl[1].get(o) == "rst"]
                if want_fb and want_fb[0] != r["fb"]:
                    disagree.append((cn, "fb %s vs bd_ce.v %s" % (r["fb"], want_fb[0])))
                if want_rst and r["rst"] and want_rst[0] != r["rst"]:
                    disagree.append((cn, "rst %s vs bd_ce.v %s" % (r["rst"], want_rst[0])))
        # a fractured pair's O6 twin (bd_c2n_split: X$LUT5 holds, X$LUT6 = the same function drives the readers): it
        # switches with the hold half, so a return may start at its O6 as well (analyse() times both from the O6 switch)
        tw = cn[:-1] + "6" if cn.endswith("$LUT5") else None
        r["twin"] = tw if tw and tw in cells and \
            cells[tw]["attributes"].get("NEXTPNR_BEL", "?").replace("6LUT", "5LUT") == c["attributes"].get("NEXTPNR_BEL") else None
        r["name"], r["bel"], r["mod"] = cn, c["attributes"].get("NEXTPNR_BEL", "?"), \
            (roles.get(int(m.group(1)), ("?",))[0] if m else "bd_c2n_split" if split_h else "?")
        ces.append(r)
    info = dict(n_struct=n_struct, n_init=n_init, n_name=n_name, disagree=disagree, dut_prefix=dut_prefix,
                n_ports=len(extra), blocked=len(blocked), soak=bool(ports), env=env, n_dead=n_dead)
    an = [r for r in ces if all_ce or r["name"].startswith(dut_prefix)]
    info["n_outside"] = len(ces) - len(an)
    return adj, io, ic, ci, an, info


def analyse(adj, io, ic, ci, r, dut_prefix, cap, times=False):
    if isinstance(ci, int):                       # one column for both legs (a caller of the two-value era)
        ci = (ci, ci)
    cn, out = r["name"], r.get("out", "O6")
    o = cn + "/" + out
    fbp = cn + "/" + r["fb"]
    arc = lambda p: io[cn][(p, out)][ci[0]]          # a return's last arc (must be LATER: the corner's MIN)
    if fbp not in ic or (r["fb"], out) not in io.get(cn, {}):
        return None
    loop = io[cn][(r["fb"], out)][ci[1]] + ic[fbp][1][ci[1]]     # the cell's own loop (must be EARLIER: MAX)
    targets = {cn + "/" + p: p for p in r["data"] if (p, out) in io.get(cn, {})}
    srcs = [o] + ([r["twin"] + "/O6"] if r.get("twin") else [])
    # bd_c2n_split: the twin's O6 (q, every reader) switches before this O5 (h, the hold loop) -- its IOPATHs are faster.
    # Time everything from q's switch: the hold loop ends LAG later than measured from O5, and a return leaving through
    # O5 starts LAG late.  LAG = the largest O5 - O6 IOPATH over the shared data pins (>= 0), as tighten.py's fold.  Before
    # (2026-12-11, audit T260 OVERSTATED): both started at 0, which read the loop up to ~6 ps short at FAST_MIN.
    lag, lag_r = 0, 0
    if r.get("twin"):
        tio = io.get(r["twin"], {})
        lag, lag_r = (max([io[cn][(p, out)][k] - tio[(p, "O6")][k] for p in r["data"]
                           if (p, out) in io.get(cn, {}) and (p, "O6") in tio] + [0]) for k in (ci[1], ci[0]))
    loop += lag
    limit = loop + cap
    start = {x: (lag_r if x == o else 0) for x in srcs}
    dist, pred, port = dict(start), {}, {}
    pq, left = [(start[x], x) for x in srcs], set(targets)
    while pq and left:
        d, u = heapq.heappop(pq)
        if d > dist.get(u, INF) or d > limit:
            if d > limit:
                break
            continue
        if u in left:
            left.discard(u)
            continue                                  # never pass through our own pin -> O6
        for v, w, lab in adj.get(u, ()):
            nd = d + w
            if nd < dist.get(v, INF):
                dist[v], pred[v], port[v] = nd, u, lab
                heapq.heappush(pq, (nd, v))
    rows = []
    for t, p in targets.items():
        if t not in dist or dist[t] > limit:
            rows.append(dict(pin=p, ret=None))
            continue
        path, labs, x = [], [], t
        while x not in srcs:
            path.append(x)
            if port[x]:
                labs.append(port[x])
                path.append("<tb>/")
            x = pred[x]
        path.reverse()
        names, tl = [], []
        for n in path[:-1]:
            c = n.rsplit("/", 1)[0] if n != "<tb>/" else "<tb>"
            if not names or names[-1] != c:
                names.append(c); tl.append(None)
            if n != "<tb>/":
                tl[-1] = dist[n]                      # arrival at this cell's last pin on the path (its output)
        cells_on = [c for c in names if c != "<tb>"]
        cls = "PORT" if labs else ("ENV" if any(not n.startswith(dut_prefix) for n in cells_on) else "INTERNAL")
        ret = dist[t] + arc(p)
        if times:
            names = [c if tt is None else "%s@%d" % (c, tt) for c, tt in zip(names, tl)] + ["%s/%s@%d" % (cn, p, dist[t])]
        rows.append(dict(pin=p, ret=ret, arr=dist[t], cls=cls, path=names, ports=list(reversed(labs)),
                         margin=ret - loop))
    return loop, rows


def q_half(io, ci, r, loop, rows):
    """bd_c2n_split's q half (the $LUT6 twin, O6 = q, read by every latch enable) as an entry of its own.

    The two halves share the LUT's pins, so h (O5) reaches the hold pin and a return reaches pin p at the same times
    for both; only the pin -> output arcs differ (O5 vs O6, a few ps either way on the same pin).  The race is the same
    at both outputs -- the new h must act before the return does -- and a q glitch is a runt on the latch enables, so
    the q half is timed too: loop_q = loop - IOPATH(h pin -> O5) + IOPATH(h pin -> O6) (the hold loop up to h's arrival
    at its pin, timed from q's switch as analyse() does), return_q = arrival(p) + IOPATH(p -> O6).  (2026-12-11, audit
    T261 Q4: read from the hold half only, two shipped v27 routes sat at +4 / +2 guarded while their q half read -1 / -3.)
    Returns (r_q, loop_q, rows_q) or None (no twin, or an arc missing)."""
    if isinstance(ci, int):
        ci = (ci, ci)
    tw, cn, out = r.get("twin"), r["name"], r.get("out", "O6")
    tio = io.get(tw, {}) if tw else {}
    if not tw or (r["fb"], "O6") not in tio or (r["fb"], out) not in io.get(cn, {}):
        return None
    qloop = loop - io[cn][(r["fb"], out)][ci[1]] + tio[(r["fb"], "O6")][ci[1]]
    qrows = []
    for x in rows:
        y = dict(x)
        if x["ret"] is not None:
            if (x["pin"], "O6") in tio:
                y["ret"] = x["arr"] + tio[(x["pin"], "O6")][ci[0]]
                y["margin"] = y["ret"] - qloop
            else:
                y["ret"] = None
        qrows.append(y)
    rq = dict(r, name=tw, bel=r.get("bel", "?").replace("5LUT", "6LUT"), mod=r.get("mod", "?") + "(q)", twin=None)
    return rq, qloop, qrows


def run(routed_json, sdf, corner, cap=5000, dut_prefix=None, all_ce=False, out=sys.stdout, tsv=None, quiet=False,
        env="tb", times=False, ff_async=None):
    adj, io, ic, ci, ces, info = build(routed_json, sdf, corner, dut_prefix, all_ce, env, ff_async)
    dp = info["dut_prefix"]
    pr = (lambda *a: None) if quiet else (lambda s: print(s, file=out))
    pr("# ce_return %s %s corner=%s" % (routed_json, sdf, corner))
    pr("# C-elements: self-feedback LUTs %d, INIT is a C-element %d, src bd_ce.v %d, analysed %d (prefix '%s', %d "
       "outside skipped); %d disagreements%s" % (info["n_struct"], info["n_init"], info["n_name"], len(ces), dp,
                                                info["n_outside"], len(info["disagree"]),
                                                (": " + ", ".join("%s(%s)" % d for d in info["disagree"][:8]))
                                                if info["disagree"] else ""))
    pr("# env=%s ports: %s, %d forced-net drivers cut, %d turnaround sources" %
       (env, "soak tb (0 ps turnaround)" if info["soak"] else
        ("none: routed harness/environment kept whole, no arc cut beyond flops/BUFG/BSCAN" if env == "harness" or
         not dp.startswith("uut.") else "none (on-chip environment)"), info["blocked"], info["n_ports"]))
    pr("# %d LUT arc(s) from INIT-dead pins cut" % info["n_dead"])
    worst = {"INTERNAL": None, "ENV": None, "PORT": None}
    nneg = {"INTERNAL": 0, "ENV": 0, "PORT": 0}
    res = []

    def add(r, loop, rows):
        got = [x for x in rows if x["ret"] is not None]
        for cls in worst:
            cr = [x for x in got if x["cls"] == cls]
            if cr:
                m = min(x["margin"] for x in cr)
                worst[cls] = m if worst[cls] is None else min(worst[cls], m)
                nneg[cls] += m < 0
        w = min(got, key=lambda x: x["margin"]) if got else None
        res.append((r, loop, w, rows))

    n_ce = n_q = 0
    for r in sorted(ces, key=lambda r: r["name"]):
        a = analyse(adj, io, ic, ci, r, dp, cap, times)
        if a is None:
            pr("%s\t%s\tNO_LOOP_TIMING" % (r["name"], r["bel"]))
            continue
        n_ce += 1
        add(r, *a)
        q = q_half(io, ci, r, *a)   # a split pair's q half: an entry of its own (its own loop), named X$LUT6
        if q:
            n_q += 1
            add(*q)
    res.sort(key=lambda t: t[2]["margin"] if t[2] else INF)
    pr("#instance\tbel\tmod\tfb\trst\tpin\tloop\treturn\tmargin\tclass\tports\tpath")
    lines = []
    for r, loop, w, rows in res:
        if w is None:
            ln = "%s\t%s\t%s\t%s\t%s\t-\t%d\t-\t-\t-\t-\t-" % (r["name"], r["bel"], r["mod"], r["fb"], r["rst"], loop)
        else:
            ln = "%s\t%s\t%s\t%s\t%s\t%s\t%d\t%d\t%d\t%s\t%s\t%s" % (
                r["name"], r["bel"], r["mod"], r["fb"], r["rst"], w["pin"], loop, w["ret"], w["margin"], w["cls"],
                ",".join(w["ports"]) or "-", " > ".join(w["path"]))
        lines.append(ln)
        pr(ln)
    if tsv:
        with open(tsv, "w") as f:
            f.write("instance\tbel\tmod\tfb\trst\tpin\tloop\treturn\tmargin\tclass\tports\tpath\n")
            f.write("\n".join(lines) + "\n")
    fmt = lambda v: "-" if v is None else "%d" % v
    summ = dict(n_ce=n_ce, n_q=n_q, worst_internal=worst["INTERNAL"], worst_env=worst["ENV"], worst_port=worst["PORT"],
                n_neg_internal=nneg["INTERNAL"], n_neg_env=nneg["ENV"], n_neg_port=nneg["PORT"],
                negs=[(r["name"], w["cls"], w["margin"], w["pin"], loop, w["ret"], ",".join(w["ports"]))
                      for r, loop, w, rows in res if w and w["margin"] < 0],
                info=info,
                per={r["name"]: (w["cls"], w["margin"], w["pin"], loop, w["ret"], " > ".join(w["path"]))
                     for r, loop, w, rows in res if w})
    print("CE_RETURN n_ce=%d worst_internal=%s worst_env=%s worst_port=%s n_neg_internal=%d n_neg_env=%d "
          "n_neg_port=%d q_halves=%d" % (n_ce, fmt(worst["INTERNAL"]), fmt(worst["ENV"]), fmt(worst["PORT"]),
                                         nneg["INTERNAL"], nneg["ENV"], nneg["PORT"], n_q), file=out)
    return summ


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("routed_json")
    ap.add_argument("sdf")
    ap.add_argument("--corner", choices=sorted(CORNER_IDX), default="fast_min",
                    help="fast_min / slow_max: both legs at one column (today); fast / slow: return at the corner's "
                         "MIN, loop at its MAX (the sign-off; needs xray_delay.py's FAST_MAX comments for fast)")
    ap.add_argument("--tsv")
    ap.add_argument("--cap", type=int, default=5000, help="search returns up to loop+CAP ps (default 5000)")
    ap.add_argument("--dut-prefix", default=None)
    ap.add_argument("--all", action="store_true", help="also analyse C-elements outside the DUT prefix")
    ap.add_argument("--env", choices=["tb", "harness"], default="tb",
                    help="soak routes: tb = GLS view (forced DUT ports, 0 ps testbench turnaround, PORT); harness = "
                         "board view (no turnaround edges, no forced-net cuts: returns run through the routed soak "
                         "harness and are classed ENV)")
    ap.add_argument("--times", action="store_true", help="annotate each path cell with its arrival time (ps after q)")
    ap.add_argument("--ff-async", type=int, default=None, metavar="PS",
                    help="add SR->Q = PS ps on every SLICE_FFX (prjxray gives none); 0 = a lower bound on the return "
                         "through an async clear such as gen_bench's req_clr")
    a = ap.parse_args()
    run(a.routed_json, a.sdf, a.corner, a.cap, a.dut_prefix, a.all, tsv=a.tsv, env=a.env, times=a.times,
        ff_async=a.ff_async)


if __name__ == "__main__":
    main()
