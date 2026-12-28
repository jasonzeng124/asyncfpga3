"""The sink-class split (flow v29; research/data/tripfuse, "Sink-class split"; adopted from BDC_TRIP_SPLIT=3, whose
modes 1 / 2 are gone): under trip fusion a region has one matched delay, its longest member path, so a short
loop-carried output fused with a long chain waits for the chain every trip.  The split keeps members whose results end
in different kinds of sink -- S (a steer's or a mux's select), C (a steer's data, a mux or merge data input), O
(anything else) -- out of one region, except where one kind reads another's result inside the region (a read component
takes its lowest kind); a read by an O member does not join a component."""
import pytest

from test_fusion_sharing import F, N
from test_trip_fusion import B
import emit


@pytest.fixture
def trip(monkeypatch):
    monkeypatch.setattr(emit, "TRIP_FUSE", True)
    monkeypatch.setattr(emit, "RING_FUSE", True)
    monkeypatch.setattr(emit, "RING_FUSE_MAX", 64)
    monkeypatch.setattr(emit, "SIBLING_FUSE", True)


def _vc(g):
    vc = {}
    for i, n in enumerate(g.nodes):
        for o in n.operands:
            vc.setdefault(o, []).append(i)
    return vc


def _regions(plan):
    return sorted(sorted(r.node_ids) for r in plan.anchor_region.values())


def countloop():
    """i' = i + 1; t = i' < n (the exit test, a steer's select); s' = (s + i') ^ a (the accumulator, a steer's data).
    s's chain reads i' (the test's kind) through a fork, so the two kinds are one read component."""
    return F([
        B("addi", ["i", "one"], ["i1"]),                 # 0  i'          S (reaches the test)
        B("fork", ["i1"], ["i1a", "i1b", "i1c"]),        # 1
        B("cmpi", ["i1a", "n"], ["t"]),                  # 2  test        S
        B("fork", ["t"], ["t0", "t1"]),                  # 3
        B("addi", ["s", "i1b"], ["u"]),                  # 4  s + i'      C, reads i'
        B("xori", ["u", "a"], ["s1"]),                   # 5  ^ a         C
        B("cond_br", ["t0", "s1"], ["sT", "sF"]),        # 6  s steered by the test
        B("cond_br", ["t1", "i1c"], ["iT", "iF"]),       # 7  i' steered by the test
        N("sink", ["sT"]), N("sink", ["sF"]), N("sink", ["iT"]), N("sink", ["iF"]),
    ])


def test_kinds_that_read_each_other_are_one_component():
    g = countloop()
    assert emit._sink_classes(g.nodes, {0, 2, 4, 5}, _vc(g)) == {0: 0, 2: 0, 4: 0, 5: 0}


def test_kinds_that_read_each_other_stay_one_region(trip):
    plan = emit.compute_fusion(countloop(), forks=True, max_nodes=64)
    assert _regions(plan) == [[0, 2, 4, 5]]


def test_no_split_under_the_base_fusion(monkeypatch):
    """_base_fusion runs compute_fusion with TRIP_FUSE off: the split must not be consulted there."""
    monkeypatch.setattr(emit, "TRIP_FUSE", False)

    def boom(*a):
        raise AssertionError("_sink_classes called under the base fusion")
    monkeypatch.setattr(emit, "_sink_classes", boom)
    emit.compute_fusion(countloop(), forks=True, max_nodes=4)


def test_union_refuses_across_classes():
    uf = emit._UnionFind([0, 1, 2], cls={0: 0, 1: 0, 2: 1})
    assert uf.union_if(0, 1, 64)
    assert not uf.union_if(0, 2, 64)
    assert uf.find(2) == 2


def independent():
    """The test (S) and an accumulator (C) that share no member: they are split."""
    return F([
        B("addi", ["i", "one"], ["i1"]),                 # 0  S
        B("fork", ["i1"], ["i1a", "i1b"]),               # 1
        B("cmpi", ["i1a", "n"], ["t"]),                  # 2  S
        B("fork", ["t"], ["t0", "t1"]),                  # 3
        B("addi", ["s", "k"], ["u"]),                    # 4  C (reads nothing of the test's)
        B("xori", ["u", "a"], ["s1"]),                   # 5  C
        B("fork", ["n"], ["n0"]),                        # 6
        B("cond_br", ["t0", "s1"], ["sT", "sF"]),        # 7
        B("cond_br", ["t1", "i1b"], ["iT", "iF"]),       # 8
        N("sink", ["sT"]), N("sink", ["sF"]), N("sink", ["iT"]), N("sink", ["iF"]),
    ])


def test_independent_kinds_are_split():
    g = independent()
    assert emit._sink_classes(g.nodes, {0, 2, 4, 5}, _vc(g)) == {0: 0, 2: 0, 4: 1, 5: 1}


def offcycle():
    """countloop()'s graph, but the chain reading i' ends in a store's value (O), not a steer: a read by an O member
    does not join the components, so the chain is split off (the former mode 2 kept it)."""
    return F([
        B("addi", ["i", "one"], ["i1"]),                 # 0  S
        B("fork", ["i1"], ["i1a", "i1b", "i1c"]),        # 1
        B("cmpi", ["i1a", "n"], ["t"]),                  # 2  S
        B("addi", ["s", "i1b"], ["u"]),                  # 3  O (reads i')
        B("xori", ["u", "a"], ["w"]),                    # 4  O
        B("store", ["w", "addr"], ["wd", "wa"]),         # 5
        B("cond_br", ["t", "i1c"], ["iT", "iF"]),        # 6
        N("sink", ["iT"]), N("sink", ["iF"]), N("sink", ["wd"]), N("sink", ["wa"]),
    ])


def test_offcycle_readers_are_split_off(trip):
    plan = emit.compute_fusion(offcycle(), forks=True, max_nodes=64)
    assert _regions(plan) == [[0, 2], [3, 4]]
