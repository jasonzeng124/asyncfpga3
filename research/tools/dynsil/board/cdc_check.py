#!/usr/bin/env python3
"""cdc_check.py ROUTED_JSON [--names OUT.tsv] -- the clock-domain crossings of research/tools/dynsil/board/board_wrap.py's
design, read off the ROUTED netlist (nextpnr's routed JSON: the cells and nets the bits were made from), checked against
the crossings the wrapper is meant to have. No timing: this is the structural half of "no kernel-domain path crosses
into the host domain unsynchronized" (and the reverse).

  * Domain of a flop (SLICE_FFX): the BUFGCTRL driving its CK pin -- bufg_fclk1 = kernel (K, FCLK1), bufg_fclk0 = host
    (H, FCLK0). Any other clock source fails the check.
  * Fan-in cone of a flop's D / CE / SR pins: backwards through every combinational cell (SLICE_LUTX, CARRY4,
    SELMUX2_1) to flop Q pins, PS7 outputs (host domain: M_AXI_GP0 is synchronous to MAXIGP0ACLK = FCLK0; ARESETN is
    the host's asynchronous reset), constants.
  * A crossing endpoint: a flop with a source of the OTHER domain in its cone. Each is named by its Q net (the
    register) and must be in the wrapper's list:
        K <- H   rs[0]        <- h_krst             (synchronizer, first stage: exactly one source flop, no logic)
                 go_s[0]      <- h_go               (synchronizer, first stage: exactly one source flop, no logic)
                 argN[*]      <- h_argN             (held: loaded only on the GO edge, written before GO toggles)
        H <- K   done_s[0]    <- done_t             (synchronizer, first stage: exactly one source flop, no logic)
                 fg_s1[*]     <- fgray[*]           (Gray-code synchronizer, first stage: one source flop per bit)
                 rdata_q[*]   <- res / cyc_last / kstat (FSM, got bits, done_t) / argN   (held: read only after DONE;
                                 its Q nets are named rdata[*], the port it drives)
    and, for the held ones, the other-domain sources must be exactly the named registers.
  * PS7 inputs (RDATA, RVALID, BID, ...: captured by the PS7 on MAXIGP0ACLK) must have only host-domain sources.
  * The LED outputs are reported, not judged (unclocked pins).
Prints one line per crossing register and "CDC PASS" / "CDC FAIL: ..."; exit 0 / 1."""
import collections
import json
import re
import sys

COMB = {"SLICE_LUTX", "CARRY4", "SELMUX2_1"}
FF = {"SLICE_FFX"}
BUFG_DOM = {"bufg_fclk1": "K", "bufg_fclk0": "H"}
# allowed crossing endpoints: (domain of the endpoint, register base name) -> (kind, allowed source register bases)
ALLOWED = {
    ("K", "rs"): ("sync", {"h_krst"}),
    ("K", "go_s"): ("sync", {"h_go"}),
    ("K", "arg0"): ("held", {"h_arg0"}),
    ("K", "arg1"): ("held", {"h_arg1"}),
    ("H", "done_s"): ("sync", {"done_t"}),
    ("H", "fg_s1"): ("sync", {"fgray"}),
    ("H", "rdata_q"): ("held", {"res", "cyc_last", "done_t", "st", "kstat", "arg0", "arg1", "g_out0", "g_end"}),
}
ALLOWED[("H", "rdata")] = ALLOWED[("H", "rdata_q")]      # rdata_q's Q nets carry the port's name (assign rdata = rdata_q)
# (kstat = {g bits, st, done_t}: the st flops' Q nets may carry the wire's name)
FIRST_STAGE_BIT = {"rs": 0, "go_s": 0, "done_s": 0}


def base(name):
    return re.sub(r"\[\d+\]$", "", name)


def main():
    a = sys.argv[1:]
    d = json.load(open(a[0]))
    (_, m), = d["modules"].items()
    cells = m["cells"]
    # net names: prefer short, non-$ names
    bitname = {}
    for n, nn in m["netnames"].items():
        for i, b in enumerate(nn["bits"]):
            if isinstance(b, str):
                continue
            nm = n if len(nn["bits"]) == 1 else "%s[%d]" % (n, i)
            old = bitname.get(b)
            if old is None or (old.startswith("$") and not n.startswith("$")) or \
                    (old.startswith("$") == n.startswith("$") and len(nm) < len(old)):
                bitname[b] = nm
    drv = {}
    for cn, c in cells.items():
        for p, bits in c["connections"].items():
            if c["port_directions"].get(p) == "output":
                for b in bits:
                    if not isinstance(b, str):
                        drv[b] = (cn, p)
    # domains
    dom = {}
    bad = []
    for cn, c in cells.items():
        if c["type"] in FF:
            ck = c["connections"].get("CK", [])
            src = drv.get(ck[0]) if ck else None
            dd = BUFG_DOM.get(src[0]) if src else None
            if dd is None:
                bad.append("flop %s clocked by %s" % (cn, src))
            dom[cn] = dd
    # fan-in cones (memoised over cells)
    memo = {}

    def cone_bit(b, stack=()):
        """sources of one net bit: set of ('ff', cell) / ('ps7', pin) / ('const', x)"""
        if isinstance(b, str):
            return frozenset([("const", b)])
        dv = drv.get(b)
        if dv is None:
            return frozenset([("undriven", b)])
        cn, p = dv
        t = cells[cn]["type"]
        if t in FF:
            return frozenset([("ff", cn)])
        if t == "PS7_PS7":
            return frozenset([("ps7", p)])
        if t in ("PSEUDO_GND", "PSEUDO_VCC"):
            return frozenset([("const", t)])
        if t in COMB:
            if cn in memo:
                return memo[cn]
            if cn in stack:
                return frozenset()          # a combinational loop inside the kernel (--ignore-loops)
            s = set()
            c = cells[cn]
            for q, bits in c["connections"].items():
                if c["port_directions"].get(q) == "input":
                    for bb in bits:
                        s |= cone_bit(bb, stack + (cn,))
            memo[cn] = frozenset(s)
            return memo[cn]
        return frozenset([("other", "%s:%s" % (t, cn))])

    sys.setrecursionlimit(100000)
    qname = {}
    for cn, c in cells.items():
        if c["type"] in FF:
            q = c["connections"].get("Q", [])
            qname[cn] = bitname.get(q[0], cn) if q else cn
    lines = []
    seen_ok = collections.Counter()
    for cn, c in cells.items():
        if c["type"] not in FF:
            continue
        dd = dom[cn]
        srcs = set()
        direct = None
        for p in ("D", "CE", "SR"):
            for b in c["connections"].get(p, []):
                srcs |= cone_bit(b)
        for b in c["connections"].get("D", []):
            dv = drv.get(b)
            direct = dv and cells[dv[0]]["type"] in FF
        other = set()
        for k, s in srcs:
            if k == "ff" and dom.get(s) != dd:
                other.add(base(qname[s]))
            if k == "ps7" and dd == "K":
                other.add("PS7." + s)
            if k in ("undriven", "other"):
                bad.append("%s (%s): source %s %s" % (qname[cn], dd, k, s))
        if not other:
            continue
        rb = base(qname[cn])
        rule = ALLOWED.get((dd, rb))
        if rule is None:
            bad.append("%s (%s) has %s-domain sources %s: not a crossing the wrapper has" % (
                qname[cn], dd, "H" if dd == "K" else "K", sorted(other)))
            continue
        kind, allow = rule
        if not other <= allow:
            bad.append("%s: sources %s outside %s" % (qname[cn], sorted(other - allow), sorted(allow)))
        if kind == "sync":
            nff = len([s for k, s in srcs if k == "ff"])
            idx = re.search(r"\[(\d+)\]$", qname[cn])
            want = FIRST_STAGE_BIT.get(rb)
            if want is not None and (idx is None or int(idx.group(1)) != want):
                bad.append("%s: a synchronizer stage other than the first sees the other domain" % qname[cn])
            if not direct or nff != 1 or len(srcs) != 1:
                bad.append("%s: synchronizer first stage with %d sources / combinational logic (direct %s): %s" % (
                    qname[cn], len(srcs), direct, sorted(srcs)[:4]))
        seen_ok[(dd, rb, kind, tuple(sorted(other)))] += 1
    # PS7 inputs: only host-domain flops (and constants) may reach them
    ps7 = [cn for cn, c in cells.items() if c["type"] == "PS7_PS7"]
    nps = 0
    for cn in ps7:
        c = cells[cn]
        for p, bits in c["connections"].items():
            if c["port_directions"].get(p) != "input" or not p.startswith("MAXIGP0"):
                continue
            for b in bits:
                for k, s in cone_bit(b):
                    if k == "ff" and dom.get(s) != "H":
                        bad.append("PS7 input %s reached by %s-domain flop %s" % (p, dom.get(s), qname[s]))
                nps += 1
    leds = []
    for cn, c in cells.items():
        if c["type"] == "IOB33_OUTBUF":
            for b in c["connections"].get("IN", []):
                leds.append("%s <- %s" % (cn.split(".")[-1].split("$")[0], sorted(
                    "%s(%s)" % (qname[s], dom[s]) if k == "ff" else "%s:%s" % (k, s) for k, s in cone_bit(b))))
    nk = sum(1 for v in dom.values() if v == "K")
    nh = sum(1 for v in dom.values() if v == "H")
    print("flops: kernel domain (FCLK1) %d, host domain (FCLK0) %d; PS7 M_AXI_GP0 input pins checked %d" % (nk, nh, nps))
    for (dd, rb, kind, other), n in sorted(seen_ok.items()):
        print("  crossing into %s: %-8s x%-3d %-4s <- %s" % ("kernel" if dd == "K" else "host  ", rb, n, kind, ", ".join(other)))
    for ln in leds:
        print("  output pin (unclocked, not judged): %s" % ln)
    if bad:
        print("CDC FAIL: %d problem(s)" % len(bad))
        for b in bad[:30]:
            print("  " + b)
        return 1
    print("CDC PASS: every crossing is a first-stage synchronizer flop fed directly by one flop, or a held register "
          "(argN, rdata_q) whose other-domain sources are the registers the protocol holds; PS7 inputs host-only")
    return 0


if __name__ == "__main__":
    sys.exit(main())
