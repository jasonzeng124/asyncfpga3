"""BDC_SEL_RST: the storage a mux's select is read from is defined at reset; nothing else changes.

Checks (BDC_AUTO=1, the flow's emission mode):
  - every mux's select net, followed back through the Verilog's own `assign` lines to the instance driving it, ends at
    a bdc_link_rst / bdc_pipe_rst (or a defined source: an arbitrated merge's index, a literal, an argument) -- read
    from the emitted text, independently of select_storage();
  - a steer's condition keeps its plain link (X start-up stays the gate's window on the steer race);
  - the only lines that differ from the knob-off output are those link instances' module names (same parameters, same
    instance names, so every BD_SZ key and rule chain keeps its name) and the two generated reset-link units;
  - the walk past a select channel with no link of its own: through a fork to a loop header's out link (rule M's
    olink, reset) and to an arbitrated merge's index (defined at reset: nothing to reset).
Without BDC_SEL_RST in bdc/emit.py the first test fails (every select is a bd_link / bd_pipe).
Run from the repo root or bdc/ (pytest bdc).
"""
import os
import re
import subprocess
import sys

import pytest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from emit import LINK_RST_UNITS  # noqa: E402
TD = os.path.join(HERE, "testdata")
FIXTURES = ["collatz_pre_v19.mlir", "gcd_pre_v19.mlir", "fir_pre_v19.mlir"]
RESET_LINKS = {"bdc_link_rst", "bdc_pipe_rst"}
PLAIN_LINKS = {"bd_link", "bd_pipe"}


def emit(mlir, **env):
    e = {k: v for k, v in os.environ.items() if not k.startswith("BDC_")}
    e.update({"BDC_AUTO": "1"}, **env)
    return subprocess.run([sys.executable, os.path.join(HERE, "emit.py"), os.path.join(TD, mlir), "--no-top"],
                          env=e, cwd=HERE, check=True, capture_output=True, text=True).stdout


def _base(expr):
    m = re.match(r"^\s*([A-Za-z_][A-Za-z0-9_$]*)", expr)
    return None if re.fullmatch(r"\s*\d+'[bdh][0-9a-fA-F_]+\s*", expr) or not m else m.group(1)


def instances(text):
    """(module, instance, {port: net}) for every instantiation in the text."""
    out = []
    for m in re.finditer(r"(?m)^    (\w+) (?:#\(.*?\) )?(\w+) \((.*?)\);", text, re.S):
        if m.group(1) in ("assign", "wire", "input", "output"):
            continue
        out.append((m.group(1), m.group(2), dict(re.findall(r"\.(\w+)\(([^()]*)\)", m.group(3)))))
    return out


def drivers_of_select(text, port="s", kinds=lambda t: t == "bd_mux" or t.startswith("bdc_muxn")):
    """{consumer instance: set of (driving module, driving instance)} for the `port` net of every matching cell."""
    insts = instances(text)
    assigns = {}
    for m in re.finditer(r"(?m)^    assign (\w+)(?:\[[^\]]*\])? = (.+);", text):
        assigns.setdefault(m.group(1), []).append(m.group(2))
    drv = {}
    for typ, inst, ports in insts:
        for p in ("data_out", "z_data", "index"):
            b = _base(ports.get(p, "") or "")
            if b:
                drv.setdefault(b, set()).add((typ, inst))
    res = {}
    for typ, inst, ports in insts:
        if not kinds(typ):
            continue
        seen, todo, found = set(), [_base(ports.get(port, ""))], set()
        while todo:
            n = todo.pop()
            if n is None:
                found.add(("const", "-"))
            elif n in seen:
                continue
            elif n in drv:
                found |= drv[n]
            elif n in assigns:
                for e in assigns[n]:
                    todo.extend(_base(t) for t in re.split(r"[{},]", e) if t.strip())
            else:
                found.add(("undriven", n))
            if n is not None:
                seen.add(n)
        res[inst] = found
    return res


@pytest.mark.parametrize("mlir", FIXTURES)
def test_every_mux_select_is_read_from_reset_storage(mlir):
    on = emit(mlir, BDC_SEL_RST="1")
    sel = drivers_of_select(on)
    assert sel, "the fixture has no mux: the test would prove nothing"
    for mux, found in sel.items():
        kinds = {k for k, _ in found}
        assert kinds & RESET_LINKS, (mux, found)
        assert not kinds & PLAIN_LINKS, (mux, found)
        assert all(k in RESET_LINKS or k.startswith("bdc_amerge") or k == "const" for k in kinds), (mux, found)


@pytest.mark.parametrize("mlir", FIXTURES)
def test_steer_conditions_keep_their_plain_links(mlir):
    on = emit(mlir, BDC_SEL_RST="1")
    steer = drivers_of_select(on, kinds=lambda t: t == "bd_steer")
    assert steer, "the fixture has no steer"
    kinds = {k for found in steer.values() for k, _ in found}
    assert kinds & PLAIN_LINKS and not kinds & RESET_LINKS, kinds


@pytest.mark.parametrize("mlir", FIXTURES)
def test_only_the_select_links_change(mlir):
    off, on, unset = emit(mlir, BDC_SEL_RST="0"), emit(mlir, BDC_SEL_RST="1"), emit(mlir)
    assert off == unset
    units = "\n" + LINK_RST_UNITS                    # generate() joins its parts with newlines
    assert on.count(units) == 1 and "module bdc_link_rst" not in off
    a, b = off.splitlines(), on.replace(units, "", 1).splitlines()
    assert len(a) == len(b)
    changed = [(x, y) for x, y in zip(a, b) if x != y]
    reset = {i for found in drivers_of_select(on).values() for k, i in found if k in RESET_LINKS}
    assert len(changed) == len(reset) > 0
    for x, y in changed:
        m = re.match(r"^    bd_(link|pipe) (#\(.*\)) (\w+) \($", x)
        assert m and y == f"    bdc_{m.group(1)}_rst {m.group(2)} {m.group(3)} (" and m.group(3) in reset, (x, y)


def test_walk_through_a_fork_to_a_loop_headers_out_link():
    # with the select's own link taken out, umux0 reads the loop header's index through a fork: the storage is
    # rule M's out link of ucontrol_merge0, and that is what gets the reset
    on = emit("collatz_pre_v19.mlir", BDC_SEL_RST="1", BDC_NO_LINK="ulink_n14__0")
    assert drivers_of_select(on)["umux0"] == {("bdc_link_rst", "ucontrol_merge0_olink")}


def test_an_arbiters_index_needs_no_reset():
    # test_loop_free's umux0 reads control_merge2's index straight from its arbiter (C-elements, reset): nothing to do
    on = emit("test_loop_free_pre_v19.mlir", BDC_SEL_RST="1", BDC_NO_LINK="ulink_n_index_11")
    assert drivers_of_select(on)["umux0"] == {("bdc_amerge2_0", "ucontrol_merge2")}
    assert "bdc_link_rst" not in on
