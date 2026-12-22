"""A store-only controller's one store gets operand links (so_link in emit.py's _resolve_mem_accessors; research/data/
storeonly, landed 2026-12-22 after so_ab and formal A108), and formal A108 Q5 (iv)'s structural assert refuses them where
the store's completion reaches its own operands' producers other than through a `slt_exit` join
(_so_completion_feedback): a refused store keeps its old form (no links) and the compile log says so in one line.

Emitted the flow's way (bdc/auto.py, then emit.py under flow v30's knobs, --host-mem), on cloud/fixtures. The expected
links are the ones the so_ab arm tasks recorded (origin/claude/cluster results/so_ab/1-16 built_from.txt).
- loop_path, single_loop, if_convert: single loops; nothing reaches the operands from the completion. nested_loop: the
  completion reaches the operands (63 nodes) but only through slt_exit_mem_controller3, the inner loop's exit join that
  the outer loop's control waits for. All four get both links, 2 stages each.
- nested_loop, the exemption is used: with the slt_exit join not cut, the same check finds the path.
- loop_path with a constructed feedback: the completion forked into the loop's back-edge control (the next trip's index,
  hence the store's next address, waits for this store landing), no slt_exit on the way: the links are refused.
The last two fail on a bdc without the assert (the refusal) or without its slt_exit exemption (nested_loop refused)."""
import json
import os
import re
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
FX = os.path.join(HERE, "..", "cloud", "fixtures", "frontend", "{}", "comp", "handshake_transformed.mlir")
FLOW = dict(BDC_AUTO_REWRITES="0", BDC_MEM_FASTFALL="2", BDC_SHIFT_MASK="1", BDC_STORE_LOOPTOKEN="2", BDC_MEM_TOKLINK="1",
            BDC_STORE_LOOPTOKEN_FIFO="3", BDC_MEM_2PORT="1", BDC_STORE_OPLINK="2", BDC_MEM_TOKLINK_DEPTH="2",
            BDC_STORE_LOOPTOKEN_MC="1")
ARM_LINKS = {"loop_path": ["ulink_n21__0", "ulink_n7"], "single_loop": ["ulink_n17__0", "ulink_n7"],
             "nested_loop": ["ulink_n43__0", "ulink_n44"], "if_convert": ["ulink_n15__0", "ulink_n23"]}
REFUSED = "no operand links (refused"

# The constructed graph: after store_completion_rewrite, the store's completion is forked; one copy still goes to the
# ring's join (slt_join_<mc>), the other is joined into the loop's back-edge control token before the loop's control
# merge, so the next trip -- its index, and through the index fork the store's next address -- waits for this store's
# completion. A well-formed handshake graph (the per-block join's shape, beside the ring), with no slt_exit on the path.
FEEDBACK = r'''
import sys
fx, out = sys.argv[1], sys.argv[2]
sys.argv = ["emit"]
import emit
from hs import parse
orig = emit.store_completion_rewrite

def seg(vals):
    return [parse.OperandSegment(wrap="", items=[parse.OperandItem(value=v)], trailing_comma=k < len(vals) - 1)
            for k, v in enumerate(vals)]

def feedback(func):
    plan = orig(func)
    nodes = func.nodes
    st = [n for n in nodes if n.op == "store" and len(n.results) == 3 and n.results[2].endswith("_stdone")]
    assert len(st) == 1, [n.attrs.get("handshake.name") for n in st]
    st = st[0]
    done = st.results[2]
    ring = [n for n in nodes if done in n.operands]
    assert len(ring) == 1 and str(ring[0].attrs.get("handshake.name")).startswith("slt_join"), ring
    b = emit._bb(st)
    H = [n for n in nodes if n.op == "control_merge" and emit._bb(n) == b]
    assert len(H) == 1
    H = H[0]
    back = [r for n in nodes if n.op == "cond_br" and emit._bb(n) == b
            and not str(n.attrs.get("handshake.name")).startswith("slt_") for r in n.results if r in H.operands]
    assert len(back) == 1, back
    back = back[0]
    bb = st.attrs.get("handshake.bb")
    fork = parse.Node(op="fork", arg_items=[parse.OperandSegment(wrap="[]", items=[parse.LiteralArg("2")]),
                                            parse.OperandSegment(wrap="", items=[parse.OperandItem(value=done)])],
                      results=["fbk#0", "fbk#1"], attrs={"handshake.bb": bb, "handshake.name": "fbk_fork"}, type_sig="<>")
    join = parse.Node(op="join", arg_items=seg([back, "fbk#1"]), results=["fbk_join"],
                      attrs={"handshake.bb": bb, "handshake.name": "fbk_join"}, type_sig="<>, <>")
    emit._replace_operand(ring[0], done, "fbk#0")
    emit._replace_operand(H, back, "fbk_join")
    func.nodes.extend([fork, join])
    emit._rebuild_index(func)
    return plan

emit.store_completion_rewrite = feedback
emit.HOST_MEM = True
text, func, delays = emit.generate(fx, top=False)
open(out, "w").write(text)
'''


def _env():
    env = {k: v for k, v in os.environ.items() if not k.startswith("BDC_")}
    env.update(FLOW)
    return env


def _auto(tmp_path, kernel):
    a = tmp_path / f"{kernel}.mlir"
    subprocess.run([sys.executable, "auto.py", FX.format(kernel), str(a)], cwd=HERE, env=_env(), check=True,
                   capture_output=True)
    return a


def emit(tmp_path, kernel, feedback=False):
    a, v = _auto(tmp_path, kernel), tmp_path / f"{kernel}.v"
    cmd = ([sys.executable, "-c", FEEDBACK, str(a), str(v)] if feedback
           else [sys.executable, "emit.py", str(a), "--no-top", "--host-mem", "-o", str(v)])
    p = subprocess.run(cmd, cwd=HERE, env=dict(_env(), BDC_AUTO="1"), capture_output=True, text=True)
    assert p.returncode == 0, p.stderr[-2000:]
    so = [ln for ln in p.stderr.splitlines() if ln.startswith("emit: store-only controller")]
    return open(v).read(), so


def pipes(text, names):
    """{link: N} for every named link emitted as a bd_pipe"""
    return {n: int(m.group(1)) for n in names
            for m in [re.search(r"bd_pipe #\([^;]*?\.N\((\d+)\)[^;]*?\) %s \(" % re.escape(n), text)] if m}


@pytest.mark.parametrize("kernel", sorted(ARM_LINKS))
def test_store_only_store_gets_its_links(tmp_path, kernel):
    text, so = emit(tmp_path, kernel)
    assert so == [f"emit: store-only controller: {kernel}: 2 stage(s) on {ARM_LINKS[kernel]}"]
    assert pipes(text, ARM_LINKS[kernel]) == {n: 2 for n in ARM_LINKS[kernel]}


# the exemption is used, not vacuous: nested_loop's completion does reach its store's operand producers, and every such
# path passes the slt_exit join (the same check with the join's op renamed, so it is not cut, finds them: 63 nodes)
UNCUT = r'''
import json, sys
fx = sys.argv[1]
sys.argv = ["emit"]
import emit
seen = []
orig = emit._so_completion_feedback

def spy(nodes, si, producer, consumers, *a):
    r = orig(nodes, si, producer, consumers, *a)
    ex = [n for n in nodes if n.op == "join" and str(n.attrs.get("handshake.name") or "").startswith("slt_exit")]
    for n in ex:
        n.op = "join_uncut"
    seen.append({"cut": len(r), "uncut": len(orig(nodes, si, producer, consumers, *a)),
                 "exits": [str(n.attrs.get("handshake.name")) for n in ex]})
    for n in ex:
        n.op = "join"
    return r

emit._so_completion_feedback = spy
emit.generate(fx, top=False)
print(json.dumps(seen))
'''


def test_nested_loop_reaches_its_operands_only_through_slt_exit(tmp_path):
    a = _auto(tmp_path, "nested_loop")
    p = subprocess.run([sys.executable, "-c", UNCUT, str(a)], cwd=HERE, env=dict(_env(), BDC_AUTO="1"),
                       capture_output=True, text=True)
    assert p.returncode == 0, p.stderr[-2000:]
    seen = json.loads(p.stdout.strip().splitlines()[-1])
    assert len(seen) == 1 and seen[0]["cut"] == 0 and seen[0]["uncut"] > 0
    assert seen[0]["exits"] == ["slt_exit_mem_controller3"]


def test_completion_feeding_its_operands_is_refused(tmp_path):
    text, so = emit(tmp_path, "loop_path", feedback=True)
    assert len(so) == 1 and so[0].startswith("emit: store-only controller: loop_path: store2: " + REFUSED), so
    assert pipes(text, ARM_LINKS["loop_path"]) == {}       # the old form: neither link is a 2-stage pipe


# formal A111's two tightenings (research 2026-12-22), each on bdc's own graph of a real kernel, mutated in process for
# the one call (the emission itself is unchanged): (1) only the store's OWN controller's slt_exit join is an exemption --
# nested_loop's exit join renamed to another controller's name no longer cuts the 63-node path; (2) a fusable op on the
# completion's forward walk refuses the links (compute_fusion could join it with the operands' producers) -- loop_path's
# first consumer of the completion relabelled as a fusable op. Both pass vacuously on a bdc without the tightenings:
# the old walk cut any slt_exit* join and never looked at op kinds, so each assertion below fails there.
A111 = r'''
import json, sys
fx, mode = sys.argv[1], sys.argv[2]
sys.argv = ["emit"]
import emit
seen = []
orig = emit._so_completion_feedback

def spy(nodes, si, producer, consumers, *a):
    r = orig(nodes, si, producer, consumers, *a)
    if mode == "other_exit":
        ex = [n for n in nodes if n.op == "join" and str(n.attrs.get("handshake.name") or "").startswith("slt_exit")]
        keep = [n.attrs.get("handshake.name") for n in ex]
        for n in ex:
            n.attrs["handshake.name"] = "slt_exit_mem_controller_other"
        m = orig(nodes, si, producer, consumers, *a)
        for n, k in zip(ex, keep):
            n.attrs["handshake.name"] = k
    else:
        c = [i for i in consumers.get(nodes[si].results[2], [])]
        keep = [nodes[i].op for i in c]
        for i in c:
            nodes[i].op = sorted(emit.FUSABLE_OPS)[0]
        m = orig(nodes, si, producer, consumers, *a)
        for i, k in zip(c, keep):
            nodes[i].op = k
    seen.append({"real": r, "mutated": m})
    return r

emit._so_completion_feedback = spy
emit.generate(fx, top=False)
print(json.dumps(seen))
'''


def _a111(tmp_path, kernel, mode):
    a = _auto(tmp_path, kernel)
    p = subprocess.run([sys.executable, "-c", A111, str(a), mode], cwd=HERE, env=dict(_env(), BDC_AUTO="1"),
                       capture_output=True, text=True)
    assert p.returncode == 0, p.stderr[-2000:]
    return json.loads(p.stdout.strip().splitlines()[-1])


def test_another_controllers_exit_join_is_no_exemption(tmp_path):
    seen = _a111(tmp_path, "nested_loop", "other_exit")
    assert len(seen) == 1 and seen[0]["real"] == []
    assert len([x for x in seen[0]["mutated"] if not x.startswith("fusable:")]) > 0


def test_fusable_op_on_the_completion_walk_is_refused(tmp_path):
    seen = _a111(tmp_path, "loop_path", "fusable")
    assert len(seen) == 1 and seen[0]["real"] == []
    assert any(x.startswith("fusable:") for x in seen[0]["mutated"])
