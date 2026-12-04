"""shadow9.py TREE: after poison8.py and shadow7.py, also check rule5's RAM payload: the old per-port scan of all of
`back` beside the new per-RAM index, raising on any difference.  Counts: builtins._SH7[0] gets one per port too."""
import sys
p = sys.argv[1] + "/cells/verify/tighten.py"
s = open(p).read()
a = """        payload = sorted({p for p in ram_pins.get(ram, ())
                          if any(pin_split(p)[1].startswith(k) for k in tsu)})
"""
assert s.count(a) == 1
s = s.replace(a, a + """        _old = sorted({p for p in back
                       if pin_split(p)[0] == ram
                       and any(pin_split(p)[1].startswith(k) for k in tsu)})
        if _old != payload:
            raise AssertionError("shadow9: RAM payload differs at %s %s" % (ram, clkpin))
        import builtins as _b
        _b._SH7[0] += 1
""")
open(p, "w").write(s)
print("instrumented", p)
