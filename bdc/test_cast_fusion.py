"""Cast fusion (on since flow v29 with trip fusion; research/data/tripfuse): a width cast between fused ops joins the region instead of
cutting it; a cast with no fused neighbour stays the pass-through it was; a cast weighs 0 against the size cap; the
fused lowering is a slice / extension of the operand.  The negative control on a real kernel is in the README
(BDC_TRIP_FUSE_NEGCTL=1: a fused trunci one bit off, which the RTL check against the C must FAIL)."""
import pytest

from test_fusion_sharing import F, N
import emit


def B(op, operands=(), results=(), bb=1, **attrs):
    attrs["handshake.bb"] = bb
    return N(op, operands, results, attrs=attrs)


@pytest.fixture
def cast_fuse(monkeypatch):
    monkeypatch.setattr(emit, "CAST_FUSE", True)
    monkeypatch.setattr(emit, "FUSABLE_OPS", emit.FUSABLE_OPS | set(emit.CAST_OPS))
    for op in emit.CAST_OPS:
        monkeypatch.setitem(emit._FUSABLE_CHANS, op, {"a": 0})


def chain():
    """addi -> trunci -> andi -> cond_br: the parity test of a predicated collatz copy."""
    return F([
        B("addi", ["x", "y"], ["s"]),
        B("trunci", ["s"], ["t"]),
        B("andi", ["t", "m"], ["p"]),
        B("cond_br", ["p", "z"], ["a", "b"]),
        N("sink", ["a"]), N("sink", ["b"]),
    ])


def test_cast_cuts_the_region_with_cast_fusion_off(monkeypatch):
    """Cast fusion off (BDC_CAST_FUSE=0, or _base_fusion's settings): the cast ends the region."""
    monkeypatch.setattr(emit, "CAST_FUSE", False)
    monkeypatch.setattr(emit, "FUSABLE_OPS", emit.FUSABLE_OPS - set(emit.CAST_OPS))
    plan = emit.compute_fusion(chain(), forks=True, max_nodes=4)
    assert sorted(plan.anchor_region) == [0, 2]          # addi and andi apart: the cast is not fusable
    assert 1 not in plan.region_of


def test_cast_joins_the_region(cast_fuse):
    plan = emit.compute_fusion(chain(), forks=True, max_nodes=4)
    assert list(plan.anchor_region) == [2]
    assert plan.anchor_region[2].node_ids == [0, 1, 2]


def test_cast_weighs_nothing_against_the_cap(cast_fuse):
    plan = emit.compute_fusion(chain(), forks=True, max_nodes=2)
    assert list(plan.anchor_region) == [2]                # 2 ops + a cast fit a cap of 2


def test_lone_cast_stays_a_pass_through(cast_fuse):
    g = F([
        B("merge", ["x0", "t"], ["x"]),
        B("extui", ["x"], ["w"]),
        B("cond_br", ["c", "w"], ["t", "f"]),
        N("sink", ["f"]),
    ])
    plan = emit.compute_fusion(g, forks=True)
    assert not plan.anchor_region and 1 not in plan.skip


def test_fused_cast_expressions():
    ex, e, w = emit._fused_node_expr("trunci", 64, None, {"a": "x"}, "n1", out_width=1)
    assert e == "ca_n1[0:0]" and w == 1 and ex == ["    wire [63:0] ca_n1 = x;"]
    _, e, w = emit._fused_node_expr("extui", 8, None, {"a": "x"}, "n2", out_width=32)
    assert e == "{{24{1'b0}}, ca_n2}" and w == 32
    _, e, w = emit._fused_node_expr("extsi", 8, None, {"a": "8'h80"}, "n3", out_width=32)
    assert e == "{{24{ca_n3[7]}}, ca_n3}" and w == 32
    with pytest.raises(emit.EmitError):
        emit._fused_node_expr("trunci", 8, None, {"a": "x"}, "n4", out_width=16)
    with pytest.raises(emit.EmitError):
        emit._fused_node_expr("extui", 8, None, {"a": "x"}, "n5", out_width=8)
