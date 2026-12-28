#!/usr/bin/env python3
"""ackpath_route.py REPO CORNER_SDF [--link L --sender S1,S2 --uhold U --join J] -- formal A103, the route side.

For research's on-call ask of 2026-12-22 (if_loop_3's mux3, rule A'm through link n30's own acknowledge).  Reads one
corner SDF (research/tools/corner_sdf.py's output: one value per arc) through tighten.py's own graph (REPO's
cells/verify/tighten.py: routed_graph, Timing, the same false-arc cuts, side-arc pruning and stop set every rule uses)
and prints, at that corner:

 1. ACK-INTO-OWN-LATCH SCAN (the general question): every bd_link controller node whose acknowledge (its uack line's
    output, or the node itself when DACK = 0) reaches one of the link's OWN latch D pins without crossing a storage
    node.  Those are the links where an A'm / A' data walk from the node can come back through the sender's datapath
    on the ack, and where a race like uhold's has to be checked.  For each: the LUTs the ack net feeds on such a path.
    Every other link's ack reaches its own latch only through storage (upstream controllers), where it changes data
    only after it falls (rule H's walk).
 2. THE UHOLD RACE at --uhold (default if_loop_3's udivsi0.uhold): z_ack's rise must reach uhold's z_ack pin before
    the fall of joined it causes reaches uhold's joined pin.
      t_wire  = latest  z_ack source -> uhold's z_ack pin                         (one wire)
      t_loop  = max over the senders S of earliest(z_ack -> S's node) + earliest(S's node -> the join's node)
                + earliest(join node -> uhold's joined pin)              (the join falls only when every request has)
      margin  = GUARD_LO * t_loop - GUARD_HI * t_wire  (skew.py's residual guards: the early side may run GUARD_LO of
                its delay, the late side GUARD_HI)
    Earliest walks use every arc (early_any): the loop mixes polarities.
 3. RULE H AT --link, as tighten.py computes it (enable reach t_en, earliest disturbance t_d, req_guard), and the
    earliest arrival at the link's D pins through the uack line and uhold alone (the zeroing path of the falling half).
Untrusted: Python over the SDF, no Lean.
"""
import argparse, importlib, math, pathlib, re, sys

ap = argparse.ArgumentParser()
ap.add_argument("repo")
ap.add_argument("sdf")
ap.add_argument("--top", default="bridge_i.udut.")
ap.add_argument("--link", default="ulink_n30")
ap.add_argument("--senders", default="ulink_n27,ulink_n28.many.stage[1].u")
ap.add_argument("--uhold", default="udivsi0.uhold")
ap.add_argument("--join", default="udivsi0.ujoin")
ap.add_argument("--peers", default="umux3.udat.", help="section 4: an instance prefix whose LUT output pins are timed "
                "(default: if_loop_3's mux3 data outputs)")
ap.add_argument("--peer-pins", default="", help="section 4 instead: these input pins (comma list, relative to --top), "
                "e.g. a branch's select pins (prime's rule E rows)")
args = ap.parse_args()
sys.path.insert(0, str(pathlib.Path(args.repo) / "cells" / "verify"))
T = importlib.import_module("tighten")
skew = importlib.import_module("skew")
P = args.top

edges, back, stops = T.routed_graph(pathlib.Path(args.sdf))
timing = T.Timing(edges, stops)
inst = lambda pin: T.pin_split(pin)[0]
chains = T.find_chains(edges)


def node_of(link):
    """The controller node (C node output pin) of a bd_link instance prefix."""
    c = [s for s in stops if inst(s).startswith(P + link + ".ctl.") and T.latch_enables(edges, s)]
    assert len(c) == 1, (link, c)
    return c[0]


def ack_source(ctl):
    """The pin that drives the link's ack_in: its uack line's tail output, or the node itself (DACK = 0)."""
    base = inst(ctl).split(".ctl.")[0] + ".uack"
    if base in chains:
        head, tail = T.chain_endpoints(edges, back, chains[base])
        return tail, base, len(chains[base])
    return ctl, None, 0


def own_d_pins(ctl):
    en_pins = {p for p, _ in T.latch_enables(edges, ctl)}
    insts = {inst(p) for p in en_pins}
    return T.latch_data_pins(back, insts, en_pins), en_pins


# 1. the scan
print("1. links whose own acknowledge reaches their own latch D pins without crossing storage")
ctls = sorted(s for s in stops if T.latch_enables(edges, s) and ".ctl." in inst(s))
hits = []
for ctl in ctls:
    src, base, n = ack_source(ctl)
    d_pins, _ = own_d_pins(ctl)
    if not d_pins:
        continue
    reach = T.walk(edges, src, stops, False)                 # combinational: stops are not expanded
    got = [d for d in d_pins if d in reach]
    if not got:
        continue
    # the LUTs the ack net feeds that lie on a path to those D pins
    entry = sorted({inst(dst) for dst, _ in edges.get(src, ())
                    if any(d in T.walk(edges, dst, stops, False) for d in got[:4])})
    hits.append((ctl, len(got), len(d_pins), entry, min(reach[d] for d in got)))
for ctl, ng, nd, entry, t in hits:
    print("   %-60s %3d / %3d D pins, earliest %6d ps after the ack; ack enters through %s"
          % (inst(ctl).replace(P, ""), ng, nd, t, ", ".join(e.replace(P, "") for e in entry[:6])))
print("   %d of %d link controllers" % (len(hits), len(ctls)))

# 2. the uhold race
ctl = node_of(args.link)
zsrc, zbase, zn = ack_source(ctl)
U = P + args.uhold
upins = sorted({dst for src, lst in edges.items() for dst, _ in lst if inst(dst) == U and not T.is_output(dst)})
late_z = timing.late(zsrc)
zpin = [p for p in upins if p in late_z]
jnode = [s for s in stops if inst(s).startswith(P + args.join)]
jtop = [s for s in jnode if any(inst(dst) == U for dst, _ in edges.get(s, ()))]
assert len(zpin) == 1 and len(jtop) == 1, (zpin, jtop, upins)
zpin, jtop = zpin[0], jtop[0]
jpin = [p for p in upins if p != zpin and p in timing.early_any(jtop)]
assert len(jpin) == 1, jpin
jpin = jpin[0]
t_wire = late_z[zpin]
t_wire_e = timing.early_any(zsrc)[zpin]
print("\n2. the uhold race at %s  (corner SDF %s)" % (U.replace(P, ""), args.sdf))
print("   z_ack source %s%s" % (zsrc.replace(P, ""), " (uack line, %d links)" % zn if zbase else ""))
print("   wire  z_ack -> %-40s late %6d ps (early %d)" % (zpin.replace(P, ""), t_wire, t_wire_e))
legs = []
for s in args.senders.split(","):
    c = node_of(s)
    a1 = timing.early_any(zsrc).get(c)
    a2 = timing.early_any(c).get(jtop)
    # through a two-level C-tree the request may cross an inner C node first
    if a2 is None:
        inner = [x for x in jnode if x != jtop and x in timing.early_any(c)]
        a2 = min(timing.early_any(c)[x] + timing.early_any(x).get(jtop, math.inf) for x in inner)
    legs.append((s, c, a1, a2))
    print("   loop  z_ack -> %-48s %6s ps, -> the join node %6s ps" % (inst(c).replace(P, ""), a1, a2))
a3 = timing.early_any(jtop)[jpin]
t_loop = max(a1 + a2 for _, _, a1, a2 in legs) + a3
t_loop_one = min(a1 + a2 for _, _, a1, a2 in legs) + a3
print("   join node %s -> %s early %d ps" % (jtop.replace(P, ""), jpin.replace(P, ""), a3))
print("   t_loop (joined falls after BOTH requests) %d ps; through the faster sender alone %d ps" % (t_loop, t_loop_one))
m = skew.GUARD_LO * t_loop - skew.GUARD_HI * t_wire
m1 = skew.GUARD_LO * t_loop_one - skew.GUARD_HI * t_wire
print("   UHOLD margin = %.3f * %d - %.3f * %d = %+.0f ps   (faster sender alone: %+.0f ps)"
      % (skew.GUARD_LO, t_loop, skew.GUARD_HI, t_wire, m, m1))

# 3. rule H at the link
d_pins, en_pins = own_d_pins(ctl)
enables = T.latch_enables(edges, ctl)
t_en = max(d + max((a for _, a in edges.get(p, ())), default=0) for p, d in enables)
insts = {inst(p) for p in en_pins}
t_int, reached = T.earliest_disturbance(timing, ctl, d_pins, lambda p: inst(p) in insts, falls=True)
guard = T.req_guard(None, t_en)
fall = timing.early_fall(ctl)
t_uh = min((fall[d] for d in d_pins if d in fall), default=None)
print("\n3. rule H at %s: %d latch LUTs, %d D pins" % (args.link, len(insts), len(d_pins)))
print("   enable reach t_en %d ps; earliest disturbance %d ps; guard %d; margin %+d ps"
      % (t_en, t_int, guard, t_int - t_en - guard))
if t_uh is not None:
    print("   through the uack line and uhold alone (the falling half's zeroing path): %d ps, margin %+d ps"
          % (t_uh, t_uh - t_en - guard))
print("   uack line: %s links" % zn)

# 4. for scale: the latest data arrival at the mux's data outputs from the link's node, (a) as the walk sees it with
#    every arc, (b) with the link's own uack line cut (the exception), crossing the link's latch (its outputs are
#    storage) once.  Peers: the cell's data LUT outputs read from the link's latch (--peers prefix).
peers_pfx = P + args.peers
lat_out = sorted({s for s in stops if inst(s).startswith(P + args.link + ".lat.")})
if args.peer_pins:
    peers = sorted(P + x for x in args.peer_pins.split(","))
    peers_pfx = "the pins " + args.peer_pins + " "
else:
    peers = sorted({p for p in edges if T.is_output(p) and inst(p).startswith(peers_pfx)})
# the cut: the node's uack line (DACK > 0), or, when the node drives the ack itself (DACK = 0), its arcs into the
# uhold LUT and into the senders' controllers (the ack's branches into the sender; the request's branches stay)
cut_to = [P + args.uhold] + [P + x + ".ctl." for x in args.senders.split(",")]


def arrival(cut):
    e2 = dict(edges)
    if cut:
        if zbase:
            e2[ctl] = [(d, w) for d, w in edges[ctl] if not inst(d).startswith(P + args.link + ".uack")]
        else:
            e2[ctl] = [(d, w) for d, w in edges[ctl] if not any(inst(d) == c or inst(d).startswith(c) for c in cut_to)]
    first = T.walk(e2, ctl, stops, True)
    best = {}
    for p in peers:                                   # combinational from the node (the ack path), if any
        if p in first:
            best[p] = first[p]
    for q in lat_out:                                 # through the latch
        if q not in first:
            continue
        nxt = T.walk(e2, q, stops, True)
        for p in peers:
            if p in nxt:
                best[p] = max(best.get(p, 0), first[q] + nxt[p])
    # the D-pin side: a D pin reached from the node feeds the latch output one LUT arc later
    d_pins, _ = own_d_pins(ctl)
    for d in d_pins:
        if d in first:
            for o, w in edges.get(d, ()):
                if o in lat_out:
                    nxt = T.walk(e2, o, stops, True)
                    for p in peers:
                        if p in nxt:
                            best[p] = max(best.get(p, 0), first[d] + w + nxt[p])
    return max(best.values()) if best else None


print("\n4. latest data at %s* from %s's node: every arc %s ps; the node's %s cut %s ps"
      % (peers_pfx.replace(P, ""), args.link, arrival(False), "uack line" if zbase else "ack branches into the sender",
         arrival(True)))
