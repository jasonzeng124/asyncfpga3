"""BDC_TRIP_FUSE (research/data/tripfuse): with regions past a few ops, a region's own result can come back into it
through a fork that the ring merge left whole -- the region then waits on itself (ipow and sqrtsub hung in RTL with caps
64 + sibling fusion).  The ring merge now splits such forks (also when two of them each block the other), and
_fusion_deadlocks refuses any build that still has a same-firing cycle through a region.  It walks a mem_controller as
the station it is: a store's address does not reach a load's data."""
import pytest

from test_fusion_sharing import F, N
import emit


def B(op, operands=(), results=(), bb=1, **attrs):
    attrs["handshake.bb"] = bb
    return N(op, operands, results, attrs=attrs)


@pytest.fixture
def trip(monkeypatch):
    monkeypatch.setattr(emit, "TRIP_FUSE", True)
    monkeypatch.setattr(emit, "RING_FUSE", True)
    monkeypatch.setattr(emit, "RING_FUSE_MAX", 64)
    monkeypatch.setattr(emit, "SIBLING_FUSE", True)


def two_forks():
    """a -> F1 -> {b, c}; b -> F2 -> {c, out}.  Splitting F1 makes {a, b, c} one region, and then F2 feeds the region
    back from inside it; at F1's turn F2 is still whole, which (counted as outside) is a path back into the region."""
    return F([
        B("addi", ["x", "y"], ["s"]),            # 0 a
        B("fork", ["s"], ["s0", "s1"]),          # 1 F1
        B("subi", ["s0", "z"], ["d"]),           # 2 b
        B("fork", ["d"], ["d0", "d1"]),          # 3 F2
        B("andi", ["s1", "d0"], ["e"]),          # 4 c
        N("sink", ["d1"]),                       # 5
        N("sink", ["e"]),                        # 6
    ])


def _maps(g):
    vp = {r: i for i, n in enumerate(g.nodes) for r in n.results}
    vc = {}
    for i, n in enumerate(g.nodes):
        for o in n.operands:
            vc.setdefault(o, []).append(i)
    return vp, vc


def _merged(members):
    uf = emit._UnionFind(members)
    for m in members[1:]:
        uf.union_if(members[0], m, 64)
    return uf


def test_two_forks_back_into_one_region_are_both_split(trip):
    plan = emit.compute_fusion(two_forks(), forks=True, max_nodes=64)   # raises if a region waits on itself
    assert [r.node_ids for r in plan.anchor_region.values()] == [[0, 2, 4]]


def test_without_the_knob_the_region_is_refused():
    plan = emit.compute_fusion(two_forks(), forks=True, max_nodes=4)
    assert all(len(r.node_ids) < 3 for r in plan.anchor_region.values())


def test_a_whole_fork_back_into_its_region_is_a_deadlock():
    """The negative control: the same region with F2 left whole must be caught."""
    g = two_forks()
    vp, vc = _maps(g)
    bad = emit._fusion_deadlocks(g.nodes, _merged([0, 2, 4]), vp, vc, {}, {1: []})
    assert bad and bad[0][1][-1] in (0, 2, 4) and 3 in bad[0][1]
    assert emit._fusion_deadlocks(g.nodes, _merged([0, 2, 4]), vp, vc, {}, {1: [], 3: ["d1"]}) == []


def mem(load_addr_from_region):
    """Region {a, b}: a feeds a store (address and data); b reads a load's data.  The load's address comes from
    outside, or (load_addr_from_region) from a -- a true same-firing cycle."""
    la = "s2" if load_addr_from_region else "q"
    return F([
        B("addi", ["x", "y"], ["s"]),                         # 0 a
        B("fork", ["s"], ["s0", "s1", "s2"]),                 # 1
        B("store", ["s0", "s1"], ["sa", "sd"]),               # 2
        B("load", [la, "lm"], ["lad", "ldata"]),              # 3
        B("mem_controller", ["mem", "sa", "sd", "lad"], ["lm", "done"]),   # 4
        B("subi", ["ldata", "z"], ["e"]),                     # 5 b
        N("sink", ["e"]), N("sink", ["done"]),                # 6 7
    ] + ([] if load_addr_from_region else [N("sink", ["s2"])]))


def test_a_store_does_not_reach_a_loads_data():
    g = mem(False)
    vp, vc = _maps(g)
    assert emit._fusion_deadlocks(g.nodes, _merged([0, 5]), vp, vc, {1: 0}, {}) == []
    succ = emit._same_firing_succ(g.nodes, vc)
    assert succ[4] == [7] and succ[2] == [4, 4] and 5 in succ[3]


def test_a_regions_own_load_round_trip_is_a_deadlock():
    g = mem(True)
    vp, vc = _maps(g)
    bad = emit._fusion_deadlocks(g.nodes, _merged([0, 5]), vp, vc, {1: 0}, {})
    assert bad and 3 in bad[0][1]
