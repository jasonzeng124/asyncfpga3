#!/usr/bin/env python3
"""sta2.py HWDIR OUTDIR [--corners s020,s031,meas,min,max] [--size] -- sta.py for the fix round's ring
(research/data/twophase/ring_2p5.v + uloop_x1.v / uloop_x4.v; README RESULT 2).  What differs from sta.py:
  - the merge is bd_tp_amerge (cells/bd_tp2.v): its output is the toggle umerge.ut (O6), not an XOR; a request reaches
    it through the pending LUT up1 and bd_arbiter's R0, and S1's acknowledge comes back through A0 (uack), bd_arbiter's
    C-element ua2 and the ack-phase LUT ua1.  Every walk that crosses the merge may cross any of its state cells;
  - the entry is four-phase into the merge (no bd_tp_x42);
  - S2 is bd_tp_mlinkc: its close runs through ctl.close_d.uclose (symmetric), which every close walk takes;
  - three more checks, at the route's own chain length:
      W0 / W1  can the ring's one token reach S0 / S1 while that stage is still closed?  Its trip back to the stage
               (shortest, x GUARD_LO) against the stage's reopen (longest, x GUARD_HI) from the same event.  >= 0: it
               cannot, so the stage never makes an open-on-a-waiting-token pulse (research/tools/twophase/pulse2.py);
      W2g      the same for S2 (W2 with the guards);
      C2       S2's close delay is safe: the acknowledge (S0's done, a matched delay later) reaches S2's ux / uz no
               earlier than done_c does (else en would fall on the ack).
The rest is sta.py's, from the route's prjxray SDF (HWDIR/xray.sdf, cells/gls/fid/xray_delay.py)
collapsed to one corner by research/tools/corner_sdf.py, with the false LUT arcs cut as cells/verify/tighten.py cuts
them (false_arcs: the INIT decides which pins are real).  Why by hand: the flow's sizer (corner_audit.py / skew.py)
times four-phase arcs; it has no rule for a Mousetrap stage's XNOR enable, its request latch, a two-phase steer or merge.

Corners (corner_sdf.py arguments): s020 / s031 = the flow's two sizing corners (size_step.sh: LUT and wire at band 0.20
/ 0.31, delay chains 0.20, CARRY4 / F7 / FF at SLOW_MAX); meas = the GLS's measured band (margin_gate.sh `meas`);
min = FAST_MIN, max = SLOW_MAX (bench_gate.sh's prjxray columns).

Guards: cells/verify/skew.py's GUARD_LO = 0.772, GUARD_HI = 1.155 (the 95/95 route-vs-SDF band), applied as
GUARD_LO * (the path that must be LATE) - GUARD_HI * (the path that must be EARLY), every margin quoted with them.

Both edges: a two-phase request is either edge, so every request path is timed with the SDF's RISE arcs and again with
its FALL arcs (the chain is non-inverting: a rising request rises through every element), and the data with the larger
of the two at every arc.  (On these routes the prjxray SDF has rise == fall on every arc; the script counts and prints
the arcs where they differ, so the two columns are identical BY THE MODEL, and the guardband is the only allowance for a
silicon edge asymmetry.  Said in the README.)

Checks (S0 = ulink_a after the logic, S1 = ulink_b, S2 = ulink_c; done = a stage's request latch ctl.uq; en = its
enable, the driver of uq's EN pin):
  A  bundling at S0 (the matched delay's job): the request at S0's uq D pin no earlier than the data at every S0 latch
     D pin.  Launches, each from one common point, both sides from it:
       O    S2 OPENS on a waiting token: from S2's en; data through S2's latches' EN->Q, request through uq EN->Q;
       T    S2 transparent: data from S1's latch outputs through S2's D->Q, request from the merge XOR's output through
            S2's uq D->Q (both at t = 0: the data really leaves S1 before S1's done, so this is conservative);
       SEL  the first loop-back (sel 0 -> 1): from S1's done, data through the merge's sel LUT, request through the XOR
            and S2's uq;
       ENT  the entry: from ulink_e's C node, data through ulink_e's latches and through the 4->2 toggle, the merge's
            clr and sel, request through the toggle, the XOR and S2's uq.
     Request = arrival at S2's done + the chain cut to L elements (re-entered at g[N-L] on its side input, as
     research/tools/auto/trim_lines.py cuts it) + the wire into S0's uq.  The chain is the only thing L changes.
  L  the latch loop (bd_mlink.v / bd_flink notes): each S0 data bit must pass D->Q and come round its own feedback wire
     before S0's enable falls at that bit (request at uq D, uq D->Q, the XNOR, the enable wire).  Per launch.
  S  the steer's select (rule E's question for bd_tp_steer): s (S0's bit 64, Q) at the steer's two state LUTs no later
     than S0's done there.  Per launch (through S0's D->Q), and launch O0: S0 opening on a waiting token.
  H  Mousetrap hold, per stage j: S_j closes on its own done (its XNOR, its enable wire) and its predecessor REOPENS on
     the same done; the new data must not reach any S_j latch's D pin before S_j's enable has reached that latch's EN
     pin.  H1: S1 vs S0's reopen (the steer's ack XOR, S0's XNOR, S0's latches); H2: S2 vs S1's reopen (the merge's
     in1 ack LUT, S1's XNOR, S1's latches); H0: S0 vs S2's reopen (S2's XNOR, S2's latches, the header mux, the
     logic).  Hs: the steer settles (its outputs and their feedback wires) before S0 reopens and moves s.
--size: also search the shortest L (1..N) with every A / L / S margin >= 0 at s020 AND s031 on both edges, and print
it ("L_size").  Prints a report to OUTDIR/sta.txt and the margins as TSV to OUTDIR/sta.tsv."""
import argparse, collections, contextlib, io, json, os, pathlib, re, sys

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent.parent
sys.path.insert(0, str(REPO / "research" / "tools"))
GUARD_LO, GUARD_HI = 0.772, 1.155          # cells/verify/skew.py (asserted below against the file)
P = "bridge_i.udut."
CHAIN = re.compile(r"^" + re.escape(P) + r"uloop\.udly\.chain\.g\[(\d+)\]\.u$")
CORNERS = {
    "s020": ["--band", "0.20", "--cell", "CARRY4=1,SELMUX2_1=1,SLICE_FFX=1", "--inst-rx", r"\.chain\.g\[\d+\]\.u$:0.20"],
    "s031": ["--band", "0.31", "--cell", "CARRY4=1,SELMUX2_1=1,SLICE_FFX=1", "--inst-rx", r"\.chain\.g\[\d+\]\.u$:0.20"],
    "meas": ["--band", "0.2305", "--cell", "CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30"],
    "min": ["--band", "0"],
    "max": ["--band", "1"],
}
RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\s*\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((-?\d+):-?\d+:-?\d+\)\s*\((-?\d+):")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((-?\d+):-?\d+:-?\d+\)\s*\((-?\d+):")


def unesc(s):
    return s.replace("\\", "")


def parse(sdf):
    """-> {edge: {src: [(dst, d)]}} for edge in rise / fall, and the count of arcs whose two differ."""
    E = {"rise": collections.defaultdict(list), "fall": collections.defaultdict(list)}
    inst, ndiff = None, 0
    for line in open(sdf):
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1))
            continue
        m = RE_IO.search(line)
        if m and inst is not None:
            a, z, r, f = "%s/%s" % (inst, unesc(m.group(1))), "%s/%s" % (inst, unesc(m.group(2))), int(m.group(3)), int(m.group(4))
        else:
            m = RE_IC.search(line)
            if not m:
                continue
            a, z, r, f = unesc(m.group(1)), unesc(m.group(2)), int(m.group(3)), int(m.group(4))
        E["rise"][a].append((z, r))
        E["fall"][a].append((z, f))
        ndiff += r != f
    return E, ndiff


def cellpin(p):
    c, _, q = p.rpartition("/")
    return c, q


class Route:
    def __init__(self, rj):
        d = json.load(open(rj))
        top = [m for m in d["modules"].values()
               if any("NEXTPNR_BEL" in c.get("attributes", {}) for c in m.get("cells", {}).values())][0]
        self.cells = top["cells"]
        self.logical = {}         # (cell, phys pin) -> logical I<k>
        for n, c in self.cells.items():
            for k in range(1, 7):
                v = c.get("attributes", {}).get("X_ORIG_PORT_A%d" % k)
                if v and re.fullmatch(r"I\d", v):
                    self.logical[(n, "A%d" % k)] = v
        self.dead = set()          # tighten.false_arcs, the same INIT test
        for name, cell in self.cells.items():
            init = cell.get("parameters", {}).get("INIT")
            outs = [p for p in cell.get("connections", {}) if p.startswith("O")]
            if not init or not outs:
                continue
            n = len(init).bit_length() - 1
            if 1 << n != len(init):
                continue
            phys = {int(v[1:]): pp for (cn, pp), v in self.logical.items() if cn == name}
            bit = lambda a: init[len(init) - 1 - a]
            for k in range(n):
                if any(bit(a) != bit(a ^ (1 << k)) for a in range(len(init))):
                    continue
                if k in phys:
                    for o in outs:
                        self.dead.add(("%s/%s" % (name, phys[k]), "%s/%s" % (name, o)))

    def role(self, pin):
        """'D' / 'EN' / 'Q' (feedback) of a latch LUT's input pin, else the logical name."""
        c, q = cellpin(pin)
        lg = self.logical.get((c, q))
        if lg is None:
            return None
        if ".lat." in c or ".ctl.uq." in c:
            if c.endswith("$LUT6"):        # a bd_latch pair's upper half: q[i+1] = en ? d[i+1] : q[i+1]
                return {"I3": "D", "I1": "EN", "I4": "Q"}.get(lg, lg)
            return {"I0": "D", "I1": "EN", "I2": "Q"}.get(lg, lg)
        return lg


def build(E, route):
    """prune the false arcs; the storage outputs (an output wired back to its own cell); the reverse map."""
    G = {}
    for e, edges in E.items():
        g = collections.defaultdict(list)
        for a, lst in edges.items():
            for z, d in lst:
                if (a, z) not in route.dead:
                    g[a].append((z, d))
        G[e] = g
    g = G["rise"]
    stor, back = set(), collections.defaultdict(list)
    for a, lst in g.items():
        ca = cellpin(a)[0]
        for z, d in lst:
            back[z].append(a)
            if cellpin(z)[0] == ca and a.rsplit("/", 1)[1].startswith("O") and not z.rsplit("/", 1)[1].startswith("O"):
                stor.add(a)
    return G, stor, back


def walk(g, stor, route, launch, longest, cross=None):
    """extremal arrival from launch {pin: t}; a storage cell is crossed only on an arc from an input pin whose role is
    in cross[cell] ('*' = any); a cell's feedback wire is never taken."""
    cross = cross or {}
    best = dict(launch)
    front = list(launch)
    better = (lambda a, b: a > b) if longest else (lambda a, b: a < b)
    it = 0
    while front:
        it += 1
        if it > 5000:
            raise RuntimeError("walk did not settle (a cycle through crossed storage)")
        nxt = []
        for p in front:
            t = best[p]
            cp = cellpin(p)[0]
            for z, d in g.get(p, ()):
                cz = cellpin(z)[0]
                if p in stor and cz == cp:
                    continue                                  # own feedback wire
                if z in stor and cz == cp:                    # an arc INTO a storage output
                    allow = cross.get(cz)
                    if not allow or (allow != "*" and route.role(p) not in allow):
                        continue
                if z not in best or better(t + d, best[z]):
                    best[z] = t + d
                    nxt.append(z)
        front = nxt
    return best


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("hw")
    ap.add_argument("out")
    ap.add_argument("--corners", default="s020,s031,meas,min,max")
    ap.add_argument("--size", action="store_true")
    ap.add_argument("--json", default="collatz_bench_gen_routed.json", help="routed JSON in HWDIR (a trimmed one)")
    a = ap.parse_args()
    sk = open(REPO / "cells" / "verify" / "skew.py").read()
    assert "GUARD_LO = 0.772" in sk and "GUARD_HI = 1.155" in sk, "skew.py's guards moved"
    hw, out = pathlib.Path(a.hw), pathlib.Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    rj = hw / a.json
    route = Route(rj)
    import corner_sdf
    names = list(route.cells)
    lat = lambda s: sorted(n for n in names if n.startswith(P + s + ".lat."))
    uq = lambda s: P + s + ".ctl.uq.odd.u"
    chain = {int(CHAIN.match(n).group(1)): n for n in names if CHAIN.match(n)}
    N = max(chain) + 1
    rep, tsv = [], []
    Lbest, Lflow = {}, {}
    for cor in a.corners.split(","):
        csdf = out / ("%s.sdf" % cor)
        if not csdf.exists():
            with contextlib.redirect_stdout(io.StringIO()):
                corner_sdf.main([str(hw / "xray.sdf"), str(rj), str(csdf)] + CORNERS[cor])
        E, ndiff = parse(csdf)
        G, stor, back = build(E, route)
        R = G["rise"]

        def outs(c):
            return sorted({z for p, lst in R.items() if cellpin(p)[0] == c for z, _ in lst if cellpin(z)[0] == c and cellpin(z)[1].startswith("O")})

        def inpin(c, rl):
            return [p for p, lst in R.items() if cellpin(p)[0] == c and route.role(p) == rl] or \
                   [z for lst in R.values() for z, _ in lst if cellpin(z)[0] == c and route.role(z) == rl]

        def src_of(pin):
            s = back.get(pin, [])
            return s[0] if s else None

        D = {s: (lat(s), uq(s)) for s in ("ulink_a", "ulink_b", "ulink_c")}
        done = {s: outs(uq(s))[0] for s in D}
        en = {s: src_of(inpin(uq(s), "EN")[0]) for s in D}
        dpins = {s: {c: inpin(c, "D") for c in D[s][0]} for s in D}
        enpins = {s: {c: inpin(c, "EN")[0] for c in D[s][0]} for s in D}
        q_of = {c: outs(c)[0] for s in D for c in D[s][0]}
        fbpin = {c: inpin(c, "Q")[0] for s in D for c in D[s][0]}
        uqD = {s: inpin(uq(s), "D")[0] for s in D}
        bit64 = [c for c in D["ulink_a"][0] if c.startswith(P + "ulink_a.lat.odd.")]
        st = {k: P + "ucond_br0." + k for k in ("u0", "u1")}
        st_s = [p for c in st.values() for p, lst in R.items() if cellpin(p)[0] == c and route.logical.get(cellpin(p)) == "I1"]
        st_r = [p for c in st.values() for p, lst in R.items() if cellpin(p)[0] == c and route.logical.get(cellpin(p)) == "I0"]
        st_o = [outs(c)[0] for c in st.values()]
        zout = outs(P + "umerge.ut$LUT6")[0]                  # the merge's z_req (the toggle e, O6)
        MX = {c: "*" for c in names if c.startswith(P + "umerge.")}  # the merge's cells: crossable
        s0D = [p for c in D["ulink_a"][0] for p in dpins["ulink_a"][c]]

        ARCS = {e: {(a_, z): d for a_, lst in E[e].items() for z, d in lst} for e in E}

        def chainpath(L, e):
            """done(S2) -> the chain cut to L elements -> S0's uq D pin, on the RAW arcs (an entry's side pin is a
            false arc while the line is uncut), edge e."""
            g, arcs = E[e], ARCS[e]
            i0 = N - L
            el = chain[i0]
            if i0 == 0:
                pin_in = [z for z, _ in g[done["ulink_c"]] if cellpin(z)[0] == el][0]
            else:
                pin_in = [z for z, _ in g[done["ulink_c"]] if cellpin(z)[0] == el and route.logical.get(cellpin(z)) == "I1"][0]
            t = arcs[(done["ulink_c"], pin_in)] + arcs[(pin_in, outs(el)[0])]
            for i in range(i0 + 1, N):
                c = chain[i]
                pi = [z for z, _ in g[outs(chain[i - 1])[0]] if cellpin(z)[0] == c and route.logical.get(cellpin(z)) == "I0"][0]
                t += arcs[(outs(chain[i - 1])[0], pi)] + arcs[(pi, outs(c)[0])]
            t += arcs[(outs(chain[N - 1])[0], uqD["ulink_a"])]
            return t

        # data side: max of rise / fall per arc
        Gmax = collections.defaultdict(list)
        for p in set(G["rise"]) | set(G["fall"]):
            fr = dict(G["fall"].get(p, ()))
            Gmax[p] = [(z, max(d, fr.get(z, d))) for z, d in G["rise"].get(p, ())]
        Gmin = {e: G[e] for e in G}
        # the slow-reopen lines (bd_mlink NOPEN > 1: en = uz(s, done, ack), s = uen(XNOR), uen a FASTFALL AND line): an
        # AND rises with its LAST input and falls with its FIRST.  So the reopen (en rising: shortest walks) goes through
        # the line's chain and uz's s pin only (no side taps, no done / ack pin of uz), and the close (en falling:
        # longest walks) through uz's done / ack pins only and the line's side taps (tighten.py prunes the same way:
        # fastfall_side_arcs on the early walk).
        def lg(pin):
            return route.logical.get(cellpin(pin))
        RUEN = re.compile(r"\.ctl\.slow_reopen\.uen\.chain\.g\[(\d+)\]\.u$")
        cut_open, cut_close = set(), set()
        for p_, lst in R.items():
            c_ = cellpin(p_)[0]
            m_ = RUEN.search(c_)
            for z_, _ in lst:
                if cellpin(z_)[0] != c_ or not cellpin(z_)[1].startswith("O"):
                    continue
                if m_ and int(m_.group(1)) >= 1:
                    (cut_open if lg(p_) == "I1" else cut_close if lg(p_) == "I0" else set()).add((p_, z_))
                if c_.endswith(".ctl.slow_reopen.uz"):
                    (cut_close if lg(p_) == "I0" else cut_open if lg(p_) in ("I1", "I2") else set()).add((p_, z_))
        Gclose = {p_: [(z_, d_) for z_, d_ in lst if (p_, z_) not in cut_close] for p_, lst in Gmax.items()}
        Gopen = {e: {p_: [(z_, d_) for z_, d_ in lst if (p_, z_) not in cut_open] for p_, lst in Gmin[e].items()} for e in Gmin}
        s1Q = [q_of[c] for c in D["ulink_b"][0]]
        scen = {
            "O": dict(dl={en["ulink_c"]: 0}, dc={c: {"EN"} for c in D["ulink_c"][0]}, rl={en["ulink_c"]: 0}, rc={uq("ulink_c"): {"EN"}}),
            "T": dict(dl={q: 0 for q in s1Q}, dc={c: {"D"} for c in D["ulink_c"][0]}, rl={zout: 0}, rc={uq("ulink_c"): {"D"}}),
            "SEL": dict(dl={done["ulink_b"]: 0}, dc={P + "umerge.usel": "*"}, rl={done["ulink_b"]: 0},
                        rc=dict(MX, **{uq("ulink_c"): {"D"}})),
            "ENT": dict(dl={outs(P + "ulink_e.ctl.u.u")[0]: 0},
                        dc=dict({c: {"EN"} for c in lat("ulink_e")}, **{P + "umerge.usel": "*", P + "umerge.uclr": "*"}),
                        rl={outs(P + "ulink_e.ctl.u.u")[0]: 0}, rc=dict(MX, **{uq("ulink_c"): {"D"}})),
        }
        res = {}
        for nm, sc in scen.items():
            dw = walk(Gmax, stor, route, sc["dl"], True, sc["dc"])
            dmax = max((dw[p], p) for p in s0D if p in dw)
            # the data through S0 (D->Q) to the steer's s pins and round each bit's own feedback wire
            dw2 = walk(Gmax, stor, route, {p: dw[p] for p in s0D if p in dw}, True,
                       {c: {"D"} for c in D["ulink_a"][0]})
            s_at = max(dw2.get(p, -1) for p in st_s)
            loop = {c: dw2[q_of[c]] + dict(Gmax[q_of[c]])[fbpin[c]] for c in D["ulink_a"][0] if q_of[c] in dw2}
            for e in ("rise", "fall"):
                rw = walk(Gmin[e], stor, route, sc["rl"], False, sc["rc"])
                if done["ulink_c"] not in rw:
                    raise SystemExit("%s: request does not reach S2's done" % nm)
                res[(nm, e)] = (dmax, rw[done["ulink_c"]], s_at, loop)
        # S0's own timing from its uq D pin (uq D->Q, done -> steer, done -> XNOR -> enable -> each bit's EN)
        a0 = {}
        for e in ("rise", "fall"):
            w = walk(Gmin[e], stor, route, {uqD["ulink_a"]: 0}, False, {uq("ulink_a"): {"D"}})
            a0[e] = (min(w[p] for p in st_r), {c: w[enpins["ulink_a"][c]] for c in D["ulink_a"][0]})
        cs = {e: {L: chainpath(L, e) for L in range(1, N + 1)} for e in ("rise", "fall")}

        # the route's own chain length (an earlier trim: the entry g[i] passes its side input, INIT 1100) and a check
        # that the pruned graph's request path through it equals chainpath() for that length
        Lcur = N
        for i_ in range(1, N):
            if route.cells[chain[i_]]["parameters"].get("INIT") == "1100":
                Lcur = N - i_
        for e in ("rise", "fall"):
            wv = walk(Gmin[e], stor, route, {done["ulink_c"]: 0}, False, {}).get(uqD["ulink_a"])
            rep.append("  route's chain L = %d: request path S2 done -> S0 uq D in the pruned graph %s ps, chainpath(%d) %d ps (%s)"
                       % (Lcur, wv, Lcur, cs[e][Lcur], e)) if e == "rise" or wv != cs[e][Lcur] else None

        def margins(L, mode="skew"):
            """mode skew: GUARD_LO * late - GUARD_HI * early (skew.py's band, the hand sizing).  mode flow: the flow's
            own forms at the same corners, for a like-for-like diagnostic against the four-phase testbed: rule A's
            guard max(a_frac * data, a_min) = max(0.03 * data, 50 ps) (corner_audit.py defaults) on A and L, rule E's
            AUTO_GUARD_E 0.90 / 1.10 on S."""
            m = {}
            for (nm, e), (dmax, tdone, s_at, loop) in res.items():
                treq = tdone + cs[e][L]
                if mode == "flow":
                    m[("A", nm, e)] = treq - dmax[0] - max(0.03 * dmax[0], 50)
                    m[("S", nm, e)] = 0.90 * (treq + a0[e][0]) - 1.10 * s_at
                    m[("L", nm, e)] = min(treq + a0[e][1][c] - loop[c] - max(0.03 * loop[c], 50) for c in loop)
                    continue
                m[("A", nm, e)] = GUARD_LO * treq - GUARD_HI * dmax[0]
                m[("S", nm, e)] = GUARD_LO * (treq + a0[e][0]) - GUARD_HI * s_at
                m[("L", nm, e)] = min(GUARD_LO * (treq + a0[e][1][c]) - GUARD_HI * loop[c] for c in loop)
            return m
        rep.append("== %s  (%s; arcs with rise != fall: %d; chain N = %d)" % (cor, " ".join(CORNERS[cor]), ndiff, N))
        for (nm, e), (dmax, tdone, s_at, loop) in sorted(res.items()):
            rep.append("  launch %-3s %-4s data at S0 D max %5d ps (%s); request at S2 done %5d ps; s at steer %5d; "
                       "chain(N) %5d" % (nm, e, dmax[0], dmax[1].replace(P, ""), tdone, s_at, cs[e][N]))
        if a.size or cor in ("s020", "s031"):
            ok = [L for L in range(1, N + 1) if min(margins(L).values()) >= 0]
            Lbest[cor] = ok[0] if ok else None
            if ok:
                mm = margins(ok[0])
                w = min(mm, key=mm.get)
                rep.append("  shortest clean L at %s: %d (binding %s %s %s: %+d ps); at L = %d - 1: %s" % (
                    cor, ok[0], *w, int(mm[w]), ok[0], ("%+d ps" % int(min(margins(ok[0] - 1).values()))) if ok[0] > 1 else "-"))
            else:
                rep.append("  NO clean L <= %d at %s" % (N, cor))
            okf = [L for L in range(1, N + 1) if min(margins(L, "flow").values()) >= 0]
            Lflow[cor] = okf[0] if okf else None
            rep.append("  shortest L clean with the FLOW's guards (rule A 0.03 / 50 ps, rule E 0.90 / 1.10) at %s: %s" % (
                cor, okf[0] if okf else "NONE"))
        for L in sorted({N, Lcur} | {v for v in Lbest.values() if v}):
            mm = margins(L)
            for k in sorted(mm):
                tsv.append("%s\tL%d\t%s\t%s\t%s\t%d" % (cor, L, *k, int(mm[k])))
            rep.append("  L = %2d: min margin A %+6d  S %+6d  L %+6d ps (both edges)" % (
                L, min(v for k, v in mm.items() if k[0] == "A"), min(v for k, v in mm.items() if k[0] == "S"),
                min(v for k, v in mm.items() if k[0] == "L")))
        # hold, per stage (independent of L)
        Gw = Gmax

        def hold(j, launch_pin, cross_new):
            close = walk(Gclose, stor, route, {launch_pin: 0}, True, {})
            newd = {}
            for e in ("rise", "fall"):
                w = walk(Gopen[e], stor, route, {launch_pin: 0}, False, cross_new)
                for c in D[j][0]:
                    for p in dpins[j][c]:
                        if p in w:
                            newd[(c, p)] = min(newd.get((c, p), 1e9), w[p])
            worst = None
            for (c, p), t in newd.items():
                m = GUARD_LO * t - GUARD_HI * close[enpins[j][c]]
                if worst is None or m < worst[0]:
                    worst = (m, c, t, close[enpins[j][c]])
            return worst
        H = {
            "H1 (S1 vs S0 reopen)": hold("ulink_b", done["ulink_b"], {c: {"EN"} for c in D["ulink_a"][0]}),
            "H2 (S2 vs S1 reopen)": hold("ulink_c", done["ulink_c"], dict({c: {"EN"} for c in D["ulink_b"][0]}, **MX)),
            "H0 (S0 vs S2 reopen)": hold("ulink_a", done["ulink_a"], {c: {"EN"} for c in D["ulink_c"][0]}),
        }
        for k, v in H.items():
            if v is None:
                rep.append("  %s: NO PATH FOUND" % k)
                tsv.append("%s\t-\tH\t%s\t-\tNA" % (cor, k.split()[0]))
                continue
            rep.append("  %s: %+6d ps with guards (new data %d ps at %s, its enable %d ps)" % (k, int(v[0]), v[2], v[1].replace(P, ""), v[3]))
            tsv.append("%s\t-\tH\t%s\t-\t%d" % (cor, k.split()[0], int(v[0])))
        # W2 (performance, no guards): does the next token reach S2 before S2 has reopened?  From S0's done: S2's
        # enable at its uq EN pin (the reopen, through the slow-reopen line if NOPEN > 1) against the request at its
        # uq D pin (steer, S1's uq, the merge XOR).  wait > 0: the request waits at a closed S2 (then S2's enable opens
        # and shuts again one latch later: the narrow pulse the owner's hard part 1 is about).
        ren = walk(Gw, stor, route, {done["ulink_a"]: 0}, True, {})[inpin(uq("ulink_c"), "EN")[0]]
        rq2 = min(walk(Gmin[e], stor, route, {done["ulink_a"]: 0}, False,
                       dict(MX, **{st["u1"]: {"I0"}, uq("ulink_b"): {"D"}})).get(uqD["ulink_c"], 1e9) for e in ("rise", "fall"))
        rep.append("  W2 (S2 reopen vs next request, no guard): enable at uq %d ps, request at uq D %d ps: %s %d ps" % (
            ren, rq2, "token WAITS" if ren > rq2 else "slack", abs(ren - rq2)))
        tsv.append("%s\t-\tW\tW2\t-\t%d" % (cor, int(rq2 - ren)))
        # W0 / W1 / W2g / C2 at the route's own chain length Lcur (sta2.py's docstring)
        def en_at(j, frm, cross):
            return walk(Gw, stor, route, {frm: 0}, True, cross).get(inpin(uq(j), "EN")[0])

        def req_at(j, frm, cross):
            return min(walk(Gmin[e], stor, route, {frm: 0}, False, cross).get(uqD[j], 1e9) for e in ("rise", "fall"))
        chainL = min(cs[e][Lcur] for e in ("rise", "fall"))
        # W1: from S2's done; S1 reopens through the merge's ack path; the token comes back through the chain, S0, steer
        MXA = {P + "umerge.uarb.ua2.u": {"I1"}, P + "umerge.ua1": {"I0"}}  # the ack path only (A0 -> A2 -> a1):
        # ... and not round the merge's own handshake (a1 -> up1 -> R0 -> uack -> A0): the walk stops at up1
        Gw_nl = {p_: [(z_, d_) for z_, d_ in lst if cellpin(z_)[0] != P + "umerge.up1"] for p_, lst in Gw.items()}
        ren1 = walk(Gw_nl, stor, route, {done["ulink_c"]: 0}, True, MXA).get(inpin(uq("ulink_b"), "EN")[0])
        s0q = min(walk(Gmin[e], stor, route, {uqD["ulink_a"]: 0}, False, {uq("ulink_a"): {"D"}, st["u1"]: {"I0"}}).get(uqD["ulink_b"], 1e9)
                  for e in ("rise", "fall"))
        w1 = GUARD_LO * (chainL + s0q) - GUARD_HI * ren1
        # W0: from S1's done; S0 reopens through the steer's ack; the token goes through the merge, S2 and the chain
        ren0 = en_at("ulink_a", done["ulink_b"], {})
        s2d = min(walk(Gmin[e], stor, route, {done["ulink_b"]: 0}, False, dict(MX, **{uq("ulink_c"): {"D"}})).get(done["ulink_c"], 1e9)
                  for e in ("rise", "fall"))
        w0 = GUARD_LO * (s2d + chainL) - GUARD_HI * ren0
        w2g = GUARD_LO * rq2 - GUARD_HI * ren
        # C2: the ack (S0's done) at S2's ux / uz, earliest, against done_c there, latest
        s2c = [c for c in (P + "ulink_c.ctl.ux", P + "ulink_c.ctl.slow_reopen.uz") if c in route.cells]
        ackp = [p for c in s2c for p in (inpin(c, "I1") if c.endswith(".ux") else inpin(c, "I2"))]
        dcp = [p for c in s2c for p in (inpin(c, "I0") if c.endswith(".ux") else inpin(c, "I1"))]
        s0done = min(walk(Gmin[e], stor, route, {uqD["ulink_a"]: 0}, False, {uq("ulink_a"): {"D"}}).get(done["ulink_a"], 1e9) for e in ("rise", "fall"))
        ack_early = chainL + s0done + min(min(walk(Gmin[e], stor, route, {done["ulink_a"]: 0}, False, {}).get(p, 1e9) for p in ackp) for e in ("rise", "fall"))
        dc_late = max(walk(Gw, stor, route, {done["ulink_c"]: 0}, True, {}).get(p, -1) for p in dcp)
        c2 = GUARD_LO * ack_early - GUARD_HI * dc_late
        rep.append("  at the route's chain L = %d (chainpath %d ps):  W0 %+6d (trip %d / reopen %d)   W1 %+6d (trip %d / reopen %d)   "
                   "W2g %+6d   C2 %+6d (ack %d / done_c %d)   [ps, with guards; >= 0: no token waits there / the close delay is safe]"
                   % (Lcur, chainL, w0, s2d + chainL, ren0, w1, chainL + s0q, ren1, w2g, c2, ack_early, dc_late))
        for k_, v_ in (("W0", w0), ("W1", w1), ("W2g", w2g), ("C2", c2)):
            tsv.append("%s\tL%d\tW\t%s\t-\t%d" % (cor, Lcur, k_, int(v_)))
        # Hs: steer settled (outputs + feedback wire) before s moves (S0 reopens: done1 -> uack -> XNOR -> bit 64)
        st_set = walk(Gw, stor, route, {done["ulink_a"]: 0}, True, {st["u0"]: {"I0"}, st["u1"]: {"I0"}})
        settle = max(st_set[o] + max(d for z, d in Gw[o] if cellpin(z)[0] == cellpin(o)[0]) for o in st_o)
        smove = min(walk(Gopen[e], stor, route, {done["ulink_a"]: 0}, False,
                         dict({st["u1"]: {"I0"}, uq("ulink_b"): {"D"}}, **{c: {"EN"} for c in bit64})).get(p, 1e9)
                    for e in ("rise", "fall") for p in st_s)
        hs = GUARD_LO * smove - GUARD_HI * settle
        rep.append("  Hs (steer settles before s moves): %+6d ps with guards (settled %d, s moves %d)" % (hs, settle, smove))
        tsv.append("%s\t-\tH\tHs\t-\t%d" % (cor, int(hs)))
    if Lbest:
        Ls = [v for v in Lbest.values() if v]
        rep.append("L_size %s   (shortest L clean at %s)" % (max(Ls) if len(Ls) == len(Lbest) else "NONE",
                                                         ", ".join("%s %s" % kv for kv in Lbest.items())))
    if Lflow:
        Fs = [Lflow[c] for c in ("s020", "s031") if c in Lflow]
        rep.append("L_flow %s   (diagnostic, the flow's guard forms at s020 / s031: %s)" % (
            max(Fs) if Fs and all(Fs) else "NONE", ", ".join("%s %s" % kv for kv in Lflow.items())))
    (out / "sta.txt").write_text("\n".join(rep) + "\n")
    (out / "sta.tsv").write_text("corner\tL\tcheck\tlaunch\tedge\tmargin_ps\n" + "\n".join(tsv) + "\n")
    print("\n".join(rep))


if __name__ == "__main__":
    main()
