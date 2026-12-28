#!/usr/bin/env python3
"""size_io.py: sizes <-> delay lines for nextpnr's in-place line sizing (npnr/tools/size_step.sh), through the rule's own
map from a chain to its sizes macro (research/tools/corner_audit.py: knob_of_base, macro; a pipe's last stage from
every cell of the pipe, as corner_audit computes it).

  size_io.py cur R ROUTED START OUT
      the sizes the routed design has, for corner_audit's sizes.vh: every macro of START in START's order; a macro
      with chains in ROUTED gets their length (all chains of one macro have one length), any other keeps START's value;
      a kernel line START does not set (built at the bench's default) is added at its length
  size_io.py chains R ROUTED PROPOSAL CUR [RAISE]
      stdout "<chain base> <elements>" for every kernel chain in ROUTED: its macro's size in PROPOSAL (else CUR's),
      at least 1; a macro listed in RAISE (one per line: the flow's race_lines.txt) never shorter than in CUR
R is a checkout of research's branch (claude/research)."""
import json, re, sys

R = sys.argv[2]
sys.path.insert(0, R + "/research/tools")
import corner_audit as ca  # noqa: E402

RE = re.compile(r"^(?P<base>bridge_i\.udut\..+)\.chain\.g\[(?P<i>\d+)\]\.u$")


def chains(routed):
    cells = list(json.load(open(routed))["modules"].values())[0]["cells"]
    last = {}
    for n in cells:
        m = re.match(r"^(.*?)\.many\.stage\[(\d+)\]\.u\.", n)
        if m:
            last[m.group(1)] = max(last.get(m.group(1), -1), int(m.group(2)))
    n_of = {}
    for n in cells:
        m = RE.match(n)
        if m:
            n_of[m.group("base")] = max(n_of.get(m.group("base"), 0), int(m.group("i")) + 1)
    return {b: (ca.macro(ca.knob_of_base(b, last)), k) for b, k in n_of.items()}


def read(path):
    vals, order = {}, []
    for ln in open(path):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", ln)
        if m:
            vals[m.group(1)] = int(m.group(2))
            order.append(m.group(1))
    return vals, order


mode = sys.argv[1]
if mode == "cur":
    routed, start, out = sys.argv[3:6]
    ch = chains(routed)
    by_mac = {}
    for b, (mac, k) in ch.items():
        by_mac[mac] = max(by_mac.get(mac, 0), k)
    vals, order = read(start)
    with open(out, "w") as f:
        f.write("// size_io.py: the sizes of the routed design (nextpnr's in-place line sizing)\n")
        for mac in order:
            f.write("`define %s %d\n" % (mac, by_mac.get(mac, vals[mac])))
        # a line START does not set (synthesised at the bench's own default, emit.py's estimate) is sized too
        for mac in sorted(set(by_mac) - set(vals)):
            if mac.startswith("BD_SZ_BRIDGE_I_UDUT_"):
                f.write("`define %s %d\n" % (mac, by_mac[mac]))
elif mode == "chains":
    routed, prop, cur = sys.argv[3:6]
    raise_set = set()
    if len(sys.argv) > 6:
        try:
            raise_set = {l.strip() for l in open(sys.argv[6]) if l.strip()}
        except FileNotFoundError:
            pass
    pv, _ = read(prop)
    cv, _ = read(cur)
    for b, (mac, k) in sorted(chains(routed).items()):
        t = pv.get(mac, cv.get(mac, k))
        if mac in raise_set:
            t = max(t, cv.get(mac, k))
        print("%s %d" % (b, max(1, t)))
else:
    sys.exit("size_io.py cur|chains ...")
