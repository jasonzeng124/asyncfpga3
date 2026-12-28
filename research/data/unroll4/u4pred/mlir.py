"""Minimal parser for Dynamatic handshake MLIR (one op per line), for mapping bdc unit names to ops.

ops: {name: dict(name, kind, bb, results[list of SSA names], operands[list of SSA refs], line)}
prod: {ssa ref (e.g. '59#1', 'trueResult_32', '71'): op name}
"""
import re

RES_RE = re.compile(r'^\s*((?:%[\w]+(?::\d+)?\s*,\s*)*%[\w]+(?::\d+)?)\s*=\s*([\w.]+)')
NAME_RE = re.compile(r'handshake\.name\s*=\s*"([^"]+)"')
BB_RE = re.compile(r'handshake\.bb\s*=\s*(\d+)')


def parse(path):
    ops, prod = {}, {}
    for line in open(path):
        m = NAME_RE.search(line)
        if not m:
            continue
        name = m.group(1)
        bbm = BB_RE.search(line)
        bb = int(bbm.group(1)) if bbm else None
        body = line.split("{handshake", 1)[0]
        mr = RES_RE.match(line)
        results = []
        if mr:
            kind = mr.group(2)
            rhs = body[mr.end():]
            for r in mr.group(1).split(","):
                r = r.strip().lstrip("%")
                if ":" in r:
                    base, n = r.split(":")
                    results += ["%s#%d" % (base, i) for i in range(int(n))]
                else:
                    results.append(r)
        else:
            k = re.match(r'^\s*([\w.]+)', body)
            kind = k.group(1)
            rhs = body[k.end():]
        operands = re.findall(r'%([\w]+(?:#\d+)?)', rhs)
        ops[name] = dict(name=name, kind=kind, bb=bb, results=results, operands=operands, line=line.strip())
        for r in results:
            prod[r] = name
    # consumers
    cons = {}
    for o in ops.values():
        for a in o["operands"]:
            cons.setdefault(a, []).append(o["name"])
    return ops, prod, cons


def channel_ref(link_unit):
    """ulink_n59__1 -> '59#1'; ulink_n_trueResult_32_folink -> 'trueResult_32'; ulink_n71 -> '71'."""
    s = link_unit[len("ulink_"):]
    s = re.sub(r'_folink$', '', s)
    assert s.startswith("n"), link_unit
    s = s[1:]
    if s.startswith("_"):
        s = s[1:]
    m = re.match(r'^(.*?)__(\d+)$', s)
    if m:
        return "%s#%s" % (m.group(1), m.group(2))
    return s


def unit_op(unit):
    """uaddi4 -> addi4; ucond_br18_j -> cond_br18; ucontrol_merge2_rlink -> control_merge2."""
    s = unit[1:]
    s = re.sub(r'_(j|f|rlink|olink)$', '', s)
    return s
