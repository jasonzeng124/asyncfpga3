#!/usr/bin/env python3
"""floor.py SIDE --sdf XRAY_SDF --json ROUTED_JSON --mlir HANDSHAKE_MLIR --freq FREQ_VEC_CSV [options] --out OUT.json
(helper h13c, PROGRAM 13 c: the logic floor, both sides)

The routed loop-carried LOGIC FLOOR of one route: per loop, the heaviest one-token cycle of the route's DATA recurrence,
counting logic cell arcs and the routed wires between them only (prjxray SLOW_MAX at --band 1.0), every storage element
cut (no clk->Q, no setup, no latch arc, no matched-delay element, no C-element / join / ack / arbiter, no clock).
F_iter = that cycle's weight / its tokens; F = sum over loops of F_iter x header executions (--freq: freq_vec.csv,
entries + back edges of the loop's header block over the suite call set, of THIS side's own fixture).

Model (the same code on both sides unless said):
  * storage groups: ours = each latch bank (bd_link / bd_pipe stage, '<..>.lat.'), FFs and DSPs in udut, block RAMs;
    Dynamatic = each data FF bank (Q-net name less its bit; valid / ready / full / fork-transmit / antitoken /
    delay-buffer valid / arbiter select excluded by name), clocked DSPs, block RAMs.  A TEHB's data register
    ('*.dataReg', ONE_SLOT_BREAK_R) is not a stage: unstalled, data passes its bypass mux (logic, kept).
  * sinks: latch data inputs, FF D only (enables carry valid / ready), DSP data inputs (A B C D ACIN BCIN PCIN
    CARRYIN), RAM address pins only.  Sources: latch / FF / DSP / RAM outputs; a RAM read counts clk->DO (the access)
    and a clocked DSP its CLK->P less the design's smallest DSP clock-to-out (the multiply after its input registers).
  * an arc g -> h = the longest comb path from g's sources to h's sinks through logic cells; ours' control / steer /
    C-element / chain cells and Dynamatic's control FFs are cut.  A bare storage-to-storage wire counts 0.
  * tokens: per loop, a path is round the loop (o = 1) once it crosses an output pin of one of the loop's header muxes
    (other loops' header pins blocked; several header cells in series are one crossing).  Where the pins do not mark
    it, the handshake MLIR decides: a path that cannot be forward in one iteration but can be through the loop's back
    edge crossed; one that can be both (ambiguous) counts as crossed in a loop with a pinless header mux (a floor must
    stay a lower bound; --amb-fwd: forward, sensitivity only).
  * block RAMs and memory-controller registers belong to no block (transits; a RAM stands for the loads of its
    memory): arcs through them are composed into one arc between the loop's own groups (tokens add; each at most once;
    up to 3 in a row); a leg into / out of one takes an unambiguous crossing from the MLIR; arcs among transits only
    are kept if they carry a token.  A RAM write never closes a recurrence here (memory-carried recurrences are not
    in F: a lower bound).
  * branch conditions are NOT in F (handshake: the steer / cond_br decides which output captures; a speculating
    circuit need not wait).  Ours: the netlist cuts them (steer select, control merge).  Dynamatic: yosys absorbs the
    condition -> control_merge index -> mux select into LUTs, so an arc between two groups that no DATA-only MLIR path
    connects (none through a cond_br's condition or a mux's select) is a condition path, moved out of F (loop_path,
    nested_loop: the loaded exit test steering the next address).  Side report F_iter_cond: the same cycle search with
    condition arcs added (ours: path to the steer's select + the wire into the output link; Dynamatic: the condition
    paths, and the path to a cond_br's condition pin, a lower bound of condition -> register enable).
Checks (in the JSON per loop): A every critical-cycle arc (each leg of a composed arc) <= the longest routed path
between the same pins in a graph with steers passable; C every header mux with pins is crossed by some 1-token path
(or its crossings reach only an inner loop's header pins: 'inner-header'); tokens == 1 on the critical cycle.
B (F <= time) and D (Dynamatic: every arc / leg <= dyn_sta's sta_smax of the route) are in agg.py.
SIDE ours: --cyc CYC_TXT (the event graph's critical cycle, auto/cyc_*.txt) adds that cycle's units and hops.
SIDE dyn:  --vtop V (the export's top Verilog, for cond_br pins) --yjson YOSYS_JSON (net aliases).
NEG controls: --neg-plant-ps (add to each loop's heaviest arc: A must fail), --neg-drop-group RX (drop the edges into
groups matching RX: C must fail).  Imports research/tools/suite/dyn_sta.py (SDF parser) and
research/tools/eventgraph/maxplus.py (cycle ratio) read-only (DYN_STA_DIR / MAXPLUS_DIR override).
"""
import argparse, collections, heapq, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
# the repo's research/tools/{suite,eventgraph} beside research/tools/floor/ (else h13c's analysis worktree)
TOOLS = os.path.join(HERE, "..") if os.path.exists(os.path.join(HERE, "..", "suite", "dyn_sta.py")) else \
    os.path.join(HERE, "..", "..", "wt_h13c", "research", "tools")
sys.path.insert(0, os.environ.get("DYN_STA_DIR", os.path.join(TOOLS, "suite")))
import dyn_sta  # noqa: E402  (parse_sdf: the repo's SDF reader, band 1.0 = SLOW_MAX)

OURS_PFX = "bridge_i.udut."
CTRL_SUB = re.compile(r"\.(chain|ctl|uack|ujoin|uor|uarb\d*|ustate|ugrant|uj\d|ua\d|uxa|uya)(\.|\$|$)|\.uack\b")
CTRL_INST = re.compile(r"(_j|_f|_fo)$|^u(fork|source|sink|lazy_fork|join)\d*")
STEER_INST = re.compile(r"^ucond_br\d+$")
DYN_CTRL_FF = re.compile(r"(valid|ready|fullReg|\bfull\b|empty|transmitValue|fsm|Head|Tail|regEn|stop|busy|no_more|"
                         r"counter|krst|_q$|state|antitokens|\bbuff\.regs|sel_prev)", re.I)


def unesc(s):
    return s.replace("\\", "")


def load_json(path):
    j = json.load(open(path))
    mods = j["modules"]
    m = mods.get("top") or max(mods.values(), key=lambda x: len(x.get("cells", {})))
    cells = m["cells"]
    b2n = collections.defaultdict(list)
    for n, nn in m.get("netnames", {}).items():
        for b in nn["bits"]:
            if isinstance(b, int):
                b2n[b].append(n)
    drv, sinks = {}, collections.defaultdict(list)
    for cn, c in cells.items():
        pd = c.get("port_directions", {})
        for p, bs in c["connections"].items():
            for b in bs:
                if not isinstance(b, int):
                    continue
                if pd.get(p) == "output":
                    drv[b] = (cn, p)
                else:
                    sinks[b].append((cn, p))
    return cells, b2n, drv, sinks


def lut_base(cn):
    return re.sub(r"\$LUT[56]$", "", cn)


def self_loop_luts(cells, drv):
    """LUT cells (with their LUT6_2 sibling) whose output feeds one of their own inputs: C-elements and latches."""
    out = set()
    for cn, c in cells.items():
        if c["type"] != "SLICE_LUTX":
            continue
        base = lut_base(cn)
        for p, bs in c["connections"].items():
            if c.get("port_directions", {}).get(p) == "output":
                continue
            for b in bs:
                d = drv.get(b)
                if d and lut_base(d[0]) == base:
                    out.add(cn)
    return out


def ours_inst(cn):
    if not cn.startswith(OURS_PFX):
        return None
    return cn[len(OURS_PFX):].split(".")[0].split("$")[0]


def classify_ours(cells, drv):
    """-> role per cell: 'latch' (group), 'ff' (group), 'ram', 'dsp', 'steer', 'ctrl', 'out' (bench), 'logic'."""
    sl = self_loop_luts(cells, drv)
    role, group = {}, {}
    for cn, c in cells.items():
        inst = ours_inst(cn)
        if inst is None:
            role[cn] = "out"
            continue
        sub = cn[len(OURS_PFX) + len(inst):]
        t = c["type"]
        if ".lat." in cn:
            role[cn] = "latch"
            group[cn] = cn[:cn.index(".lat.")]
        elif t == "SLICE_FFX":
            role[cn] = "ff"
            q = c["connections"].get("Q", [])
            group[cn] = cn
        elif t.startswith("RAMB"):
            role[cn] = "ram"
            group[cn] = cn
        elif t.startswith("DSP"):
            role[cn] = "dsp"
            group[cn] = cn
        elif STEER_INST.match(inst) and re.match(r"\.u\$LUT[56]$", sub):
            role[cn] = "steer"
        elif CTRL_INST.search(inst) or CTRL_SUB.search(sub) or cn in sl:
            role[cn] = "ctrl"
        else:
            role[cn] = "logic"
    return role, group


def ff_group_name(c, b2n):
    q = c["connections"].get("Q", [])
    names = [n for b in q for n in b2n.get(b, [])]
    if not names:
        return None
    n = sorted(names, key=len)[0]
    n = re.sub(r"\$legal\$\d+", "", n)
    return re.sub(r"\[\d+\]$", "", n)


def classify_dyn(cells, b2n):
    role, group = {}, {}
    for cn, c in cells.items():
        t = c["type"]
        if t == "SLICE_FFX":
            g = ff_group_name(c, b2n)
            if g and g.startswith("dut.") and not DYN_CTRL_FF.search(g.split(".", 1)[1]):
                if g.endswith(".dataReg"):
                    # a TEHB's data register (tehb.v: outs = regNotFull ? ins : dataReg): unstalled, the data passes
                    # its bypass mux combinationally and the register only holds it under back-pressure -- not a stage
                    # of the floor (counting it summed the paths into and out of it, above the bypass path: crc32buf
                    # F above its measured time on 2 of 3 seeds); its bypass mux is logic and stays in the graph
                    role[cn] = "ctrlff"
                    continue
                role[cn] = "ff"
                group[cn] = g
            else:
                role[cn] = "ctrlff"
        elif t.startswith("RAMB"):
            role[cn] = "ram"
            group[cn] = cn
        elif t.startswith("DSP"):
            role[cn] = "dsp"
            group[cn] = cn
        elif t in ("SLICE_LUTX", "CARRY4", "SELMUX2_1"):
            role[cn] = "logic"
        else:
            role[cn] = "out"
    return role, group


class Graph:
    def __init__(self, sdf, cells, role, group, band=1.0, cellband=None):
        arcs, launch, setup, ctypes = dyn_sta.parse_sdf(sdf, band, cellband or {})
        self.launch = {(unesc(i), p): d for (i, p), d in launch.items()}
        self.setup = {(unesc(i), p): d for (i, p), d in setup.items()}
        self.missing = collections.Counter()
        names = set(cells)
        # SDF instance names: escapes dropped, and '\\' / '/' inside a name written as '_' (yosys $flatten paths)
        norm = {}
        for n in names:
            norm.setdefault(n.replace("\\", "_").replace("/", "_"), n)

        def cname(i):
            i = unesc(i)
            if i in names:
                return i
            if ("$auto" + i) in names:
                return "$auto" + i
            if i in norm:
                return norm[i]
            self.missing[i] += 1
            return i
        # launch / setup pins under the JSON names too (a clocked Dynamatic DSP's name carries '\\' and '/': without
        # this its A / B setups and CLK -> P launches were never found, and every path through it was lost)
        def cname0(i):
            i = unesc(i)
            return i if i in names else ("$auto" + i if ("$auto" + i) in names else norm.get(i, i))
        self.launch = {(cname0(i), p): d for (i, p), d in launch.items()}
        self.setup = {(cname0(i), p): d for (i, p), d in setup.items()}
        self.role = role
        succ = collections.defaultdict(list)
        self.wire_in = collections.defaultdict(float)   # interconnect delay into a pin (max)
        self.drv_of = {}
        n_arc = collections.Counter()
        for (si, sp), (di, dp), d, kind in arcs:
            s, t = cname(si), cname(di)
            rs, rt = role.get(s, "out"), role.get(t, "out")
            if kind == "cell":
                # IOPATH inside a cell: logic cells pass; RAM read: address/data -> DO only through clk->DO (below);
                # storage (latch LUT, FF, DSP clocked) and control: cut
                if rs == "logic":
                    succ[(s, sp)].append(((t, dp), d, 1))
                    n_arc["cell"] += 1
                elif rs == "dsp" and not ((s, dp) in self.launch):
                    succ[(s, sp)].append(((t, dp), d, 1))     # an unregistered DSP arc
                    n_arc["dspcomb"] += 1
                continue
            # interconnect: from a logic / storage output to any pin; control and bench drivers are cut
            if rs in ("logic", "latch", "ff", "ram", "dsp"):
                succ[(s, sp)].append(((t, dp), d, 0))
                self.wire_in[(t, dp)] = max(self.wire_in[(t, dp)], d)
                self.drv_of[(t, dp)] = (s, sp)
                n_arc["net"] += 1
        # a block RAM is a storage stage (its read is clocked on both sides): its DO pins are sources that start at
        # clk->DO (the access time counts as logic), its address / data / enable pins are sinks
        self.succ = succ
        self.n_arc = n_arc
        # topological order (Kahn); pins on a comb loop are left out (counted), as dyn_sta does
        indeg = collections.Counter()
        nodes = set(succ)
        for u, vs in succ.items():
            for v, _, _ in vs:
                indeg[v] += 1
                nodes.add(v)
        q = collections.deque(n for n in nodes if indeg[n] == 0)
        order = []
        while q:
            u = q.popleft()
            order.append(u)
            for v, _, _ in succ.get(u, ()):
                indeg[v] -= 1
                if indeg[v] == 0:
                    q.append(v)
        self.unsorted = len(nodes) - len(order)
        self.topo = {n: k for k, n in enumerate(order)}

    def longest_from(self, starts):
        """starts: {pin: t0}. Longest arrival at every reachable sorted pin; returns (arr, pred); self.ncell[pin] = the
        number of cell arcs on that longest path (0: a bare wire from storage to storage)."""
        arr, pred = {}, {}
        ncell = {}
        self.ncell = ncell
        h = []
        for p, t in starts.items():
            if p in self.topo:
                arr[p] = max(arr.get(p, -1e18), t)
                ncell[p] = 0
                heapq.heappush(h, (self.topo[p], p))
        seen = set()
        while h:
            _, u = heapq.heappop(h)
            if u in seen:
                continue
            seen.add(u)
            au = arr[u]
            for v, w, ic in self.succ.get(u, ()):
                if v not in self.topo:
                    continue
                c = au + w
                if c > arr.get(v, -1e18):
                    arr[v] = c
                    pred[v] = u
                    ncell[v] = ncell[u] + ic
                    heapq.heappush(h, (self.topo[v], v))
        return arr, pred


def longest_states(G, starts, cross, block):
    """longest arrival per (pin, k): k = 1 once the path has gone through a pin of `cross` (a header mux of the loop:
    the loop's back edge; a comb path cannot go round a loop twice, so several header cells in series are one
    crossing); pins of `block` (other loops' header muxes) are not entered.
    Returns arr {(pin, k): t}, ncell {(pin, k): cell arcs on that path}."""
    arr, ncell = {}, {}
    h = []
    for p, t in starts.items():
        if p in G.topo:
            arr[(p, 0)] = max(arr.get((p, 0), -1e18), t)
            ncell[(p, 0)] = 0
            heapq.heappush(h, (G.topo[p], 0, p))
    seen = set()
    while h:
        _, k, u = heapq.heappop(h)
        if (u, k) in seen:
            continue
        seen.add((u, k))
        au = arr[(u, k)]
        for v, w, ic in G.succ.get(u, ()):
            if v not in G.topo or v in block:
                continue
            k2 = 1 if (k or v in cross) else 0     # saturating: crossing the header (or unit) cells at least once
            c = au + w
            if c > arr.get((v, k2), -1e18):
                arr[(v, k2)] = c
                ncell[(v, k2)] = ncell[(u, k)] + ic
                heapq.heappush(h, (G.topo[v], k2, v))
    return arr, ncell


def heaviest_cycles(nodes, edges, limit=200000):
    """edges: {(u, v): w}. Heaviest simple cycle (DFS with an upper-bound prune; the graphs here are small).
    Returns (weight, [nodes...]) or (None, None)."""
    adj = collections.defaultdict(list)
    for (u, v), w in edges.items():
        if u in nodes and v in nodes:
            adj[u].append((v, w))
    order = sorted(nodes)
    idx = {n: k for k, n in enumerate(order)}
    best = [None, None]
    maxout = {u: max((w for _, w in adj[u]), default=0.0) for u in nodes}
    steps = [0]
    for s in order:
        # cycles whose smallest-index node is s
        allowed = {n for n in nodes if idx[n] >= idx[s]}
        stack = [(s, iter(adj[s]))]
        path, onp, wsum = [s], {s}, [0.0]
        rest = sum(sorted((maxout[n] for n in allowed), reverse=True))
        while stack:
            steps[0] += 1
            if steps[0] > limit:
                return best[0], best[1], "TRUNCATED"
            u, it = stack[-1]
            nxt = next(it, None)
            if nxt is None:
                stack.pop()
                onp.discard(path.pop())
                wsum.pop()
                continue
            v, w = nxt
            if v == s:
                tot = wsum[-1] + w
                if best[0] is None or tot > best[0]:
                    best[0], best[1] = tot, list(path)
                continue
            if v in onp or v not in allowed:
                continue
            path.append(v)
            onp.add(v)
            wsum.append(wsum[-1] + w)
            stack.append((v, iter(adj[v])))
    return best[0], best[1], "OK"


def build_edges(G, src_groups, sink_pins_of, cond_sinks=None, start_off=None):
    start_off = start_off or {}
    """src_groups: {g: [pins]}; sink_pins_of: {h: set(pins)}. -> edges {(g,h): (w, endpin)}, cond {(g, steer): w}"""
    edges, cond = {}, {}
    pin2h = {}
    for h, ps in sink_pins_of.items():
        for p in ps:
            pin2h.setdefault(p, []).append(h)
    cpin = {}
    for s, ps in (cond_sinks or {}).items():
        for p in ps:
            cpin.setdefault(p, []).append(s)
    for g, starts in src_groups.items():
        arr, pred = G.longest_from({p: start_off.get(p, 0.0) for p in starts})
        nc = G.ncell
        base = max((start_off.get(p, 0.0) for p in starts), default=0.0)
        for p, t in arr.items():
            for h in pin2h.get(p, ()):
                if nc.get(p, 0) == 0:
                    t = base      # a bare storage-to-storage wire: storage overhead, not logic
                if t > edges.get((g, h), (-1, None))[0]:
                    edges[(g, h)] = (t, p)
            for s in cpin.get(p, ()):
                if t > cond.get((g, s), -1):
                    cond[(g, s)] = t
    return edges, cond


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("side", choices=["ours", "dyn"])
    ap.add_argument("--sdf", required=True)
    ap.add_argument("--json", required=True)
    ap.add_argument("--cyc", default=None)
    ap.add_argument("--vtop", default=None)
    ap.add_argument("--mlir", default=None)
    ap.add_argument("--yjson", default=None)
    ap.add_argument("--freq", default=None, help="freq_vec.csv of the side's own form (block transitions)")
    ap.add_argument("--band", type=float, default=1.0, help="1.0 = SLOW_MAX (the floor); the GLS band for the split")
    ap.add_argument("--cellband", default="", help="CELLTYPE=b,... (IOPATH bands, as dyn_sta.py --cell)")
    ap.add_argument("--out", default=None)
    ap.add_argument("--amb-back", action="store_true", help="count ambiguous (forward and back possible) unmarked paths as back "
                    "in every loop (default: in loops with a pinless data header mux)")
    ap.add_argument("--amb-fwd", action="store_true", help="SENSITIVITY: count ambiguous paths as forward everywhere (not a "
                    "lower bound where a header mux has no pins)")
    ap.add_argument("--neg-plant-ps", type=float, default=0.0, help="NEG: add this to each loop's heaviest arc")
    ap.add_argument("--neg-drop-group", default=None, help="NEG: drop every edge into groups matching this regex")
    a = ap.parse_args()
    cells, b2n, drv, sinks = load_json(a.json)
    if a.side == "ours":
        role, group = classify_ours(cells, drv)
    else:
        role, group = classify_dyn(cells, b2n)
    cb = dict((kv.split("=")[0], float(kv.split("=")[1])) for kv in filter(None, a.cellband.split(",")))
    G = Graph(a.sdf, cells, role, group, a.band, cb)
    # sources and data sinks per group
    src = collections.defaultdict(list)
    snk = collections.defaultdict(set)
    start_off = {}
    dsp_clkq = min([d for (cn, p), d in G.launch.items() if role.get(cn) == "dsp"] or [0.0])
    for cn, c in cells.items():
        r = role.get(cn)
        if r not in ("latch", "ff", "dsp", "ram"):
            continue
        g = group[cn]
        pd = c.get("port_directions", {})
        for p, bs in c["connections"].items():
            if not bs:
                continue
            if pd.get(p) == "output":
                if r == "latch" or (cn, p) in G.launch:
                    src[g].append((cn, p))
                    if r == "ram":
                        start_off[(cn, p)] = G.launch[(cn, p)]
                    elif r == "dsp":
                        # a clocked DSP (Dynamatic's: A / B registered, M / P not): CLK -> P holds the multiply after
                        # the input registers -- logic; less the design's smallest DSP clock-to-out (a register's
                        # clk -> Q, which a floor leaves out)
                        start_off[(cn, p)] = max(0.0, G.launch[(cn, p)] - dsp_clkq)
            else:
                if r == "latch":
                    # a latch LUT's data inputs: not its own feedback, not its enable (control drivers are cut anyway)
                    d = drv.get(bs[0]) if isinstance(bs[0], int) else None
                    if d and role.get(d[0]) == "latch" and group.get(d[0]) == g:
                        continue
                    snk[g].add((cn, p))
                elif r == "ff" and p == "D":
                    snk[g].add((cn, p))     # D only: a register's enable carries valid / ready (control), not data
                elif r in ("dsp", "ram") and (cn, p) in G.setup:
                    if r == "ram" and not re.match(r"ADDR", p):
                        # a RAM: its address only.  Write data / write enables: what is stored is read back at the
                        # earliest in a later access, through memory state this model does not carry (no token for
                        # it), so a write path never closes a recurrence here (memory-carried recurrences are not in
                        # F: a lower bound).  Enables / resets: valid (control), as a register's enable.
                        continue
                    if r == "dsp" and not re.match(r"(A|B|C|D|ACIN|BCIN|PCIN)\d+$|CARRYIN$", p):
                        continue        # a DSP's data inputs only (not CE* / RST*: valid; not its mode pins)
                    snk[g].add((cn, p))
    # branches
    cond_sinks, branch_out = {}, {}
    post_starts = {}
    if a.side == "ours":
        for cn, c in cells.items():
            if role.get(cn) != "steer":
                continue
            inst = ours_inst(cn)
            for p, bs in c["connections"].items():
                if c["port_directions"].get(p) == "output":
                    # outputs: the requests of the links (or units) that take the branch's outputs
                    for b in bs:
                        for (sc, sp) in sinks.get(b, ()):
                            si = ours_inst(sc)
                            cand = [g for g in src if ours_inst(g) == si]
                            # the link's FIRST storage stage (bd_pipe stage[0]; a one-stage link is its own group)
                            st = lambda g: int(re.search(r"stage\[(\d+)\]", g).group(1)) if "stage[" in g else 0
                            if cand:
                                branch_out.setdefault(inst, set()).add(min(cand, key=st))
                    continue
                for b in bs:
                    d = drv.get(b)
                    if d and role.get(d[0]) in ("latch", "logic", "ff"):
                        cond_sinks.setdefault(inst, set()).add((cn, p))
        post_starts = {}
    else:
        cond_sinks, branch_out, post_from, post_starts = dyn_branches(a, cells, b2n, drv, sinks, src, G)
    edges, cond = build_edges(G, src, snk, cond_sinks, start_off)
    # post: from a branch's data to each output group (ours: the wire into the output group's data pins)
    E = {}
    for (g, h), (w, p) in edges.items():
        if a.side == "ours" and g == h:
            continue          # a latch bank's own feedback wire is not a recurrence
        E[(g, h)] = w
    condE = {}
    for (g, s), t in cond.items():
        for h in branch_out.get(s, ()):
            if a.side == "ours":
                post = max((G.wire_in.get(p, 0.0) for p in snk.get(h, ())), default=0.0)
            else:
                post = post_from.get((s, h), 0.0)
            w = t + post
            if w > E.get((g, h), -1):
                condE[(g, h)] = (s, t, post)
                E[(g, h)] = w
    if a.neg_drop_group:
        rx = re.compile(a.neg_drop_group)
        E = {k: v for k, v in E.items() if not rx.search(k[1])}
    groups = set(src) | set(snk)
    res = dict(side=a.side, sdf=a.sdf, band=a.band, cellband=a.cellband, n_groups=len(groups), n_edges=len(E),
               n_cond=len(condE), unsorted_pins=G.unsorted, arcs=dict(G.n_arc), missing_cells=sum(G.missing.values()),
               missing_top=G.missing.most_common(8))
    # group -> owning op (and link depth) for the loop order
    if a.side == "ours":
        gop, gdepth = ours_group_ops(cells, role, group, drv, snk, groups)
    else:
        gop = dyn_group_ops(groups, a.mlir)
        gdepth = {g: 0 for g in groups}
    res["group_op"] = {g: [gop.get(g), gdepth.get(g)] for g in sorted(groups)}
    if a.mlir and a.freq:
        ops = parse_mlir(a.mlir)
        loops, rows = read_freq(a.freq)
        tindex, nleft, removed = topo_ops(ops, loops)
        res["ops_unsorted"] = nleft
        res["backedge_channels"] = removed
        res["groups_without_op"] = sorted(g for g in groups if gop.get(g) not in ops)
        rb = make_routed_bits(a.yjson, b2n) if a.side == "dyn" else None
        res["loops"] = loop_floors2(a.side, G, cells, role, drv, src, snk, cond_sinks, branch_out, post_starts, groups,
                                    gop, gdepth, ops, loops, removed, rb,
                                    re.compile(a.neg_drop_group) if a.neg_drop_group else None, a.amb_back, start_off,
                                    a.neg_plant_ps, a.amb_fwd)
        # CHECK A (soundness): every arc of a critical cycle is no longer than the longest routed path between the
        # same pins in a less filtered graph (steer cells passable; storage still cut).  Control cells stay cut: a
        # C-element is a feedback loop, and with them passable 10759 pins of digitdiv's graph sit on combinational
        # loops, where a longest path is undefined (every arc behind them failed the check with no reference).
        role2 = {cn: ("logic" if r_ == "steer" else r_) for cn, r_ in role.items()}
        G2 = Graph(a.sdf, cells, role2, group, a.band, cb)
        bad = 0
        for h, r in res["loops"].items():
            for c in r.get("cycle", []):
                g, hh, w, o, how = c
                if w <= 0:
                    c.append("A:skip")
                    continue
                lgs = r.get("legs", {}).get("%s|%s|%d" % (g, hh, o))
                if lgs:
                    # an arc composed through transit groups (a RAM read): every leg against its own routed path
                    oks = []
                    for (la, lb, lw) in lgs:
                        arr, _ = G2.longest_from({p: start_off.get(p, 0.0) for p in src.get(la, ())})
                        ref = max([arr[p] for p in snk.get(lb, ()) if p in arr] or [-1.0])
                        if lw > 0 and not (lw <= ref + 0.5):
                            oks.append("%s->%s %.0f>%.0f" % (la[-20:], lb[-20:], lw, ref))
                    ok = not oks
                    c.append("A:%s legs %d%s" % ("ok" if ok else "FAIL", len(lgs), (" " + ";".join(oks)) if oks else ""))
                    bad += 0 if ok else 1
                    continue
                arr, _ = G2.longest_from({p: start_off.get(p, 0.0) for p in src.get(g, ())})
                if how.startswith("cond:"):
                    sname = how.split()[0][5:]
                    tt = float(how.split("t=")[1].split()[0])
                    ref = max([arr[p] for p in cond_sinks.get(sname, ()) if p in arr] or [-1.0])
                    ok = tt <= ref + 0.5
                    c.append("A:%s cond t=%.0f<=%.0f" % ("ok" if ok else "FAIL", tt, ref))
                else:
                    ref = max([arr[p] for p in snk.get(hh, ()) if p in arr] or [-1.0])
                    ok = w <= ref + 0.5
                    c.append("A:%s %.0f<=%.0f" % ("ok" if ok else "FAIL", w, ref))
                bad += 0 if ok else 1
            r["check_A"] = "FAIL" if any("A:FAIL" in str(x[-1]) for x in r.get("cycle", [])) else "PASS"
        res["check_A_fail_arcs"] = bad
    if a.side == "ours" and a.cyc:
        # the data each delay chain on the event-graph cycle covers: the longest storage-to-storage path through the
        # unit's own logic cells (state 1 once the path leaves one of them), from every source at once
        allsrc = {p: start_off.get(p, 0.0) for g in src for p in src[g]}
        allsnk = set(p for h in snk for p in snk[h])
        units = []
        for l in open(a.cyc):
            m = re.match(r"\s+(\S+)\s+chain\s+(\d+)\s+\(\s*(\d+) el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)", l)
            if not m:
                continue
            inst, ch = m.group(1), int(m.group(2))
            if ch == 0:
                continue
            pins = set((cn, pp) for cn, c in cells.items() if ours_inst(cn) == inst and role.get(cn) in ("logic", "steer")
                       for pp, bs in c["connections"].items() if c["port_directions"].get(pp) == "output" and bs)
            d = 0.0
            if pins:
                arr, nc = longest_states(G, allsrc, pins, set())
                d = max([arr[(pp, 1)] for pp in allsnk if (pp, 1) in arr and nc.get((pp, 1), 0) > 0] or [0.0])
            units.append([inst, ch, round(d, 1), len(pins)])
        res["evcyc_units"] = units
        res["evcyc_chain_ps"] = sum(u[1] for u in units)
        res["evcyc_chain_data_ps"] = round(sum(u[2] for u in units), 1)
        seq = cyc_sequence(a.cyc)
        links = [i for i in seq if any(ours_inst(g) == i for g in groups)]
        hops = []
        for k, A in enumerate(links):
            B = links[(k + 1) % len(links)]
            best = (0.0, None, None)
            for (u, v), w in E.items():
                if ours_inst(u) == A and ours_inst(v) == B and w > best[0]:
                    best = (w, u, v)
            hops.append([A, B, round(best[0], 1), best[1], best[2], "cond" if (best[1], best[2]) in condE else "data"])
        res["evcyc_seq"] = seq
        res["evcyc_hops"] = hops
        res["evcyc_data_ps"] = round(sum(h[2] for h in hops), 1)
    res["edges"] = {"%s -> %s" % k: round(v, 1) for k, v in sorted(E.items())}
    if a.out:
        json.dump(res, open(a.out, "w"), indent=1)
    print("%s band %s groups %d edges %d (cond %d) unsorted %d missing %d arcs %s; groups without op %d" % (
        a.side, a.band, len(groups), len(E), len(condE), G.unsorted, res["missing_cells"], dict(G.n_arc),
        len(res.get("groups_without_op", []))))
    for h, r in sorted(res.get("loops", {}).items()):
        print("loop header %s blocks %s execs %s: F_iter %s ps (%s; %d groups, %d arcs, %d back, %s inferred, %s ambiguous,"
              " %s condition paths) check_A %s check_C %s %s" % (
                  h, r["blocks"], r["execs"], ("%.0f" % r["F_iter"]) if r.get("F_iter") is not None else "-", r["status"],
                  r["n_groups"], r["n_arcs"], r["n_back"], r.get("n_inferred"), r.get("n_ambiguous"), r.get("n_condpath"),
                  r.get("check_A"),
                  r.get("check_C"), " ".join("%s:%s" % kv for kv in sorted(r.get("coverage", {}).items()))))
        for c in r.get("cycle", []):
            print("    %-58s -> %-58s %8.1f o=%d %s" % (c[0][-58:], c[1][-58:], c[2], c[3], " ".join(map(str, c[4:]))))
        if "F_iter_cond" in r:
            print("  with the branch conditions (steer select + wire; handshake, not in the floor): F_iter_cond %s ps" % (
                ("%.0f" % r["F_iter_cond"]) if r["F_iter_cond"] is not None else r.get("cycle_cond")))
    if "evcyc_units" in res:
        print("event-graph cycle: chain %d ps covers data %.0f ps (%s)" % (res["evcyc_chain_ps"], res["evcyc_chain_data_ps"],
              ", ".join("%s chain %d data %.0f" % (u[0], u[1], u[2]) for u in res["evcyc_units"])))
    if "evcyc_hops" in res:
        print("event-graph cycle: data on its link hops %.0f ps" % res["evcyc_data_ps"])
        for hp in res["evcyc_hops"]:
            print("    %-30s -> %-30s %8.1f %s" % (hp[0], hp[1], hp[2], hp[5]))


def ours_group_ops(cells, role, group, drv, snk, groups):
    """a latch bank -> the unit that drives its data inputs (through upstream links: depth + 1 per link)."""
    direct = {}
    for g in groups:
        drivers = collections.Counter()
        for (cn, p) in snk.get(g, ()):
            for b in cells[cn]["connections"].get(p, []):
                d = drv.get(b) if isinstance(b, int) else None
                if not d:
                    continue
                r = role.get(d[0])
                if r == "latch":
                    drivers[("G", group[d[0]])] += 1
                elif r in ("logic", "ram", "dsp", "ff"):
                    drivers[("U", ours_inst(d[0]))] += 1
        direct[g] = drivers
    gop, gdepth = {}, {}

    def resolve(g, seen):
        if g in gop:
            return gop[g], gdepth[g]
        units = [k[1] for k in direct.get(g, {}) if k[0] == "U"]
        if units:
            u = collections.Counter({k[1]: n for k, n in direct[g].items() if k[0] == "U"}).most_common(1)[0][0]
            gop[g], gdepth[g] = unit_op(u), 0
            return gop[g], 0
        ups = [k[1] for k in direct.get(g, {}) if k[0] == "G" and k[1] not in seen]
        best = (None, -1)
        for up in ups:
            o, dpt = resolve(up, seen | {g})
            if o is not None and dpt + 1 > best[1]:
                best = (o, dpt + 1)
        gop[g], gdepth[g] = best[0], max(best[1], 0)
        return gop[g], gdepth[g]
    for g in groups:
        resolve(g, {g})
    return gop, gdepth


def unit_op(inst):
    """bdc instance name -> the MLIR op it is named after (umux7 -> mux7; ucontrol_merge2_olink -> control_merge2)."""
    s = inst[1:] if inst.startswith("u") else inst
    s = re.sub(r"_(olink|rlink|folink|f|fo|j)$", "", s)
    s = re.sub(r"_(uport|uhold)$", "", s)        # umem_controller4_uport (a memory controller's port) -> mem_controller4
    return s


def dyn_group_ops(groups, mlir):
    names = set()
    if mlir:
        for l in open(mlir):
            m = re.search(r'handshake\.name = "([^"]+)"', l)
            if m:
                names.add(m.group(1))
    srt = sorted(names, key=len, reverse=True)
    out = {}
    for g in groups:
        # a yosys-flattened cell name ($flatten\dut.\muli0.\mul_4_stage_inst.$mul$...: a clocked DSP) -> dut.muli0...
        s = re.sub(r"^\$flatten", "", g).replace("\\", "")
        s = s[4:] if s.startswith("dut.") else s
        op = s.split(".")[0]
        if op in names:
            out[g] = op
            continue
        for n in srt:
            if op.startswith(n + "_"):
                out[g] = n
                break
    return out


def cyc_sequence(path):
    seq = []
    for l in open(path):
        m = re.match(r"^\s+(u\S+)\s+(chain|total)", l)
        if m:
            seq.append(m.group(1))
    return seq


def cyc_instances(path):
    insts = set()
    for l in open(path):
        m = re.match(r"^\s+(u\S+)\s+(chain|total)", l)
        if m:
            insts.add(m.group(1))
    return insts


def dyn_group_bbs(a, groups):
    """group 'dut.<op>...' or 'dut.<op>_<port>' -> the op's handshake.bb (export MLIR)."""
    bb = {}
    for l in open(a.mlir):
        m = re.search(r'handshake\.bb = (\d+) : ui32.*handshake\.name = "([^"]+)"', l)
        if m:
            bb[m.group(2)] = int(m.group(1))
    out = {}
    names = sorted(bb, key=len, reverse=True)
    for g in groups:
        s = g[4:] if g.startswith("dut.") else g
        op = s.split(".")[0]
        if op in bb:
            out[g] = bb[op]
            continue
        for n in names:
            if op.startswith(n + "_"):
                out[g] = bb[n]
                break
    return out


def dyn_branches(a, cells, b2n, drv, sinks, src, G):
    """cond_br instances of the export's top Verilog: condition and data wires -> the routed nets (through the yosys
    JSON's aliases); outputs = data groups reachable from the data net; post(s, h) = longest path from the data net's
    driver to h."""
    vt = open(a.vtop).read()
    inst = re.findall(r"\bcond_br\s*(?:#\([^;]*?\))?\s*(\w+)\s*\((.*?)\);", vt, re.S)
    yj = json.load(open(a.yjson))
    ym = yj["modules"].get("top") or max(yj["modules"].values(), key=lambda x: len(x.get("cells", {})))
    ybits = {n: nn["bits"] for n, nn in ym["netnames"].items()}
    yalias = collections.defaultdict(set)
    for n, bs in ybits.items():
        for b in bs:
            yalias[b].add(n)
    rname2bits = {}
    for b, ns in b2n.items():
        for n in ns:
            rname2bits.setdefault(n, []).append(b)

    def routed_bits(wire):
        """the routed JSON bits of an RTL wire of the top module 'dut.<wire>' (every bit), via the yosys aliases."""
        out = []
        for b in ybits.get("dut." + wire, []):
            if not isinstance(b, int):
                continue
            hit = None
            for n in sorted(yalias[b], key=len):
                # the alias names one bit of a routed net: match by name and bit position
                ib = ybits[n].index(b)
                rb = None
                for cand in (n, "%s[%d]" % (n, ib)):
                    if cand in rname2bits:
                        rb = rname2bits[cand]
                        break
                if rb is not None:
                    hit = rb[0] if len(rb) == 1 else (rb[ib] if ib < len(rb) else None)
                    if hit is not None:
                        break
            if hit is not None:
                out.append(hit)
        return out
    cond_sinks, branch_out, post_from, post_starts = {}, {}, {}, {}
    gsnk = collections.defaultdict(set)
    for cn, c in cells.items():
        if G.role.get(cn) in ("ff", "dsp"):
            pd = c.get("port_directions", {})
            for p in c["connections"]:
                if pd.get(p) != "output" and (p == "D" or G.role.get(cn) == "dsp"):
                    gsnk[(cn, p)] = None
    self_role = G.role
    for name, body in inst:
        conn = dict(re.findall(r"\.(\w+)\s*\(\s*([\w\[\]:]+)\s*\)", body))
        cw, dw = conn.get("condition"), conn.get("data")
        if not cw:
            continue
        cb = routed_bits(cw)
        for b in cb:
            for (sc, sp) in sinks.get(b, ()):
                cond_sinks.setdefault(name, set()).add((sc, sp))
        if not dw:
            continue
        dbits = routed_bits(dw)
        starts = {}
        for b in dbits:
            d = drv.get(b)
            if d:
                starts[d] = 0.0
        if not starts:
            continue
        post_starts[name] = list(starts)
        arr, _ = G.longest_from(starts)
        for cn, c in cells.items():
            if self_role.get(cn) not in ("ff", "dsp"):
                continue
        for (cn, p) in gsnk:
            t = arr.get((cn, p))
            if t is None:
                continue
            g = ff_group_name(cells[cn], b2n) if self_role[cn] == "ff" else cn
            if g is None:
                continue
            branch_out.setdefault(name, set()).add(g)
            post_from[(name, g)] = max(post_from.get((name, g), 0.0), t)
    return cond_sinks, branch_out, post_from, post_starts



# ---------------------------------------------------------------------------------------------------------------------
# loops: the handshake MLIR (op names, blocks, channels) + freq_vec.csv (block transitions over the suite calls)
# ---------------------------------------------------------------------------------------------------------------------
MERGELIKE = ("mux", "merge", "control_merge")


def parse_mlir(path):
    """-> ops {name: dict(kind, bb, line, ins=[producer names])}; producers resolved through SSA names."""
    ops, prod, raw = {}, {}, []
    argn = []
    for l in open(path):
        m = re.search(r"argNames = \[([^\]]*)\]", l)
        if m and "handshake.func" in l:
            argn = re.findall(r'"([^"]*)"', m.group(1))
            break
    for k, l in enumerate(open(path)):
        m = re.search(r'handshake\.name = "([^"]+)"', l)
        if not m:
            continue
        name = m.group(1)
        bbm = re.search(r"handshake\.bb = (\d+)", l)
        body = l.split("{handshake")[0].split("{")[0]
        lhs, eq, rhs = body.partition(" = ")
        if not eq:
            lhs, rhs = "", body
        rhs = rhs.strip()
        kind = rhs.split()[0] if rhs else "?"
        for r in re.findall(r"%([\w]+)(?::\d+)?", lhs):
            prod[r] = name
        ins = re.findall(r"%([\w]+)(?:#\d+)?", rhs)
        cbm = re.search(r"connectedBlocks = \[([^\]]*)\]", l)     # a memory controller / LSQ: the blocks it serves
        btm = re.search(r"bufferType = (\w+)", l)                     # a Dynamatic buffer's kind (TEHB: ONE_SLOT_BREAK_R)
        mem = re.match(r"(mem_controller|lsq)\[%arg(\d+)\b", rhs)    # the memory (C array) it serves
        ops[name] = dict(kind=kind, bb=int(bbm.group(1)) if bbm else None, line=k, ins_ssa=ins,
                         cb=[int(x) for x in re.findall(r"(\d+) : i32", cbm.group(1))] if cbm else [],
                         btype=btm.group(1) if btm else None,
                         mem=argn[int(mem.group(2))] if mem and int(mem.group(2)) < len(argn) else None)
    for name, o in ops.items():
        o["ins"] = [prod[s] for s in o["ins_ssa"] if s in prod]
        o["ins_pos"] = [(i, prod[s]) for i, s in enumerate(o["ins_ssa"]) if s in prod]     # (operand index, producer)
    return ops


def read_freq(path):
    rows = []
    for l in open(path):
        if l.startswith("src") or not l.strip():
            continue
        s, d, n, b = l.strip().split(",")
        rows.append((int(s), int(d), int(n), int(b)))
    succ = collections.defaultdict(set)
    for s, d, n, b in rows:
        succ[s].add(d)
    loops = {}
    for s, d, n, b in rows:
        if not b:
            continue
        L = loops.setdefault(d, dict(header=d, latches=set(), blocks={d}))
        L["latches"].add(s)
    pred = collections.defaultdict(set)
    for s, d, n, b in rows:
        pred[d].add(s)
    for h, L in loops.items():
        st = [x for x in L["latches"] if x != h]
        while st:
            x = st.pop()
            if x in L["blocks"]:
                continue
            L["blocks"].add(x)
            st.extend(p for p in pred[x] if p not in L["blocks"])
        L["execs"] = sum(n for s, d, n, b in rows if d == h)
        L["backedges"] = sum(n for s, d, n, b in rows if d == h and b)
    return loops, rows


def topo_ops(ops, loops):
    """topological index of every op with each loop's back-edge channels removed (an operand of a merge-like op in a
    loop header produced inside that loop).  Returns (index, n_left_on_cycles, removed channels)."""
    inl = {}
    for h, L in loops.items():
        for b in L["blocks"]:
            inl.setdefault(b, set()).add(h)
    succ = collections.defaultdict(list)
    indeg = collections.Counter({n: 0 for n in ops})
    removed = []
    for n, o in ops.items():
        for p in o["ins"]:
            po = ops.get(p)
            if o["kind"] in MERGELIKE and o["bb"] in loops and po and po["bb"] in loops[o["bb"]]["blocks"]:
                removed.append((p, n))
                continue
            succ[p].append(n)
            indeg[n] += 1
    q = collections.deque(sorted((n for n in ops if indeg[n] == 0), key=lambda n: ops[n]["line"]))
    idx = {}
    while q:
        u = q.popleft()
        idx[u] = len(idx)
        for v in succ[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                q.append(v)
    return idx, len(ops) - len(idx), removed


def innermost(bbs, loops):
    """the innermost loop (header) whose blocks contain every bb of bbs, or None."""
    cand = [h for h, L in loops.items() if all(b in L["blocks"] for b in bbs)]
    return min(cand, key=lambda h: len(loops[h]["blocks"])) if cand else None


def loop_floors(groups, E, gop, gdepth, ops, loops, tindex):
    """per loop: maximum cycle ratio of the group graph inside the loop, offset 1 on the edges that cross THIS loop's
    back edge (the target is not after the source in the op order), inner loops' back-edge crossings dropped."""
    sys.path.insert(0, os.environ.get("MAXPLUS_DIR", os.path.join(TOOLS, "eventgraph")))
    import maxplus
    out = {}
    gbb = {g: ops.get(gop.get(g), {}).get("bb") for g in groups}
    pos = {g: (tindex.get(gop.get(g), -1), gdepth.get(g, 0)) for g in groups}
    for h, L in sorted(loops.items()):
        S = sorted(g for g in groups if gbb.get(g) in L["blocks"] and pos[g][0] >= 0)
        ix = {g: i for i, g in enumerate(S)}
        arcs, meta, anom = [], [], 0
        for (u, v), w in E.items():
            if u not in ix or v not in ix:
                continue
            back = pos[v] <= pos[u]
            o = 0
            if back:
                il = innermost({gbb[u], gbb[v]}, loops)
                if il != h:
                    continue          # an inner loop's back edge
                o = 1
            arcs.append(dict(u=ix[u], v=ix[v], w=float(w), o=o))
            meta.append((u, v, w, o))
        r = dict(header=h, blocks=sorted(L["blocks"]), execs=L["execs"], backedges=L["backedges"], n_groups=len(S),
                 n_arcs=len(arcs), n_back=sum(1 for a in arcs if a["o"]))
        if not arcs or not any(a["o"] for a in arcs):
            r.update(F_iter=0.0, cycle=[], status="NO-CYCLE")
            out[h] = r
            continue
        # offset-0 arcs must be acyclic (else the op order is wrong somewhere): check, report, drop them
        try:
            lam, cyc = maxplus.mcr(len(S), arcs)
            st = "OK"
        except ValueError as e:
            # find one offset-0 cycle for the report
            adj = collections.defaultdict(list)
            for i, x in enumerate(arcs):
                if x["o"] == 0:
                    adj[x["u"]].append((x["v"], i))
            col, stk, found = {}, [], None

            def dfs(u):
                nonlocal found
                col[u] = 1
                for v, i in adj[u]:
                    if found:
                        return
                    if col.get(v) == 1:
                        cyc0 = [i]
                        for (uu, ii) in reversed(stk):
                            if arcs[ii]["v"] == v and False:
                                break
                            cyc0.append(ii)
                            if arcs[ii]["u"] == v:
                                break
                        found = list(reversed(cyc0))
                        return
                    if not col.get(v):
                        stk.append((u, i))
                        dfs(v)
                        stk.pop()
                col[u] = 2
            for u0 in range(len(S)):
                if not col.get(u0) and not found:
                    dfs(u0)
            r.update(F_iter=None, status="ERROR: %s" % e,
                     cycle=[[meta[i][0], meta[i][1], round(meta[i][2], 1), meta[i][3], meta[i][4]] for i in (found or [])])
            out[h] = r
            continue
        r["F_iter"] = lam
        r["cycle"] = [[meta[i][0], meta[i][1], round(meta[i][2], 1), meta[i][3]] for i in cyc]
        r["tokens"] = sum(meta[i][3] for i in cyc)
        r["status"] = st
        out[h] = r
    return out



def header_ops(ops, removed, loops):
    """loop header -> the merge-like ops of that header that take a back-edge channel."""
    out = collections.defaultdict(set)
    for p, c in removed:
        bb = ops[c]["bb"]
        if bb in loops:
            out[bb].add(c)
    return out


def make_routed_bits(yjson_path, b2n):
    yj = json.load(open(yjson_path))
    ym = yj["modules"].get("top") or max(yj["modules"].values(), key=lambda x: len(x.get("cells", {})))
    ybits = {n: nn["bits"] for n, nn in ym["netnames"].items()}
    yalias = collections.defaultdict(set)
    for n, bs in ybits.items():
        for b in bs:
            yalias[b].add(n)
    rname2bits = {}
    for b, ns in b2n.items():
        for n in ns:
            rname2bits.setdefault(n, []).append(b)

    def routed_bits(wire):
        out = []
        for b in ybits.get(wire, []):
            if not isinstance(b, int):
                continue
            hit = None
            for n in sorted(yalias[b], key=len):
                ib = ybits[n].index(b)
                for cand in ("%s[%d]" % (n, ib), n):
                    rb = rname2bits.get(cand)
                    if rb and len(rb) == 1:
                        hit = rb[0]
                        break
                    if rb and cand == n and ib < len(rb):
                        hit = sorted(rb)[ib] if False else None
                if hit is not None:
                    break
            if hit is not None:
                out.append(hit)
        return out
    return routed_bits


def loop_floors2(side, G, cells, role, drv, src, snk, cond_sinks, branch_out, post_starts, groups, gop, gdepth, ops,
                 loops, removed, routed_bits=None, neg_drop=None, amb_back=False, start_off=None, neg_plant=0.0,
                 amb_fwd=False):
    start_off = start_off or {}
    sys.path.insert(0, os.environ.get("MAXPLUS_DIR", os.path.join(TOOLS, "eventgraph")))
    import maxplus
    hops = header_ops(ops, removed, loops)
    cross, crossm = {}, {}
    for h, names in hops.items():
        pins = set()
        for m in names:
            before = set(pins)
            if side == "ours":
                inst = "u" + m
                for cn, c in cells.items():
                    if role.get(cn) == "logic" and ours_inst(cn) == inst:
                        for p, bs in c["connections"].items():
                            if c["port_directions"].get(p) == "output" and bs:
                                pins.add((cn, p))
            else:
                # the mux's output net, and the outputs of the TEHBs right behind it (ONE_SLOT_BREAK_R: transparent,
                # not a stage); yosys merges the mux into the TEHB's bypass LUT, so the mux's own net may reach only
                # the TEHB's register (single_loop, gather: check C caught it)
                chain, todo = [m], [m]
                while todo:
                    x = todo.pop()
                    for b_, ob in ops.items():
                        if ob.get("btype") == "ONE_SLOT_BREAK_R" and x in ob["ins"] and b_ not in chain:
                            chain.append(b_)
                            todo.append(b_)
                for mm in chain:
                    for b in routed_bits("dut.%s_outs" % mm) + routed_bits("dut.%s.outs" % mm):
                        d = drv.get(b)
                        if d:
                            pins.add(d)
            crossm[(h, m)] = pins - before
        cross[h] = pins
    gbb = {g: ops.get(gop.get(g), {}).get("bb") for g in groups}
    # block RAMs belong to no block (their memory controller sits outside the loops), but a loop's recurrence can run
    # through a RAM READ (address -> data out: a table lookup, a search index): every RAM is in every loop's group set
    rams = set(g for g in groups if any(role.get(cn) == "ram" for cn, _ in src.get(g, ())))
    mc_of = {o["mem"]: n for n, o in ops.items() if o.get("mem")}             # C array -> its memory controller / LSQ
    loads_of = collections.defaultdict(set)                                    # memory controller -> its loads
    for n, o in ops.items():
        if o["kind"].startswith("load"):
            for q in o["ins"]:
                if q in ops and re.match(r"(mem_controller|lsq)\b", ops[q]["kind"]):
                    loads_of[q].add(n)
    out = {}
    for h, L in sorted(loops.items()):
        # transit groups: block RAMs and a memory controller's registers / links (a load's data out of the RAM) belong
        # to no block, but a recurrence can run through a RAM READ (address -> data out: a table lookup, a search
        # index, a loaded loop condition).  They have no op the dataflow reachability can place, so paths through them
        # are composed into one arc between the loop's own groups (u -> RAM -> v), whose token is decided there.
        core = set(g for g in groups if gbb.get(g) in L["blocks"])
        T = set(g for g in groups if g not in core and (g in rams or set(ops.get(gop.get(g), {}).get("cb", ()))
                                                         & set(L["blocks"])))
        S = sorted(core | T)
        ix = {g: i for i, g in enumerate(S)}
        cr = cross.get(h, set())
        # a data header mux without pins (absorbed into a LUT): a path between two groups that the dataflow allows
        # both forward and round the loop cannot be told apart by pin marks.  A floor must stay a lower bound, so such
        # an ambiguous path counts as round the loop (one more token: a lower ratio) -- unless --amb-fwd (sensitivity)
        pinless = [m for m in sorted(hops.get(h, ())) if ops[m]["kind"] != "control_merge" and not crossm.get((h, m))]
        amb_b = (amb_back or bool(pinless)) and not amb_fwd
        block = set().union(*[v for k, v in cross.items() if k != h]) if len(cross) > 1 else set()
        r = dict(header=h, blocks=sorted(L["blocks"]), execs=L["execs"], backedges=L["backedges"], n_groups=len(S),
                 header_muxes=sorted(hops.get(h, ())), n_cross_pins=len(cr),
                 ambiguous_as="back" if amb_b else "forward", pinless_muxes=pinless)
        # dataflow reachability inside the loop (back-edge channels of every loop removed): R0 = b after a in one
        # iteration; R1 = b reachable from a through one back edge of THIS loop.  A path the pin marks missed (a header
        # mux absorbed into a LUT) but that cannot be forward (R0 false, R1 true) crossed the back edge.
        lops = [n for n, o in ops.items() if o["bb"] in L["blocks"]]
        rem = set(map(tuple, removed))
        fsucc = collections.defaultdict(set)
        for n in lops:
            for q in ops[n]["ins"]:
                if q in ops and ops[q]["bb"] in L["blocks"] and (q, n) not in rem:
                    fsucc[q].add(n)
        reach = {}

        def fwd(a):            # ops reachable from a by >= 1 forward step
            if a not in reach:
                seen, st = set(), list(fsucc[a])
                while st:
                    x = st.pop()
                    if x in seen:
                        continue
                    seen.add(x)
                    st.extend(fsucc[x])
                reach[a] = seen
            return reach[a]
        lback = [(q, c) for (q, c) in rem if ops.get(c, {}).get("bb") == h and q in ops and ops[q]["bb"] in L["blocks"]]

        # DATA-only reachability: not through a cond_br's condition operand nor a mux's select.  Dynamatic: a netlist
        # path between two groups that no data-only dataflow path connects carries a branch condition into the data
        # (condition -> control_merge index -> mux select, absorbed into LUTs, so no pin tells it apart; loop_path:
        # the loaded exit test steers the next address).  It is a condition path: F_iter_cond, not F.  Ours: the
        # netlist already cuts it (the condition ends at the steer's select, the index at the control merge, both
        # cut), and a bank's op is read off LUT names, which ABC merges across units (while_loop_3 p8: cond_br1's
        # output link reads as its condition andi6), so the test is not applied there.
        dsucc = collections.defaultdict(set)
        for n in lops:
            for i, q in ops[n]["ins_pos"]:
                if i == 0 and ops[n]["kind"] in ("cond_br", "mux"):
                    continue
                if q in ops and ops[q]["bb"] in L["blocks"] and (q, n) not in rem:
                    dsucc[q].add(n)
        dreach = {}

        def dfwd(a):
            if a not in dreach:
                seen, st = set(), list(dsucc[a])
                while st:
                    x = st.pop()
                    if x in seen:
                        continue
                    seen.add(x)
                    st.extend(dsucc[x])
                dreach[a] = seen
            return dreach[a]

        def opset(g, bop=None):
            """the ops a group stands for; a block RAM or a memory controller's register / link: the loads of its
            memory (address in, data out); None: undecidable"""
            if bop:
                return {bop} if bop in ops else None
            o = gop.get(g)
            if g in rams and o not in ops:
                m = re.match(r"mem_(.+)_\d+$", g)
                o = mc_of.get(m.group(1)) if m else None
            if o in ops and re.match(r"(mem_controller|lsq)\b", ops[o]["kind"]):
                return set(loads_of.get(o, ())) or None
            return {o} if o in ops else None

        def R(g, hh, bop=None, data=False):
            A, B = opset(g), opset(hh, bop)
            if not A or not B:
                return None, None
            if A == B and g != hh and not (hh in rams and not bop):
                # two stages of one unit (a pipelined divider's stages, a link's bd_pipe stages; a RAM and its memory
                # controller's data register): the dataflow graph cannot tell a path inside the unit from one round
                # the loop -- the pin marks decide.  (Into a RAM's address: a load's data -> its own next address.)
                return None, None
            f = dfwd if data else fwd
            # one op back to itself: round the loop (or its own hold)
            r0 = any(b in f(a) for a in A for b in B if a != b)
            r1 = any((q in A or any(q in f(a) for a in A)) and (c in B or any(b in f(c) for b in B)) for q, c in lback)
            return r0, r1
        W = {}      # (u, v, o) -> (w, how): data arcs (the floor)
        Wc = {}     # ours only: a branch's condition into its steer + the wire into the output link (handshake;
        #             reported beside the floor as F_iter_cond, not in it)
        namb = [0, 0, 0]

        def put(u, v, o, w, how, dest=None, vop=None):
            dest = W if dest is None else dest
            if u not in ix or v not in ix or w is None:
                return
            if neg_drop is not None and neg_drop.search(v):
                return
            if side == "dyn" and dest is W and R(u, v, data=True) == (False, False):
                dest, how = Wc, how + " (condition path)"
                namb[2] += 1
            if o == 0 and (u in T or v in T):
                # a leg into / out of a RAM or memory controller (composed below): only an unambiguous crossing here
                # (ambiguity is decided once, on the composed arc's ends)
                r0, r1 = R(u, v)
                if r0 is False and r1:
                    o, how = 1, how + " (crossing inferred)"
                    namb[0] += 1
            elif o == 0:
                # a condition arc ends at the branch (vop), not at its output link's data producer
                r0, r1 = R(u, v, vop)
                if r0 is False and r1:
                    o, how = 1, how + " (crossing inferred)"
                    namb[0] += 1
                elif r0 and r1:
                    namb[1] += 1
                    if amb_b:
                        o, how = 1, how + " (ambiguous -> back)"
            if o == 0 and u == v:
                return            # a bank's own hold / feedback in one iteration is not a recurrence
            if w > dest.get((u, v, o), (-1, ""))[0]:
                dest[(u, v, o)] = (w, how)
        # post (branch data -> output group), per state
        post = {}
        for s_, starts in post_starts.items():
            arr, nc = longest_states(G, {p: 0.0 for p in starts}, cr, block)
            for hh in branch_out.get(s_, ()):
                for k in (0, 1):
                    vals = [arr[(p, k)] for p in snk.get(hh, ()) if (p, k) in arr]
                    if vals:
                        post[(s_, hh, k)] = max(vals)
        for g in S:
            arr, nc = longest_states(G, {p: start_off.get(p, 0.0) for p in src.get(g, ())}, cr, block)
            base = max((start_off.get(p, 0.0) for p in src.get(g, ())), default=0.0)
            for hh in S:
                for k in (0, 1):
                    best = None
                    for p in snk.get(hh, ()):
                        t = arr.get((p, k))
                        if t is None:
                            continue
                        if nc.get((p, k), 0) == 0:
                            t = base          # a bare wire between two storage stages counts 0 (a RAM: its access)
                        best = t if best is None or t > best else best
                    if best is not None:
                        put(g, hh, k, best, "data")
            for s_, ps in cond_sinks.items():
                for k in (0, 1):
                    vals = [arr[(p, k)] for p in ps if (p, k) in arr]
                    if not vals:
                        continue
                    c = max(vals)
                    for hh in branch_out.get(s_, ()):
                        if side == "ours":
                            pw = max((G.wire_in.get(p, 0.0) for p in snk.get(hh, ())), default=0.0)
                            put(g, hh, k, c + pw, "cond:%s t=%.0f post=%.0f" % (s_, c, pw), Wc, vop=unit_op(s_))
                        else:
                            # Dynamatic: the condition gates valid, and so the capture of the branch's output register
                            # hh: the arc is the time to the condition pin only (a lower bound of condition -> enable;
                            # a condition-time + data-to-output composite is not a path: check D caught it above
                            # sta_smax).  Its token: the condition path's, or the branch data -> hh path's crossing.
                            for kp in (0, 1):
                                if (s_, hh, kp) in post:
                                    put(g, hh, 1 if (k or kp) else 0, c, "cond:%s t=%.0f (to the condition pin)" % (s_, c),
                                        Wc, vop=s_)
        def compose(D):
            """arcs through transit groups composed into arcs between core groups (up to 3 transits, each at most
            once); tokens ADD along a composed path (a RAM is a storage stage: a path through two RAMs can go round
            the loop twice).  Arcs among transits only (a table lookup whose data computes the next address: RAM ->
            same RAM) stay as they are if their pin marks carry a token, and are dropped if not (undecidable: a second
            load in the same iteration or the recurrence itself; dropping keeps a lower bound).
            -> (arcs, {(u, v, o): legs})"""
            outd = {k: x for k, x in D.items() if k[0] not in T and k[1] not in T}
            for (u, v, o), x in D.items():
                if u in T and v in T and o >= 1:
                    outd[(u, v, o)] = x
            outa = collections.defaultdict(list)
            for (u, v, o), (w, how) in D.items():
                if u in T:
                    outa[u].append((v, o, w, how))
            lg = {}
            fr = [(u, t, o, w, [(u, t, w)], how) for (u, t, o), (w, how) in D.items() if u not in T and t in T]
            for _ in range(3):
                nxt = []
                for (u, t, o, w, legs, how0) in fr:
                    seen_t = set(x[1] for x in legs)
                    for (v, o2, w2, how2) in outa.get(t, ()):
                        oo, ww, l2 = o + o2, w + w2, legs + [(t, v, w2)]
                        if v in T:
                            if v not in seen_t:
                                nxt.append((u, v, oo, ww, l2, how2 if how2.startswith("cond:") else how0))
                            continue
                        hw = how2 if how2.startswith("cond:") else how0
                        how = "%s via %s" % (hw.split(" (")[0], "+".join(x[1] for x in l2[:-1]))
                        if oo == 0:
                            r0, r1 = R(u, v, unit_op(hw.split()[0][5:]) if hw.startswith("cond:") and side == "ours"
                                       else (hw.split()[0][5:] if hw.startswith("cond:") else None))
                            if r0 is False and r1:
                                oo, how = 1, how + " (crossing inferred)"
                            elif r0 and r1 and amb_b:
                                oo, how = 1, how + " (ambiguous -> back)"
                        if oo == 0 and u == v:
                            continue
                        if ww > outd.get((u, v, oo), (-1, ""))[0]:
                            outd[(u, v, oo)] = (ww, how)
                            lg[(u, v, oo)] = l2
                fr = nxt
            return outd, lg
        W0 = dict(W)
        W, legs = compose(W)
        r["legs"] = {"%s|%s|%d" % k: [[a_, b_, round(c_, 1)] for a_, b_, c_ in v] for k, v in legs.items()}
        if neg_plant and W:
            kmax = max(W, key=lambda kk: W[kk][0])
            W[kmax] = (W[kmax][0] + neg_plant, W[kmax][1] + " (NEG planted +%.0f)" % neg_plant)
        arcs, meta = [], []
        for (u, v, o), (w, how) in W.items():
            arcs.append(dict(u=ix[u], v=ix[v], w=float(w), o=o))
            meta.append((u, v, w, o, how))
        r.update(n_arcs=len(arcs), n_back=sum(1 for x in arcs if x["o"]), n_inferred=namb[0], n_ambiguous=namb[1],
                 n_condpath=namb[2])
        r["arcs"] = [[u, v, round(w, 1), o, how] for (u, v, w, o, how) in meta]          # the loop's graph (audit)
        r["arcs_cond"] = [[u, v, round(w, 1), o, how] for (u, v, o), (w, how) in Wc.items()]
        if not any(x["o"] for x in arcs):
            r.update(F_iter=0.0, cycle=[], status="NO-CYCLE (no path crosses the header muxes)" if arcs else "NO-ARCS")
            out[h] = r
            continue
        try:
            lam, cyc = maxplus.mcr(len(S), arcs)
            r["status"] = "OK"
            if lam != lam:
                # 1-token paths exist but none closes into a cycle among this loop's groups: its carried values pass
                # through an inner loop's header muxes (blocked here; that loop's executions count them)
                r.update(F_iter=0.0, cycle=[], status="NO-CYCLE (no 1-token cycle outside inner loops' headers)")
                out[h] = r
                continue
        except ValueError as e:
            # a zero-token cycle: report it (it means a path went round the loop without the header muxes)
            # find one offset-0 cycle for the report
            adj = collections.defaultdict(list)
            for i, x in enumerate(arcs):
                if x["o"] == 0:
                    adj[x["u"]].append((x["v"], i))
            col, stk, found = {}, [], None

            def dfs(u):
                nonlocal found
                col[u] = 1
                for v, i in adj[u]:
                    if found:
                        return
                    if col.get(v) == 1:
                        cyc0 = [i]
                        for (uu, ii) in reversed(stk):
                            if arcs[ii]["v"] == v and False:
                                break
                            cyc0.append(ii)
                            if arcs[ii]["u"] == v:
                                break
                        found = list(reversed(cyc0))
                        return
                    if not col.get(v):
                        stk.append((u, i))
                        dfs(v)
                        stk.pop()
                col[u] = 2
            for u0 in range(len(S)):
                if not col.get(u0) and not found:
                    dfs(u0)
            r.update(F_iter=None, status="ERROR: %s" % e,
                     cycle=[[meta[i][0], meta[i][1], round(meta[i][2], 1), meta[i][3], meta[i][4]] for i in (found or [])])
            out[h] = r
            continue
        r["F_iter"] = lam
        r["cycle"] = [[meta[i][0], meta[i][1], round(meta[i][2], 1), meta[i][3], meta[i][4]] for i in cyc]
        r["tokens"] = sum(meta[i][3] for i in cyc)
        if Wc:
            WW = dict(W0)
            for kk, vv in Wc.items():
                if vv[0] > WW.get(kk, (-1, ""))[0]:
                    WW[kk] = vv
            WW, _ = compose(WW)
            a2, m2 = [], []
            for (u, v, o), (w, how) in WW.items():
                a2.append(dict(u=ix[u], v=ix[v], w=float(w), o=o))
                m2.append((u, v, w, o, how))
            try:
                lam2, cyc2 = maxplus.mcr(len(S), a2)
                r["F_iter_cond"] = lam2
                r["cycle_cond"] = [[m2[i][0], m2[i][1], round(m2[i][2], 1), m2[i][3], m2[i][4]] for i in cyc2]
            except ValueError as e:
                r["F_iter_cond"] = None
                r["cycle_cond"] = "ERROR: %s" % e
        # CHECK C (completeness): every header mux whose pins are known is crossed by some o=1 path of the loop
        cov = {}
        for m in sorted(hops.get(h, ())):
            pm = crossm.get((h, m), set())
            if ops[m]["kind"] == "control_merge":
                cov[m] = "ctrl"           # dataless: its index reaches the muxes' selects, not required here
                continue
            if not pm:
                cov[m] = "no-pins"
                continue
            hit = False
            for g in S:
                arr, nc = longest_states(G, {p: 0.0 for p in src.get(g, ())}, pm, block)
                if any((p, 1) in arr for hh in S if not (neg_drop is not None and neg_drop.search(hh))
                       for p in snk.get(hh, ())):
                    hit = True
                    break
            allsnk = set(p for hh in S for p in snk.get(hh, ()))
            phys = False
            for g in (S if not hit else ()):
                arr, nc = longest_states(G, {p: 0.0 for p in src.get(g, ())}, pm, block)
                if any((p, 1) in arr for p in allsnk):
                    phys = True          # reached physically (a NEG-dropped group): stays UNCOVERED
                    break
            if not hit and not phys and block:
                # its crossings reach no group of the loop at all, only an inner loop's header muxes (blocked: that
                # loop's executions count what lies behind them) -- reached, by construction not in this loop's floor
                for g in S:
                    arr, nc = longest_states(G, {p: 0.0 for p in src.get(g, ())}, pm, set())
                    if any((p, 1) in arr for p in block):
                        hit = "inner-header"
                        break
            cov[m] = ("covered" if hit is True else hit) if hit else "UNCOVERED"
        r["coverage"] = cov
        r["check_C"] = "FAIL" if any(v == "UNCOVERED" for v in cov.values()) else "PASS"
        out[h] = r
    return out


if __name__ == "__main__":
    main()
