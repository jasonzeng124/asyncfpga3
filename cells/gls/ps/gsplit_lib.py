"""gsplit_lib -- parse gen.py's netlist (netlist_baked.v / netlist.v) and split it into kernel + boundary (gate level)
and the clocked harness's interior (to a cycle-level model).  See cells/gls/ps/gsplit.py."""
import json, re, collections

INST_RX = re.compile(r"^  (\w+)\s+(?:#\((.*?)\)\s+)?(\w+) \((.*)\);\s*$")
PORT_RX = re.compile(r"\.(\w+)\(([^()]*)\)")
OUTPORTS = {"SLICE_LUTX": {"O5", "O6"}, "SLICE_FFX": {"Q"}, "SLICE_LATX": {"Q"}, "SELMUX2_1": {"OUT"},
            "CARRY4": {"O0", "O1", "O2", "O3", "CO0", "CO1", "CO2", "CO3"}, "BUFGCTRL": {"O"}, "ICBUF": {"O"},
            "PSEUDO_GND": {"Y"}, "PSEUDO_VCC": {"Y"}, "IOB33_OUTBUF": {"OUT"}, "PAD": set()}
KPFX = "bridge_i.udut."


class Inst:
    __slots__ = ("typ", "params", "name", "ports", "line", "idx")

    def __init__(s, typ, params, name, ports, line, idx):
        s.typ, s.params, s.name, s.ports, s.line, s.idx = typ, params, name, ports, line, idx

    def param(s, k, default=None):
        m = re.search(r"\.%s\(([^()]*)\)" % k, s.params or "")
        return m.group(1) if m else default

    def outs(s):
        if s.typ not in OUTPORTS:      # PS7, RAMB18, DSP48: gen.py connects every input through an ICBUF (w nets)
            return {p: n for p, n in s.ports.items() if n.startswith("n")}
        return {p: n for p, n in s.ports.items() if p in OUTPORTS.get(s.typ, set())}

    def ins(s):
        o = s.outs()
        return {p: n for p, n in s.ports.items() if p not in o}


def parse_netlist(path):
    head, wires, insts, tail = [], [], [], []
    for i, ln in enumerate(open(path)):
        if ln.startswith("  wire "):
            wires.append(ln)
            continue
        m = INST_RX.match(ln.rstrip("\n"))
        if m and not ln.startswith("  assign"):
            typ, params, name, body = m.groups()
            ports = dict(PORT_RX.findall(body))
            insts.append(Inst(typ, params, name, ports, ln, len(insts)))
        elif not insts:
            head.append(ln)
        else:
            tail.append(ln)
    return head, wires, insts, tail


def kernel_names(names_map, routed_json):
    """c_NNNNNN -> original nextpnr cell name (through the bel), for the decoded netlist"""
    m = list(json.load(open(routed_json))["modules"].values())[0]
    bel2 = {}
    for cn, c in m["cells"].items():
        b = c["attributes"].get("NEXTPNR_BEL")
        if b:
            bel2[b] = cn
    out = {}
    for ln in open(names_map):
        if ln.startswith("#"):
            continue
        a, _, b = ln.strip().partition(" ")
        if a.startswith("c_"):
            out[a] = bel2.get(b, b)
    return out
