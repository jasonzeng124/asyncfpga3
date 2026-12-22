#!/usr/bin/env python3
"""divmux.py -- structural precondition of the if_loop_3 shape, from Dynamatic's handshake MLIR (read only).

The shape (research/data/validation/trace/if_loop_3/REPORT.md section 5): a bd_mux's data input link L is the
OUTPUT link of a divider (bdc/compute.py div_datapath: tp[0] = joined | z_ack gates every stage, so the divider's
datapath moves combinationally with L's own acknowledge).  That needs a div/rem result to reach a mux DATA operand
through pass-through ops only (br); a fork, cond_br, buffer or any other op in between has its own C-element (a stop
of the A'm walk).  For every divui/divsi/remui/remsi this prints the first non-br consumer(s).
usage: divmux.py handshake_transformed.mlir [...]"""
import re, sys

DEF = re.compile(r"^\s*(%[\w#:]+(?:\s*,\s*%[\w#:]+)*)\s*=\s*([a-z_]+)\s+(.*?)\{.*handshake\.name\s*=\s*\"([^\"]+)\"")
DIV = ("divui", "divsi", "remui", "remsi")


def parse(path):
    ops = []
    for ln in open(path):
        m = DEF.match(ln)
        if not m:
            continue
        res = [r.strip().split(":")[0] for r in m.group(1).split(",")]
        ops.append((res, m.group(2), m.group(3), m.group(4)))
    return ops


def uses(ops, val):
    """ops using SSA value val (exact token match, incl. #k for multi-result) -> [(op, name, role)]"""
    out = []
    pat = re.compile(re.escape(val) + r"(?:#\d+)?(?![\w#])")
    for res, op, args, name in ops:
        if not pat.search(args):
            continue
        role = "operand"
        if op == "mux":
            sel, _, rest = args.partition("[")
            role = "data" if pat.search(rest) else "select"
        out.append((res, op, name, role))
    return out


def main():
    for path in sys.argv[1:]:
        ops = parse(path)
        found = False
        for res, op, args, name in ops:
            if op not in DIV:
                continue
            found = True
            frontier, seen, final = [res[0]], set(), []
            while frontier:
                v = frontier.pop()
                if v in seen:
                    continue
                seen.add(v)
                for r2, op2, n2, role in uses(ops, v):
                    if op2 == "br":
                        frontier.append(r2[0])
                    else:
                        final.append("%s:%s(%s)" % (op2, n2, role))
            shape = any(f.startswith("mux:") and f.endswith("(data)") for f in final)
            print("%s\t%s\t%s\t%s\t%s" % (path, name, op, "MUX_DATA" if shape else "no", ",".join(final)))
        if not found:
            print("%s\t-\t-\tno_divider\t-" % path)


main()
