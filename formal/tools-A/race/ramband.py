#!/usr/bin/env python3
"""ramband.py NAME MDIR [NAME MDIR ...]  (shard A, 2026-11-29, FOR-RESEARCH A73; UNTRUSTED extraction + arithmetic)

For each route (MDIR: a decode pinned to the measured band, bandscreen.sh's OUT/band/m), the binding RAM port of
ramsafe.py (its smallest kappa_lo, both corners). It prints:
  * the race: the SETUP race of that port, i.e. the claim's request to CLKARDCLK (R, min delays) against the payload
    (D, max delays) plus the RAM's setup check su for the binding pin's role;
  * R split into the wire from the clock buffer to the BRAM column, the buffer, the DSETUP line (bd_delay elements and
    the routing between them), and the rest (the claim OR and the routing from the launch);
  * kappa_lo with the RAM's setup checks at band position y = 0.2, 0.35, 0.5, 1.0 (ramsafe.py --ram-y: min + y (max -
    min) of prjxray's (min::max) pair), everything else at the measured band.
No RAM IOPATH arc (CLK -> DO) is on this race. Clock-to-out and hold are not bounded here (ramsafe.py's NOT covered)."""
import re, subprocess, sys, os
H = os.path.dirname(os.path.abspath(__file__))
YS = [0.2, 0.35, 0.5, 1.0]


def run(m, y=None, detail=False):
    a = [sys.executable, os.path.join(H, "ramsafe.py"), m] + (["--ram-y", str(y)] if y is not None else []) + \
        (["--detail"] if detail else [])
    return subprocess.run(a, capture_output=True, text=True, timeout=3000).stdout


PAT = re.compile(r"^(RAMB18_\S+) \(([^)]*)\), launch (\S+) .*?: (corner 0: .*)$")


def ports(txt):
    out, last = {}, None
    for l in txt.splitlines():
        m = PAT.match(l)
        if m:
            ks = [float(x) for x in re.findall(r"kappa_lo (-?[0-9.]+)", m.group(4))]
            info = {"site": m.group(1), "cell": m.group(2), "launch": m.group(3), "k": min(ks) if ks else None,
                    "line": m.group(4)}
            out[(m.group(1), m.group(3))] = info; last = info
        elif l.startswith("    clock side") and last is not None:
            last["detail"] = l.strip()
    return out


def split_clock(det):
    """the clock side's parts at corner 0 (ps): wire to the BRAM, buffer, DSETUP line, rest"""
    body = det.split(":", 1)[1]
    segs = [x.strip() for x in body.split("|")]
    vals = []
    for sgm in segs:
        m = re.match(r"(.*?) (-?[0-9.]+)/(-?[0-9.]+)", sgm)
        if m:
            vals.append((m.group(1), float(m.group(2))))
        elif sgm.startswith("OR "):
            vals.append(("OR", None))
    wire = vals[0][1] if vals and vals[0][0] == "routing" else 0.0
    buf = sum(v for n, v in vals if v is not None and "ubuf" in n)
    # the DSETUP line: from its first element to its last, the routing between them included
    idx = [i for i, (n, v) in enumerate(vals) if "usetup" in n]
    line = sum(v for n, v in vals[idx[0]:idx[-1] + 1] if v is not None) if idx else 0.0
    nel = len(idx)
    return wire, buf, line, nel


def main():
    a = sys.argv[1:]
    print("route | binding port (launch) | race | R = clock side at c 0 (wire to BRAM / buffer / DSETUP line, n "
          "elements / rest) | D (pin) | su widest | slack c0 | kappa_lo at RAM setup y = " + " / ".join(map(str, YS)))
    for name, m in zip(a[0::2], a[1::2]):
        base = ports(run(m, detail=True))
        bound = [p for p in base.values() if p["k"] is not None]
        if not bound:
            print(f"{name} | no bounded RAM port"); continue
        b = min(bound, key=lambda p: p["k"])
        mm = re.search(r"corner 0: clock >= A \+ (\d+) ps, payload <= A \+ (\d+) ps \((\w+)\), setup (\d+) ps: slack ([+-]\d+)",
                       b["line"])
        R, D, pin, su, sl = mm.groups()
        wire, buf, line, nel = split_clock(b.get("detail", "x: "))
        rest = float(R) - wire - buf - line
        ky = []
        for y in YS:
            py = ports(run(m, y))
            ky.append(py[(b["site"], b["launch"])]["k"])
        ally = []
        for y in YS:   # the route's smallest over every port at y (another port may bind at small y)
            ally.append(min(p["k"] for p in ports(run(m, y)).values() if p["k"] is not None))
        print(f"{name} | {b['site']} {b['cell'].split('.')[-2] if '.' in b['cell'] else b['cell']} ({b['launch']}) | "
              f"setup | {R} ({wire:.0f} / {buf:.0f} / {line:.0f}, {nel} / {rest:.0f}) | {D} ({pin}) | {su} | {sl} | "
              + " / ".join(f"{k:.3f}" for k in ky) + "  (route min: " + " / ".join(f"{k:.3f}" for k in ally) + ")")


if __name__ == "__main__":
    main()
