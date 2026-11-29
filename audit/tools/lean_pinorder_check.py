#!/usr/bin/env python3
"""lean_pinorder_check.py (audit T207): for every LUT gate of formal's generated gate lists, input i (ins[i]) must be the
output of the tile-pin hop gate of physical pin <L>(i+1) of the same LUT letter (names like
"CLBLL_R_X11Y27.CLBLL_LL_B1.CLBLL_IMUX15"), or of a constant. Own parse of the Lean text.
    python3 -I lean_pinorder_check.py LEAN_FILE..."""
import re, sys
GD = re.compile(r'def (g\d+) : Gate := \{ name := "([^"]+)", k := (\d+), init := (\d+), ins := \[([^\]]*)\].*out := (\d+) \}')
n = ok = bad = other = 0
for f in sys.argv[1:]:
    gates, drv = {}, {}
    for ln in open(f):
        m = GD.search(ln)
        if m:
            g, name, k, init, ins, out = m.groups()
            ins = [int(x) for x in ins.split(",") if x.strip()]
            gates[g] = (name, int(k), ins, int(out)); drv[int(out)] = name
    for g, (name, k, ins, out) in gates.items():
        m = re.match(r"SLICE_X\d+Y\d+\.([A-D])LUT\.O[56]$", name)
        if not m:
            continue
        L = m.group(1)
        for i, x in enumerate(ins):
            n += 1
            d = drv.get(x, "")
            pm = re.search(r"\.CLBL[LM]_(?:L|LL|M)_([A-D])(\d)\.", d)
            if pm:
                if pm.group(1) == L and int(pm.group(2)) == i + 1:
                    ok += 1
                else:
                    bad += 1
                    if bad <= 10:
                        print("PIN ORDER %s %s %s input %d driven by %s" % (f.split("/")[-1], g, name, i, d))
            else:
                other += 1
print("LUT inputs %d: physical pin = position %d, wrong pin %d, driver not a tile-pin hop (constant / other) %d" % (n, ok, bad, other))
