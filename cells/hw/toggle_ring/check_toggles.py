#!/usr/bin/env python3
"""check_toggles.py ROUTED.json DECODED.json -- toggle_ro_top's construction, on the routed netlist and on the netlist
decoded FROM THE BITS (cells/gls/fid/fasm2net.py's fasm_routed.json).  The role of carry_ring/check_chains.py.

Routed JSON (the names): every ring g, b has the stages its kind asks for (KIND[(g+b)%8] = L8 B1 T1 B2 T4 L16 B4 T8):
  L n: n buffer LUTs; B n: PRE (n = 1: PRE1) lead-in LUTs, n RAM stages (ram.uram), each with PW pulse-delay LUTs, its XOR, the
  RAM's DI inverter, the hold latch and the output XNOR; T n: the same with a flop (flop.uff) and its D inverter.
Decoded netlist (what the board runs): exactly 56 RAMB18E1, every one in bd_mem's configuration as fasm2net reads it
(x18 TDP WRITE_FIRST DOA_REG=0, EN 1, RST 0, port B off) and none refused.  (fasm_equiv.py, run before this, already
proved the decoded netlist equal to the routed one cell by cell, pin by pin and LUT by LUT.)
Exit 0 = all hold; 1 = something does not."""
import json
import re
import sys
from collections import Counter

KINDS = ["L8", "B1", "T1", "B2", "T4", "L16", "B4", "T8"]
PRE, PRE1, PW = 5, 17, 8          # toggle_ro_top.v: PRE1 lead-in LUTs on the one-stage rings (T1, B1)


def cells(path):
    d = json.load(open(path))
    mods = d["modules"]
    return (list(mods.values())[0] if len(mods) == 1 else mods.get("top") or list(mods.values())[0])["cells"]


def main():
    rc = cells(sys.argv[1])
    bad = []
    per = Counter()
    for name in rc:
        m = re.match(r"grp\[(\d)\]\.ro\[(\d)\]\.(.*)$", name)
        if m:
            per[(int(m.group(1)), int(m.group(2)), re.sub(r"\[\d+\]", "[]", m.group(3)))] += 1
    for g in range(8):
        for b in range(8):
            k = KINDS[(g + b) % 8]
            n = int(k[1:])
            got = {key[2]: c for key, c in per.items() if key[:2] == (g, b)}
            if k[0] == "L":
                want = {"inv": 1, "lring.lk[].u": n}
            else:
                st = "ram.uram" if k[0] == "B" else "flop.uff"
                want = {"inv": 1, "tring.lk[].u": PRE1 if n == 1 else PRE, "tring.st[].pd[].u": n * PW, "tring.st[].ux": n,
                        "tring.st[]." + st: n, "tring.st[].%s.uinv" % st.split(".")[0]: n,
                        "tring.st[].up": n, "tring.st[].uy": n}
            if got != want:
                bad.append("grp[%d].ro[%d] (%s): %s" % (g, b, k, sorted(set(got.items()) ^ set(want.items()))))
    print("routed: 64 rings checked against their kinds: %s" % ("ok" if not bad else "%d WRONG" % len(bad)))
    dc = cells(sys.argv[2])
    rams = {k: v for k, v in dc.items() if v["type"].startswith("RAMB18")}
    cfg = Counter(v["attributes"].get("FASM2NET_RAM", "?") for v in rams.values())
    ref = [k for k, v in rams.items() if v["attributes"].get("FASM2NET_REFUSED")]
    want_cfg = "x18 TDP WRITE_FIRST DOA_REG=0 EN=1 RST=0 ENB=0 CLK"
    ok_dec = len(rams) == 56 and cfg == Counter({want_cfg: 56}) and not ref
    print("decoded from the bits: %d RAMB18E1 %s, refused %d -> %s" % (len(rams), dict(cfg), len(ref),
                                                                        "ok" if ok_dec else "WRONG"))
    for x in bad[:10]:
        print("  " + x)
    ok = not bad and ok_dec
    print("check_toggles: %s" % ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
