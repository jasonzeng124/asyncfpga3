#!/usr/bin/env python3
"""trcmp.py PY.err FP.err -- the first verify run where py-round (= corner_audit) and full precision decide
differently (a different set of constraints below slack, or a different proposal), with the margins that decided."""
import re, sys

def parse(p):
    out, cur = [], None
    for ln in open(p):
        m = re.match(r"RULEC_TRACE verify (\d+):(.*)", ln)
        if m:
            cur = {"n": int(m.group(1)), "chg": m.group(2).strip(), "bad": {}, "close": None}
            out.append(cur)
        elif cur is not None and ln.startswith("  below slack:"):
            for k, v in re.findall(r"\[(.+?) (-?[\d.]+)\]", ln):
                cur["bad"][k] = float(v)
        elif cur is not None and ln.startswith("  closest above:"):
            f = ln.split(":", 1)[1].strip().rsplit(" ", 1)
            cur["close"] = (f[0], float(f[1]))
    return out

a, b = parse(sys.argv[1]), parse(sys.argv[2])
for i in range(max(len(a), len(b))):
    x = a[i] if i < len(a) else None
    y = b[i] if i < len(b) else None
    if x is None or y is None or x["chg"] != y["chg"] or set(x["bad"]) != set(y["bad"]):
        def show(t, z):
            if z is None:
                return "%s: <no verify run %d>" % (t, i + 1)
            ch = z["chg"] if len(z["chg"]) < 160 else z["chg"][:160] + "..."
            bad = " ".join("[%s %.3f]" % kv for kv in sorted(z["bad"].items(), key=lambda kv: kv[1])[:4]) or "none"
            cl = "%s %.3f" % z["close"] if z["close"] else "-"
            return "%s verify %d: %s\n      below: %s\n      closest above: %s" % (t, z["n"], ch, bad, cl)
        print(show("py", x)); print(show("fp", y))
        # the keys that decided: below on one side only -> their margin on the other side if it is the closest
        for k in set(x["bad"] if x else {}) ^ set(y["bad"] if y else {}):
            o = y if x and k in x["bad"] else x
            if o and o["close"] and o["close"][0] == k:
                print("      decided by %s: py %s fp %s" % (k, x["bad"].get(k, o["close"][1] if o is x else "?") if x else "-",
                                                           y["bad"].get(k, o["close"][1] if o is y else "?") if y else "-"))
        break
else:
    print("no difference in the verify runs (the decision is in the proposal before verify)")
