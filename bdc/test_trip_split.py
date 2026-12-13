"""BDC_TRIP_SPLIT (research/data/tripfuse, "Sink-class split"): under BDC_TRIP_FUSE a region has one matched delay, its
longest member path, so a short loop-carried output fused with a long chain waits for the chain every trip.  The split
keeps members whose results end in different kinds of sink -- S (a steer's or a mux's select), C (a steer's data, a mux
or merge data input), O (anything else) -- out of one region."""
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


def countloop():
    """i' = i + 1; t = i' < n (the exit test, a steer's select); s' = (s + i) ^ a (the accumulator, a steer's data).
    i' is read by the test and by s's chain through a fork; s's chain also reads i through it.  Without the split the
    fork's readers all fuse with i' into one region, whose delay is s's chain's."""
    return F([
        B("addi", ["i", "one"], ["i1"]),                 # 0  i'          S (reaches the test)
        B("fork", ["i1"], ["i1a", "i1b", "i1c"]),        # 1
        B("cmpi", ["i1a", "n"], ["t"]),                  # 2  test        S
        B("fork", ["t"], ["t0", "t1"]),                  # 3
        B("addi", ["s", "i1b"], ["u"]),                  # 4  s + i'      C
        B("xori", ["u", "a"], ["s1"]),                   # 5  ^ a         C
        B("cond_br", ["t0", "s1"], ["sT", "sF"]),        # 6  s steered by the test
        B("cond_br", ["t1", "i1c"], ["iT", "iF"]),       # 7  i' steered by the test
        N("sink", ["sT"]), N("sink", ["sF"]), N("sink", ["iT"]), N("sink", ["iF"]),
    ])


def _regions(plan):
    return sorted(sorted(r.node_ids) for r in plan.anchor_region.values())


def test_classes():
    g = countloop()
    vc = {}
    for i, n in enumerate(g.nodes):
        for o in n.operands:
            vc.setdefault(o, []).append(i)
    assert emit._sink_classes(g.nodes, {0, 2, 4, 5}, vc) == {0: 0, 2: 0, 4: 1, 5: 1}


def test_without_the_split_one_region(trip):
    plan = emit.compute_fusion(countloop(), forks=True, max_nodes=64)
    assert _regions(plan) == [[0, 2, 4, 5]]


def test_split_keeps_the_test_apart_from_the_accumulator(trip, monkeypatch):
    monkeypatch.setattr(emit, "TRIP_SPLIT", True)
    plan = emit.compute_fusion(countloop(), forks=True, max_nodes=64)
    assert _regions(plan) == [[0, 2], [4, 5]]


def test_split_needs_trip_fuse(monkeypatch):
    """Under the base fusion (as _base_fusion runs it) the knob does nothing."""
    monkeypatch.setattr(emit, "TRIP_SPLIT", True)
    a = _regions(emit.compute_fusion(countloop(), forks=True, max_nodes=4))
    monkeypatch.setattr(emit, "TRIP_SPLIT", False)
    assert a == _regions(emit.compute_fusion(countloop(), forks=True, max_nodes=4))


def test_union_refuses_across_classes():
    uf = emit._UnionFind([0, 1, 2], cls={0: 0, 1: 0, 2: 1})
    assert uf.union_if(0, 1, 64)
    assert not uf.union_if(0, 2, 64)
    assert uf.find(2) == 2


def test_mode2_keeps_kinds_that_read_each_other(trip, monkeypatch):
    """BDC_TRIP_SPLIT=2: s's chain reads i' (the test's kind) through the fork, so the two kinds are one read
    component and stay one region; mode 1 splits them."""
    monkeypatch.setattr(emit, "TRIP_SPLIT", True)
    monkeypatch.setattr(emit, "TRIP_SPLIT_EDGE", True)
    plan = emit.compute_fusion(countloop(), forks=True, max_nodes=64)
    assert _regions(plan) == [[0, 2, 4, 5]]


def independent():
    """The test (S) and an accumulator (C) that share no member: mode 2 still splits them."""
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


def test_mode2_splits_independent_kinds(trip, monkeypatch):
    monkeypatch.setattr(emit, "TRIP_SPLIT", True)
    monkeypatch.setattr(emit, "TRIP_SPLIT_EDGE", True)
    vc = {}
    g = independent()
    for i, n in enumerate(g.nodes):
        for o in n.operands:
            vc.setdefault(o, []).append(i)
    assert emit._sink_classes(g.nodes, {0, 2, 4, 5}, vc) == {0: 0, 2: 0, 4: 1, 5: 1}


def offcycle():
    """countloop()'s graph, but the chain reading i' ends in a store's value (O), not a steer: =3 splits it off (a read
    by an O member does not join), =2 keeps it."""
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


@pytest.mark.parametrize("mode,want", [("2", [[0, 2, 3, 4]]), ("3", [[0, 2], [3, 4]])])
def test_mode3_splits_offcycle_readers(trip, monkeypatch, mode, want):
    monkeypatch.setattr(emit, "TRIP_SPLIT", True)
    monkeypatch.setattr(emit, "TRIP_SPLIT_EDGE", True)
    monkeypatch.setattr(emit, "TRIP_SPLIT_OFFCYCLE", mode == "3")
    plan = emit.compute_fusion(offcycle(), forks=True, max_nodes=64)
    assert _regions(plan) == want
