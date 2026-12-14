"""Trip fusion (flow v29, adopted from BDC_TRIP_FUSE=1; research/data/tripfuse): with regions past a few ops, a region's own result can come back into it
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


# --- audit T262 (2026-12-13): bdc's program-order chain, the fallback, the cap by weight -----------------------------

def chain_mem(same_block=True):
    """A store S2 then a load L3 on one controller (program order S2 > L3).  Region {a, b}: a reads L3's data, b makes
    S2's data -- an unrolled trip's two copies in one region.  In one block bdc chains L3 behind S2's completion, so
    the region waits for L3, L3 for S2, S2 for the region (T262 tf7).  In different blocks there is no chain."""
    return F([
        B("addi", ["ldata", "y"], ["s"]),                         # 0 a: reads L3's data
        B("subi", ["x", "z"], ["d"]),                             # 1 b: makes S2's data
        B("store", ["q", "d"], ["sa", "sd"]),                     # 2 S2
        B("load", ["r", "lm"], ["lad", "ldata"], bb=1 if same_block else 2),   # 3 L3
        B("mem_controller", ["mem", "go", "sa", "sd", "lad", "end"], ["lm", "done"]),   # 4
        N("sink", ["s"]), N("sink", ["done"]),                    # 5 6
    ])


def _bbs(g):
    for n in g.nodes:                      # _bb reads handshake.bb's .value, as the MLIR attribute objects carry it
        if "handshake.bb" in n.attrs:
            n.attrs["handshake.bb"] = type("A", (), {"value": n.attrs["handshake.bb"]})()
    return g


def test_mem_chain_links_an_access_to_the_next_one_of_its_block():
    assert emit._mem_chain_succ(_bbs(chain_mem(True)).nodes) == {2: [3]}
    assert emit._mem_chain_succ(_bbs(chain_mem(False)).nodes) == {}


def test_a_region_waiting_on_a_later_load_through_the_chain_is_a_deadlock():
    for same, want in ((True, True), (False, False)):
        g = _bbs(chain_mem(same))
        vp, vc = _maps(g)
        bad = emit._fusion_deadlocks(g.nodes, _merged([0, 1]), vp, vc, {}, {})
        assert bool(bad) == want
        if want:
            assert 2 in bad[0][1] and 3 in bad[0][1]          # through S2 and L3


def sibling_chain():
    """A fork feeds a (which also reads L3's data) and b (which makes S2's data): the sibling merge would put the two
    copies in one region, which then waits for L3 before giving S2 its data -- through the chain, a deadlock."""
    return _bbs(F([
        B("addi", ["w", "w"], ["v"]),                             # 0 the fork's producer
        B("fork", ["v"], ["v0", "v1"]),                           # 1
        B("addi", ["ldata", "v0"], ["s"]),                        # 2 a
        B("subi", ["v1", "z"], ["d"]),                            # 3 b
        B("store", ["q", "d"], ["sa", "sd"]),                     # 4 S2
        B("load", ["r", "lm"], ["lad", "ldata"]),                 # 5 L3
        B("mem_controller", ["mem", "go", "sa", "sd", "lad", "end"], ["lm", "done"]),   # 6
        N("sink", ["s"]), N("sink", ["done"]),
    ]))


def test_the_merges_see_the_chain_and_keep_the_copies_apart(trip):
    plan = emit.compute_fusion(sibling_chain(), forks=True)
    assert plan.trip is True
    assert not any({2, 3} <= set(r.node_ids) for r in plan.anchor_region.values())


def test_the_merges_join_the_copies_without_the_chain(trip, monkeypatch):
    """The same graph with the chain hidden: a and b become one region (so the test above can fail)."""
    monkeypatch.setattr(emit, "_mem_chain_succ", lambda nodes: {})
    monkeypatch.setattr(emit, "_fusion_deadlocks", lambda *a: [])
    plan = emit.compute_fusion(sibling_chain(), forks=True)
    assert any({2, 3} <= set(r.node_ids) for r in plan.anchor_region.values())


def test_a_region_that_would_wait_on_itself_falls_back_to_base_fusion(trip, monkeypatch, capsys):
    """Whatever the merges let through, the last check's answer is a fallback, not a refusal: the function is fused
    as the base fusion, as before flow v29 (two_forks: no region of 3 at the base caps), and the build says so."""
    real = emit._fusion_deadlocks
    monkeypatch.setattr(emit, "_fusion_deadlocks",
                        lambda nodes, uf, *a: [(0, [0, 2, 4, 0])] if emit.TRIP_FUSE else real(nodes, uf, *a))
    before = {k: getattr(emit, k) for k in emit._BASE_KNOBS}
    plan = emit.compute_fusion(two_forks(), forks=True, max_nodes=64)
    assert {k: getattr(emit, k) for k in emit._BASE_KNOBS} == before          # the module's knobs restored
    assert plan.trip is False
    assert "this function is fused as the base fusion" in capsys.readouterr().err
    assert all(len(r.node_ids) < 3 for r in plan.anchor_region.values())
