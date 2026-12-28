#!/usr/bin/env python3
"""test_mux_legs.py -- a mux with ONE REQUEST LINE PER INPUT (rtl/bd_mux.v, bdc/emit.py emit_muxn; 2026-12-23) on a
synthetic routed graph: tighten.request_sites() finds one site per leg (<cell>.uleg<k>, the sizing knob) and
site_peers() gives each leg the MUX's data outputs (site_cell) -- not the other legs' lines or anchors, not the joins
that feed any leg's anchor, not the OR behind the lines, not another input's acknowledge (other_leg_outs); the leg's
own acknowledge and a bdc_muxn's index decode (behind its bd_c2 join) stay peers exactly as they are of the one-line
cell's site.
Negative controls: with the cell taken to be the leg itself (what the code did before site_cell), a leg has no peers
and rule A would print "nothing inside ... to wait for" and never size the line; with other_leg_outs empty (the first
version of this patch), another input's acknowledge is a peer of the leg -- on a routed design rule A' then finds no
common source for it and refuses the leg on the consumer's acknowledge path (every A'm mux row of collatz and
if_loop_3 disappeared, 12-23 20:1xZ).  The tests check that both fail so."""
import pathlib, sys
from collections import defaultdict

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.argv = [sys.argv[0], "/nonexistent.sdf"]
import tighten as T                                                     # noqa: E402

M = "top.udut.umux3"


def graph(n=2, lens=(2, 3)):
    e = defaultdict(list)

    def arc(a, b, w=100):
        e[a].append((b, w))

    def lut(inst, ins, out="O6", w=100):
        for i in ins:
            arc(f"{inst}/{i}", f"{inst}/{out}", w)
        return f"{inst}/{out}"
    # upstream links: C node and latch of the select and of each input (outside the cell)
    sel_c, sel_q = "top.udut.ulink_s.ctl.u.u/O6", "top.udut.ulink_s.lat.odd.u/O6"
    for k in ["s"] + list(range(n)):                     # each link's C node is storage: its own feedback loop
        cn = f"top.udut.ulink_{k if k == 's' else 'i%d' % k}.ctl.u.u"
        arc(f"{cn}/O6", f"{cn}/A6"); arc(f"{cn}/A6", f"{cn}/O6")
    heads, tails, chains = {}, {}, {}
    for k in range(n):
        c, q = f"top.udut.ulink_i{k}.ctl.u.u/O6", f"top.udut.ulink_i{k}.lat.odd.u/O6"
        # the join j_k = C(in_k_req, ctl_req . (s == k)): a LUT with its own feedback (storage)
        if n == 2:
            j = lut(f"{M}.uj{k}", ["A1", "A2", "A3", "A4"])
            arc(c, f"{M}.uj{k}/A1"); arc(sel_c, f"{M}.uj{k}/A2"); arc(sel_q, f"{M}.uj{k}/A3")
            arc(j, f"{M}.uj{k}/A4")
        else:                                            # bdc_muxn: decode LUT sel[k] -> bd_c2 uj<k>.u
            d = lut(f"{M}.$abc$dec{k}", ["A1", "A2"])
            arc(sel_c, f"{M}.$abc$dec{k}/A1"); arc(sel_q, f"{M}.$abc$dec{k}/A2")
            j = lut(f"{M}.uj{k}.u", ["A1", "A2", "A3"])
            arc(c, f"{M}.uj{k}.u/A1"); arc(d, f"{M}.uj{k}.u/A2"); arc(j, f"{M}.uj{k}.u/A3")
        # leg k: anchor, line
        a = lut(f"{M}.uleg{k}.uor", ["A1"]); arc(j, f"{M}.uleg{k}.uor/A1")
        prev, links = a, []
        for i in range(lens[k]):
            g = f"{M}.uleg{k}.udly.chain.g[{i}].u"
            arc(prev, f"{g}/A1"); prev = lut(g, ["A1"]); links.append(g)
        heads[k], tails[k], chains[k] = f"{M}.uleg{k}.udly.chain.g[0].u/A1", prev, links
        # the data: the input's latch into the data mux
        arc(q, f"{M}.udat.pair[0].u/A{2 + k}")
    # the OR behind the lines, z_req to the consumer, whose acknowledge comes back to the ack C-elements
    z = lut(f"{M}.uzor", [f"A{k + 1}" for k in range(n)])
    for k in range(n):
        arc(tails[k], f"{M}.uzor/A{k + 1}")
    arc(z, "top.udut.ucons.ctl.u.u/A1")
    cons = lut("top.udut.ucons.ctl.u.u", ["A1", "A2"]); arc(cons, "top.udut.ucons.ctl.u.u/A2")
    for k in range(n):
        ak = lut(f"{M}.ua{k}.u", ["A1", "A2", "A3"])
        arc(cons, f"{M}.ua{k}.u/A1"); arc(f"{M}.uj{k}/O6" if n == 2 else f"{M}.uj{k}.u/O6", f"{M}.ua{k}.u/A2")
        arc(ak, f"{M}.ua{k}.u/A3")
    # the data mux: select + both inputs -> z_data, to the consumer's latch
    dm = lut(f"{M}.udat.pair[0].u", ["A1"] + [f"A{2 + k}" for k in range(n)])
    arc(sel_q, f"{M}.udat.pair[0].u/A1")
    arc(dm, "top.udut.ucons.lat.odd.u/A1")
    return e, heads, tails, chains


def sites_and_peers(n=2, lens=(2, 3)):
    e, heads, tails, chains = graph(n, lens)
    stops = T.storage_nodes(e)
    back = T.back_map(e)
    got = {}
    for parent, head, tail, links in T.request_sites(e, back, T.find_chains(e)):
        got[parent] = (head, tail, links, set(T.site_peers(e, stops, parent, head, tail, links)))
    return got, heads, tails, chains


def test_one_site_per_leg():
    got, heads, tails, chains = sites_and_peers()
    assert set(got) == {M + ".uleg0", M + ".uleg1"}, sorted(got)
    for k in range(2):
        head, tail, links, _ = got[f"{M}.uleg{k}"]
        assert (head, tail, links) == (heads[k], tails[k], chains[k]), (k, head, tail, links)
    assert T.macro("top.udut.umux3.uleg1") == "BD_SZ_TOP_UDUT_UMUX3_ULEG1"


# The leg's own acknowledge C-element stays a peer, as at the one-line cell (the consumer's C node stops
# downstream_of's walk; it is one LUT from its join, so it never binds a line); another input's is not.
DATA = {M + ".udat.pair[0].u/O6"}


def ack(k):
    return {f"{M}.ua{k}.u/O6"}


def test_leg_peers_are_the_data_mux():
    got, _, _, _ = sites_and_peers()
    for k in range(2):
        peers = got[f"{M}.uleg{k}"][3]
        assert peers == DATA | ack(k), (k, sorted(peers))


def test_muxn_other_legs_are_not_peers():
    got, _, _, _ = sites_and_peers(n=3, lens=(1, 4, 2))
    assert set(got) == {f"{M}.uleg{k}" for k in range(3)}, sorted(got)
    # a bdc_muxn's index decode sits behind its join (a bd_c2: storage), so it stays a peer of every leg exactly as it
    # is of the one-line cell's site (one LUT from the select: the data mux, also from the select, is later)
    decs = {f"{M}.$abc$dec{k}/O6" for k in range(3)}
    for k in range(3):
        peers = got[f"{M}.uleg{k}"][3]
        assert peers == DATA | ack(k) | decs, (k, sorted(peers))
        assert not any(".uleg" in p or ".uzor" in p for p in peers), sorted(peers)


def test_zero_length_leg():
    got, heads, tails, chains = sites_and_peers(lens=(0, 3))   # bd_delay N=0: no chain, the site is the anchor
    head, tail, links, peers = got[M + ".uleg0"]
    assert links == [] and tail == M + ".uleg0.uor/O6", (head, tail, links)
    assert peers == DATA | ack(0), sorted(peers)


def test_leg_launches():
    e, heads, tails, chains = graph(n=3, lens=(1, 4, 2))
    stops = T.storage_nodes(e)
    sel_c = "top.udut.ulink_s.ctl.u.u/O6"
    assert sel_c in stops
    for k in range(3):
        f = T.leg_launch_filter(e, stops, f"{M}.uleg{k}", heads[k])
        assert f(sel_c), k                                          # the select's link: every leg
        for j in range(3):
            assert f(f"top.udut.ulink_i{j}.ctl.u.u/O6") == (j == k), (k, j)   # input j's link: leg j only
    assert T.leg_launch_filter(e, stops, M, heads[0]) is None       # not a leg: every launch, as before


def test_other_leg_outs():
    e, heads, tails, chains = graph(n=3, lens=(1, 4, 2))
    stops = T.storage_nodes(e)
    for k in range(3):
        own, other = T.leg_joins(e, stops, f"{M}.uleg{k}", heads[k])
        assert own == {f"{M}.uj{k}.u/O6"}, (k, own)
        assert other == {f"{M}.uj{j}.u/O6" for j in range(3) if j != k}, (k, other)
        xo = T.other_leg_outs(e, stops, f"{M}.uleg{k}", heads[k])
        assert set().union(*(ack(j) for j in range(3) if j != k)) <= xo, (k, sorted(xo))
        assert not (xo & (DATA | ack(k))), (k, sorted(xo))
    assert T.other_leg_outs(e, stops, M, heads[0]) == set()          # not a leg: nothing removed, as before


def test_negative_control_other_acks_without_the_filter():
    real = T.other_leg_outs
    try:
        T.other_leg_outs = lambda *a: set()           # the first version of this patch
        got, _, _, _ = sites_and_peers()
    finally:
        T.other_leg_outs = real
    assert got[M + ".uleg1"][3] == DATA | ack(0) | ack(1), sorted(got[M + ".uleg1"][3])


def test_negative_control_leg_as_cell_has_no_peers():
    real = T.site_cell
    try:
        T.site_cell = lambda p: p                     # the pre-2026-12-23 behaviour: the site's parent is the cell
        got, _, _, _ = sites_and_peers()
    finally:
        T.site_cell = real
    assert all(not v[3] for v in got.values()), {k: sorted(v[3]) for k, v in got.items()}



# A request walk of leg k's token must pass leg k (tighten.leg_request_graph): from the select's link, which both legs
# share, the uncut graph's earliest path to anything behind the OR takes the SHORTER leg.  Rule A'j asks that the
# capture event's path cross the leg's own tail; with the uncut walk it never did at the long leg (collatz umux2.uleg1).
SEL_C = "top.udut.ulink_s.ctl.u.u/O6"
CONS = "top.udut.ucons.ctl.u.u/A1"


def earliest_path(e, src, dst):
    import heapq
    best, prev, q = {src: 0}, {}, [(0, src)]
    while q:
        t, u = heapq.heappop(q)
        if t > best.get(u, t):
            continue
        for d, w in e.get(u, ()):
            if d not in best or t + w < best[d]:
                best[d], prev[d] = t + w, u
                heapq.heappush(q, (t + w, d))
    path, n = [dst], dst
    while n != src:
        n = prev[n]
        path.append(n)
    return path[::-1]


def test_leg_request_graph():
    e, heads, tails, chains = graph(2, (1, 5))
    for k in range(2):
        g = T.leg_request_graph(e, f"{M}.uleg{k}")
        assert tails[k] in earliest_path(g, SEL_C, CONS), k
        assert tails[1 - k] not in earliest_path(g, SEL_C, CONS), k
    assert T.leg_request_graph(e, "top.udut.uadd0") is e                 # not a leg: the graph itself
    assert T.leg_request_graph(e, M + ".uleg0")[SEL_C] == e[SEL_C]          # arcs out of the select untouched


def test_negative_control_uncut_walk_skips_the_long_leg():
    e, heads, tails, chains = graph(2, (1, 5))
    p = earliest_path(e, SEL_C, CONS)
    assert tails[1] not in p and tails[0] in p, p                          # the defect the cut removes

if __name__ == "__main__":
    for t in (test_one_site_per_leg, test_leg_peers_are_the_data_mux, test_muxn_other_legs_are_not_peers,
              test_zero_length_leg, test_leg_launches, test_other_leg_outs,
              test_negative_control_other_acks_without_the_filter, test_negative_control_leg_as_cell_has_no_peers,
              test_leg_request_graph, test_negative_control_uncut_walk_skips_the_long_leg):
        t()
        print("ok", t.__name__)
