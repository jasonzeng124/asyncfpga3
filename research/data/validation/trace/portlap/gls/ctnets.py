"""ctnets.py -- the bench's call start / done nets in a meas_dump.sh WORK dir: start = the Q of the flop whose D is
yosys' $0\\req_core (bridge_i.req_core = i_req_pl), done = core_o_req (= bridge_i.o_req_pl, the wrapper's join of the
kernel's ends).  Names from WORK/nets.map; the flop from WORK/netlist_baked.v."""
import re


def start_done(W, N):
    names = {}
    for l in open(W + "/nets.map"):
        p = l.split()
        if len(p) >= 2 and not l.startswith("#"): names.setdefault(p[1], p[0])
    d = [v for k, v in names.items() if "$0\\req_core" in k]
    q = None
    if d:
        txt = open(W + "/netlist_baked.v").read()
        m = re.search(r"ICBUF\b[^;]*\.I\(%s\), \.O\((\w+)\)" % re.escape(d[0]), txt)
        if m:
            m2 = re.search(r"SLICE_FFX\b[^;]*\.D\(%s\)[^;]*\.Q\((\w+)\)" % re.escape(m.group(1)), txt)
            if m2: q = m2.group(1)
    return q, names.get("core_o_req") or N.inv.get("core_o_req")
