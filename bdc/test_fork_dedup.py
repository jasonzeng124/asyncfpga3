"""BDC_FORK_DEDUP (bdc/emit.py; research/data/tripfuse/README.md "Fork dedup"): a fused region that reads several
outputs of ONE fork reads one channel instead.  fork_dedup_rewrite splits such a fork into F -> [..., v] and
F' = fork v -> the k outputs, which _absorb_forks then takes into the region; compute_fusion's late pass absorbs a
fork whose whole fanout only became one region in _ring_merge.  Emitted the flow's way (bdc/auto.py, then emit.py
under the flow's knobs; trip fusion and the sink-class split are the code since flow v29), on the fixtures the change
was measured on (measured under the arm, BDC_TRIP_FUSE=1 without the split; the counts below are v29's)."""
import os
import re
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
FX = os.path.join(HERE, "..", "cloud", "fixtures")
ARM = dict(BDC_AUTO="1", BDC_AUTO_REWRITES="0", BDC_MEM_FASTFALL="2", BDC_SHIFT_MASK="1", BDC_STORE_LOOPTOKEN="2",
           BDC_MEM_TOKLINK="1", BDC_STORE_LOOPTOKEN_FIFO="3", BDC_MEM_2PORT="1", BDC_STORE_OPLINK="2",
           BDC_MEM_TOKLINK_DEPTH="2", BDC_STORE_LOOPTOKEN_MC="1")


def emit(tmp_path, kernel, form, dedup):
    src = os.path.join(FX, form, kernel, "comp", "handshake_transformed.mlir")
    m = str(tmp_path / ("%s_%s.mlir" % (kernel, form)))
    if subprocess.run([sys.executable, os.path.join(HERE, "auto.py"), src, m], capture_output=True).returncode:
        m = src
    env = {k: v for k, v in os.environ.items() if not k.startswith("BDC_")}
    env.update(ARM)
    if dedup is not None:
        env["BDC_FORK_DEDUP"] = dedup
    p = subprocess.run([sys.executable, os.path.join(HERE, "emit.py"), m, "--no-top", "--host-mem"], env=env,
                       cwd=HERE, capture_output=True, text=True)
    assert p.returncode == 0, p.stderr[-2000:]
    return p.stdout, p.stderr


def region_inputs(v):
    """{fused instance: [its input channels]}"""
    return {m.group(1): re.findall(r"\.e\d+_req\((\w+)_req\)", m.group(2))
            for m in re.finditer(r"bdc_fused_\w+ #\(\.DELAY\(\w+\)\) (\w+) \((.*?)\);", v, re.S)}


def duplicates(v):
    """region inputs that repeat a fork another input of the same region came from (n<k>__<i>): inputs - forks"""
    return sum(len(ins) - len({re.sub(r"__\d+$", "", n) for n in ins}) for ins in region_inputs(v).values())


def test_countloop_x4_one_channel_per_fork(tmp_path):
    """The accumulator region (xori3's since the sink-class split) read 4 outputs each of fork13 and fork14 (the constant
    a): now one channel each, fork14 5 -> 2 outputs."""
    base, _ = emit(tmp_path, "countloop", "frontend_u4", None)
    dd, err = emit(tmp_path, "countloop", "frontend_u4", "1")
    assert duplicates(base) == 6 and duplicates(dd) == 0
    assert "fork13: 4 outputs into the region of xori3 -> one (n51_fd0)" in err
    assert "fork14: 4 outputs into the region of xori3 -> one (n54_fd0)" in err
    assert "bd_fork #(.N(5)) ufork14 (" in base and "bd_fork #(.N(2)) ufork14 (" in dd
    assert re.search(r"bd_join #\(\.N\(9\)\)", base) and not re.search(r"bd_join #\(\.N\(9\)\)", dd)
    assert "ulink_n54__1" in base and "ulink_n54__1" not in dd and "ulink_n54_fd0" in dd


def test_quadrec_x4_late_absorption(tmp_path):
    """quadrec's forks into addi's region only became one region in _ring_merge: no rewrite, the late pass absorbs
    them whole."""
    base, _ = emit(tmp_path, "quadrec", "frontend_u4", None)
    dd, err = emit(tmp_path, "quadrec", "frontend_u4", "1")
    assert duplicates(base) == 9 and duplicates(dd) == 0
    assert "-> one" not in err and "not applied" not in err
    assert " ufork11 (" in base and " ufork11 (" not in dd


@pytest.mark.parametrize("kernel,form", [("collatz", "frontend"), ("ipow", "frontend"), ("xorshift", "frontend_u4")])
def test_no_duplicates_no_change(tmp_path, kernel, form):
    """Kernels with no region reading one fork twice emit byte for byte the same with the knob."""
    assert emit(tmp_path, kernel, form, "1")[0] == emit(tmp_path, kernel, form, None)[0]


def test_set_to_zero_is_unset(tmp_path):
    assert emit(tmp_path, "countloop", "frontend_u4", "0")[0] == emit(tmp_path, "countloop", "frontend_u4", None)[0]


def test_undo_restores_the_graph(monkeypatch):
    sys.path[:0] = [HERE, os.path.join(HERE, "hs")]
    import emit as E
    parse = E.parse
    for k, v in (("TRIP_FUSE", True), ("RING_FUSE", True), ("RING_FUSE_MAX", 64), ("SIBLING_FUSE", True)):
        monkeypatch.setattr(E, k, v)
    fn = parse.parse_module(open(os.path.join(FX, "frontend_u4", "countloop", "comp",
                                              "handshake_transformed.mlir")).read())
    fn = fn[0] if isinstance(fn, list) else fn
    fn = getattr(fn, "funcs", [fn])[0]
    before = parse.func_to_text(fn)
    plan = E.compute_fusion(fn, forks=True, max_nodes=64)
    rewrites, undo = E.fork_dedup_rewrite(fn, plan)
    assert rewrites and parse.func_to_text(fn) != before
    undo()
    assert parse.func_to_text(fn) == before
