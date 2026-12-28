# undriven.py NETLIST... (stage 6; R = the repo tree, default this file's) -- nets read by an input pin that nothing drives (a z source in vvp): output pins from prims.v /
# ps7_bench.v module headers, assigns, the gsplit model's writes
import sys, os, re, collections
R = os.environ.get('R', os.path.abspath(os.path.dirname(__file__) + '/../../../../../..'))
sys.path.insert(0, R + '/research/data/speed/gen')
import netparse
def outs_of(path):
    s = open(path).read(); res = {}
    for m in re.finditer(r'\bmodule\s+(\w+)\s*(?:#\s*\(.*?\))?\s*\((.*?)\);', s, re.S):
        o = set()
        for d in re.finditer(r'\b(input|output|inout)\b\s*(?:wire|reg)?\s*(?:\[[^\]]*\])?\s*([^;]*?)(?=\b(?:input|output|inout)\b|$)', m.group(2), re.S):
            if d.group(1) == 'output':
                o.update(x.strip() for x in d.group(2).replace('\n', ' ').split(',') if x.strip())
        res[m.group(1)] = o
    return res
OUT = outs_of(R + '/cells/gls/prims.v'); OUT.update(outs_of(R + '/cells/gls/ps/ps7_bench.v'))
for f in sys.argv[1:]:
    ir = netparse.parse(f)
    drv = set(["1'b0", "1'b1"]); rd = collections.defaultdict(list); notype = set()
    for typ, name, pd, pt, ln in ir['cells']:
        if typ not in OUT: notype.add(typ); continue
        for p, n in pt.items():
            if not n: continue
            (drv.add(n) if p in OUT[typ] else rd[n].append((typ, p)))
    for a, b in ir['assigns']: drv.add(a)
    md = ir['model'] or {}
    for k in ('mregs',):
        for x in (ir.get(k) or []): drv.add(x if isinstance(x, str) else x[0])
    # gsplit model outputs: nets written by the model's copies / outq / tasks (any string arg 0 of a statement)
    for t, sts in (md.get('tasks') or {}).items():
        for st in sts:
            if len(st) > 1 and isinstance(st[1], str): drv.add(st[1])
    for st in (md.get('nexts') or []) + (md.get('copies') or []):
        if len(st) > 1 and isinstance(st[1], str): drv.add(st[1])
    und = {n: v for n, v in rd.items() if n not in drv}
    kinds = collections.Counter((t, re.sub(r'\d+$', '', p)) for v in und.values() for t, p in v)
    print(f, 'types-without-header', sorted(notype), 'nets-read', len(rd), 'undriven', len(und), dict(kinds) if len(kinds) < 30 else len(kinds))
